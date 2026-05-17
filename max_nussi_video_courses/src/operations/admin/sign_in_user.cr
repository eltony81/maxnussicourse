class Admin::SignInUser < Avram::Operation
  param_key :admin_user
  include UserFromEmail

  attribute email : String
  attribute password : String

  def run
    user = user_from_email
    validate_credentials(user)

    if valid?
      user
    else
      nil
    end
  end

  private def validate_credentials(user)
    if user
      unless Authentic.correct_password?(user, password.value.to_s)
        password.add_error "is wrong"
      end

      if user && !user.admin?
        email.add_error "is not an administrator"
      end
    else
      email.add_error "is not in our system"
    end
  end
end
