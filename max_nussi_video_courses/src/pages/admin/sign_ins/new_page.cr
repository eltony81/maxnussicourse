class Admin::SignIns::NewPage < AuthLayout
  needs operation : Admin::SignInUser

  def page_title
    "Admin Login"
  end

  def content
    div class: "bg-zinc-950 border border-white/10 p-10 rounded-3xl shadow-2xl relative overflow-hidden" do
      # Admin Badge
      div class: "flex justify-center mb-8" do
        span "ADMIN ACCESS", class: "px-4 py-1 bg-red-500/10 text-red-500 text-[10px] font-black tracking-[0.3em] rounded-full border border-red-500/20"
      end

      h1 "Log in to Portal", class: "text-3xl font-black tracking-tighter text-center mb-10 text-white"

      form_for Admin::SignIns::Create do
        mount Shared::Field, @operation.email, label_text: "Email Address", &.email_input(autofocus: "true")
        mount Shared::Field, @operation.password, label_text: "Password", &.password_input

        div class: "mt-10" do
          submit "AUTHENTICATE", class: "w-full bg-white text-black font-black tracking-widest py-4 rounded-xl hover:bg-zinc-200 transition-all shadow-glow hover:shadow-glow-lg uppercase"
        end
      end
    end

    div class: "mt-8 text-center" do
      link "Back to Site", to: Home::Index, class: "text-xs font-bold tracking-widest text-zinc-500 hover:text-white transition uppercase"
    end
  end
end
