class Home::Index < BrowserAction
  include Auth::AllowGuests

  get "/" do
    if current_user?
      redirect Me::Show
    else
      # Fetch featured courses for the welcome page
      courses = CourseQuery.new.featured(true).created_at.desc_order
      html Home::IndexPage, courses: courses
    end
  end
end
