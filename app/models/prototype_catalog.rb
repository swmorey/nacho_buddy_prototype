class PrototypeCatalog
  GENDER_OPTIONS = ["Woman", "Man", "Non-binary", "Prefer not to say"].freeze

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

  VIBE_FIELDS = [
    {
      key: :conversation_style,
      label: "Conversation",
      hint: "How chatty should the table feel?",
      options: [
        { value: "quiet", label: "🤫 Quiet" },
        { value: "talker", label: "🗣️ Talker" },
        { value: "conversation_flexible", label: "💬 Talk however you want" }
      ]
    },
    {
      key: :eating_style,
      label: "Plate Strategy",
      hint: "Set expectations before the chips arrive.",
      options: [
        { value: "share_plate", label: "🤝 Share Plate" },
        { value: "separate_plates", label: "🍽️ Separate Plates" },
        { value: "messy_eater", label: "🫠 Messy Eater" },
        { value: "plate_flexible", label: "🍴 Plate however you want" }
      ]
    },
    {
      key: :drinks,
      label: "Drinks",
      hint: "Keep it sober, casual, or clearly rowdy.",
      options: [
        { value: "drink_whatever", label: "🍹 Drink whatever you want" },
        { value: "no_alcohol", label: "🥤 No alcohol" },
        { value: "lets_party", label: "🎉 Let's party" }
      ]
    },
    {
      key: :energy_level,
      label: "Energy",
      hint: "Match the tempo of the meetup.",
      options: [
        { value: "low_key", label: "🛋️ Low-key" },
        { value: "up_for_laughs", label: "😂 Up for laughs" },
        { value: "energy_flexible", label: "⚡ Any energy is fine" }
      ]
    },
    {
      key: :meetup_pace,
      label: "Pace",
      hint: "Decide whether this is a quick bite or a linger.",
      options: [
        { value: "quick_bite", label: "⏱️ Quick bite" },
        { value: "hang_a_while", label: "🌮 Hang a while" },
        { value: "pace_flexible", label: "🕒 Any pace is fine" }
      ]
    }
  ].freeze

  VIBE_WEIGHTS = {
    conversation_style: 0.18,
    eating_style: 0.24,
    drinks: 0.28,
    energy_level: 0.14,
    meetup_pace: 0.16
  }.freeze

  VIBE_COMPATIBILITY = {
    conversation_style: {
      ["conversation_flexible", "quiet"] => 0.82,
      ["conversation_flexible", "talker"] => 0.82,
      ["quiet", "talker"] => 0.35
    },
    eating_style: {
      ["messy_eater", "plate_flexible"] => 0.72,
      ["messy_eater", "separate_plates"] => 0.28,
      ["messy_eater", "share_plate"] => 0.08,
      ["plate_flexible", "separate_plates"] => 0.8,
      ["plate_flexible", "share_plate"] => 0.82,
      ["separate_plates", "share_plate"] => 0.44
    },
    drinks: {
      ["drink_whatever", "lets_party"] => 0.78,
      ["drink_whatever", "no_alcohol"] => 0.84,
      ["lets_party", "no_alcohol"] => 0.0
    },
    energy_level: {
      ["energy_flexible", "low_key"] => 0.82,
      ["energy_flexible", "up_for_laughs"] => 0.82,
      ["low_key", "up_for_laughs"] => 0.42
    },
    meetup_pace: {
      ["hang_a_while", "pace_flexible"] => 0.84,
      ["pace_flexible", "quick_bite"] => 0.84,
      ["hang_a_while", "quick_bite"] => 0.45
    }
  }.freeze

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
        conversation_style: "conversation_flexible",
        eating_style: "share_plate",
        drinks: "no_alcohol",
        energy_level: "energy_flexible",
        meetup_pace: "pace_flexible",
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
        conversation_style: "talker",
        eating_style: "share_plate",
        drinks: "no_alcohol",
        energy_level: "low_key",
        meetup_pace: "quick_bite",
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
        conversation_style: "quiet",
        eating_style: "separate_plates",
        drinks: "drink_whatever",
        energy_level: "up_for_laughs",
        meetup_pace: "pace_flexible",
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

  FEED_REGIONS = {
    "Austin" => {
      key: "Austin",
      label: "Austin, TX",
      area_codes: ["512", "737"],
      aliases: ["austin", "atx", "787", "78701", "78704", "downtown austin"],
      venues: [
        { name: "Hotel Cantina", address: "401 Congress Ave, Austin, TX" },
        { name: "Congress Cantina", address: "205 Congress Ave, Austin, TX" },
        { name: "South Lamar Social", address: "1505 S Lamar Blvd, Austin, TX" },
        { name: "Barton Springs Tap", address: "1800 Barton Springs Rd, Austin, TX" },
        { name: "East Side Queso Co.", address: "1211 E 6th St, Austin, TX" }
      ]
    },
    "Chicago" => {
      key: "Chicago",
      label: "Chicago, IL",
      area_codes: ["312", "773", "872"],
      aliases: ["chicago", "loop", "606", "60601", "60611", "river north"],
      venues: [
        { name: "Macho Nacho Cantina", address: "123 Taco St, Chicago, IL" },
        { name: "Blue Corn Bar", address: "77 Lake St, Chicago, IL" },
        { name: "Main St. Pub", address: "21 Clark St, Chicago, IL" },
        { name: "Riverwalk Rooftop", address: "8 Wacker Dr, Chicago, IL" },
        { name: "Corner Booth Cafe", address: "210 W Lake St, Chicago, IL" }
      ]
    },
    "Detroit" => {
      key: "Detroit",
      label: "Detroit, MI",
      area_codes: ["313", "248", "734"],
      aliases: ["detroit", "midtown", "482", "48226", "downtown detroit"],
      venues: [
        { name: "Main St. Pub", address: "14 Main St, Detroit, MI" },
        { name: "Tin Roof Tavern", address: "9 Woodward Ave, Detroit, MI" },
        { name: "Corktown Cantina", address: "1711 Michigan Ave, Detroit, MI" },
        { name: "Midtown Nacho Bar", address: "4120 Cass Ave, Detroit, MI" },
        { name: "Riverfront Social", address: "600 Renaissance Center, Detroit, MI" }
      ]
    },
    "Atlanta" => {
      key: "Atlanta",
      label: "Atlanta, GA",
      area_codes: ["404", "470", "678"],
      aliases: ["atlanta", "303", "30303", "30308", "midtown atlanta"],
      venues: [
        { name: "Peachtree Patio", address: "250 Peachtree St, Atlanta, GA" },
        { name: "BeltLine Cantina", address: "675 Ponce De Leon Ave NE, Atlanta, GA" },
        { name: "Hotel Valencia Lounge", address: "200 Peachtree Rd NE, Atlanta, GA" },
        { name: "Midtown Margarita Bar", address: "950 W Peachtree St NW, Atlanta, GA" },
        { name: "Krog Street Nachos", address: "99 Krog St NE, Atlanta, GA" }
      ]
    },
    "Grand Rapids" => {
      key: "Grand Rapids",
      label: "Grand Rapids, MI",
      area_codes: ["616"],
      aliases: ["grand rapids", "495", "49503", "downtown grand rapids"],
      venues: [
        { name: "Bridge St. Tap", address: "401 Bridge St NW, Grand Rapids, MI" },
        { name: "Founders Patio", address: "235 Grandville Ave SW, Grand Rapids, MI" },
        { name: "Canal Street Cantina", address: "38 Fulton St W, Grand Rapids, MI" },
        { name: "Monroe Center Social", address: "40 Monroe Center St NW, Grand Rapids, MI" },
        { name: "Heritage Hill Nachos", address: "610 Cherry St SE, Grand Rapids, MI" }
      ]
    },
    "Traverse City" => {
      key: "Traverse City",
      label: "Traverse City, MI",
      area_codes: ["231"],
      aliases: ["traverse city", "496", "49684", "tc"],
      venues: [
        { name: "Harbor Cantina", address: "318 Front St, Traverse City, MI" },
        { name: "State Street Pub", address: "230 E State St, Traverse City, MI" },
        { name: "Boardwalk Nachos", address: "615 E Front St, Traverse City, MI" },
        { name: "Cherry Capital Tap", address: "120 Park St, Traverse City, MI" },
        { name: "West Bay Social", address: "127 W Grandview Pkwy, Traverse City, MI" }
      ]
    },
    "Nashville" => {
      key: "Nashville",
      label: "Nashville, TN",
      area_codes: ["615"],
      aliases: ["nashville", "372", "37203", "broadway"],
      venues: [
        { name: "Broadway Bites", address: "201 Broadway, Nashville, TN" },
        { name: "East Nashville Nachos", address: "1012 Woodland St, Nashville, TN" },
        { name: "Gulch Patio Bar", address: "404 12th Ave S, Nashville, TN" },
        { name: "Printer's Alley Cantina", address: "215 3rd Ave N, Nashville, TN" },
        { name: "Music Row Taproom", address: "1600 Division St, Nashville, TN" }
      ]
    },
    "Phoenix" => {
      key: "Phoenix",
      label: "Phoenix, AZ",
      area_codes: ["602", "480"],
      aliases: ["phoenix", "850", "85004", "downtown phoenix"],
      venues: [
        { name: "Roosevelt Row Cantina", address: "801 N 2nd St, Phoenix, AZ" },
        { name: "Desert Lime Lounge", address: "2 E Jefferson St, Phoenix, AZ" },
        { name: "Camelback Patio", address: "2101 E Camelback Rd, Phoenix, AZ" },
        { name: "Saguaro Social", address: "50 W Jefferson St, Phoenix, AZ" },
        { name: "Sunset Nacho Bar", address: "1201 N Central Ave, Phoenix, AZ" }
      ]
    }
  }.freeze

  GENERATED_VIBES = [
    ["quiet", "share_plate", "no_alcohol", "low_key", "quick_bite"],
    ["conversation_flexible", "separate_plates", "drink_whatever", "energy_flexible", "pace_flexible"],
    ["talker", "messy_eater", "lets_party", "up_for_laughs", "hang_a_while"],
    ["talker", "share_plate", "drink_whatever", "up_for_laughs", "hang_a_while"],
    ["quiet", "separate_plates", "no_alcohol", "low_key", "quick_bite"],
    ["conversation_flexible", "plate_flexible", "drink_whatever", "low_key", "pace_flexible"]
  ].freeze

  GENERATED_NOTES = [
    "Looking for an easy public meetup with a quick plate and no pressure to linger.",
    "Down for relaxed conversation, a shared appetizer, and a straightforward split.",
    "Traveling through town and mostly wants a friendly bite before heading back out.",
    "Prefers crowded, public spots where finding the table is easy and the vibe stays casual.",
    "Trying the app for the story and hoping the nachos are better than average.",
    "Mostly here for chips, queso, and a low-stakes reason to meet someone new."
  ].freeze

  GENERATED_MESSAGES = [
    "I grabbed a spot near the window if you want to head over.",
    "I’m by the host stand in a denim jacket.",
    "Already ordered waters and I’m near the neon sign.",
    "I found a booth in the back corner. Easy to spot.",
    "Meet me at the bar rail on the left side.",
    "I’m at the high-top near the patio door."
  ].freeze

  HANDLE_PREFIXES = %w[
    crunchy saucy queso guac cantina salty lime crispy nacho tortilla bean jalapeno
    salsa cheddar spicy snack tipsy breezy loaded molten dusty rogue
  ].freeze

  HANDLE_SUFFIXES = %w[
    rover bandit captain pal goblin whisperer navigator mate drifter pirate sprinter
    cowboy local paladin gremlin scout sidekick dreamboat sidecar skipper pilot
  ].freeze

  SCHEDULE_DAYS = ["Today", "Tomorrow", "Friday", "Saturday"].freeze
  SCHEDULE_SLOTS = ["5:45 PM", "6:15 PM", "6:45 PM", "7:15 PM", "7:45 PM", "8:15 PM"].freeze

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
      vibe: ["quiet", "share_plate", "drink_whatever", "low_key", "quick_bite"],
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
      vibe: ["conversation_flexible", "share_plate", "no_alcohol", "low_key", "hang_a_while"],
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
      vibe: ["talker", "messy_eater", "lets_party", "up_for_laughs", "hang_a_while"],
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
      vibe: ["talker", "separate_plates", "drink_whatever", "up_for_laughs", "quick_bite"],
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
      vibe: ["quiet", "share_plate", "no_alcohol", "low_key", "hang_a_while"],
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
      vibe: ["quiet", "separate_plates", "no_alcohol", "low_key", "quick_bite"],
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
      vibe: ["talker", "share_plate", "drink_whatever", "up_for_laughs", "hang_a_while"],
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
      vibe: ["talker", "share_plate", "no_alcohol", "low_key", "quick_bite"],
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
      vibe: ["talker", "messy_eater", "drink_whatever", "up_for_laughs", "quick_bite"],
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
      vibe: ["conversation_flexible", "separate_plates", "drink_whatever", "low_key", "hang_a_while"],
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

    def gender_options
      GENDER_OPTIONS
    end

    def vibe_fields
      VIBE_FIELDS
    end

    def vibe_options_for(key)
      VIBE_FIELDS.find { |field| field[:key] == key.to_sym }&.fetch(:options)
    end

    def vibe_label(key, value)
      option = vibe_options_for(key)&.find { |item| item[:value] == value }
      option ? option[:label] : value.to_s.humanize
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
      schedule_day, schedule_slot = split_schedule_time(template[:defaults][:schedule_time])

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
        energy_level: template[:defaults][:energy_level],
        meetup_pace: template[:defaults][:meetup_pace],
        selected_city: template[:defaults][:selected_city],
        location_query: region_label(template[:defaults][:selected_city]),
        schedule_place: template[:defaults][:schedule_place],
        schedule_day: schedule_day,
        schedule_slot: schedule_slot,
        schedule_time: template[:defaults][:schedule_time],
        schedule_note: template[:defaults][:schedule_note],
        included_genders: GENDER_OPTIONS,
        meetup_established: false,
        meetup_mode: nil,
        selected_buddy_slug: nil,
        chat_messages: [],
        review_score: template[:defaults][:review_score],
        review_tags: template[:defaults][:review_tags],
        first_chat_sent: false,
        host_sent_intro: false,
        journey_complete: false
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
      FEED_REGIONS.keys
    end

    def feed_items_for(query)
      region = region_for_query(query)
      items = all_buddies.values
      return items unless region

      items.select { |item| item[:city] == region[:key] }
        .sort_by { |item| [BUDDIES.key?(item[:slug]) ? 0 : 1, item[:location], item[:username]] }
    end

    def ranked_feed_items_for(query, state)
      feed_items_for(query)
        .map { |buddy| buddy.merge(compatibility: compatibility_for(state, buddy)) }
        .sort_by { |buddy| [-buddy.dig(:compatibility, :percent), buddy[:location], buddy[:username]] }
    end

    def journey_guide_for(persona_key, state, action_name)
      steps = case persona_key.to_s
      when "carrie"
        carrie_journey_steps
      when "leo"
        leo_journey_steps
      else
        generic_journey_steps
      end

      current_key = current_journey_step_key(persona_key, state, action_name)
      current_index = steps.index { |step| step[:key] == current_key } || 0

      {
        current_index: current_index,
        total_steps: steps.length,
        steps: steps.each_with_index.map do |step, index|
          status = if index < current_index
            :complete
          elsif index == current_index
            :current
          else
            :upcoming
          end

          step.merge(index: index + 1, status: status)
        end
      }
    end

    def buddy(slug)
      all_buddies[slug.to_s]
    end

    def avatar(key)
      AVATARS.find { |item| item[:key] == key.to_s } || AVATARS.first
    end

    def region_for_query(query)
      raw = query.to_s.strip
      return FEED_REGIONS[raw] if FEED_REGIONS.key?(raw)

      normalized = raw.downcase
      digits = raw.gsub(/\D/, "")

      FEED_REGIONS.values.find do |region|
        region[:label].downcase == normalized ||
          region[:key].downcase == normalized ||
          region[:aliases].any? { |alias_value| alias_value.downcase == normalized } ||
          region[:area_codes].include?(digits[0, 3]) ||
          region[:aliases].any? { |alias_value| normalized.length > 2 && alias_value.downcase.include?(normalized) }
      end
    end

    def region_label(key)
      FEED_REGIONS.fetch(key.to_s, {})[:label] || key.to_s
    end

    def region_suggestions
      FEED_REGIONS.values.flat_map do |region|
        [region[:label], *region[:area_codes], *region[:aliases].take(2)]
      end.uniq
    end

    def quick_location_tokens_for(query)
      region = region_for_query(query)
      base_tokens = if region
        [region[:label], region[:key], *region[:area_codes].first(2)]
      else
        ["Austin, TX", "Chicago, IL", "312", "404"]
      end

      (base_tokens + ["Detroit, MI", "Nashville, TN"]).uniq.first(6)
    end

    def venue_options_for(region_key)
      region = region_for_query(region_key)
      return [] unless region

      region[:venues].map { |venue| venue[:name] }
    end

    def venue_details(region_key, venue_name)
      region = region_for_query(region_key)
      return unless region

      region[:venues].find { |venue| venue[:name] == venue_name }
    end

    def schedule_days
      SCHEDULE_DAYS
    end

    def schedule_slots
      SCHEDULE_SLOTS
    end

    def vibe_summary(state, limit: 4)
      VIBE_FIELDS.filter_map do |field|
        value = state[field[:key]]
        value if value.present?
      end.first(limit)
    end

    def vibe_labels(state_or_buddy, limit: 4)
      profile = vibe_profile(state_or_buddy)

      VIBE_FIELDS.filter_map do |field|
        value = profile[field[:key]]
        vibe_label(field[:key], value) if value.present?
      end.first(limit)
    end

    def vibe_profile(state_or_buddy)
      values = state_or_buddy.to_h.deep_symbolize_keys
      return values[:vibe_profile] if values[:vibe_profile].present?

      if values[:vibe].present?
        VIBE_FIELDS.each_with_index.each_with_object({}) do |(field, index), profile|
          profile[field[:key]] = values[:vibe][index]
        end
      else
        VIBE_FIELDS.each_with_object({}) do |field, profile|
          profile[field[:key]] = values[field[:key]]
        end
      end
    end

    def compatibility_for(state, buddy)
      seeker = vibe_profile(state)
      candidate = vibe_profile(buddy)
      breakdown = VIBE_FIELDS.map do |field|
        score = compatibility_score(field[:key], seeker[field[:key]], candidate[field[:key]])
        { key: field[:key], score: score, seeker: seeker[field[:key]], candidate: candidate[field[:key]] }
      end

      total_weight = VIBE_WEIGHTS.values.sum
      weighted_score = breakdown.sum { |item| item[:score] * VIBE_WEIGHTS.fetch(item[:key]) } / total_weight
      percent = (weighted_score * 100).round

      { percent: percent, score: weighted_score, breakdown: breakdown }
    end

    def match_candidate_for(region_key, included_genders: nil, location: nil)
      candidates = feed_items_for(region_key)
      allowed_genders = Array(included_genders).presence || GENDER_OPTIONS
      candidates = candidates.select { |item| allowed_genders.include?(item[:gender]) }
      candidates = candidates.sort_by { |item| item[:location] == location ? 0 : 1 } if location.present?
      candidates.first
    end

    def all_buddies
      @all_buddies ||= BUDDIES.merge(generated_buddies)
    end

    def initial_chat_messages_for(buddy:, meetup_mode:, location:, time:)
      intro = if meetup_mode == "hosted"
        "I can meet you at #{location} #{time}. I’ll grab a public table when I get there."
      else
        buddy[:message]
      end

      [{ "sender" => "buddy", "text" => intro }]
    end

    def buddy_reply_for(buddy:, meetup_mode:, location:)
      if meetup_mode == "hosted"
        [
          "Perfect. I’ll head to #{location} in a few.",
          "Sounds good. I’ll be at #{location} and keep an eye out for you.",
          "Great. I’ll grab a spot at #{location} where it stays public and easy to find."
        ].sample
      else
        [
          "Nice. I’m still at #{location}, so just wave when you walk in.",
          "Perfect. I’ve got the table and the chips are safe for now.",
          "See you soon. I’m easy to spot once you get inside."
        ].sample
      end
    end

    private

    def generated_buddies
      @generated_buddies ||= FEED_REGIONS.values.each_with_index.each_with_object({}) do |(region, region_index), items|
        region[:venues].each_with_index do |venue, venue_index|
          4.times do |offset|
            seed = (region_index * 100) + (venue_index * 4) + offset
            handle = generated_handle(seed)
            slug = "#{slug_fragment(region[:key])}_#{slug_fragment(handle.delete("@"))}_#{offset + 1}"
            vibe = GENERATED_VIBES[seed % GENERATED_VIBES.length]

            items[slug] = {
              slug: slug,
              username: handle,
              avatar: AVATARS[(seed + 2) % AVATARS.length][:key],
              gender: ["Woman", "Man", "Non-binary", "Prefer not to say"][seed % 4],
              city: region[:key],
              location: venue[:name],
              address: venue[:address],
              time: "#{SCHEDULE_DAYS[seed % SCHEDULE_DAYS.length]}, #{SCHEDULE_SLOTS[seed % SCHEDULE_SLOTS.length]}",
              badge: seed.even? ? "#{90 + (seed % 9)}% Match" : "4.#{5 + (seed % 5)} Rating",
              note: GENERATED_NOTES[seed % GENERATED_NOTES.length],
              vibe: vibe,
              review_tags: generated_review_tags_for(vibe),
              message: GENERATED_MESSAGES[seed % GENERATED_MESSAGES.length]
            }
          end
        end
      end
    end

    def generated_review_tags_for(vibe)
      return ["Topping Hog"] if vibe.include?("messy_eater")
      return ["Friendly", "Sharing"] if vibe.any? { |value| ["share_plate", "plate_flexible"].include?(value) }

      ["Friendly"]
    end

    def compatibility_score(key, seeker_value, candidate_value)
      return 0.65 if seeker_value.blank? || candidate_value.blank?
      return 1.0 if seeker_value == candidate_value

      VIBE_COMPATIBILITY.fetch(key, {}).fetch([seeker_value, candidate_value].sort, 0.55)
    end

    def generated_handle(seed)
      prefix = HANDLE_PREFIXES[seed % HANDLE_PREFIXES.length]
      suffix = HANDLE_SUFFIXES[(seed / HANDLE_PREFIXES.length) % HANDLE_SUFFIXES.length]
      "@#{prefix}_#{suffix}"
    end

    def current_journey_step_key(persona_key, state, action_name)
      case persona_key.to_s
      when "carrie"
        case action_name.to_s
        when "welcome"
          :enter
        when "profile"
          :profile
        when "vibe"
          :vibe
        when "feed"
          current_state_key_for_carrie_feed(state)
        when "plan"
          :set_filters
        when "match", "chat", "send_chat"
          first_chat_sent?(state) ? :review_meetup : :coordinate
        when "review", "submit_review", "complete_meal"
          :review_meetup
        else
          :enter
        end
      when "leo"
        case action_name.to_s
        when "welcome"
          :enter
        when "profile"
          :profile
        when "vibe"
          :vibe
        when "feed"
          :discover
        when "details"
          :inspect_buddy
        when "match", "chat", "send_chat", "complete_meal"
          first_chat_sent?(state) ? :leave_review : :join_and_chat
        when "review", "submit_review"
          :leave_review
        else
          :enter
        end
      else
        case action_name.to_s
        when "welcome" then :enter
        when "profile" then :profile
        when "vibe" then :vibe
        when "feed" then :feed
        else :feed
        end
      end
    end

    def carrie_journey_steps
      [
        {
          key: :enter,
          title: "Enter Carrie's story",
          body: "Use sign up, social login, or log in to start the host journey."
        },
        {
          key: :profile,
          title: "Build the profile",
          body: "Choose the chili avatar, keep the food-based identity, and finish the basic profile setup."
        },
        {
          key: :vibe,
          title: "Set the vibe",
          body: "Make Carrie a talker and choose the rest of the compatibility settings for a safe, low-pressure meetup."
        },
        {
          key: :host_from_feed,
          title: "Open the host flow",
          body: "Stay in Austin and tap the orange + button in the feed to plan a meetup."
        },
        {
          key: :set_filters,
          title: "Set the meetup",
          body: "Choose Hotel Cantina, pick a real time, and narrow Buddy Filters so only the genders Carrie wants to include stay checked."
        },
        {
          key: :wait_for_match,
          title: "Watch for a match",
          body: "After posting the meetup, stay on the feed. When the match alert appears, open the meetup and message your buddy."
        },
        {
          key: :coordinate,
          title: "Coordinate in chat",
          body: "Use the chat to confirm where Carrie is meeting and how the buddy can spot her in a public space."
        },
        {
          key: :review_meetup,
          title: "Finish and review",
          body: "After the meetup, mark it finished and leave a quick review so the app captures how the buddy experience went."
        }
      ]
    end

    def leo_journey_steps
      [
        {
          key: :enter,
          title: "Enter Leo's story",
          body: "Use sign up, social login, or log in to start the joiner journey."
        },
        {
          key: :profile,
          title: "Build the profile",
          body: "Pick a food avatar and finish the basic profile so Leo can start browsing meetups."
        },
        {
          key: :vibe,
          title: "Set the vibe",
          body: "Choose Leo's compatibility settings so the feed can rank the best Chicago matches first."
        },
        {
          key: :discover,
          title: "Search the feed",
          body: "Keep Chicago selected, or search Chicago or 312, so Leo can browse local meetups."
        },
        {
          key: :inspect_buddy,
          title: "Inspect the buddy",
          body: "Open @spicy_dude at Macho Nacho Cantina, check the vibe, and decide whether to join."
        },
        {
          key: :join_and_chat,
          title: "Join and coordinate",
          body: "Tap Join Buddy, then use chat to find the meetup and confirm you're heading in."
        },
        {
          key: :leave_review,
          title: "Leave a review",
          body: "After the meal, tag the experience with labels like Friendly, Sharing, Topping Hog, or Late."
        }
      ]
    end

    def generic_journey_steps
      [
        { key: :enter, title: "Enter the prototype", body: "Choose a way into the app and start the flow." },
        { key: :profile, title: "Build the profile", body: "Set the basic identity and avatar." },
        { key: :vibe, title: "Set the vibe", body: "Choose compatibility settings so the feed can personalize matches." },
        { key: :feed, title: "Browse the feed", body: "Use the feed to host or join a meetup." }
      ]
    end

    def current_state_key_for_carrie_feed(state)
      if state[:meetup_established] && state[:meetup_mode] == "hosted"
        :wait_for_match
      else
        :host_from_feed
      end
    end

    def first_chat_sent?(state)
      state[:first_chat_sent] || state[:host_sent_intro]
    end

    def slug_fragment(value)
      value.to_s.downcase.gsub(/[^a-z0-9]+/, "_").gsub(/\A_+|_+\z/, "")
    end

    def split_schedule_time(schedule_time)
      day, slot = schedule_time.to_s.split(", ", 2)
      [day.presence || SCHEDULE_DAYS.first, slot.presence || SCHEDULE_SLOTS[3]]
    end
  end
end
