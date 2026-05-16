abstract class AuthLayout < MarketingLayout
  # The default page title. It is passed to `Shared::LayoutHead`.
  def page_title
    "Welcome"
  end

  def render
    html_doctype

    html lang: "en" do
      mount Shared::LayoutHead, page_title: page_title

      body class: "bg-black text-white antialiased font-sans min-h-screen flex flex-col" do
        render_navigation
        
        main class: "flex-grow flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8 relative overflow-hidden" do
          # Background text decoration
          div "AUTH", class: "absolute -bottom-20 -right-20 text-[20rem] font-black text-white/5 pointer-events-none select-none"

          div class: "max-w-md w-full space-y-8 z-10" do
            mount Shared::FlashMessages, context.flash
            div class: "bg-zinc-950 border border-white/10 py-12 px-6 shadow-2xl rounded-2xl sm:px-10" do
              content
            end
          end
        end

        render_footer
      end
    end
  end
end
