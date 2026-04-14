require "test_helper"

class PrototypeFlowTest < ActionDispatch::IntegrationTest
  test "landing page focuses on the two research journeys" do
    get root_path

    assert_response :success
    assert_includes response.body, "View style guide"
    assert_includes response.body, "href=\"/style-guide\""
    assert_includes response.body, "Carrie K."
    assert_includes response.body, "Leo R."
    assert_not_includes response.body, "Guest Walkthrough"
    assert_includes response.body, "Task 1: The Host"
    assert_includes response.body, "Task 2: The Joiner"
    assert_includes response.body, "48, single woman"
    assert_includes response.body, "23, single man"
    assert_includes response.body, "Technology Sales"
    assert_includes response.body, "Retail, Sporting Goods"
    assert_not_includes response.body, "Emotional Arc"
  end

  test "style guide page documents the current palette and typography" do
    get style_guide_path

    assert_response :success
    assert_includes response.body, "Colors and type used in the prototype"
    assert_includes response.body, "Nacho Orange"
    assert_includes response.body, "#ef7e2e"
    assert_includes response.body, "Avenir Next"
    assert_includes response.body, "Back to landing page"
  end

  test "reroll updates the username instead of advancing the flow" do
    post select_persona_path(persona: "carrie")
    follow_redirect!

    post welcome_path, params: {
      mode: "signup",
      email: "carrie@nachobuddy.app",
      password: "nachobuddy",
      password_confirmation: "nachobuddy"
    }
    follow_redirect!

    original_username = response.body[/@\w[\w_]+/]
    assert original_username.present?

    post reroll_username_path, headers: { "Accept" => "text/vnd.turbo-stream.html" }

    assert_response :success
    assert_equal "text/vnd.turbo-stream.html", response.media_type
    assert_includes response.body, "username_panel"
    assert_not_includes response.body, original_username
    assert_includes response.body, "Reroll"
  end

  test "carrie can host with included gender filters" do
    post select_persona_path(persona: "carrie")
    follow_redirect!

    assert_response :success
    assert_includes response.body, "Sign up to be a Nacho Buddy"
    assert_includes response.body, "Already have an account?"

    post welcome_path, params: {
      mode: "signup",
      email: "carrie@nachobuddy.app",
      password: "nachobuddy",
      password_confirmation: "nachobuddy"
    }
    follow_redirect!

    assert_includes response.body, "Create your Nacho Profile!"
    assert_includes response.body, "click-&gt;history-nav#back"
    assert_not_includes response.body, "Home Base"

    patch profile_path, params: { avatar: "chili", gender: "Woman" }
    follow_redirect!
    assert_includes response.body, "What kind of Nacho Buddy are you?"
    assert_includes response.body, "Drink whatever you want"
    assert_includes response.body, "No alcohol"
    assert_includes response.body, "Let&#39;s party"
    assert_includes response.body, "Talk however you want"

    patch vibe_path, params: {
      conversation_style: "talker",
      eating_style: "share_plate",
      drinks: "no_alcohol",
      energy_level: "low_key",
      meetup_pace: "quick_bite"
    }
    follow_redirect!
    assert_includes response.body, "Nacho Feed"
    assert_includes response.body, "Atlanta, GA"
    assert_includes response.body, "Hotel Valencia Lounge"
    assert_includes response.body, "% Match"
    assert_not_includes response.body, "Rating"

    get chat_path
    follow_redirect!
    assert_includes response.body, "Start or join a meetup first."

    get plan_path
    assert_includes response.body, "+ Set Buddy Filters"
    assert_includes response.body, "Woman"
    assert_includes response.body, "Man"
    assert_includes response.body, "Non-binary"
    assert_includes response.body, "Prefer not to say"

    patch plan_path, params: {
      schedule_place: "Hotel Valencia Lounge",
      schedule_day: "Today",
      schedule_slot: "7:15 PM",
      included_genders: ["Woman"]
    }
    follow_redirect!

    assert_response :success
    assert_includes response.body, "Nacho Feed"
    assert_includes response.body, "You’ve got a match."
    assert_includes response.body, "@queso_queen"
    assert_includes response.body, "Hotel Valencia Lounge"
    assert_includes response.body, "Today, 7:15 PM"
    assert_includes response.body, "Open meetup and message buddy"

    get match_path
    assert_includes response.body, "Next step: message your buddy"

    get chat_path
    assert_not_includes response.body, "action=\"/chat/complete\""

    post reply_chat_path, params: { message_text: "I just got to the lobby bar." }
    follow_redirect!
    assert_includes response.body, "I just got to the lobby bar."
    assert_includes response.body, "action=\"/chat/complete\""
  end

  test "leo can join spicy dude and leave a review" do
    post select_persona_path(persona: "leo")
    follow_redirect!

    assert_response :success
    assert_includes response.body, "Sign up to be a Nacho Buddy"
    assert_includes response.body, "Log in"

    post welcome_path, params: {
      mode: "signup",
      email: "leo@nachobuddy.app",
      password: "nachobuddy",
      password_confirmation: "nachobuddy"
    }
    follow_redirect!

    assert_includes response.body, "Create your Nacho Profile!"
    assert_includes response.body, "click-&gt;history-nav#back"
    assert_not_includes response.body, "Home Base"

    patch profile_path, params: { avatar: "avocado", gender: "Man" }
    follow_redirect!
    assert_includes response.body, "What kind of Nacho Buddy are you?"

    patch vibe_path, params: {
      conversation_style: "quiet",
      eating_style: "separate_plates",
      drinks: "drink_whatever",
      energy_level: "up_for_laughs",
      meetup_pace: "pace_flexible"
    }
    follow_redirect!

    assert_includes response.body, "Chicago, IL"
    assert_includes response.body, "@spicy_dude"
    assert_includes response.body, "@jalapeno_business"
    assert_includes response.body, "@mildly_spicy"
    assert_includes response.body, "% Match"
    assert_not_includes response.body, "Rating"

    patch feed_path, params: { location_query: "404" }
    follow_redirect!
    assert_includes response.body, "Atlanta, GA"
    assert_includes response.body, "Peachtree Patio"

    patch feed_path, params: { location_query: "312" }
    follow_redirect!
    assert_includes response.body, "Chicago, IL"
    assert_includes response.body, "Macho Nacho Cantina"

    get buddy_details_path(slug: "spicy_dude")
    assert_includes response.body, "Join Buddy"
    assert_includes response.body, "Messy Eater"

    post join_buddy_path(slug: "spicy_dude")
    follow_redirect!
    assert_includes response.body, "@spicy_dude"

    get chat_path
    assert_includes response.body, "Look for the red shirt!"
    assert_includes response.body, "Macho Nacho Cantina"

    post reply_chat_path, params: { message_text: "Heading in now." }
    follow_redirect!
    assert_includes response.body, "Heading in now."

    post complete_meal_path
    follow_redirect!
    assert_includes response.body, "How did the meetup go?"
    assert_includes response.body, "Would you meet with them again?"

    patch review_path, params: {
      review_mood: "happy",
      review_timing: "on_time",
      review_sharing: "good_sharer",
      review_meet_again: "yes"
    }
    follow_redirect!
    assert_includes response.body, "Journey Complete"
    assert_includes response.body, "Return to Landing Page"
    assert_includes response.body, "Start Journey"
  end

  test "feed ranking changes when vibe preferences change" do
    post select_persona_path(persona: "leo")
    follow_redirect!

    post welcome_path, params: {
      mode: "signup",
      email: "leo@nachobuddy.app",
      password: "nachobuddy",
      password_confirmation: "nachobuddy"
    }
    follow_redirect!

    patch profile_path, params: { avatar: "avocado", gender: "Man" }
    follow_redirect!

    patch vibe_path, params: {
      conversation_style: "quiet",
      eating_style: "separate_plates",
      drinks: "no_alcohol",
      energy_level: "low_key",
      meetup_pace: "quick_bite"
    }
    follow_redirect!

    first_low_key_match = css_select("[data-testid='feed-username']").first&.text
    assert first_low_key_match.present?

    patch vibe_path, params: {
      conversation_style: "talker",
      eating_style: "messy_eater",
      drinks: "lets_party",
      energy_level: "up_for_laughs",
      meetup_pace: "hang_a_while"
    }
    follow_redirect!

    first_party_match = css_select("[data-testid='feed-username']").first&.text
    assert first_party_match.present?
    refute_equal first_low_key_match, first_party_match
  end

  test "editing vibe from meetup creation returns to plan" do
    post select_persona_path(persona: "carrie")
    follow_redirect!

    post welcome_path, params: {
      mode: "signup",
      email: "carrie@nachobuddy.app",
      password: "nachobuddy",
      password_confirmation: "nachobuddy"
    }
    follow_redirect!

    patch profile_path, params: { avatar: "chili", gender: "Woman" }
    follow_redirect!

    patch vibe_path, params: {
      conversation_style: "talker",
      eating_style: "share_plate",
      drinks: "no_alcohol",
      energy_level: "low_key",
      meetup_pace: "quick_bite"
    }
    follow_redirect!

    get plan_path
    assert_includes response.body, "Plan a meetup."

    get vibe_path(return_to: "plan")
    assert_includes response.body, "What kind of Nacho Buddy are you?"

    patch vibe_path, params: {
      return_to: "plan",
      conversation_style: "quiet",
      eating_style: "separate_plates",
      drinks: "drink_whatever",
      energy_level: "energy_flexible",
      meetup_pace: "pace_flexible"
    }
    follow_redirect!

    assert_includes response.body, "Plan a meetup."
    assert_includes response.body, "Drink whatever you want"
  end
end
