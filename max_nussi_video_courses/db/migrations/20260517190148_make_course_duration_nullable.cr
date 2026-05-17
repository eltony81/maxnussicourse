class MakeCourseDurationNullable::V20260517190148 < Avram::Migrator::Migration::V1
  def migrate
    make_optional table_for(Course), :duration
  end

  def rollback
    make_required table_for(Course), :duration
  end
end
