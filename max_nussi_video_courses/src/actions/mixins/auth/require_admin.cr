module Auth::RequireAdmin
  macro included
    include Auth::RequireSignIn
    before require_admin
  end

  private def require_admin
    if current_user.admin?
      continue
    else
      flash.failure = "You must be an admin to do that"
      redirect to: Home::Index
    end
  end
end
