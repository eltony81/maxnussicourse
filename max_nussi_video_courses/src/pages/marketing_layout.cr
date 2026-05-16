abstract class MarketingLayout
  include Lucky::HTMLPage

  abstract def content
  abstract def page_title

  def page_title
    "Video Courses"
  end

  def render
    html_doctype

    html lang: "en" do
      mount Shared::LayoutHead, page_title: page_title

      body class: "bg-black text-white antialiased font-sans" do
        mount Shared::FlashMessages, context.flash
        render_navigation
        content
        render_footer
      end
    end
  end

  private def render_navigation
    header class: "sticky top-0 z-50 bg-black/80 backdrop-blur-md border-b border-white/10" do
      div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8" do
        div class: "flex justify-between items-center h-20" do
          div class: "flex items-center space-x-8" do
            link "MAXNUSSI", to: Home::Index, class: "text-2xl font-black tracking-tighter text-white"
            nav class: "hidden md:flex space-x-6" do
              link "COURSES", to: Home::Index, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
              link "PRICING", to: Home::Index, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
              link "ABOUT", to: Home::Index, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
            end
          end
          div class: "flex items-center space-x-4" do
            if u = current_user?
              if u.admin?
                link "ADMIN", to: Admin::Courses::Index, class: "text-sm font-bold tracking-widest bg-white text-black px-6 py-2 hover:bg-gray-200 transition"
                link "DASHBOARD", to: Me::Show, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
              else
                link "DASHBOARD", to: Me::Show, class: "text-sm font-bold tracking-widest text-white border border-white/20 px-6 py-2 hover:bg-white hover:text-black transition"
              end
            else
              link "ADMIN", to: Admin::Courses::Index, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
              link "LOG IN", to: SignIns::New, class: "text-sm font-bold tracking-widest text-gray-400 hover:text-white transition"
              link "JOIN NOW", to: SignUps::New, class: "text-sm font-bold tracking-widest bg-white text-black px-6 py-2 hover:bg-gray-200 transition"
            end
          end
        end
      end
    end
  end

  private def render_footer
    footer class: "bg-zinc-950 py-20 border-t border-white/5" do
      div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8" do
        div class: "grid grid-cols-1 md:grid-cols-4 gap-12" do
          div class: "col-span-1 md:col-span-2" do
            h2 "MAXNUSSI", class: "text-3xl font-black tracking-tighter mb-6"
            para "Premium video courses for high-performance creative professionals and developers.", class: "text-gray-400 max-w-sm leading-relaxed"
          end
          div do
            h3 "PLATFORM", class: "text-xs font-black tracking-[0.2em] text-white mb-6 uppercase"
            ul class: "space-y-4" do
              li { link "All Courses", to: Home::Index, class: "text-sm text-gray-500 hover:text-white transition" }
              li { link "Learning Paths", to: Home::Index, class: "text-sm text-gray-500 hover:text-white transition" }
              li { link "Pricing", to: Home::Index, class: "text-sm text-gray-500 hover:text-white transition" }
            end
          end
          div do
            h3 "LEGAL", class: "text-xs font-black tracking-[0.2em] text-white mb-6 uppercase"
            ul class: "space-y-4" do
              li { link "Privacy Policy", to: Home::Index, class: "text-sm text-gray-500 hover:text-white transition" }
              li { link "Terms of Service", to: Home::Index, class: "text-sm text-gray-500 hover:text-white transition" }
            end
          end
        end
        div class: "mt-20 pt-8 border-t border-white/5 flex flex-col md:flex-row justify-between items-center" do
          para "© #{Time.local.year} MAXNUSSI. ALL RIGHTS RESERVED.", class: "text-[10px] font-bold tracking-[0.2em] text-gray-600"
          div class: "mt-4 md:mt-0 flex space-x-6" do
            # Social links placeholders
            a "TW", href: "#", class: "text-[10px] font-bold tracking-[0.2em] text-gray-600 hover:text-white transition"
            a "IG", href: "#", class: "text-[10px] font-bold tracking-[0.2em] text-gray-600 hover:text-white transition"
            a "YT", href: "#", class: "text-[10px] font-bold tracking-[0.2em] text-gray-600 hover:text-white transition"
          end
        end
      end
    end
  end

  @__current_user : User?

  private def current_user?
    @__current_user ||= begin
      if id = context.session.get?(Authentic.settings.sign_in_key)
        UserQuery.new.id(id).first?
      end
    end
  end

  private def current_user
    current_user?.not_nil!
  end
end
