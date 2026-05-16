class Shared::LayoutHead < BaseComponent
  needs page_title : String

  def render
    head do
      utf8_charset
      title "My App - #{@page_title}"
      css_link asset("css/app.css")
      js_link asset("js/app.js"), defer: "true", type: "module"
      csrf_meta_tags
      responsive_meta_tag
      js_link "https://cdn.jsdelivr.net/npm/alpinejs@3.x.x/dist/cdn.min.js", defer: "true"
      js_link "https://cdn.plyr.io/3.7.8/plyr.js"
      css_link "https://cdn.plyr.io/3.7.8/plyr.css"

      # Development helper used with the `lucky watch` command.
      # Reloads the browser when Crystal files are updated.
      live_reload_connect_tag if LuckyEnv.development?

      # Development helper used with the `bun run dev` command.
      # Reloads the browser when asset files are updated.
      bun_reload_connect_tag if LuckyEnv.development?
    end
  end
end
