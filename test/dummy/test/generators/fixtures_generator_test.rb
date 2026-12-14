# frozen_string_literal: true

require "test_helper"
require "rails/generators/test_case"
require "generators/oaken/convert/fixtures_generator"

class Oaken::Convert::FixturesGeneratorTest < Rails::Generators::TestCase
  tests Oaken::Convert::FixturesGenerator
  destination File.expand_path("../../tmp/generators", __dir__)
  setup :prepare_destination

  test "seeds.rb is prepended with calls that Oaken provides" do
    in_destination do
      FileUtils.mkdir_p "test/fixtures/menu"
      File.write "test/fixtures/users.yml", "kasper:\n  name: Kasper\n"
      File.write "test/fixtures/menu/items.yml", "soda:\n  name: Soda\n"
      FileUtils.mkdir_p "db"
      File.write "db/seeds.rb", "# existing\n"

      run_generator %w[--root-model=User]

      seeds = File.read "db/seeds.rb"
      assert_match(/^Oaken\.register Menu::Item$/, seeds)
      assert_match(/^Oaken\.seed :users, :data$/, seeds)
      assert_no_match(/Oaken\.prepare/, seeds)
      assert_includes seeds, "# existing"

      assert_respond_to Oaken, :register
      assert_respond_to Oaken, :seed
    end
  end

  private
    def in_destination(&block) = Dir.chdir(destination_root, &block)
end
