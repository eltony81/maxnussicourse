class Contacts::IndexPage < MarketingLayout
  needs operation : SaveContactRequest = SaveContactRequest.new

  def page_title
    r("contact.title").t
  end

  def content
    section class: "py-24 bg-bg-dark" do
      div class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8" do
        div class: "grid grid-cols-1 lg:grid-cols-12 gap-16" do
          # Left Column: Header and Info (4/12)
          div class: "lg:col-span-4" do
            h2 r("contact.get_in_touch").t, class: "text-xs font-black tracking-[0.4em] text-brand-primary mb-6 uppercase"
            h1 r("contact.title").t.upcase, class: "text-5xl md:text-6xl font-black tracking-tighter mb-8 text-white"
            para r("contact.intro").t, class: "text-lg text-slate-400 leading-relaxed mb-12"
            
            # Details Card
            div class: "bg-bg-card border border-slate-700/50 p-8 rounded-2xl shadow-xl space-y-8" do
              # Address
              render_contact_item(
                title: r("contact.address").t,
                content: "Via Amerigo Vespucci 2,\nMonza 20900 (MB)"
              )

              # Hours
              render_contact_item(
                title: r("contact.opening_hours").t,
                content: Rosetta.locale == "it" ? "Lunedì: Chiuso\nMartedì - Sabato: 10:30 – 13:00 / 15:30 – 19:30" : "Monday: Closed\nTuesday - Saturday: 10:30 – 13:00 / 15:30 – 19:30"
              )

              # Phone & Email
              div class: "grid grid-cols-1 gap-8" do
                render_contact_item(
                  title: r("contact.phone").t,
                  content: "320.19.58.006"
                )
                render_contact_item(
                  title: r("contact.email").t,
                  content: "info@maxnussi.it"
                )
              end

              # Legal
              div class: "pt-8 border-t border-slate-700/50" do
                render_contact_item(
                  title: r("contact.business_info").t,
                  content: "VAT: 03985820137\nREA: MB-2636005"
                )
              end

              # Social Media Section
              div class: "pt-8 border-t border-slate-700/50" do
                h4 r("contact.follow_us").t, class: "text-[10px] font-black tracking-widest text-brand-primary mb-4 uppercase"
                div class: "flex space-x-3" do
                  render_social_link(
                    url: "https://www.youtube.com/channel/UCeN2y1KGqdoi4L8SC29EF9A",
                    icon_svg: <<-SVG
                      <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2.5 17a24.12 24.12 0 0 1 0-10 2 2 0 0 1 2-2h15a2 2 0 0 1 2 2 24.12 24.12 0 0 1 0 10 2 2 0 0 1-2 2h-15a2 2 0 0 1-2-2Z"/><path d="m10 15 5-3-5-3z"/></svg>
                    SVG
                  )
                  render_social_link(
                    url: "https://www.instagram.com/massimo.nussi/",
                    icon_svg: <<-SVG
                      <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="20" height="20" x="2" y="2" rx="5" ry="5"/><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"/><line x1="17.5" x2="17.51" y1="6.5" y2="6.5"/></svg>
                    SVG
                  )
                  render_social_link(
                    url: "https://www.facebook.com/profile.php?id=100075761349286",
                    icon_svg: <<-SVG
                      <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z"/></svg>
                    SVG
                  )
                end
              end
            end
          end

          # Right Column: Contact Form (8/12)
          div class: "lg:col-span-8" do
            div class: "bg-bg-card border border-slate-700/50 p-10 rounded-3xl shadow-2xl relative overflow-hidden" do
              # Decorative Glow
              div class: "absolute -top-24 -right-24 w-96 h-96 bg-brand-primary/5 rounded-full blur-3xl"
              
              form_for Contacts::Create do
                div class: "grid grid-cols-1 md:grid-cols-2 gap-6 mb-6" do
                  div do
                    label_for operation.name, r("contact.form.name").t, class: "block text-xs font-black tracking-widest text-slate-500 mb-2 uppercase"
                    text_input operation.name, placeholder: r("contact.form.name_placeholder").t, class: "w-full bg-slate-800/50 border border-slate-700 rounded-xl px-4 py-3 text-white placeholder:text-slate-600 focus:outline-none focus:border-brand-primary focus:ring-1 focus:ring-brand-primary transition-all", flow_id: "name-input"
                    mount Shared::FieldErrors, operation.name
                  end
                  div do
                    label_for operation.email, r("contact.form.email").t, class: "block text-xs font-black tracking-widest text-slate-500 mb-2 uppercase"
                    email_input operation.email, placeholder: r("contact.form.email_placeholder").t, class: "w-full bg-slate-800/50 border border-slate-700 rounded-xl px-4 py-3 text-white placeholder:text-slate-600 focus:outline-none focus:border-brand-primary focus:ring-1 focus:ring-brand-primary transition-all", flow_id: "email-input"
                    mount Shared::FieldErrors, operation.email
                  end
                end

                div class: "mb-6" do
                  label_for operation.subject, r("contact.form.subject").t, class: "block text-xs font-black tracking-widest text-slate-500 mb-2 uppercase"
                  text_input operation.subject, placeholder: r("contact.form.subject_placeholder").t, class: "w-full bg-slate-800/50 border border-slate-700 rounded-xl px-4 py-3 text-white placeholder:text-slate-600 focus:outline-none focus:border-brand-primary focus:ring-1 focus:ring-brand-primary transition-all", flow_id: "subject-input"
                  mount Shared::FieldErrors, operation.subject
                end

                div class: "mb-8" do
                  label_for operation.message, r("contact.form.message").t, class: "block text-xs font-black tracking-widest text-slate-500 mb-2 uppercase"
                  textarea operation.message, placeholder: r("contact.form.message_placeholder").t, rows: "6", class: "w-full bg-slate-800/50 border border-slate-700 rounded-xl px-4 py-4 text-white placeholder:text-slate-600 focus:outline-none focus:border-brand-primary focus:ring-1 focus:ring-brand-primary transition-all resize-none", flow_id: "message-input"
                  mount Shared::FieldErrors, operation.message
                end

                # Privacy Policy
                div class: "mb-8 p-4 bg-slate-800/30 rounded-xl border border-slate-700/50" do
                  div class: "flex items-start space-x-3" do
                    div class: "pt-1" do
                      checkbox operation.accept_privacy, class: "w-5 h-5 rounded border-slate-700 bg-slate-800 text-brand-primary focus:ring-brand-primary transition-all", flow_id: "accept-privacy-checkbox"
                    end
                    div do
                      para class: "text-sm text-slate-400 leading-relaxed" do
                        raw r("contact.form.privacy_policy_html").t
                      end
                      label_for operation.accept_privacy, r("contact.form.approve_privacy").t, class: "block text-xs font-bold text-slate-300 mt-2 uppercase tracking-wide cursor-pointer"
                      mount Shared::FieldErrors, operation.accept_privacy
                    end
                  end
                end

                submit r("contact.form.send").t, class: "w-full bg-brand-primary hover:bg-brand-primary-dark text-white font-black tracking-widest py-4 rounded-xl transition-all shadow-glow hover:shadow-glow-lg uppercase", flow_id: "send-button"
              end

            end

            # Map placeholder
            div class: "mt-12 aspect-[21/9] bg-bg-card rounded-2xl border border-slate-700/50 shadow-glow relative overflow-hidden group" do
               raw %(<iframe src="https://maps.google.com/maps?t=m&amp;output=embed&amp;iwloc=near&amp;z=12&amp;q=via+Amerigo+Vespucci+2+20900+Monza+%28MB%29" class="w-full h-full grayscale opacity-50 group-hover:grayscale-0 group-hover:opacity-100 transition-all duration-700" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" aria-label="Max Nussi Guitars and Basses"></iframe>)
               div class: "absolute inset-0 pointer-events-none border border-slate-700/50 rounded-2xl"
            end
          end
        end
      end
    end
  end

  private def render_social_link(url : String, icon_svg : String)
    a href: url, target: "_blank", class: "flex items-center justify-center w-10 h-10 rounded-lg bg-slate-800/50 border border-slate-700 hover:border-brand-primary hover:shadow-glow transition-all group" do
      div class: "text-slate-400 group-hover:text-brand-primary transition-colors" do
        raw icon_svg
      end
    end
  end

  private def render_contact_item(title : String, content : String)
    div do
      h4 title, class: "text-[10px] font-black tracking-widest text-slate-500 mb-2 uppercase"
      div class: "text-slate-200 font-medium whitespace-pre-line" do
        text content
      end
    end
  end
end
