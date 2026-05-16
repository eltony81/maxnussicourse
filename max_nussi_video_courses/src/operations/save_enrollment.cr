class SaveEnrollment < Enrollment::SaveOperation
  permit_columns user_id, course_id

  before_save do
    validate_uniqueness_of user_id, query: EnrollmentQuery.new.course_id(course_id.value.not_nil!), message: "is already assigned to this course"
  end
end
