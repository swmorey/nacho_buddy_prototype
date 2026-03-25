require "test_helper"

class PrototypeCatalogTest < ActiveSupport::TestCase
  test "uses a curated wireframe-style username pool" do
    assert_equal 30, PrototypeCatalog.usernames.length
    assert_includes PrototypeCatalog.usernames, "@spicy_dude"
    assert_includes PrototypeCatalog.usernames, "@jalapeno_business"
  end

  test "reroll excludes the current username when possible" do
    current = "@spicy_dude"
    results = Array.new(20) { PrototypeCatalog.random_username(excluding: current) }.uniq

    assert_not_includes results, current
    assert results.all? { |name| PrototypeCatalog.usernames.include?(name) }
  end

  test "area code queries resolve to regions with substantial feed inventory" do
    chicago_region = PrototypeCatalog.region_for_query("312")
    atlanta_region = PrototypeCatalog.region_for_query("404")

    assert_equal "Chicago", chicago_region[:key]
    assert_equal "Atlanta", atlanta_region[:key]
    assert_operator PrototypeCatalog.feed_items_for("312").length, :>=, 20
    assert_operator PrototypeCatalog.feed_items_for("404").length, :>=, 20
  end

  test "venue details can be resolved from the selected region" do
    venue = PrototypeCatalog.venue_details("Austin", "Hotel Cantina")

    assert_equal "401 Congress Ave, Austin, TX", venue[:address]
  end

  test "vibe fields expose five compatibility selectors with dropdown-friendly options" do
    fields = PrototypeCatalog.vibe_fields
    conversation = fields.find { |field| field[:key] == :conversation_style }
    drinks = fields.find { |field| field[:key] == :drinks }

    assert_equal 5, fields.length
    assert_equal ["🤫 Quiet", "🗣️ Talker", "💬 Talk however you want"], conversation[:options].map { |option| option[:label] }
    assert_equal ["🍹 Drink whatever you want", "🥤 No alcohol", "🎉 Let's party"], drinks[:options].map { |option| option[:label] }
  end

  test "compatibility scoring treats neutral preferences softer than hard opposites" do
    state = {
      conversation_style: "talker",
      eating_style: "share_plate",
      drinks: "no_alcohol",
      energy_level: "low_key",
      meetup_pace: "quick_bite"
    }

    neutral_buddy = {
      vibe: ["talker", "share_plate", "drink_whatever", "low_key", "quick_bite"]
    }

    opposite_buddy = {
      vibe: ["talker", "share_plate", "lets_party", "low_key", "quick_bite"]
    }

    neutral_match = PrototypeCatalog.compatibility_for(state, neutral_buddy)
    opposite_match = PrototypeCatalog.compatibility_for(state, opposite_buddy)

    assert_operator neutral_match[:percent], :>, opposite_match[:percent]
    assert_operator neutral_match[:percent], :>=, 95
    assert_operator opposite_match[:percent], :<=, 72
  end

  test "ranked feed order changes when the user's vibe changes" do
    low_key_state = {
      conversation_style: "quiet",
      eating_style: "separate_plates",
      drinks: "no_alcohol",
      energy_level: "low_key",
      meetup_pace: "quick_bite"
    }

    party_state = {
      conversation_style: "talker",
      eating_style: "messy_eater",
      drinks: "lets_party",
      energy_level: "up_for_laughs",
      meetup_pace: "hang_a_while"
    }

    low_key_top = PrototypeCatalog.ranked_feed_items_for("Chicago", low_key_state).first
    party_top = PrototypeCatalog.ranked_feed_items_for("Chicago", party_state).first

    refute_equal low_key_top[:slug], party_top[:slug]
    assert_operator low_key_top.dig(:compatibility, :percent), :>, party_top.dig(:compatibility, :percent) - 40
  end

  test "journey guide tracks carrie's hosting step" do
    state = PrototypeCatalog.default_state_for("carrie")
    guide = PrototypeCatalog.journey_guide_for("carrie", state, "plan")
    matched_state = state.merge(meetup_established: true, meetup_mode: "hosted")
    matched_guide = PrototypeCatalog.journey_guide_for("carrie", matched_state, "feed")
    messaged_guide = PrototypeCatalog.journey_guide_for("carrie", matched_state.merge(host_sent_intro: true), "chat")
    review_guide = PrototypeCatalog.journey_guide_for("carrie", matched_state, "review")

    assert_equal 8, guide[:steps].length
    assert_equal "Set the meetup", guide[:steps][guide[:current_index]][:title]
    assert_includes guide[:steps][guide[:current_index]][:body], "Post Meetup"
    assert_includes guide[:steps][guide[:current_index]][:body], "Buddy Filters"
    assert_equal "Watch for a match", matched_guide[:steps][matched_guide[:current_index]][:title]
    assert_equal "Finish and review", messaged_guide[:steps][messaged_guide[:current_index]][:title]
    assert_equal "Finish and review", review_guide[:steps][review_guide[:current_index]][:title]
    completed_guide = PrototypeCatalog.journey_guide_for("carrie", matched_state.merge(journey_complete: true), "submit_review")
    assert_equal :complete, completed_guide[:steps].last[:status]
  end

  test "journey guide tracks leo's join-and-review path" do
    state = PrototypeCatalog.default_state_for("leo")
    join_guide = PrototypeCatalog.journey_guide_for("leo", state, "details")
    chatted_guide = PrototypeCatalog.journey_guide_for("leo", state.merge(first_chat_sent: true), "chat")
    review_guide = PrototypeCatalog.journey_guide_for("leo", state, "review")

    assert_equal "Inspect the buddy", join_guide[:steps][join_guide[:current_index]][:title]
    assert_includes join_guide[:steps][join_guide[:current_index]][:body], "Join Buddy"
    assert_equal "Leave a review", chatted_guide[:steps][chatted_guide[:current_index]][:title]
    assert_equal "Leave a review", review_guide[:steps][review_guide[:current_index]][:title]
    assert_includes review_guide[:steps][review_guide[:current_index]][:body], "Mark Meetup Finished"
  end
end
