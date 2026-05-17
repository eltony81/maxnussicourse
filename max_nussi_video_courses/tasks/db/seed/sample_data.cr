class Seed::SampleData < LuckyTask::Task
  summary "Seed the database with sample courses"

  def help_message
    <<-TEXT
    #{summary}

    Run this task to populate the database with the example guitar and bass courses.
    TEXT
  end

  def call
    CourseQuery.new.delete
    UserQuery.new.email("admin@example.com").delete

    # Create admin user
    User::SaveOperation.create!(
      email: "admin@example.com",
      encrypted_password: Authentic.generate_encrypted_password("password"),
      admin: true
    )
    puts "Admin user created: admin@example.com / password"

    create_course(
      title: "Blues Lead Guitar",
      description: "Master the pentatonic scale and blues phrasing with these essential lead techniques.",
      category: "Guitar",
      duration: "08:45:00",
      image_url: "https://images.unsplash.com/photo-1510915361894-db8b60106cb1?q=80&w=800&auto=format&fit=crop",
      video_url: "https://example.com/videos/blues-guitar",
      featured: true
    )

    create_course(
      title: "Funk Bass Essentials",
      description: "Learn how to hold down the groove with syncopated funk rhythms and ghost notes.",
      category: "Bass",
      duration: "12:20:00",
      image_url: "https://images.unsplash.com/photo-1541689592655-f5f52825a3b8?q=80&w=800&auto=format&fit=crop",
      video_url: "https://example.com/videos/funk-bass",
      featured: true
    )

    create_course(
      title: "Acoustic Fingerstyle",
      description: "A comprehensive guide to fingerstyle guitar, from basic patterns to complex arrangements.",
      category: "Guitar",
      duration: "06:15:00",
      image_url: "https://images.unsplash.com/photo-1550985616-10810253b84d?q=80&w=800&auto=format&fit=crop",
      video_url: "https://example.com/videos/acoustic-fingerstyle",
      featured: true
    )

    create_course(
      title: "Slap Bass Masterclass",
      description: "Take your bass playing to the next level with advanced thumb and pop techniques.",
      category: "Bass",
      duration: "05:30:00",
      image_url: "https://images.unsplash.com/photo-1593113598332-cd288d649433?q=80&w=800&auto=format&fit=crop",
      video_url: "https://example.com/videos/slap-bass",
      featured: true
    )

    create_course(
      title: "Metal Riffing Techniques",
      description: "Build speed and precision with heavy metal riffing, palm muting, and down-picking.",
      category: "Guitar",
      duration: "09:40:00",
      image_url: "https://images.unsplash.com/photo-1564186763535-ebb21ef5277f?q=80&w=800&auto=format&fit=crop",
      video_url: "https://example.com/videos/metal-guitar",
      featured: true
    )

    create_course(
      title: "Jazz Bass Grooves",
      description: "Explore walking basslines and jazz harmony in this deep dive into jazz performance.",
      category: "Bass",
      duration: "07:10:00",
      image_url: "https://images.unsplash.com/photo-1541689592655-f5f52825a3b8?q=80&w=800&auto=format&fit=crop",
      video_url: "https://example.com/videos/jazz-bass",
      featured: true
    )

    puts "Sample courses created successfully!"
  end

  private def create_course(title, description, category, duration, image_url, video_url, featured)
    course = SaveCourse.create!(
      title: title,
      description: description,
      category: category,
      duration: duration,
      image_url: image_url,
      video_url: video_url,
      featured: featured
    )

    # Add sample lessons
    3.times do |i|
      SaveLesson.create!(
        title: "Lesson #{i + 1} for #{title}",
        video_url: "https://example.com/lessons/#{course.id}/#{i}",
        position: i + 1,
        course_id: course.id
      )
    end
  end
end
