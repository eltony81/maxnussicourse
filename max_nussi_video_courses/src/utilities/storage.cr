class Storage
  def self.client
    Awscr::S3::Client.new(
      region: ENV["S3_REGION"]? || "auto",
      aws_access_key: ENV["S3_KEY"]? || "",
      aws_secret_key: ENV["S3_SECRET"]? || "",
      endpoint: ENV["S3_ENDPOINT"]?
    )
  end

  def self.upload(file : Lucky::UploadedFile) : String
    bucket = ENV["S3_BUCKET"]
    # Generate a unique filename
    extension = File.extname(file.filename)
    filename = "#{UUID.random}#{extension}"
    
    # Upload to S3
    File.open(file.path, "r") do |f|
      client.put_object(bucket, filename, f)
    end

    # Return the URL that the browser can reach
    if public_endpoint = ENV["S3_PUBLIC_ENDPOINT"]?
      "#{public_endpoint}/#{bucket}/#{filename}"
    elsif endpoint = ENV["S3_ENDPOINT"]?
      "#{endpoint}/#{bucket}/#{filename}"
    else
      "https://#{bucket}.r2.cloudflarestorage.com/#{filename}"
    end
  end
end
