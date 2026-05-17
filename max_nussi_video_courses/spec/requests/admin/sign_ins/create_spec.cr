require "../../../spec_helper"

describe Admin::SignIns::Create do
  it "allows admin to sign in" do
    admin = UserFactory.create &.admin(true)
    
    response = ApiClient.new.exec(Admin::SignIns::Create, 
      admin_user: {
        email: admin.email,
        password: "password"
      }
    )

    response.status_code.should eq(302)
    response.headers["Location"].should eq(Admin::Courses::Index.path)
  end

  it "forbids regular user to sign in" do
    user = UserFactory.create &.admin(false)
    
    response = ApiClient.new.exec(Admin::SignIns::Create, 
      admin_user: {
        email: user.email,
        password: "password"
      }
    )

    response.status_code.should eq(200)
    response.body.should contain("is not an administrator")
  end
end
