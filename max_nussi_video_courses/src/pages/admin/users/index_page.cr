class Admin::Users::IndexPage < AdminLayout
  needs users : UserQuery

  def page_title
    r("admin.users.management").t
  end

  def content
    div class: "flex justify-between items-center mb-12" do
      h1 r("admin.users.management").t, class: "text-4xl font-black tracking-tighter"
    end

    div class: "bg-zinc-950 border border-white/10 overflow-hidden rounded-2xl shadow-2xl" do
      ul class: "divide-y divide-white/5" do
        @users.each do |user|
          render_user_row(user)
        end
      end
    end
  end

  private def render_user_row(user)
    li class: "hover:bg-white/[0.02] transition" do
      div class: "px-6 py-6" do
        # Top Section: User Info and Main Actions
        div class: "flex flex-col md:flex-row md:items-center justify-between mb-6" do
          div class: "mb-4 md:mb-0" do
            para user.email, class: "text-lg font-black tracking-tight text-white mb-1"
            div class: "flex items-center space-x-4" do
              if user.admin
                span r("admin.users.status.admin").t, class: "text-[10px] font-black tracking-widest text-indigo-500 uppercase"
              end
              if user.blocked_at
                span r("admin.users.status.blocked").t, class: "text-[10px] font-black tracking-widest text-red-500 uppercase"
              else
                span r("admin.users.status.active").t, class: "text-[10px] font-black tracking-widest text-emerald-500 uppercase"
              end
            end
          end

          div class: "flex flex-wrap items-center gap-4" do
            # Course Assignment Form
            form_for Admin::Users::Enroll.with(user.id), class: "flex items-center space-x-2" do
              select_tag(name: "course_id", class: "bg-zinc-900 border border-white/10 rounded px-2 py-1 text-xs text-white focus:outline-none focus:border-white/30") do
                CourseQuery.new.each do |course|
                  option(course.title, value: course.id)
                end
              end
              submit r("admin.users.actions.assign").t, class: "bg-white text-black text-[10px] font-black tracking-widest px-3 py-1 hover:bg-gray-200 transition"
            end

            if user.blocked_at
              link r("admin.users.actions.enable").t, to: Admin::Users::Unblock.with(user.id), class: "text-[10px] font-black tracking-widest text-emerald-500 hover:text-emerald-400 transition underline uppercase"
            else
              link r("admin.users.actions.block").t, to: Admin::Users::Block.with(user.id), data_confirm: r("admin.users.actions.confirm_block").t, class: "text-[10px] font-black tracking-widest text-red-900 hover:text-red-500 transition underline uppercase"
            end
          end
        end

        # Bottom Section: Enrolled Courses List (Full Width)
        enrollments = user.enrollments!
        if enrollments.any?
          div class: "pt-6 border-t border-white/5" do
            para r("admin.users.assigned_courses").t, class: "text-[10px] font-black tracking-[0.3em] text-zinc-600 mb-4 uppercase"
            ul class: "grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6" do
              enrollments.each do |enrollment|
                course = enrollment.course!
                li class: "bg-white/5 border border-white/5 p-4 rounded-xl flex flex-col justify-between" do
                  div class: "mb-4" do
                    span course.title, class: "text-base font-black tracking-tight text-zinc-300 block mb-1"
                    span r("admin.users.assigned_at").t(time: enrollment.created_at.to_s("%Y-%m-%d %H:%M")), class: "text-xs text-zinc-600 font-bold uppercase tracking-wider"
                  end
                  link r("admin.users.actions.unassign").t, to: Admin::Users::Unenroll.with(user.id, enrollment.id), data_confirm: r("admin.users.actions.confirm_unassign").t, class: "text-xs font-black tracking-[0.2em] text-red-900 hover:text-red-500 transition text-center border border-red-950/30 py-2 rounded uppercase"
                end
              end
            end
          end
        end
      end
    end
  end
end
