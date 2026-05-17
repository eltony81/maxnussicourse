abstract class MainLayout
  include Lucky::HTMLPage
  include Rosetta::Translatable

  # 'needs current_user : User' makes it so that the current_user
  # is always available, for example, to display the user's name or for
  # authorization.
  # See: https://luckyframework.org/guides/pages-and-layouts/layouts
  needs current_user : User

  abstract def content

  def page_title
    "Video Courses"
  end

  def render
    html_doctype

    html lang: "en" do
      mount Shared::LayoutHead, page_title: page_title

      body class: "bg-black text-white antialiased font-sans min-h-screen flex flex-col" do
        mount Shared::FlashMessages, context.flash
        
        # Public-style Navigation (re-using Marketing style for standard app pages)
        render_navigation

        main class: "flex-grow" do
          content
        end

        mount Shared::Footer, current_user: current_user
      end
    end
  end

  # We include the standard navigation for the user dashboard area as well
  private def render_navigation
    header class: "sticky top-0 z-50 bg-black/80 backdrop-blur-md border-b border-white/10" do
      div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8" do
        div class: "flex justify-between items-center h-20" do
          div class: "flex items-center space-x-8" do
            link "MAXNUSSI", to: Home::Index, class: "text-2xl font-black tracking-tighter text-white"
            nav class: "hidden md:flex space-x-6" do
              link r("nav.courses").t, to: Home::Index, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
              link r("nav.pricing").t, to: Home::Index, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
              link r("nav.about").t, to: Home::Index, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
              link r("nav.contact").t, to: Contacts::Index, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
            end
          end
          div class: "flex items-center space-x-4" do
            # Language Switcher
            div class: "flex items-center space-x-2 mr-4 border-r border-white/10 pr-4" do
              a "EN", href: context.request.path + "?locale=en", class: "text-[10px] font-black #{Rosetta.locale == "en" ? "text-brand-primary" : "text-zinc-500 hover:text-white"} transition"
              span "/", class: "text-[10px] text-zinc-700"
              a "IT", href: context.request.path + "?locale=it", class: "text-[10px] font-black #{Rosetta.locale == "it" ? "text-brand-primary" : "text-zinc-500 hover:text-white"} transition"
            end

            if @current_user.admin?
              link r("nav.admin").t, to: Admin::Courses::Index, class: "text-sm font-bold tracking-widest bg-white text-black px-6 py-2 hover:bg-gray-200 transition"
              link r("nav.dashboard").t, to: Me::Show, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
            else
              link r("nav.dashboard").t, to: Me::Show, class: "text-sm font-bold tracking-widest text-white border border-white/20 px-6 py-2 hover:bg-white hover:text-black transition"
            end
            
            link to: SignIns::Delete, class: "flex items-center space-x-2 text-zinc-500 hover:text-red-500 transition group ml-4" do
              span r("nav.sign_out").t, class: "text-[10px] font-black tracking-widest"
              raw <<-SVG
                <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-log-out"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" x2="9" y1="12" y2="12"/></svg>
              SVG
            end
          end
        end
      end
    end
  end
end
