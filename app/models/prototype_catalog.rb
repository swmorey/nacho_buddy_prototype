class PrototypeCatalog
  AVATARS = [
    { key: "avocado", emoji: "🥑", label: "Avocado" },
    { key: "chili", emoji: "🌶️", label: "Chili" },
    { key: "lime", emoji: "🍋", label: "Lime" },
    { key: "olive", emoji: "🫒", label: "Olive" },
    { key: "cheese", emoji: "🧀", label: "Cheese" },
    { key: "taco", emoji: "🌮", label: "Taco" },
    { key: "beer", emoji: "🍺", label: "Beer" },
    { key: "margarita", emoji: "🍹", label: "Margarita" },
    { key: "beans", emoji: "🫘", label: "Beans" },
    { key: "cactus", emoji: "🌵", label: "Cactus" },
    { key: "pirate", emoji: "🏴‍☠️", label: "Pirate" },
    { key: "parrot", emoji: "🦜", label: "Parrot" },
    { key: "skull", emoji: "☠️", label: "Skull" },
    { key: "pretzel", emoji: "🥨", label: "Snack Pirate" }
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
      title: "Carrie K.",
      label: "Task 1: The Host",
      portrait: "personas/carrie.png",
      sidebar_portrait: "personas/carrie_2.png",
      summary: "Traveling alone, she wants a public, safe, low-stakes meetup that still feels social and fun.",
      demographic: "48, single woman",
      location_detail: "Lives in Grand Rapids, MI but traveling to metro Atlanta for work.",
      occupation: "Technology Sales",
      bio: "Carrie K. is a self described road warrior and has spent the majority of her adult professional life on the road trying to generate new customers for her firm. While she is successful in business, she often finds herself missing social interactions outside of work. She considers herself an extrovert, but sometimes has difficulty making the first move in social interactions.",
      goals: [
        "Low pressure and time limited social interaction",
        "Desire to avoid stigma of eating alone",
        "Interested in trying something new",
        "Wants to enjoy herself over nachos and take the leftovers back to her hotel room"
      ],
      skills: {
        "Technical" => 0.9,
        "Social" => 0.72,
        "Openness to New Things" => 0.52
      },
      emotion: "Curious at signup, worried while matching, then relieved once a buddy shows up and isn't weird.",
      pain_point: "Safety and predictability matter more than novelty while she is in an unfamiliar city.",
      opportunity: "Public location cues, supportive copy, and a Female Only filter lower the risk enough to try.",
      cta: "Start Carrie Journey",
      defaults: {
        email: "carrie@nachobuddy.app",
        avatar: "chili",
        gender: "Woman",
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
      title: "Leo R.",
      label: "Task 2: The Joiner",
      portrait: "personas/leo.png",
      sidebar_portrait: "personas/leo_2.png",
      summary: "New to the city and watching his budget, Leo wants a simple way to join an affordable bite with company.",
      demographic: "23, single man",
      location_detail: "Lives in Chicago, IL but originally from Northport, MI.",
      occupation: "Retail, Sporting Goods",
      bio: "Leo R. just moved to Chicago to escape the boredom and isolation he felt living in his small hometown. While excited to grow and meet new people, Leo has struggled socially beyond occasional drinks with his coworkers. He doesn't make much money to be going out to the clubs or bars every night and hasn't had luck on dating and meetup apps.",
      goals: [
        "Meet new people",
        "Avoid wasting so much money going out in pursuit of dates and new friendships",
        "Escape the negative experience he has had using traditional dating and meetup apps"
      ],
      skills: {
        "Technical" => 0.34,
        "Social" => 0.28,
        "Openness to New Things" => 0.82
      },
      emotion: "Frustrated by another app at first, hopeful after the match, then quick to judge a bad nacho partner.",
      pain_point: "A mediocre first meetup could make him bounce from the app entirely.",
      opportunity: "Clear city filtering, honest vibe labels, and easy reviews make the weirdness feel manageable.",
      cta: "Start Leo Journey",
      defaults: {
        email: "leo@nachobuddy.app",
        avatar: "avocado",
        gender: "Man",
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
    "guac_star" => {
      slug: "guac_star",
      username: "@guac_star",
      avatar: "avocado",
      gender: "Woman",
      city: "Chicago",
      location: "Main St. Pub",
      address: "21 Clark St, Chicago, IL",
      time: "Today, 7:00 PM",
      badge: "4.9 Rating",
      note: "Laid-back pub nachos before the evening rush.",
      vibe: ["Quiet Type", "Share Plate", "Beer"],
      review_tags: ["Friendly", "Sharing"],
      message: "Already grabbed a booth by the window."
    },
    "green_bean" => {
      slug: "green_bean",
      username: "@green_bean",
      avatar: "avocado",
      gender: "Woman",
      city: "Detroit",
      location: "Main St. Pub",
      address: "14 Main St, Detroit, MI",
      time: "Today, 6:30 PM",
      badge: "4.8 Rating",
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
      address: "123 Taco St, Chicago, IL",
      time: "Today, 8:30 PM",
      badge: "98% Match",
      note: "Traveling solo, wants cheap nachos, and does not mind a little chaos.",
      vibe: ["Talker", "Messy Eater", "Beer"],
      review_tags: ["Topping Hog", "Late"],
      message: "Hey! I'm waiting at the bar. Look for the red shirt!"
    },
    "jalapeno_business" => {
      slug: "jalapeno_business",
      username: "@jalapeno_business",
      avatar: "chili",
      gender: "Woman",
      city: "Chicago",
      location: "Blue Corn Bar",
      address: "77 Lake St, Chicago, IL",
      time: "Today, 8:15 PM",
      badge: "4.7 Rating",
      note: "Prefers bar nachos and light conversation after work.",
      vibe: ["Talker", "Separate Plates", "Margaritas"],
      review_tags: ["Friendly"],
      message: "I’m at the corner table near the neon sign."
    },
    "chips_n_giggles" => {
      slug: "chips_n_giggles",
      username: "@chips_n_giggles",
      avatar: "cheese",
      gender: "Non-binary",
      city: "Chicago",
      location: "Riverwalk Rooftop",
      address: "8 Wacker Dr, Chicago, IL",
      time: "Tomorrow, 6:45 PM",
      badge: "92% Match",
      note: "A scenic plate-share meetup with plenty of easy exits.",
      vibe: ["Quiet Type", "Share Plate", "Water"],
      review_tags: ["Sharing"],
      message: "Meet me upstairs near the heaters."
    },
    "mildly_spicy" => {
      slug: "mildly_spicy",
      username: "@mildly_spicy",
      avatar: "lime",
      gender: "Woman",
      city: "Chicago",
      location: "Corner Booth Cafe",
      address: "210 W Lake St, Chicago, IL",
      time: "Tonight, 6:40 PM",
      badge: "4.8 Rating",
      note: "Low-key chips and salsa meetup before catching the train home.",
      vibe: ["Quiet Type", "Separate Plates", "Water"],
      review_tags: ["Friendly", "Sharing"],
      message: "I grabbed the back booth near the plants."
    },
    "salsa_cowboy" => {
      slug: "salsa_cowboy",
      username: "@salsa_cowboy",
      avatar: "chili",
      gender: "Man",
      city: "Chicago",
      location: "Loop Cantina",
      address: "318 N State St, Chicago, IL",
      time: "Tomorrow, 7:20 PM",
      badge: "95% Match",
      note: "Passing through downtown and happy with a quick order and one drink.",
      vibe: ["Talker", "Share Plate", "Beer"],
      review_tags: ["Friendly"],
      message: "I’m near the patio heaters by the host stand."
    },
    "queso_queen" => {
      slug: "queso_queen",
      username: "@queso_queen",
      avatar: "cheese",
      gender: "Woman",
      city: "Austin",
      location: "Hotel Cantina",
      address: "401 Congress Ave, Austin, TX",
      time: "Today, 7:00 PM",
      badge: "4.9 Rating",
      note: "Prefers public hotel bars and friendly, talkative meetups while traveling for work.",
      vibe: ["Talker", "Share Plate", "Margaritas"],
      review_tags: ["Friendly", "Sharing"],
      message: "I’m at the lobby lounge in the yellow jacket. Public spot, easy to find."
    },
    "hot_sauce_boss" => {
      slug: "hot_sauce_boss",
      username: "@hot_sauce_boss",
      avatar: "chili",
      gender: "Man",
      city: "Austin",
      location: "Congress Cantina",
      address: "205 Congress Ave, Austin, TX",
      time: "Tomorrow, 7:30 PM",
      badge: "4.6 Rating",
      note: "Works late, wants a fast meetup and a full plate of loaded chips.",
      vibe: ["Talker", "Messy Eater", "Beer"],
      review_tags: ["Late"],
      message: "I’m just getting seated now."
    },
    "loaded_chip" => {
      slug: "loaded_chip",
      username: "@loaded_chip",
      avatar: "cheese",
      gender: "Man",
      city: "Detroit",
      location: "Tin Roof Tavern",
      address: "9 Woodward Ave, Detroit, MI",
      time: "Tomorrow, 7:15 PM",
      badge: "4.5 Rating",
      note: "Cheap pub nachos and sports on in the background.",
      vibe: ["Talker", "Separate Plates", "Beer"],
      review_tags: ["Friendly"],
      message: "I’m posted up by the TV wall."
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

    def journey_personas
      PERSONAS.values_at("carrie", "leo")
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
