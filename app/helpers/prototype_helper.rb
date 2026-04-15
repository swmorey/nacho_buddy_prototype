module PrototypeHelper
  def avatar_emoji(key)
    PrototypeCatalog.avatar(key)[:emoji]
  end

  def avatar_label(key)
    PrototypeCatalog.avatar(key)[:label]
  end

  def history_link_to(label, fallback_path, direction: :back, **options)
    data = (options.delete(:data) || {}).merge(
      controller: [options.dig(:data, :controller), "history-nav"].compact.join(" "),
      action: [options.dig(:data, :action), "click->history-nav##{direction}"].compact.join(" "),
      history_nav_fallback_url_value: fallback_path
    )

    link_to label, fallback_path, **options, data: data
  end

  def nav_classes(active, disabled: false)
    if disabled
      "flex flex-col items-center gap-1 text-slate-300/70"
    elsif active
      "flex flex-col items-center gap-1 text-[#ef7e2e]"
    else
      "flex flex-col items-center gap-1 text-slate-400"
    end
  end

  def nav_icon(name, active: false)
    color = active ? "#ef7e2e" : "#94a3b8"

    case name
    when :feed
      raw(%(<svg viewBox="0 0 24 24" class="h-5 w-5" fill="none" stroke="#{color}" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M4 11.5 12 5l8 6.5"/><path d="M6.5 10.5V19h11v-8.5"/></svg>))
    when :meets
      raw(%(<svg viewBox="0 0 24 24" class="h-5 w-5" fill="none" stroke="#{color}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="5" width="16" height="15" rx="3"/><path d="M8 3.5V7"/><path d="M16 3.5V7"/><path d="M4 10h16"/></svg>))
    when :chat
      raw(%(<svg viewBox="0 0 24 24" class="h-5 w-5" fill="none" stroke="#{color}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M5 6.5A3.5 3.5 0 0 1 8.5 3h7A3.5 3.5 0 0 1 19 6.5v5A3.5 3.5 0 0 1 15.5 15H11l-4 4v-4.5A3.5 3.5 0 0 1 5 11.5z"/></svg>))
    when :profile
      raw(%(<svg viewBox="0 0 24 24" class="h-5 w-5" fill="none" stroke="#{color}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="3.2"/><path d="M5.5 19c1.3-3.1 4-4.7 6.5-4.7 2.6 0 5.3 1.6 6.5 4.7"/></svg>))
    else
      ""
    end
  end

  def compatibility_badge_text(compatibility)
    "#{compatibility[:percent]}% Match"
  end

  def compatibility_badge_classes(compatibility)
    percent = compatibility[:percent].to_i

    if percent >= 85
      "text-[#26a269]"
    elsif percent >= 68
      "text-[#ef7e2e]"
    else
      "text-slate-500"
    end
  end
end
