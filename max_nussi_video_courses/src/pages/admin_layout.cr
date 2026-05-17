abstract class AdminLayout
  include Lucky::HTMLPage
  include Rosetta::Translatable

  # 'needs current_user : User' makes it so that the current_user
  # is always available, for example, to display the user's name or for
  # authorization.
  # See: https://luckyframework.org/guides/pages-and-layouts/layouts
  needs current_user : User

  abstract def content

  def page_title
    "Admin - Video Courses"
  end

  def render
    html_doctype

    html lang: "en" do
      mount Shared::LayoutHead, page_title: page_title

      body class: "bg-zinc-950 text-white antialiased font-sans min-h-screen flex flex-col" do
        mount Shared::FlashMessages, context.flash
        
        div class: "flex-grow flex" do
          # Sidebar
          aside class: "w-64 border-r border-white/5 flex flex-col fixed inset-y-0" do
            div class: "p-8" do
              link "MAXNUSSI", to: Home::Index, class: "text-xl font-black tracking-tighter text-white"
              para "ADMIN PORTAL", class: "text-[10px] font-black tracking-[0.3em] text-zinc-600 mt-2"
            end

            nav class: "flex-1 px-4 space-y-1" do
              link r("nav.courses").t, to: Admin::Courses::Index, class: "block px-4 py-3 text-sm font-bold tracking-widest text-zinc-500 hover:text-white hover:bg-white/5 rounded-xl transition uppercase"
              link r("admin.users.title").t, to: Admin::Users::Index, class: "block px-4 py-3 text-sm font-bold tracking-widest text-zinc-500 hover:text-white hover:bg-white/5 rounded-xl transition uppercase"
              link r("admin.settings.title").t, to: Home::Index, class: "block px-4 py-3 text-sm font-bold tracking-widest text-zinc-500 hover:text-white hover:bg-white/5 rounded-xl transition uppercase"
            end

            div class: "p-8 border-t border-white/5" do
              link r("admin.back_to_site").t, to: Home::Index, class: "text-[10px] font-black tracking-widest text-zinc-500 hover:text-white transition"
            end
          end

          # Main Content
          main class: "flex-1 ml-64 p-12" do
            content
          end
        end

        # Footer (Outside the content flex-grow to occupy 100% width)
        mount Shared::Footer, current_user: current_user, full_width: false
      end
    end
  end

  private def render_nav_link(label, to_action)
    link label, to: to_action, class: "block px-4 py-3 text-sm font-bold tracking-widest text-zinc-500 hover:text-white hover:bg-white/5 rounded-xl transition uppercase"
  end
end
