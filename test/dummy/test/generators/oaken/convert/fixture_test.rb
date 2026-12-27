require "test_helper"
require "generators/oaken/convert/fixtures_generator"

class Oaken::Convert::FixtureTest < ActiveSupport::TestCase
  test "render keeps array, nil, boolean and number values" do
    fixture = Oaken::Convert::Fixture.new("users", "kasper", { "tags" => ["admin", 1], "phone" => nil, "settings" => { "beta" => false, "dark" => true, "zoom" => 1.5 } })

    assert_equal 'users.create :kasper, tags: ["admin", 1], phone: nil, settings: { beta: false, dark: true, zoom: 1.5 }', fixture.render.strip
  end

  test "render escapes strings" do
    fixture = Oaken::Convert::Fixture.new("users", "kasper", { "bio" => 'Likes "real" #{coffee}' })

    assert_equal 'users.create :kasper, bio: "Likes \\"real\\" \\#{coffee}"', fixture.render.strip
  end
end
