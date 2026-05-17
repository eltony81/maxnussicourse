require "../../spec_helper"

describe SignIns::Create do
  it "allows regular user to sign in" do
    user = UserFactory.create &.admin(false)
    
    response = ApiClient.new.exec(SignIns::Create, 
      user: {
        email: user.email,
        password: "password"
      }
    )

    response.status_code.should eq(302)
  end

  it "allows admin to sign in via regular form" do
    admin = UserFactory.create &.admin(true)
    
    response = ApiClient.new.exec(SignIns::Create, 
      user: {
        email: admin.email,
        password: "password"
      }
    )

    response.status_code.should eq(302)
  end
end
