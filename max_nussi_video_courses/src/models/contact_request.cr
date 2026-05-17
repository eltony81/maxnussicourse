class ContactRequest < BaseModel
  table do
    column name : String
    column email : String
    column subject : String
    column message : String
  end
end
