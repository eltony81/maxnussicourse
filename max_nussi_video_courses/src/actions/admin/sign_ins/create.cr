class Admin::SignIns::Create < BrowserAction
  include Auth::AllowGuests

  post "/admin/sign_in" do
    Admin::SignInUser.run(params) do |operation, authenticated_user|
      if authenticated_user
        sign_in(authenticated_user)
        flash.success = r("admin.sign_in.success").t
        redirect Admin::Courses::Index
      else
        flash.failure = r("admin.sign_in.failure").t
        html NewPage, operation: operation
      end
    end
  end
end
