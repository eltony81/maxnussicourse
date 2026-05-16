Lucky::ErrorHandler.configure do |settings|
  # Set this to 'true' if you want to see detailed error pages with stack traces.
  # For security reasons, it's better to keep this 'false' so sensitive
  # information (headers, params, etc.) is not leaked to users.
  settings.show_debug_output = false
end
