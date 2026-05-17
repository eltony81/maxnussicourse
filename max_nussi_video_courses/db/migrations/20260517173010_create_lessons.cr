class CreateLessons::V20260517173010 < Avram::Migrator::Migration::V1
  def migrate
    create table_for(Lesson) do
      primary_key id : Int64
      add_timestamps
      add title : String
      add video_url : String
      add position : Int32
      add_belongs_to course : Course, on_delete: :cascade
    end
  end

  def rollback
    drop table_for(Lesson)
  end
end
