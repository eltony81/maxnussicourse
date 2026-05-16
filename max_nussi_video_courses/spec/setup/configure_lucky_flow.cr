# For more detailed documentation, visit
# https://luckyframework.org/guides/testing/html-and-interactivity

LuckyFlow.configure do |settings|
  settings.stop_retrying_after = 200.milliseconds
  settings.base_uri = Lucky::RouteHelper.settings.base_uri
end

LuckyFlow::Registry.register :webless do
  LuckyFlow::Webless::Driver.new(AppServer.new.middleware)
end

LuckyFlow.default_driver = "webless"

LuckyFlow::Spec.setup
