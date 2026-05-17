require "../../spec_helper"

describe Contacts::Index do
  it "renders the contact page" do
    response = ApiClient.new.exec(Contacts::Index)
    response.status_code.should eq(200)
    response.body.should contain("CONTACT US")
    response.body.should contain("Name")
    response.body.should contain("Email")
  end
end
