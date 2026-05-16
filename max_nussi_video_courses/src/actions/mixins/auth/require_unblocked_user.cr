module Auth::RequireUnblockedUser
  macro included
    before require_unblocked_user
  end

  private def require_unblocked_user
    if (u = current_user?) && u.blocked_at
      flash.failure = "Your account has been blocked. Please contact support."
      sign_out
      redirect to: SignIns::New
    else
      continue
    end
  end
end
