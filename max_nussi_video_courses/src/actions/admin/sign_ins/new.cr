class Admin::SignIns::New < BrowserAction
  include Auth::AllowGuests

  get "/admin/sign_in" do
    if u = current_user?
      if u.admin?
        redirect Admin::Courses::Index
      else
        sign_out
        html NewPage, operation: Admin::SignInUser.new
      end
    else
      html NewPage, operation: Admin::SignInUser.new
    end
  end
end
