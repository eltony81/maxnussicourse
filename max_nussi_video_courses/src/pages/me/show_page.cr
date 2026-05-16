class Me::ShowPage < MainLayout
  def content
    div class: "max-w-4xl mx-auto" do
      header class: "mb-12" do
        h1 "Your Dashboard", class: "text-4xl font-black tracking-tighter mb-4"
        para "Logged in as #{@current_user.email}", class: "text-zinc-500 font-bold tracking-widest text-xs uppercase"
      end

      div class: "grid grid-cols-1 md:grid-cols-2 gap-8" do
        div class: "bg-zinc-950 border border-white/10 p-8 rounded-2xl" do
          h2 "MY COURSES", class: "text-xs font-black tracking-[0.2em] text-zinc-500 mb-6 uppercase"
          
          enrollments = @current_user.enrollments!
          if enrollments.any?
            ul class: "space-y-4 mb-8" do
              enrollments.each do |enrollment|
                course = enrollment.course!
                li class: "flex justify-between items-center" do
                  span course.title, class: "text-white font-bold"
                  span course.duration, class: "text-[10px] text-zinc-500 font-black tracking-widest"
                end
              end
            end
          else
            para "You haven't enrolled in any courses yet.", class: "text-zinc-400 mb-8"
          end
          
          link "BROWSE CATALOG", to: Home::Index, class: "inline-block bg-white text-black text-[10px] font-black tracking-widest px-6 py-3 hover:bg-gray-200 transition"
        end

        div class: "bg-zinc-950 border border-white/10 p-8 rounded-2xl" do
          h2 "ACCOUNT SETTINGS", class: "text-xs font-black tracking-[0.2em] text-zinc-500 mb-6 uppercase"
          ul class: "space-y-4" do
            li do
              link "Change Password", to: Home::Index, class: "text-sm text-zinc-400 hover:text-white transition"
            end
            li do
              link "Notification Preferences", to: Home::Index, class: "text-sm text-zinc-400 hover:text-white transition"
            end
            li class: "pt-4 border-t border-white/5" do
              link "SIGN OUT", to: SignIns::Delete, flow_id: "sign-out-button", class: "text-[10px] font-black tracking-widest text-red-900 hover:text-red-500 transition uppercase"
            end
          end
        end
      end
    end
  end
end
