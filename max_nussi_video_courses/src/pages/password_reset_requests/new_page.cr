class PasswordResetRequests::NewPage < AuthLayout
  needs operation : RequestPasswordReset

  def content
    div class: "text-center mb-12" do
      h1 "Reset Password", class: "text-4xl font-black tracking-tighter text-white"
      para "We'll email you a recovery link", class: "text-zinc-500 font-bold tracking-widest text-[10px] uppercase mt-2"
    end
    render_form(@operation)
  end

  private def render_form(op)
    form_for PasswordResetRequests::Create, class: "space-y-6" do
      mount Shared::Field, attribute: op.email, label_text: "Email", &.email_input
      submit "SEND RESET LINK", flow_id: "request-password-reset-button", class: "w-full bg-white text-black text-sm font-black tracking-widest py-5 hover:bg-gray-200 transition cursor-pointer"
    end
  end
end
