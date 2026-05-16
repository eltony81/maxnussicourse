class Admin::Courses::IndexPage < AdminLayout
  needs courses : CourseQuery

  def content
    div class: "flex justify-between items-center mb-12" do
      h1 "Courses", class: "text-4xl font-black tracking-tighter"
      link "NEW COURSE", to: Admin::Courses::New, class: "bg-white text-black text-xs font-black tracking-widest px-6 py-3 hover:bg-gray-200 transition"
    end

    div class: "bg-zinc-950 border border-white/10 overflow-hidden rounded-2xl shadow-2xl" do
      ul class: "divide-y divide-white/5" do
        @courses.each do |course|
          render_course_row(course)
        end
      end
    end
  end

  private def render_course_row(course)
    li class: "hover:bg-white/[0.02] transition" do
      div class: "px-6 py-6 flex items-center justify-between" do
        div class: "flex items-center" do
          img src: course.image_url, class: "h-16 w-16 rounded-lg object-cover mr-6 grayscale group-hover:grayscale-0 transition"
          div do
            para course.title, class: "text-lg font-black tracking-tight text-white mb-1"
            para course.category, class: "text-xs font-bold tracking-widest text-zinc-500 uppercase"
          end
        end
        div class: "flex items-center space-x-6" do
          if course.featured
            span "FEATURED", class: "px-3 py-1 text-[10px] font-black tracking-widest rounded-full bg-white text-black"
          end
          link "EDIT", to: Admin::Courses::Edit.with(course.id), class: "text-xs font-black tracking-widest text-zinc-400 hover:text-white transition"
          link "DELETE", to: Admin::Courses::Delete.with(course.id), data_confirm: "Are you sure?", class: "text-xs font-black tracking-widest text-red-900 hover:text-red-500 transition"
        end
      end
    end
  end
end
