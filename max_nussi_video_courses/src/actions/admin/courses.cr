class Admin::Courses::Index < BrowserAction
  include Auth::RequireAdmin # In a real app, this would be restricted to admins

  get "/admin/courses" do
    html IndexPage, courses: CourseQuery.new.created_at.desc_order
  end
end

class Admin::Courses::New < BrowserAction
  include Auth::RequireAdmin

  get "/admin/courses/new" do
    html NewPage, operation: SaveCourse.new
  end
end

class Admin::Courses::Create < BrowserAction
  include Auth::RequireAdmin

  post "/admin/courses" do
    SaveCourse.create(params) do |operation, course|
      if course
        flash.success = "Course created"
        redirect to: Index
      else
        html NewPage, operation: operation
      end
    end
  end
end

class Admin::Courses::Edit < BrowserAction
  include Auth::RequireAdmin

  get "/admin/courses/:course_id/edit" do
    course = CourseQuery.find(course_id)
    html EditPage, operation: SaveCourse.new(course), course: course
  end
end

class Admin::Courses::Update < BrowserAction
  include Auth::RequireAdmin

  patch "/admin/courses/:course_id" do
    course = CourseQuery.find(course_id)
    SaveCourse.update(course, params) do |operation, updated_course|
      if updated_course
        flash.success = "Course updated"
        redirect to: Index
      else
        html EditPage, operation: operation, course: course
      end
    end
  end
end

class Admin::Courses::Delete < BrowserAction
  include Auth::RequireAdmin

  delete "/admin/courses/:course_id" do
    CourseQuery.find(course_id).delete
    flash.success = "Course deleted"
    redirect to: Index
  end
end
