class User::UpdateStatus < User::SaveOperation
  permit_columns blocked_at, admin

  def block
    blocked_at.value = Time.local
    save
  end

  def unblock
    blocked_at.value = nil
    save
  end
end
