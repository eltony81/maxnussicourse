# Music Course Data Modeling

This reference provides the necessary Lucky/Avram structures for granular lesson-based progress tracking.

## 1. Migrations

### Create Lessons
```crystal
# lucky gen.migration CreateLessons
class CreateLessons::VXXXXXXXXXXXXX < Avram::Migrator::Migration::V1
  def migrate
    create table_for(Lesson) do
      primary_key id : Int64
      add_timestamps
      add title : String
      add video_url : String
      add position : Int32 # For ordering
      add_belongs_to course : Course, on_delete: :cascade
    end
  end

  def rollback
    drop table_for(Lesson)
  end
end
```

### Create LessonCompletions
```crystal
# lucky gen.migration CreateLessonCompletions
class CreateLessonCompletions::VXXXXXXXXXXXXX < Avram::Migrator::Migration::V1
  def migrate
    create table_for(LessonCompletion) do
      primary_key id : Int64
      add_timestamps
      add_belongs_to user : User, on_delete: :cascade
      add_belongs_to lesson : Lesson, on_delete: :cascade
    end
    
    create_index table_for(LessonCompletion), [:user_id, :lesson_id], unique: true
  end

  def rollback
    drop table_for(LessonCompletion)
  end
end
```

## 2. Models

### Lesson
```crystal
class Lesson < BaseModel
  table do
    column title : String
    column video_url : String
    column position : Int32
    belongs_to course : Course
    has_many lesson_completions : LessonCompletion
  end
end
```

### LessonCompletion
```crystal
class LessonCompletion < BaseModel
  table do
    belongs_to user : User
    belongs_to lesson : Lesson
  end
end
```

## 3. Progress Calculation

Add this to `Enrollment` or a specialized service:

```crystal
def progress_percentage(user : User, course : Course) : Int32
  total_lessons = LessonQuery.new.course_id(course.id).count
  return 0 if total_lessons == 0
  
  completed_lessons = LessonCompletionQuery.new
    .user_id(user.id)
    .join_lessons
    .where_lessons(course_id: course.id)
    .count
    
  ((completed_lessons.to_f / total_lessons) * 100).to_i
end
```
