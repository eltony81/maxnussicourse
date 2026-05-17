class Contacts::Create < BrowserAction
  include Auth::AllowGuests

  post "/contacts" do
    SaveContactRequest.create(params) do |operation, contact_request|
      if contact_request
        flash.success = r("contact.form.success").t
        redirect to: Contacts::Index
      else
        html Contacts::IndexPage, operation: operation
      end
    end
  end
end
