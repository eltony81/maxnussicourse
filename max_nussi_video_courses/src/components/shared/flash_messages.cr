class Shared::FlashMessages < BaseComponent
  needs flash : Lucky::FlashStore

  def render
    # We wrap the flash loop in a container for potential global positioning
    div class: "fixed top-24 left-1/2 -translate-x-1/2 z-[100] w-full max-w-sm px-4 pointer-events-none" do
      flash.each do |flash_type, flash_message|
        # Use Alpine.js to handle the auto-dismiss logic
        div class: "rounded-xl p-4 mb-4 shadow-2xl backdrop-blur-md border pointer-events-auto transition-all duration-500 #{flash_class(flash_type)}",
          "x-data": "{ show: true }",
          "x-init": "setTimeout(() => show = false, 3000)",
          "x-show": "show",
          "x-transition:enter": "transition ease-out duration-300",
          "x-transition:enter-start": "opacity-0 transform -translate-y-2",
          "x-transition:enter-end": "opacity-100 transform translate-y-0",
          "x-transition:leave": "transition ease-in duration-500",
          "x-transition:leave-start": "opacity-100 transform scale-100",
          "x-transition:leave-end": "opacity-0 transform scale-95",
          flow_id: "flash" do
          div class: "flex items-center space-x-3" do
            # Icon or status indicator could go here
            para class: "text-xs font-black tracking-widest uppercase" do
              text flash_message
            end
            
            # Manual close button
            button "@click": "show = false", class: "ml-auto text-current opacity-50 hover:opacity-100 transition" do
              text "✕"
            end
          end
        end
      end
    end
  end

  private def flash_class(type)
    case type
    when "success"
      "bg-emerald-500/10 text-emerald-400 border-emerald-500/20"
    when "failure"
      "bg-red-500/10 text-red-400 border-red-500/20"
    when "info"
      "bg-zinc-500/10 text-zinc-400 border-zinc-500/20"
    else
      "bg-white/10 text-white border-white/20"
    end
  end
end
