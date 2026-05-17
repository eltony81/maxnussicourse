class Shared::ProgressBar < BaseComponent
  needs percent : Int32

  def render
    div class: "w-full" do
      div class: "flex items-center justify-between mb-2" do
        span class: "text-xs font-medium text-slate-400" do
          text "COURSE PROGRESS"
        end
        span class: "text-xs font-bold text-brand-primary" do
          text "#{percent}%"
        end
      end
      div class: "h-2 w-full bg-slate-800 rounded-full overflow-hidden border border-slate-700" do
        div class: "h-full bg-brand-primary shadow-glow transition-all duration-1000 ease-out", 
            style: "width: #{percent}%"
      end
    end
  end
end
