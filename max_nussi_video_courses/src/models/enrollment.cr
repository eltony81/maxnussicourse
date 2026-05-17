class Enrollment < BaseModel
  table do
    belongs_to user : User
    belongs_to course : Course
  end

  def progress_percentage : Int32
    total_lessons = LessonQuery.new.course_id(course_id).select_count
    return 0 if total_lessons == 0

    completed_lessons = LessonCompletionQuery.new
      .user_id(user_id)
      .join_lesson(LessonQuery.new.course_id(course_id))
      .select_count

    ((completed_lessons.to_f / total_lessons) * 100).to_i
  end
end
