class Admin::Users::Index < BrowserAction
  include Auth::RequireAdmin

  get "/admin/users" do
    users = UserQuery.new
      .preload_enrollments(EnrollmentQuery.new.preload_course)
      .created_at.desc_order
    html IndexPage, users: users
  end
end

class Admin::Users::Unenroll < BrowserAction
  include Auth::RequireAdmin

  delete "/admin/users/:user_id/enrollments/:enrollment_id" do
    enrollment = EnrollmentQuery.new.user_id(user_id.to_i64).id(enrollment_id.to_i64).first
    DeleteEnrollment.delete(enrollment) do |_operation, _deleted|
      flash.success = "Course unassigned"
      redirect to: Index
    end
  end
end

class Admin::Users::Block < BrowserAction
  include Auth::RequireAdmin

  post "/admin/users/:user_id/block" do
    user = UserQuery.find(user_id)
    User::UpdateStatus.new(user).block
    flash.success = "User blocked"
    redirect to: Index
  end
end

class Admin::Users::Unblock < BrowserAction
  include Auth::RequireAdmin

  post "/admin/users/:user_id/unblock" do
    user = UserQuery.find(user_id)
    User::UpdateStatus.new(user).unblock
    flash.success = "User enabled"
    redirect to: Index
  end
end

class Admin::Users::Enroll < BrowserAction
  include Auth::RequireAdmin

  post "/admin/users/:user_id/enroll" do
    course_id = params.get(:course_id).to_i64
    SaveEnrollment.create(user_id: user_id.to_i64, course_id: course_id) do |operation, enrollment|
      if enrollment
        flash.success = "Course assigned"
      else
        flash.failure = "Could not assign course (user might already be enrolled)"
      end
      redirect to: Index
    end
  end
end
