class SignIns::NewPage < AuthLayout
  needs operation : SignInUser

  def content
    div class: "sm:mx-auto sm:w-full sm:max-w-md" do
      h1 "Sign In", class: "text-center text-3xl font-extrabold text-gray-900 mb-8"
    end
    render_sign_in_form(@operation)
  end

  private def render_sign_in_form(op)
    form_for SignIns::Create, class: "space-y-6" do
      sign_in_fields(op)
      
      submit "Sign In", 
        flow_id: "sign-in-button",
        class: "w-full flex justify-center py-2 px-4 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-indigo-600 hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 cursor-pointer"
    end

    div class: "mt-6 flex items-center justify-between text-sm" do
      link "Reset password", to: PasswordResetRequests::New, class: "font-medium text-indigo-600 hover:text-indigo-500"
      link "Sign up", to: SignUps::New, class: "font-medium text-indigo-600 hover:text-indigo-500"
    end
  end

  private def sign_in_fields(op)
    mount Shared::Field, attribute: op.email, label_text: "Email", &.email_input(autofocus: "true")
    mount Shared::Field, attribute: op.password, label_text: "Password", &.password_input
  end
end
