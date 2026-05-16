class AddBlockedAtToUsers::V20260516212414 < Avram::Migrator::Migration::V1
  def migrate
    alter table_for(User) do
      add blocked_at : Time?
    end
  end

  def rollback
    alter table_for(User) do
      remove :blocked_at
    end
  end
end
