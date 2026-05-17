abstract class AuthLayout
  include Lucky::HTMLPage
  include Rosetta::Translatable

  abstract def content

  def page_title
    "Video Courses"
  end

  def render
    html_doctype

    html lang: "en" do
      mount Shared::LayoutHead, page_title: page_title

      body class: "bg-black text-white antialiased font-sans min-h-screen flex flex-col relative overflow-x-hidden" do
        # Decorative Background Element
        div class: "absolute -bottom-20 -right-20 text-[20rem] font-black text-white/5 pointer-events-none select-none" do
          text "AUTH"
        end

        mount Shared::FlashMessages, context.flash

        # Centered Content Wrapper
        main class: "flex-grow flex flex-col items-center justify-center p-4 relative z-10" do
          div class: "max-w-md w-full" do
            header class: "mb-12 text-center" do
              link "MAXNUSSI", to: Home::Index, class: "text-2xl font-black tracking-tighter text-white"
            end

            content
          end
        end
        
        mount Shared::Footer, current_user: nil
      end
    end
  end
end
