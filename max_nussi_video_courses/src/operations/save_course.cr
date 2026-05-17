class SaveCourse < Course::SaveOperation
  permit_columns title, description, category, duration, featured

  attribute image_file : Lucky::UploadedFile
  attribute video_file : Lucky::UploadedFile

  before_save do
    duration.value.try do |val|
      if val.present?
        validate_format_of duration, with: /^[0-9]{2}:[0-9]{2}:[0-9]{2}$/, message: "must be in HH:MM:SS format"
      end
    end

    image_file.value.try do |file|
      image_url.value = Storage.upload(file)
    end

    video_file.value.try do |file|
      # Save metadata
      video_file_size.value = File.size(file.path)
      video_format.value = File.extname(file.filename).lstrip('.')
      
      # Upload video
      video_url.value = Storage.upload(file)
    end
  end
end
