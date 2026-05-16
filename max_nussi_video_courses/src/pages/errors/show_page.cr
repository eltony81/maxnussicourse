class Errors::ShowPage
  include Lucky::HTMLPage

  needs message : String
  needs status_code : Int32

  def render
    html_doctype
    html lang: "en" do
      mount Shared::LayoutHead, page_title: "Error #{status_code}"

      body class: "bg-black text-white antialiased font-sans min-h-screen flex items-center justify-center p-4 overflow-hidden relative" do
        # Background text decoration
        div "ERROR", class: "absolute -bottom-20 -right-20 text-[20rem] font-black text-white/5 pointer-events-none select-none"
        
        div class: "max-w-xl w-full relative z-10" do
          header class: "mb-12" do
            link "MAXNUSSI", to: Home::Index, class: "text-2xl font-black tracking-tighter text-white"
          end

          main do
            h2 status_code, class: "text-xs font-black tracking-[0.4em] text-zinc-500 mb-4 uppercase"
            h1 message, class: "text-5xl md:text-7xl font-black tracking-tighter mb-8 leading-none"
            
            para "The page you are looking for might have been moved, removed, or never existed. If you believe this is an error, please contact support.", class: "text-zinc-500 text-lg mb-12 max-w-md leading-relaxed"

            div class: "flex flex-col sm:flex-row space-y-4 sm:space-y-0 sm:space-x-6" do
              link "GO HOME", to: Home::Index, class: "bg-white text-black text-sm font-black tracking-widest px-10 py-5 hover:bg-gray-200 transition text-center"
              link "BROWSE COURSES", to: Home::Index, class: "border border-white/20 text-white text-sm font-black tracking-widest px-10 py-5 hover:bg-white hover:text-black transition text-center"
            end
          end

          footer class: "mt-32 pt-8 border-t border-white/5" do
            para "© #{Time.local.year} MAXNUSSI. SYSTEM ERROR LOGGED.", class: "text-[10px] font-bold tracking-[0.2em] text-gray-700 uppercase"
          end
        end
      end
    end
  end
end
