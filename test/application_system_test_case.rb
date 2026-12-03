require "test_helper"
require "system_support/clear_storage_without_wildcard_origin"

Capybara.enable_aria_label = true

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  include LoginSupport::System

  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end
