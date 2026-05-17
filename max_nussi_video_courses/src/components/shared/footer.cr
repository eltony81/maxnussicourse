class Shared::Footer < BaseComponent
  needs current_user : User?
  needs full_width : Bool = false

  def render
    footer class: "bg-zinc-950 py-6 border-t border-white/5 w-full" do
      div class: @full_width ? "px-4 sm:px-6 lg:px-8" : "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8" do
        div class: "flex flex-col items-center space-y-6" do
          
          # Main Footer Row: Links and Socials
          div class: "flex flex-col md:flex-row items-center justify-between w-full gap-y-6 md:gap-y-0" do
            # Footer Menu (Left on MD+)
            nav class: "flex-grow flex justify-center md:justify-start" do
              ul class: "flex flex-wrap justify-center md:justify-start gap-x-8 gap-y-2" do
                li { a r("footer.privacy_policy").t, href: "https://www.maxnussi.it/privacy-policy/", class: "text-[10px] font-bold tracking-widest text-zinc-600 hover:text-white transition uppercase" }
                li { a r("footer.cookie_policy").t, href: "https://www.maxnussi.it/cookiey-policy/", class: "text-[10px] font-bold tracking-widest text-zinc-600 hover:text-white transition uppercase" }
                li { a r("footer.terms_of_service").t, href: "https://www.maxnussi.it/termini-e-condizioni/", class: "text-[10px] font-bold tracking-widest text-zinc-600 hover:text-white transition uppercase" }
                li { link r("nav.contact").t, to: Contacts::Index, class: "text-[10px] font-bold tracking-widest text-zinc-600 hover:text-white transition uppercase" }
              end
            end

            # Social Section (Right on MD+)
            div class: "flex items-center space-x-2" do
              render_social_link(
                url: "https://www.youtube.com/channel/UCeN2y1KGqdoi4L8SC29EF9A",
                icon_svg: <<-SVG
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2.5 17a24.12 24.12 0 0 1 0-10 2 2 0 0 1 2-2h15a2 2 0 0 1 2 2 24.12 24.12 0 0 1 0 10 2 2 0 0 1-2 2h-15a2 2 0 0 1-2-2Z"/><path d="m10 15 5-3-5-3z"/></svg>
                SVG
              )
              render_social_link(
                url: "https://www.instagram.com/massimo.nussi/",
                icon_svg: <<-SVG
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="20" height="20" x="2" y="2" rx="5" ry="5"/><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"/><line x1="17.5" x2="17.51" y1="6.5" y2="6.5"/></svg>
                SVG
              )
              render_social_link(
                url: "https://www.facebook.com/profile.php?id=100075761349286",
                icon_svg: <<-SVG
                  <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z"/></svg>
                SVG
              )
            end
          end

          # Copyright
          div class: "pt-6 border-t border-white/5 w-full text-center" do
            para "© #{Time.local.year} MAXNUSSI. #{r("footer.rights_reserved").t}", class: "text-[9px] font-bold tracking-[0.2em] text-zinc-800"
          end
        end
      end
    end
  end

  private def render_social_link(url : String, icon_svg : String)
    a href: url, target: "_blank", class: "flex items-center justify-center w-8 h-8 rounded-lg bg-zinc-900 border border-white/5 hover:border-brand-primary hover:shadow-glow transition-all group" do
      div class: "text-zinc-500 group-hover:text-brand-primary transition-colors" do
        raw icon_svg
      end
    end
  end
end
