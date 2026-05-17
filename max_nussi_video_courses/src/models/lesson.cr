class Lesson < BaseModel
  table do
    column title : String
    column video_url : String
    column position : Int32
    belongs_to course : Course
    has_many lesson_completions : LessonCompletion
  end
end
