class CreateLessonCompletions::V20260517173015 < Avram::Migrator::Migration::V1
  def migrate
    create table_for(LessonCompletion) do
      primary_key id : Int64
      add_timestamps
      add_belongs_to user : User, on_delete: :cascade
      add_belongs_to lesson : Lesson, on_delete: :cascade
    end

    create_index table_for(LessonCompletion), [:user_id, :lesson_id], unique: true
  end

  def rollback
    drop table_for(LessonCompletion)
  end
end
