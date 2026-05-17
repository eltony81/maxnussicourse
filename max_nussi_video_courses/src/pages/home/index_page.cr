class Home::IndexPage < MarketingLayout
  needs courses : CourseQuery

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
            text r("home.hero.master").t
            br
            span r("home.hero.the_craft").t, class: "text-zinc-600"
          end
          para r("home.hero.intro").t, class: "text-xl text-gray-400 mb-12 max-w-xl leading-relaxed"
          div class: "flex flex-col sm:flex-row space-y-4 sm:space-y-0 sm:space-x-6" do
            link r("home.hero.browse_courses").t.upcase, to: Home::Index, class: "bg-white text-black text-sm font-black tracking-widest px-10 py-5 hover:bg-gray-200 transition text-center"
            link r("home.hero.start_learning").t.upcase, to: SignUps::New, class: "border border-white/20 text-white text-sm font-black tracking-widest px-10 py-5 hover:bg-white hover:text-black transition text-center"
          end
        end
      end
      # Background text decoration
      div r("nav.courses").t, class: "absolute -bottom-20 -right-20 text-[20rem] font-black text-white/5 pointer-events-none select-none"
    end
  end

  private def render_featured_courses
    section class: "py-32 bg-zinc-950" do
      div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8" do
        div class: "flex justify-between items-end mb-16" do
          div do
            h2 r("home.featured.title").t, class: "text-xs font-black tracking-[0.4em] text-zinc-500 mb-4 uppercase"
            h3 r("home.featured.latest").t, class: "text-4xl font-black tracking-tighter"
          end
          link r("home.featured.view_all").t, to: Home::Index, class: "text-xs font-black tracking-widest border-b-2 border-white pb-2 hover:text-zinc-400 hover:border-zinc-400 transition"
        end

        div class: "grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-12" do
          @courses.each do |course|
            mount Courses::CourseCard, course: course, progress: nil
          end
        end
      end
    end
  end

  private def render_newsletter
    section class: "py-32 border-t border-white/5" do
      div class: "max-w-3xl mx-auto px-4 text-center" do
        h2 r("home.newsletter.stay_updated").t, class: "text-xs font-black tracking-[0.4em] text-zinc-500 mb-6 uppercase"
        h3 r("home.newsletter.get_latest").t, class: "text-4xl md:text-5xl font-black tracking-tighter mb-12"
        form class: "flex flex-col sm:flex-row space-y-4 sm:space-y-0" do
          input type: "email", placeholder: r("home.newsletter.placeholder").t, class: "flex-grow bg-zinc-900 border border-white/10 px-8 py-5 text-sm font-bold tracking-widest focus:outline-none focus:border-white transition"
          button r("home.newsletter.subscribe").t, class: "bg-white text-black text-sm font-black tracking-widest px-10 py-5 hover:bg-gray-200 transition"
        end
      end
    end
  end
end
