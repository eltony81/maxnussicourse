class Courses::CourseCard < BaseComponent
  needs course : Course
  needs progress : Int32?

  def render
    div class: "bg-bg-card border border-slate-700/50 rounded-2xl overflow-hidden group hover:border-brand-primary/50 transition-all duration-300 shadow-2xl" do
      # Course Image Placeholder
      div class: "aspect-video bg-slate-900 relative overflow-hidden" do
        img src: course.image_url, class: "object-cover w-full h-full opacity-60 group-hover:scale-105 transition-transform duration-700"
        div class: "absolute inset-0 bg-gradient-to-t from-bg-dark to-transparent opacity-60"
        
        # Progress Badge
        if percent = progress
          div class: "absolute top-4 right-4 bg-bg-dark/80 backdrop-blur-md px-2 py-1 rounded-md border border-slate-700" do
            span class: "text-[10px] font-bold text-brand-primary" do
              text "#{percent}% COMPLETE"
            end
          end
        end
      end

      div class: "p-6" do
        h3 class: "text-xl font-bold text-slate-100 mb-2 group-hover:text-brand-primary transition-colors line-clamp-1" do
          text course.title
        end
        
        para class: "text-slate-400 text-sm mb-6 line-clamp-2" do
          text course.description || "Master the foundations of music with this comprehensive video course."
        end

        if percent = progress
          mount Shared::ProgressBar, percent: percent
        end

        div class: "mt-6 flex items-center justify-between" do
          div class: "flex items-center space-x-3" do
            span course.category, class: "text-[10px] font-bold text-slate-500 uppercase tracking-widest"
            if dur = course.duration
              span "•", class: "text-slate-800"
              span dur, class: "text-[10px] font-bold text-slate-600 uppercase tracking-widest"
            end
          end

          # We'll use a placeholder for now as we haven't defined the Show action yet
          span class: "text-xs font-black tracking-widest text-brand-primary hover:text-amber-400 transition-colors cursor-pointer" do
            text progress ? "RESUME" : "LEARN MORE"
          end
        end
      end
    end
  end
end
