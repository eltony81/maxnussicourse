class CreateUsers::V00000000000001 < Avram::Migrator::Migration::V1
  def migrate
    # CockroachDB does not support citext extension
    # enable_extension "citext"

    create table_for(User) do
      primary_key id : Int64
      add_timestamps
      add email : String, unique: true
      add encrypted_password : String
    end
  end

  def rollback
    drop table_for(User)
    # disable_extension "citext"
  end
end
