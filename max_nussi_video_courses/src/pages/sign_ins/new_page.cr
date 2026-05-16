class SignIns::NewPage < AuthLayout
  needs operation : SignInUser

  def content
    div class: "text-center mb-12" do
      h1 "Log In", class: "text-4xl font-black tracking-tighter text-white"
      para "Access your course library", class: "text-zinc-500 font-bold tracking-widest text-[10px] uppercase mt-2"
    end
    render_sign_in_form(@operation)
  end

  private def render_sign_in_form(op)
    form_for SignIns::Create, class: "space-y-6" do
      sign_in_fields(op)
      
      submit "LOG IN", 
        flow_id: "sign-in-button",
        class: "w-full bg-white text-black text-sm font-black tracking-widest py-5 hover:bg-gray-200 transition cursor-pointer"
    end

    div class: "mt-12 pt-8 border-t border-white/5 flex flex-col space-y-4 text-center" do
      link "Forgot your password?", to: PasswordResetRequests::New, class: "text-xs font-bold tracking-widest text-zinc-500 hover:text-white transition uppercase"
      link "Need an account? Join now", to: SignUps::New, class: "text-xs font-bold tracking-widest text-zinc-500 hover:text-white transition uppercase"
    end
  end

  private def sign_in_fields(op)
    mount Shared::Field, attribute: op.email, label_text: "Email", &.email_input(autofocus: "true")
    mount Shared::Field, attribute: op.password, label_text: "Password", &.password_input
  end
end
