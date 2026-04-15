class PrototypeController < ApplicationController
  before_action :load_state
  before_action :set_shell_context
  before_action :ensure_meetup_established!, only: [:match, :add_calendar, :chat, :send_chat, :complete_meal, :review, :submit_review]

  def landing
    @show_device_frame = false
    @personas = PrototypeCatalog.journey_personas
  end

  def style_guide
    @viewport_color_sections = [
      {
        title: "Screen and overlay",
        colors: [
          { value: "#fffdfa", use: "Phone screen gradient at the top." },
          { value: "#fff7ef", use: "Phone screen gradient base and warm information surfaces." },
          { value: "#101114", use: "Notch background inside the device viewport." },
          { value: "#0f172a", use: "Status bar text and the home indicator." },
          { value: "#111417", use: "Journey-complete overlay backdrop." },
          { value: "#171b20", use: "Journey-complete overlay card." },
          { value: "#ff9c4a", use: "Journey-complete eyebrow label." }
        ]
      },
      {
        title: "Actions and status",
        colors: [
          { value: "#ef7e2e", use: "Primary orange action color across the viewport." },
          { value: "#ff7f1d", use: "Floating add button in the feed." },
          { value: "#26a269", use: "Continue and join actions." },
          { value: "#4f7ff0", use: "Chat send button, message bubbles, and Message Buddy action." },
          { value: "#21a15d", use: "Active status in chat." },
          { value: "#1877f2", use: "Facebook social login button." },
          { value: "#ef4a3d", use: "Back and cancel action text." },
          { value: "#476075", use: "Buddy filter summary text." },
          { value: "#e77725", use: "Warm chip text in feed, details, and plan." },
          { value: "#d46615", use: "Match notification heading." },
          { value: "#d46e1f", use: "Compatibility Preview heading." },
          { value: "#eb7c2a", use: "Username reroll chip text." }
        ]
      },
      {
        title: "Supporting surfaces",
        colors: [
          { value: "#fff8f0", use: "Compatibility Preview panel." },
          { value: "#fff8ef", use: "Match notification surface." },
          { value: "#fff4e8", use: "Feed vibe chips." },
          { value: "#fff3e4", use: "Avatar tiles and selected review states." },
          { value: "#fff2e4", use: "Welcome logo tile, detail chips, and reroll chip." },
          { value: "#fff1e2", use: "Plan screen location badge." },
          { value: "#f7f7fa", use: "Chat and feed detail surfaces." },
          { value: "#f7f7f7", use: "Buddy details info panel." },
          { value: "#fcfcfd", use: "Feed avatar tiles." },
          { value: "#e9f8ef", use: "Matched buddy avatar tile." },
          { value: "#f6d6bb", use: "Warm ring around the welcome tile and preview panel." },
          { value: "#f3dec9", use: "Chip ring inside Compatibility Preview." },
          { value: "#ffd8d8", use: "Back and cancel button borders." },
          { value: "#ffd5b4", use: "Match notification border." }
        ]
      }
    ]

    @viewport_typography = {
      stack: %("Avenir Next", "Nunito", "Trebuchet MS", sans-serif),
      use: "The same stack is used for headings, labels, inputs, buttons, and body copy inside the phone viewport."
    }

    @neutral_tokens = [
      { token: "white", use: "Cards, fields, chips, nav, and message bubbles." },
      { token: "slate-900", use: "Primary headings and strong text." },
      { token: "slate-800", use: "Emphasis text inside alerts." },
      { token: "slate-700", use: "Field values and secondary headings." },
      { token: "slate-600", use: "Body copy, labels, and inactive controls." },
      { token: "slate-500", use: "Supporting text." },
      { token: "slate-400", use: "Eyebrows and inactive nav." },
      { token: "slate-300", use: "Disabled nav and placeholders." },
      { token: "slate-200", use: "Input and card borders." },
      { token: "slate-100", use: "Soft borders on feed cards." }
    ]

    @viewport_notes = [
      "Landing-page colors are intentionally excluded.",
      "Only styles that appear inside the phone viewport are listed here.",
      "No second font family is used inside the viewport."
    ]
  end

  def select_persona
    session[:prototype_state] = PrototypeCatalog.default_state_for(params[:persona])

    redirect_to welcome_path
  end

  def reset
    session.delete(:prototype_state)
    redirect_to root_path
  end

  def welcome
    @auth_mode = params[:mode] == "login" ? "login" : "signup"
  end

  def start_journey
    current_state[:auth_mode] = params[:mode] == "login" ? "login" : "signup"
    current_state[:email] = params[:email].presence || current_state[:email]
    persist_state!

    redirect_to profile_path
  end

  def social_login
    current_state[:auth_mode] = "social"
    current_state[:social_provider] = params[:provider]
    persist_state!

    flash[:toast] = "#{params[:provider].to_s.titleize} login simulated."
    redirect_to profile_path
  end

  def profile
    @avatars = PrototypeCatalog.avatars
  end

  def reroll_username
    current_state[:username] = PrototypeCatalog.random_username(excluding: current_state[:username])
    persist_state!

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace(
          "username_panel",
          partial: "prototype/username_panel",
          locals: { state: current_state }
        )
      end
      format.html { redirect_to profile_path }
    end
  end

  def update_profile
    current_state[:avatar] = params[:avatar].presence || current_state[:avatar]
    current_state[:gender] = params[:gender].presence || current_state[:gender]
    persist_state!

    redirect_to vibe_path
  end

  def vibe
    @vibe_fields = PrototypeCatalog.vibe_fields
    @return_to = params[:return_to] == "plan" ? "plan" : nil
  end

  def update_vibe
    current_state[:conversation_style] = params[:conversation_style].presence || current_state[:conversation_style]
    current_state[:eating_style] = params[:eating_style].presence || current_state[:eating_style]
    current_state[:drinks] = params[:drinks].presence || current_state[:drinks]
    current_state[:energy_level] = params[:energy_level].presence || current_state[:energy_level]
    current_state[:meetup_pace] = params[:meetup_pace].presence || current_state[:meetup_pace]
    persist_state!

    redirect_to(params[:return_to] == "plan" ? plan_path : feed_path)
  end

  def feed
    @active_tab = :feed
    @region = PrototypeCatalog.region_for_query(current_state[:location_query] || current_state[:selected_city])
    @feed_items = PrototypeCatalog.ranked_feed_items_for(current_state[:location_query] || current_state[:selected_city], current_state)
    @location_suggestions = PrototypeCatalog.region_suggestions
    @quick_locations = PrototypeCatalog.quick_location_tokens_for(current_state[:location_query] || current_state[:selected_city])
    @match_notification = current_state[:pending_match_notification]

    if @match_notification.present?
      current_state[:pending_match_notification] = nil
      persist_state!
    end
  end

  def update_feed
    query = params[:location_query].presence || current_state[:location_query] || current_state[:selected_city]
    region = PrototypeCatalog.region_for_query(query)

    current_state[:location_query] = query
    current_state[:selected_city] = region[:key] if region
    persist_state!

    redirect_to feed_path
  end

  def plan
    @active_tab = :meets
    @selected_region = PrototypeCatalog.region_for_query(current_state[:selected_city])
    @plan_locations = PrototypeCatalog.venue_options_for(current_state[:selected_city])
    @schedule_days = PrototypeCatalog.schedule_days
    @schedule_slots = PrototypeCatalog.schedule_slots
    @gender_options = PrototypeCatalog.gender_options
  end

  def save_plan
    current_state[:schedule_place] = params[:schedule_place].presence || current_state[:schedule_place]
    current_state[:schedule_day] = params[:schedule_day].presence || current_state[:schedule_day]
    current_state[:schedule_slot] = params[:schedule_slot].presence || current_state[:schedule_slot]
    current_state[:schedule_time] = [current_state[:schedule_day], current_state[:schedule_slot]].join(", ")
    current_state[:included_genders] = Array(params[:included_genders]).reject(&:blank?).presence || PrototypeCatalog.gender_options
    candidate = PrototypeCatalog.match_candidate_for(
      current_state[:selected_city],
      included_genders: current_state[:included_genders],
      location: current_state[:schedule_place]
    )
    current_state[:selected_buddy_slug] = candidate[:slug] if candidate
    current_state[:meetup_established] = current_state[:selected_buddy_slug].present?
    current_state[:meetup_mode] = current_state[:meetup_established] ? "hosted" : nil
    current_state[:chat_messages] = PrototypeCatalog.initial_chat_messages_for(
      buddy: candidate,
      meetup_mode: "hosted",
      location: current_state[:schedule_place],
      time: current_state[:schedule_time]
    ) if candidate
    current_state[:pending_match_notification] = {
      buddy_username: candidate[:username],
      location: current_state[:schedule_place],
      time: current_state[:schedule_time]
    } if candidate
    persist_state!

    unless current_state[:meetup_established]
      flash[:toast] = "No buddy matched that time yet. Try another slot."
      return redirect_to plan_path
    end

    redirect_to feed_path
  end

  def details
    @buddy = PrototypeCatalog.buddy(params[:slug])
    @compatibility = PrototypeCatalog.compatibility_for(current_state, @buddy) if @buddy
    redirect_to feed_path, alert: "Buddy not found." unless @buddy
  end

  def join
    buddy = PrototypeCatalog.buddy(params[:slug])
    return redirect_to(feed_path) unless buddy

    current_state[:selected_buddy_slug] = params[:slug]
    current_state[:meetup_established] = true
    current_state[:meetup_mode] = "joined"
    current_state[:schedule_place] = buddy[:location]
    current_state[:schedule_time] = buddy[:time]
    current_state[:chat_messages] = PrototypeCatalog.initial_chat_messages_for(
      buddy: buddy,
      meetup_mode: "joined",
      location: current_state[:schedule_place],
      time: current_state[:schedule_time]
    )
    persist_state!

    redirect_to match_path
  end

  def match
    @active_tab = :meets
    @buddy = current_buddy
    @meet_location = current_state[:meetup_mode] == "hosted" ? current_state[:schedule_place] : @buddy[:location]
    @meet_time = current_state[:schedule_time]
    @meet_address = if current_state[:meetup_mode] == "hosted"
      PrototypeCatalog.venue_details(current_state[:selected_city], @meet_location)&.dig(:address) || @buddy[:address]
    else
      @buddy[:address]
    end
  end

  def add_calendar
    flash[:toast] = "Added #{current_state[:schedule_place]} at #{current_state[:schedule_time]} to your calendar."
    redirect_to match_path
  end

  def chat
    @active_tab = :chat
    @buddy = current_buddy
    @meet_location = current_state[:schedule_place]
    @meet_time = current_state[:schedule_time]
    @meet_address = PrototypeCatalog.venue_details(current_state[:selected_city], @meet_location)&.dig(:address) || @buddy[:address]
    seed_chat_messages!
    @chat_messages = normalized_chat_messages
    @review_prompt_ready = review_prompt_ready?
  end

  def send_chat
    message_text = params[:message_text].to_s.squish
    seed_chat_messages!

    if message_text.present?
      first_user_message = normalized_chat_messages.none? { |message| message[:sender] == "user" }
      current_state[:chat_messages] = normalized_chat_messages + [
        { "sender" => "user", "text" => message_text },
        {
          "sender" => "buddy",
          "text" => PrototypeCatalog.buddy_reply_for(
            buddy: current_buddy,
            meetup_mode: current_state[:meetup_mode],
            location: current_state[:schedule_place]
          )
        }
      ]
      if first_user_message
        current_state[:first_chat_sent] = true
        current_state[:host_sent_intro] = true if current_state[:meetup_mode] == "hosted"
      end
      persist_state!
    else
      flash[:toast] = "Type a message first."
    end

    redirect_to chat_path
  end

  def complete_meal
    flash[:toast] = "Meal wrapped. Time for a Nacho Review."
    redirect_to review_path
  end

  def review
    @active_tab = :meets
    @buddy = current_buddy
    @meet_location = current_state[:schedule_place]
    @meet_time = current_state[:schedule_time]
    @review_moods = PrototypeCatalog.review_moods
    @review_timing_options = PrototypeCatalog.review_timing_options
    @review_sharing_options = PrototypeCatalog.review_sharing_options
    @review_meet_again_options = PrototypeCatalog.review_meet_again_options
  end

  def submit_review
    current_state[:review_mood] = params[:review_mood].presence || current_state[:review_mood]
    current_state[:review_timing] = params[:review_timing].presence || current_state[:review_timing]
    current_state[:review_sharing] = params[:review_sharing].presence || current_state[:review_sharing]
    current_state[:review_meet_again] = params[:review_meet_again].presence || current_state[:review_meet_again]
    current_state[:journey_complete] = true
    persist_state!
    redirect_to review_path
  end

  private

  def current_state
    @state
  end

  helper_method :current_state

  def current_buddy
    PrototypeCatalog.buddy(current_state[:selected_buddy_slug])
  end

  helper_method :current_buddy

  def load_state
    session[:prototype_state] ||= PrototypeCatalog.default_state_for("guest")
    @state = session[:prototype_state].deep_symbolize_keys
  end

  def persist_state!
    session[:prototype_state] = current_state.deep_stringify_keys
  end

  def set_shell_context
    @landing_page = action_name == "landing"
    @style_guide_page = action_name == "style_guide"
    @show_device_frame = !%w[landing style_guide].include?(action_name)
    @journey_profile = PrototypeCatalog.persona(current_state[:persona])
    @journey_guide = PrototypeCatalog.journey_guide_for(current_state[:persona], current_state, action_name) if @show_device_frame
    @journey_complete = current_state[:journey_complete] if @show_device_frame
  end

  def ensure_meetup_established!
    return if current_state[:meetup_established]

    flash[:toast] = "Start or join a meetup first."
    redirect_to feed_path
  end

  def normalized_chat_messages
    Array(current_state[:chat_messages]).map { |message| message.to_h.symbolize_keys }
  end

  def seed_chat_messages!
    return if normalized_chat_messages.present?

    current_state[:chat_messages] = PrototypeCatalog.initial_chat_messages_for(
      buddy: current_buddy,
      meetup_mode: current_state[:meetup_mode],
      location: current_state[:schedule_place],
      time: current_state[:schedule_time]
    )
    persist_state!
  end

  def review_prompt_ready?
    current_state[:first_chat_sent] || current_state[:host_sent_intro]
  end
end
