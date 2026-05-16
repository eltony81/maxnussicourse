class SaveCourse < Course::SaveOperation
  permit_columns title, description, category, duration, video_url, image_url, featured
end
