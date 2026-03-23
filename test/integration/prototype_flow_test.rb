require "test_helper"

class PrototypeFlowTest < ActionDispatch::IntegrationTest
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

  test "carrie can host with female only filter" do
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

    assert_includes response.body, "Craft your food-only profile"
    assert_includes response.body, "click-&gt;history-nav#back"

    patch profile_path, params: { avatar: "chili", gender: "Woman", home_city: "Austin" }
    follow_redirect!
    assert_includes response.body, "What kind of nacho buddy are you?"

    patch vibe_path, params: { conversation_style: "Talker", eating_style: "Share Plate", drinks: "Margaritas" }
    follow_redirect!
    assert_includes response.body, "Discover who is up for a bite."

    get plan_path
    assert_includes response.body, "+ Set Buddy Filters"

    patch plan_path, params: { schedule_place: "Hotel Cantina", schedule_time: "Today, 7:00 PM", schedule_note: "Public lobby meetup.", female_only: "1" }
    follow_redirect!

    assert_response :success
    assert_includes response.body, "@queso_queen"
    assert_includes response.body, "Female Only filter matched Carrie"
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

    assert_includes response.body, "Craft your food-only profile"
    assert_includes response.body, "click-&gt;history-nav#back"

    patch profile_path, params: { avatar: "avocado", gender: "Man", home_city: "Chicago" }
    follow_redirect!
    assert_includes response.body, "What kind of nacho buddy are you?"

    patch vibe_path, params: { conversation_style: "Quiet Type", eating_style: "Separate Plates", drinks: "Beer" }
    follow_redirect!

    assert_includes response.body, "Chicago"
    assert_includes response.body, "@spicy_dude"

    get buddy_details_path(slug: "spicy_dude")
    assert_includes response.body, "Join Buddy"
    assert_includes response.body, "Messy Eater"

    post join_buddy_path(slug: "spicy_dude")
    follow_redirect!
    assert_includes response.body, "@spicy_dude"

    get chat_path
    assert_includes response.body, "Look for the red shirt!"

    post complete_meal_path
    follow_redirect!
    assert_includes response.body, "How was the meetup?"

    patch review_path, params: { review_score: "4", review_tags: ["Friendly", "Sharing"] }
    follow_redirect!
    assert_includes response.body, "Review submitted"
    assert_includes response.body, "Friendly"
  end
end
