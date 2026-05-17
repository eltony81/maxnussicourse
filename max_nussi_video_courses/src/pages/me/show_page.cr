class Me::ShowPage < MainLayout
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
              ul class: "space-y-6 mb-8" do
                enrollments.each do |enrollment|
                  course = enrollment.course!
                  li class: "group" do
                    div class: "flex justify-between items-center mb-3" do
                      div class: "flex items-center space-x-3" do
                        img src: course.image_url, 
                            style: "width: 40px; height: 40px; min-width: 40px;", 
                            class: "rounded-sm object-cover grayscale group-hover:grayscale-0 transition duration-500"
                        div do
                          span course.title, class: "text-white font-bold block"
                          if dur = course.duration
                            span dur, class: "text-[10px] text-zinc-500 font-black tracking-widest"
                          end
                        end
                      end
                      if url = course.video_url
                        button "WATCH", 
                               "@click": "playVideo('#{url}', '#{course.video_format || "mp4"}')",
                               class: "text-[10px] font-black tracking-widest text-brand-primary hover:text-amber-400 transition underline uppercase"
                      end
                    end
                    mount Shared::ProgressBar, percent: enrollment.progress_percentage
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
end
