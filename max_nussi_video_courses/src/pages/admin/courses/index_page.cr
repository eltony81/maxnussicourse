class Admin::Courses::IndexPage < AdminLayout
  needs courses : CourseQuery

  def content
    div "x-data": "{ 
          showVideo: false, 
          player: null,
          playVideo(url, format) {
            console.log('Attempting to play:', url);
            this.showVideo = true;
            
            this.$nextTick(() => {
              if (!this.player) {
                console.log('First time initialization');
                this.player = new Plyr(this.$refs.videoElement, { 
                  ratio: '16:9',
                  controls: [
                    'play-large', 'play', 'progress', 'current-time', 'mute', 'volume', 'captions', 'settings', 'pip', 'airplay', 'fullscreen'
                  ]
                });
                this.player.once('ready', () => {
                  console.log('Plyr ready event fired');
                  this.player.source = {
                    type: 'video',
                    sources: [{ src: url, type: 'video/mp4' }]
                  };
                  this.player.play().catch(e => {});
                });
              } else {
                console.log('Updating existing player source');
                this.player.source = {
                  type: 'video',
                  sources: [{ src: url, type: 'video/mp4' }]
                };
                this.player.play().catch(e => {});
              }
            });
          }
        }", 
        "x-init": "$watch('showVideo', value => { if (!value && player) player.pause(); })" do
      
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

      # Video Modal
      div "x-show": "showVideo", 
          class: "fixed inset-0 z-[100] flex items-center justify-center p-4 sm:p-6 lg:p-8 bg-black/90 backdrop-blur-xl",
          "@keydown.escape.window": "showVideo = false",
          "x-cloak": "true",
          "x-transition:enter": "transition ease-out duration-300",
          "x-transition:enter-start": "opacity-0 scale-95",
          "x-transition:enter-end": "opacity-100 scale-100" do
        
        div class: "relative w-full max-w-5xl bg-black rounded-3xl overflow-hidden shadow-2xl border border-white/10" do
          # Close Button
          button "@click": "showVideo = false", 
                 class: "absolute top-6 right-6 z-50 text-white/50 hover:text-white transition bg-black/20 hover:bg-black/40 p-2 rounded-full backdrop-blur-md" do
            raw <<-SVG
              <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
            SVG
          end

          # Plyr Video Container
          div class: "aspect-video bg-black" do
            tag "video", 
                "x-ref": "videoElement",
                controls: "true",
                playsinline: "true",
                class: "w-full h-full"
          end
        end
      end
    end
  end

  private def render_course_row(course)
    li class: "hover:bg-white/[0.02] transition group" do
      div class: "px-6 py-6 flex items-center justify-between" do
        div class: "flex items-center" do
          img src: course.image_url, class: "h-16 w-16 rounded-lg object-cover mr-6 grayscale group-hover:grayscale-0 transition"
          div do
            para course.title, class: "text-lg font-black tracking-tight text-white mb-1"
            div class: "flex items-center space-x-4" do
              para course.category, class: "text-xs font-bold tracking-widest text-zinc-500 uppercase"
              if dur = course.duration
                span "•", class: "text-zinc-800"
                span dur, class: "text-[10px] font-bold tracking-widest text-zinc-600 uppercase"
              end
              if url = course.video_url
                button "VIEW VIDEO", 
                       "@click": "playVideo('#{url}', '#{course.video_format || "mp4"}')",
                       class: "text-[10px] font-black tracking-widest text-indigo-500 hover:text-indigo-400 transition underline uppercase"
              end
            end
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
