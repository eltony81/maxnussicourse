class AddVideoMetadataToCourses::V20260516204136 < Avram::Migrator::Migration::V1
  def migrate
    alter table_for(Course) do
      add video_file_size : Int64?
      add video_format : String?
    end
  end

  def rollback
    alter table_for(Course) do
      remove :video_file_size
      remove :video_format
    end
  end
end
