class PasswordResets::NewPage < AuthLayout
  needs operation : ResetPassword
  needs user_id : Int64

  def content
    div class: "text-center mb-12" do
      h1 "New Password", class: "text-4xl font-black tracking-tighter text-white"
      para "Create a secure password", class: "text-zinc-500 font-bold tracking-widest text-[10px] uppercase mt-2"
    end
    render_password_reset_form(@operation)
  end

  private def render_password_reset_form(op)
    form_for PasswordResets::Create.with(@user_id), class: "space-y-6" do
      mount Shared::Field, attribute: op.password, label_text: "Password", &.password_input(autofocus: "true")
      mount Shared::Field, attribute: op.password_confirmation, label_text: "Confirm Password", &.password_input

      submit "UPDATE PASSWORD", flow_id: "update-password-button", class: "w-full bg-white text-black text-sm font-black tracking-widest py-5 hover:bg-gray-200 transition cursor-pointer"
    end
  end
end
