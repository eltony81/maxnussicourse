class LessonCompletion < BaseModel
  table do
    belongs_to user : User
    belongs_to lesson : Lesson
  end
end
