class User < BaseModel
  include Carbon::Emailable
  include Authentic::PasswordAuthenticatable

  table do
    column email : String
    column encrypted_password : String
    column admin : Bool
    column blocked_at : Time?

    has_many enrollments : Enrollment
    has_many lesson_completions : LessonCompletion
  end

  def emailable : Carbon::Address
    Carbon::Address.new(email)
  end
end
