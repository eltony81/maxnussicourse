class Shared::FlashMessages < BaseComponent
  needs flash : Lucky::FlashStore

  def render
    flash.each do |flash_type, flash_message|
      div class: "rounded-md p-4 mb-4 #{flash_class(flash_type)}", flow_id: "flash" do
        div class: "flex" do
          div class: "ml-3" do
            para class: "text-sm font-medium" do
              text flash_message
            end
          end
        end
      end
    end
  end

  private def flash_class(type)
    case type
    when "success"
      "bg-green-50 text-green-800 border border-green-200"
    when "failure"
      "bg-red-50 text-red-800 border border-red-200"
    else
      "bg-blue-50 text-blue-800 border border-blue-200"
    end
  end
end
