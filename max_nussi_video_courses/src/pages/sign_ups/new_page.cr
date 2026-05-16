class SignUps::NewPage < AuthLayout
  needs operation : SignUpUser

  def content
    div class: "text-center mb-12" do
      h1 "Join Maxnussi", class: "text-4xl font-black tracking-tighter text-white"
      para "Start your musical journey today", class: "text-zinc-500 font-bold tracking-widest text-[10px] uppercase mt-2"
    end
    render_sign_up_form(@operation)
  end

  private def render_sign_up_form(op)
    form_for SignUps::Create, class: "space-y-6" do
      sign_up_fields(op)
      
      submit "JOIN NOW", 
        flow_id: "sign-up-button",
        class: "w-full bg-white text-black text-sm font-black tracking-widest py-5 hover:bg-gray-200 transition cursor-pointer"
    end

    div class: "mt-12 pt-8 border-t border-white/5 text-center" do
      link "Already have an account? Log in", to: SignIns::New, class: "text-xs font-bold tracking-widest text-zinc-500 hover:text-white transition uppercase"
    end
  end

  private def sign_up_fields(op)
    mount Shared::Field, attribute: op.email, label_text: "Email", &.email_input(autofocus: "true")
    mount Shared::Field, attribute: op.password, label_text: "Password", &.password_input
    mount Shared::Field, attribute: op.password_confirmation, label_text: "Confirm Password", &.password_input
  end
end
