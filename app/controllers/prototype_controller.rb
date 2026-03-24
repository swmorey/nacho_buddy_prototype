class PrototypeController < ApplicationController
  before_action :load_state
  before_action :set_shell_context

  def landing
    @show_device_frame = false
    @personas = PrototypeCatalog.journey_personas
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
  end

  def update_vibe
    current_state[:conversation_style] = params[:conversation_style].presence || current_state[:conversation_style]
    current_state[:eating_style] = params[:eating_style].presence || current_state[:eating_style]
    current_state[:drinks] = params[:drinks].presence || current_state[:drinks]
    persist_state!

    redirect_to feed_path
  end

  def feed
    @active_tab = :feed
    @cities = PrototypeCatalog.feed_cities
    @feed_items = PrototypeCatalog.feed_items_for(current_state[:selected_city])
  end

  def update_feed
    current_state[:selected_city] = params[:selected_city].presence || current_state[:selected_city]
    persist_state!

    redirect_to feed_path
  end

  def plan
    @active_tab = :meets
  end

  def save_plan
    current_state[:schedule_place] = params[:schedule_place].presence || current_state[:schedule_place]
    current_state[:schedule_time] = params[:schedule_time].presence || current_state[:schedule_time]
    current_state[:schedule_note] = params[:schedule_note].presence || current_state[:schedule_note]
    current_state[:female_only] = params[:female_only] == "1"
    current_state[:selected_buddy_slug] = current_state[:female_only] ? "queso_queen" : "green_bean"
    persist_state!

    redirect_to match_path
  end

  def details
    @buddy = PrototypeCatalog.buddy(params[:slug])
    redirect_to feed_path, alert: "Buddy not found." unless @buddy
  end

  def join
    return redirect_to(feed_path) unless PrototypeCatalog.buddy(params[:slug])

    current_state[:selected_buddy_slug] = params[:slug]
    persist_state!

    redirect_to match_path
  end

  def match
    @active_tab = :meets
    @buddy = current_buddy
  end

  def add_calendar
    flash[:toast] = "Added #{current_buddy[:location]} to your calendar."
    redirect_to match_path
  end

  def chat
    @buddy = current_buddy
  end

  def complete_meal
    flash[:toast] = "Meal wrapped. Time for a Nacho Review."
    redirect_to review_path
  end

  def review
    @active_tab = :meets
    @buddy = current_buddy
    @review_tags = PrototypeCatalog.review_tags
  end

  def submit_review
    current_state[:review_tags] = Array(params[:review_tags]).reject(&:blank?)
    current_state[:review_score] = params[:review_score].presence || current_state[:review_score]
    persist_state!

    flash[:toast] = "Review submitted. Thanks for keeping NachoBuddy honest."
    redirect_to review_path
  end

  private

  def current_state
    @state
  end

  helper_method :current_state

  def current_buddy
    PrototypeCatalog.buddy(current_state[:selected_buddy_slug]) ||
      default_buddy_for(current_state[:persona])
  end

  helper_method :current_buddy

  def default_buddy_for(persona)
    return PrototypeCatalog.buddy("spicy_dude") if persona == "leo"
    return PrototypeCatalog.buddy("queso_queen") if current_state[:female_only]

    PrototypeCatalog.buddy("green_bean")
  end

  def load_state
    session[:prototype_state] ||= PrototypeCatalog.default_state_for("guest")
    @state = session[:prototype_state].deep_symbolize_keys
  end

  def persist_state!
    session[:prototype_state] = current_state.deep_stringify_keys
  end

  def set_shell_context
    @landing_page = action_name == "landing"
    @show_device_frame = action_name != "landing"
    @journey_profile = PrototypeCatalog.persona(current_state[:persona])
  end
end
