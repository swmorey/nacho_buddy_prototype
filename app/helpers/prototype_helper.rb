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

  def nav_classes(active)
    if active
      "flex flex-col items-center gap-1 text-[#ef7e2e]"
    else
      "flex flex-col items-center gap-1 text-slate-400"
    end
  end

  def nav_icon(name, active: false)
    color = active ? "#ef7e2e" : "#94a3b8"

    case name
    when :feed
      raw(%(<svg viewBox="0 0 24 24" class="h-5 w-5" fill="none" stroke="#{color}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M4 7h16"/><path d="M7 12h10"/><path d="M9 17h6"/><rect x="3" y="4" width="18" height="16" rx="4"/></svg>))
    when :match
      raw(%(<svg viewBox="0 0 24 24" class="h-5 w-5" fill="none" stroke="#{color}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M8 8l8 8"/><path d="M16 8l-8 8"/><circle cx="7" cy="7" r="3"/><circle cx="17" cy="17" r="3"/></svg>))
    when :chat
      raw(%(<svg viewBox="0 0 24 24" class="h-5 w-5" fill="none" stroke="#{color}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M5 6.5A3.5 3.5 0 0 1 8.5 3h7A3.5 3.5 0 0 1 19 6.5v5A3.5 3.5 0 0 1 15.5 15H11l-4 4v-4.5A3.5 3.5 0 0 1 5 11.5z"/></svg>))
    when :review
      raw(%(<svg viewBox="0 0 24 24" class="h-5 w-5" fill="none" stroke="#{color}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="m12 4 2.2 4.5 5 .7-3.6 3.5.9 5-4.5-2.4-4.5 2.4.9-5L4.8 9.2l5-.7z"/></svg>))
    when :plus
      raw(%(<svg viewBox="0 0 24 24" class="h-5 w-5" fill="none" stroke="white" stroke-width="2" stroke-linecap="round"><path d="M12 5v14"/><path d="M5 12h14"/></svg>))
    else
      ""
    end
  end
end
