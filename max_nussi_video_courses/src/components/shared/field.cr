class Shared::Field(T) < BaseComponent
  include Lucky::CatchUnpermittedAttribute

  needs attribute : Avram::PermittedAttribute(T)
  needs label_text : String?
  needs help_text : String? = nil

  def render(&)
    div class: "mb-6" do
      label_for attribute, label_text, class: "block text-xs font-black tracking-widest text-zinc-500 mb-2 uppercase"

      tag_defaults field: attribute, class: "appearance-none block w-full px-4 py-4 bg-zinc-900 border border-white/10 rounded-xl text-white placeholder-zinc-600 focus:outline-none focus:border-white/30 focus:ring-0 sm:text-sm transition" do |tag_builder|
        yield tag_builder
      end

      help_text.try do |help_val|
        para help_val, class: "mt-2 text-[10px] text-zinc-600 font-bold uppercase tracking-wider"
      end

      mount Shared::FieldErrors, attribute
    end
  end

  def render
    render &.text_input
  end
end
