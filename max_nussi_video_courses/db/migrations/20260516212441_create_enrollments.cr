class CreateEnrollments::V20260516212441 < Avram::Migrator::Migration::V1
  def migrate
    create table_for(Enrollment) do
      primary_key id : Int64
      add_timestamps
      add_belongs_to user : User, on_delete: :cascade
      add_belongs_to course : Course, on_delete: :cascade
    end

    # Ensure a user can only be enrolled in a course once
    create_index table_for(Enrollment), [:user_id, :course_id], unique: true
  end

  def rollback
    drop table_for(Enrollment)
  end
end
