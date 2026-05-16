class Home::IndexPage < MarketingLayout
  def content
    render_hero
    render_featured_courses
    render_newsletter
  end

  private def render_hero
    section class: "relative py-32 overflow-hidden" do
      div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 relative z-10" do
        div class: "max-w-3xl" do
          h1 class: "text-6xl md:text-8xl font-black tracking-tighter leading-none mb-8" do
            text "MASTER"
            br
            span "THE CRAFT", class: "text-zinc-600"
          end
          para "Elite-level instruction for digital creators. Learn the techniques used by the industry's best through high-production video courses.", class: "text-xl text-gray-400 mb-12 max-w-xl leading-relaxed"
          div class: "flex flex-col sm:flex-row space-y-4 sm:space-y-0 sm:space-x-6" do
            link "BROWSE COURSES", to: Home::Index, class: "bg-white text-black text-sm font-black tracking-widest px-10 py-5 hover:bg-gray-200 transition text-center"
            link "START LEARNING", to: SignUps::New, class: "border border-white/20 text-white text-sm font-black tracking-widest px-10 py-5 hover:bg-white hover:text-black transition text-center"
          end
        end
      end
      # Background text decoration
      div "COURSES", class: "absolute -bottom-20 -right-20 text-[20rem] font-black text-white/5 pointer-events-none select-none"
    end
  end

  private def render_featured_courses
    section class: "py-32 bg-zinc-950" do
      div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8" do
        div class: "flex justify-between items-end mb-16" do
          div do
            h2 "FEATURED CONTENT", class: "text-xs font-black tracking-[0.4em] text-zinc-500 mb-4 uppercase"
            h3 "LATEST RELEASES", class: "text-4xl font-black tracking-tighter"
          end
          link "VIEW ALL", to: Home::Index, class: "text-xs font-black tracking-widest border-b-2 border-white pb-2 hover:text-zinc-400 hover:border-zinc-400 transition"
        end

        div class: "grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-12" do
          render_course_card("Advanced Cinematography", "Visual Arts", "08:45:00", "https://images.unsplash.com/photo-1492724441997-5dc865305da7?q=80&w=800&auto=format&fit=crop")
          render_course_card("System Architecture", "Development", "12:20:00", "https://images.unsplash.com/photo-1517694712202-14dd9538aa97?q=80&w=800&auto=format&fit=crop")
          render_course_card("Sound Design Masterclass", "Music", "06:15:00", "https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?q=80&w=800&auto=format&fit=crop")
          render_course_card("Motion Graphics 101", "Visual Arts", "05:30:00", "https://images.unsplash.com/photo-1550745165-9bc0b252726f?q=80&w=800&auto=format&fit=crop")
          render_course_card("Scalable APIs with Go", "Development", "09:40:00", "https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=800&auto=format&fit=crop")
          render_course_card("UI Design Systems", "Design", "07:10:00", "https://images.unsplash.com/photo-1586717791821-3f44a563eb4c?q=80&w=800&auto=format&fit=crop")
        end
      end
    end
  end

  private def render_course_card(title, category, duration, image_url)
    div class: "group cursor-pointer" do
      div class: "relative aspect-video overflow-hidden mb-6 bg-zinc-900" do
        img src: image_url, alt: title, class: "w-full h-full object-cover grayscale group-hover:grayscale-0 transition duration-700 group-hover:scale-105"
        div class: "absolute bottom-4 left-4" do
          span category, class: "bg-white text-black text-[10px] font-black tracking-widest px-3 py-1 uppercase"
        end
      end
      h4 title, class: "text-2xl font-black tracking-tighter mb-2 group-hover:text-zinc-400 transition"
      div class: "flex items-center space-x-4 text-zinc-500" do
        span duration, class: "text-[10px] font-bold tracking-widest uppercase"
        span "•", class: "text-zinc-800"
        span "BEGINNER TO PRO", class: "text-[10px] font-bold tracking-widest uppercase"
      end
    end
  end

  private def render_newsletter
    section class: "py-32 border-t border-white/5" do
      div class: "max-w-3xl mx-auto px-4 text-center" do
        h2 "STAY UPDATED", class: "text-xs font-black tracking-[0.4em] text-zinc-500 mb-6 uppercase"
        h3 "GET THE LATEST COURSES IN YOUR INBOX", class: "text-4xl md:text-5xl font-black tracking-tighter mb-12"
        form class: "flex flex-col sm:flex-row space-y-4 sm:space-y-0" do
          input type: "email", placeholder: "YOUR EMAIL ADDRESS", class: "flex-grow bg-zinc-900 border border-white/10 px-8 py-5 text-sm font-bold tracking-widest focus:outline-none focus:border-white transition"
          button "SUBSCRIBE", class: "bg-white text-black text-sm font-black tracking-widest px-10 py-5 hover:bg-gray-200 transition"
        end
      end
    end
  end
end
