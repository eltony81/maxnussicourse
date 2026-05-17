class CreateContactRequests::V20260517180700 < Avram::Migrator::Migration::V1
  def migrate
    create table_for(ContactRequest) do
      primary_key id : Int64
      add_timestamps

      add name : String
      add email : String
      add subject : String
      add message : String
    end
  end

  def rollback
    drop table_for(ContactRequest)
  end
end
