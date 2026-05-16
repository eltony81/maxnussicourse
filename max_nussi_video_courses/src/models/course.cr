class Course < BaseModel
  table do
    column title : String
    column description : String
    column category : String
    column duration : String
    column video_url : String
    column image_url : String
    column featured : Bool
  end
end
