class Course < BaseModel
  table do
    column title : String
    column description : String
    column category : String
    column duration : String?
    column video_url : String
    column image_url : String
    column featured : Bool
    column video_file_size : Int64?
    column video_format : String?

    has_many enrollments : Enrollment
    has_many lessons : Lesson
  end
end
