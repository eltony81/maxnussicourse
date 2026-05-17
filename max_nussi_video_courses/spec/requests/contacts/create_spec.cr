require "../../spec_helper"

describe Contacts::Create do
  it "saves a contact request" do
    client = ApiClient.new
    
    response = client.exec(Contacts::Create, 
      contact_request: {
        name: "Tony Stark",
        email: "tony@stark.com",
        subject: "Iron Man Suit",
        message: "I need a new suit.",
        accept_privacy: true
      }
    )

    response.status_code.should eq(302)
    ContactRequestQuery.new.name("Tony Stark").first.should_not be_nil
  end
end
