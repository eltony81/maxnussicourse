abstract class AdminLayout < MarketingLayout
  def page_title
    "Admin"
  end

  def render
    html_doctype

    html lang: "en" do
      mount Shared::LayoutHead, page_title: page_title

      body class: "bg-black text-white antialiased font-sans flex flex-col min-h-screen" do
        mount Shared::FlashMessages, context.flash
        render_admin_nav
        
        main class: "flex-grow" do
          div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12" do
            content
          end
        end

        render_footer
      end
    end
  end

  private def render_admin_nav
    header class: "sticky top-0 z-50 bg-black/80 backdrop-blur-md border-b border-white/10" do
      div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8" do
        div class: "flex justify-between items-center h-20" do
          div class: "flex items-center space-x-8" do
            link "MAXNUSSI ADMIN", to: Admin::Courses::Index, class: "text-lg font-black tracking-tighter"
            nav class: "flex space-x-6" do
              link "COURSES", to: Admin::Courses::Index, class: "text-xs font-bold tracking-widest text-zinc-400 hover:text-white transition"
              link "VIEW SITE", to: Home::Index, class: "text-xs font-bold tracking-widest text-zinc-400 hover:text-white transition"
            end
          end
        end
      end
    end
  end
end
