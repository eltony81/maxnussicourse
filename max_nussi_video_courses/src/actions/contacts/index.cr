class Contacts::Index < BrowserAction
  include Auth::AllowGuests

  get "/contacts" do
    html Contacts::IndexPage, operation: SaveContactRequest.new
  end
end
