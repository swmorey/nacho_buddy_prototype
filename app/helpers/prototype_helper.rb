module PrototypeHelper
  def avatar_emoji(key)
    PrototypeCatalog.avatar(key)[:emoji]
  end

  def avatar_label(key)
    PrototypeCatalog.avatar(key)[:label]
  end

  def nav_classes(active)
    if active
      "flex flex-col items-center gap-1 text-[#ef7e2e]"
    else
      "flex flex-col items-center gap-1 text-slate-400"
    end
  end
end
