abstract class MainLayout < MarketingLayout
  # 'needs current_user : User' makes it so that the current_user
  # is always required for pages using MainLayout
  needs current_user : User

  # MainLayout defines a default 'page_title'.
  def page_title
    "Dashboard"
  end

  def render
    html_doctype

    html lang: "en" do
      mount Shared::LayoutHead, page_title: page_title

      body class: "bg-black text-white antialiased font-sans flex flex-col min-h-screen" do
        mount Shared::FlashMessages, context.flash
        render_navigation
        
        main class: "flex-grow" do
          div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12" do
            content
          end
        end

        render_footer
      end
    end
  end

  # We override current_user? and current_user from MarketingLayout
  # to use the 'needs current_user'
  private def current_user?
    @current_user
  end

  private def current_user
    @current_user
  end
end
