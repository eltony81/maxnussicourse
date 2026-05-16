class Enrollment < BaseModel
  table do
    belongs_to user : User
    belongs_to course : Course
  end
end
