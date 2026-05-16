abstract class AuthLayout
  include Lucky::HTMLPage

  abstract def content
  abstract def page_title

  # The default page title. It is passed to `Shared::LayoutHead`.
  #
  # Add a `page_title` method to pages to override it. You can also remove
  # This method so every page is required to have its own page title.
  def page_title
    "Welcome"
  end

  def render
    html_doctype

    html lang: "en" do
      mount Shared::LayoutHead, page_title: page_title

      body class: "bg-gray-50 text-gray-900 antialiased" do
        div class: "min-h-screen flex flex-col justify-center py-12 sm:px-6 lg:px-8" do
          div class: "sm:mx-auto sm:w-full sm:max-w-md" do
            mount Shared::FlashMessages, context.flash
          end

          div class: "mt-8 sm:mx-auto sm:w-full sm:max-w-md" do
            div class: "bg-white py-8 px-4 shadow sm:rounded-lg sm:px-10" do
              content
            end
          end
        end
      end
    end
  end
end
