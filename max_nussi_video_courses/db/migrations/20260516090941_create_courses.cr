class CreateCourses::V20260516090941 < Avram::Migrator::Migration::V1
  def migrate
    create table_for(Course) do
      primary_key id : Int64
      add_timestamps
      add title : String
      add description : String
      add category : String
      add duration : String
      add video_url : String
      add image_url : String
      add featured : Bool, default: false
    end
  end

  def rollback
    drop table_for(Course)
  end
end
