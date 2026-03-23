class PrototypeCatalog
  AVATARS = [
    { key: "avocado", emoji: "🥑", label: "Avocado" },
    { key: "chili", emoji: "🌶️", label: "Chili" },
    { key: "lime", emoji: "🍋", label: "Lime" },
    { key: "olive", emoji: "🫒", label: "Olive" },
    { key: "cheese", emoji: "🧀", label: "Cheese" }
  ].freeze

  REVIEW_TAGS = ["Friendly", "Sharing", "Topping Hog", "Late"].freeze
  USERNAMES = [
    "@spicy_dude",
    "@green_bean",
    "@queso_queen",
    "@jalapeno_business",
    "@nacho_average_pal",
    "@guac_and_roll",
    "@salsa_cowboy",
    "@cheddar_shredder",
    "@extra_chip",
    "@dip_drip",
    "@bean_there_ate_that",
    "@mildly_spicy",
    "@snackrobat",
    "@crunch_captain",
    "@plate_mate",
    "@queso_confessional",
    "@loaded_chip",
    "@guac_star",
    "@salty_situation",
    "@hot_sauce_boss",
    "@lime_after_lime",
    "@cheese_whisperer",
    "@nacho_navigator",
    "@tortilla_thrilla",
    "@chips_n_giggles",
    "@crispy_companion",
    "@sourcream_dream",
    "@dipsy_doodle",
    "@snack_attack_jack",
    "@cantina_cutup"
  ].freeze

  PERSONAS = {
    "guest" => {
      key: "guest",
      title: "Guest Walkthrough",
      summary: "Explore the app as a flexible guest profile and click through either hosting or joining behavior.",
      emotion: "Curious about whether a nacho meetup can stay playful without getting weird.",
      pain_point: "Registration still needs to feel lighter than a full dating or meetup app.",
      opportunity: "Use friendly food-avatar identity and quick selections to keep the tone low pressure.",
      cta: "Enter as Guest",
      defaults: {
        email: "guest@nachobuddy.app",
        avatar: "avocado",
        gender: "Woman",
        home_city: "Detroit",
        conversation_style: "Quiet Type",
        eating_style: "Share Plate",
        drinks: "Water",
        selected_city: "Detroit",
        schedule_place: "Hotel Cantina",
        schedule_time: "Today, 7:00 PM",
        schedule_note: "Public lobby meetup with a quick exit if the vibe is off.",
        selected_buddy_slug: "green_bean",
        review_score: "4",
        review_tags: ["Friendly"]
      }
    },
    "carrie" => {
      key: "carrie",
      title: "Carrie K. Host Flow",
      summary: "Traveling alone, she wants a public, safe, low-stakes meetup that still feels social and fun.",
      emotion: "Curious at signup, worried while matching, then relieved once a buddy shows up and isn't weird.",
      pain_point: "Safety and predictability matter more than novelty while she is in an unfamiliar city.",
      opportunity: "Public location cues, supportive copy, and a Female Only filter lower the risk enough to try.",
      cta: "Start Carrie Journey",
      defaults: {
        email: "carrie@nachobuddy.app",
        avatar: "chili",
        gender: "Woman",
        home_city: "Austin",
        conversation_style: "Talker",
        eating_style: "Share Plate",
        drinks: "Margaritas",
        selected_city: "Austin",
        schedule_place: "Hotel Cantina",
        schedule_time: "Today, 7:00 PM",
        schedule_note: "Lobby bar meetup before heading upstairs. Quick and public.",
        selected_buddy_slug: "queso_queen",
        review_score: "5",
        review_tags: ["Friendly", "Sharing"]
      }
    },
    "leo" => {
      key: "leo",
      title: "Leo R. Joiner Flow",
      summary: "New to the city and watching his budget, Leo wants a simple way to join an affordable bite with company.",
      emotion: "Frustrated by another app at first, hopeful after the match, then quick to judge a bad nacho partner.",
      pain_point: "A mediocre first meetup could make him bounce from the app entirely.",
      opportunity: "Clear city filtering, honest vibe labels, and easy reviews make the weirdness feel manageable.",
      cta: "Start Leo Journey",
      defaults: {
        email: "leo@nachobuddy.app",
        avatar: "avocado",
        gender: "Man",
        home_city: "Chicago",
        conversation_style: "Quiet Type",
        eating_style: "Separate Plates",
        drinks: "Beer",
        selected_city: "Chicago",
        schedule_place: "Macho Nacho Cantina",
        schedule_time: "Today, 8:30 PM",
        schedule_note: "Quick meetup near the downtown hotel district.",
        selected_buddy_slug: "spicy_dude",
        review_score: "2",
        review_tags: ["Topping Hog", "Late"]
      }
    }
  }.freeze

  BUDDIES = {
    "green_bean" => {
      slug: "green_bean",
      username: "@green_bean",
      avatar: "avocado",
      gender: "Woman",
      city: "Detroit",
      location: "Main St. Pub",
      time: "Today, 6:30 PM",
      note: "Happy hour nachos before trivia. Easy split if the bar is packed.",
      vibe: ["Quiet Type", "Share Plate", "Beer"],
      review_tags: ["Friendly", "Sharing"],
      message: "Hey! Grab the high-top by the front window."
    },
    "spicy_dude" => {
      slug: "spicy_dude",
      username: "@spicy_dude",
      avatar: "chili",
      gender: "Man",
      city: "Chicago",
      location: "Macho Nacho Cantina",
      time: "Today, 8:30 PM",
      note: "Traveling solo, wants cheap nachos, and does not mind a little chaos.",
      vibe: ["Talker", "Messy Eater", "Beer"],
      review_tags: ["Topping Hog", "Late"],
      message: "Hey! I'm waiting at the bar. Look for the red shirt!"
    },
    "queso_queen" => {
      slug: "queso_queen",
      username: "@queso_queen",
      avatar: "cheese",
      gender: "Woman",
      city: "Austin",
      location: "Hotel Cantina",
      time: "Today, 7:00 PM",
      note: "Prefers public hotel bars and friendly, talkative meetups while traveling for work.",
      vibe: ["Talker", "Share Plate", "Margaritas"],
      review_tags: ["Friendly", "Sharing"],
      message: "I’m at the lobby lounge in the yellow jacket. Public spot, easy to find."
    }
  }.freeze

  class << self
    def avatars
      AVATARS
    end

    def review_tags
      REVIEW_TAGS
    end

    def personas
      PERSONAS.values
    end

    def persona(key)
      PERSONAS.fetch(key.to_s, PERSONAS["guest"])
    end

    def default_state_for(persona)
      template = persona(persona)

      {
        persona: template[:key],
        auth_mode: "signup",
        email: template[:defaults][:email],
        social_provider: nil,
        username: random_username,
        avatar: template[:defaults][:avatar],
        gender: template[:defaults][:gender],
        home_city: template[:defaults][:home_city],
        conversation_style: template[:defaults][:conversation_style],
        eating_style: template[:defaults][:eating_style],
        drinks: template[:defaults][:drinks],
        selected_city: template[:defaults][:selected_city],
        schedule_place: template[:defaults][:schedule_place],
        schedule_time: template[:defaults][:schedule_time],
        schedule_note: template[:defaults][:schedule_note],
        female_only: false,
        selected_buddy_slug: template[:defaults][:selected_buddy_slug],
        review_score: template[:defaults][:review_score],
        review_tags: template[:defaults][:review_tags]
      }
    end

    def usernames
      USERNAMES
    end

    def random_username(excluding: nil)
      options = USERNAMES - Array(excluding)
      options = USERNAMES if options.empty?
      options.sample
    end

    def feed_cities
      BUDDIES.values.map { |buddy| buddy[:city] }.uniq
    end

    def feed_items_for(city)
      items = BUDDIES.values
      return items if city.blank?

      items.select { |item| item[:city] == city }
    end

    def buddy(slug)
      BUDDIES[slug.to_s]
    end

    def avatar(key)
      AVATARS.find { |item| item[:key] == key.to_s } || AVATARS.first
    end
  end
end
