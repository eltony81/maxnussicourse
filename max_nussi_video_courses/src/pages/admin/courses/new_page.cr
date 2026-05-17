class Admin::Courses::NewPage < AdminLayout
  needs operation : SaveCourse

  def content
    div class: "max-w-2xl mx-auto" do
      h1 "New Course", class: "text-4xl font-black tracking-tighter mb-12"
      render_course_form(@operation)
    end
  end

  private def render_course_form(op)
    form_for Admin::Courses::Create, multipart: true, class: "space-y-8 bg-zinc-950 border border-white/10 p-12 shadow-2xl rounded-2xl" do
      mount Shared::Field, op.title, label_text: "Course Title"
      mount Shared::Field, op.description, label_text: "Description", &.textarea(rows: "4")
      mount Shared::Field, op.category, label_text: "Category"
      mount Shared::Field, op.duration, label_text: "Duration (Optional)", help_text: "Format: HH:MM:SS (e.g., 01:30:45)", &.text_input(
        placeholder: "00:00:00", 
        pattern: "[0-9]{2}:[0-9]{2}:[0-9]{2}",
        "x-data": "{ mask(e) { let v = e.target.value.replace(/[^0-9]/g, ''); if (v.length > 4) v = v.substring(0, 2) + ':' + v.substring(2, 4) + ':' + v.substring(4, 6); else if (v.length > 2) v = v.substring(0, 2) + ':' + v.substring(2); e.target.value = v; } }",
        "@input": "mask"
      )
      mount Shared::Field, op.image_file, label_text: "Course Image", &.file_input
      mount Shared::Field, op.video_file, label_text: "Course Video", &.file_input
      
      div class: "flex items-center space-x-4 p-4 bg-white/5 rounded-xl border border-white/5" do
        checkbox op.featured, class: "h-5 w-5 bg-zinc-900 border-white/10 rounded text-indigo-600 focus:ring-0 focus:ring-offset-0"
        label_for op.featured, "Show in Latest Releases", class: "text-sm font-bold tracking-widest text-zinc-400 uppercase cursor-pointer select-none"
      end

      div class: "pt-8" do
        submit "CREATE COURSE", class: "w-full bg-white text-black text-sm font-black tracking-widest py-5 hover:bg-gray-200 transition"
      end
    end
  end
end
