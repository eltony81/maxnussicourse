# If we're using webless, we don't need to start a real server.
# But since start_app_server.cr is always required, we can just comment it out
# or make it conditional.
#
# If you ever switch back to a driver that needs a real server (like Chrome),
# you'll need to uncomment this.

# app_server = AppServer.new
#
# spawn do
#   app_server.listen
# end
#
# LuckyFlow.wait_for_server
# Spec.after_suite do
#   LuckyFlow.shutdown
#   app_server.close
# end
