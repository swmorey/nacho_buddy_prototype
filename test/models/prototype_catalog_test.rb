require "test_helper"

class PrototypeCatalogTest < ActiveSupport::TestCase
  test "uses a curated wireframe-style username pool" do
    assert_equal 30, PrototypeCatalog.usernames.length
    assert_includes PrototypeCatalog.usernames, "@spicy_dude"
    assert_includes PrototypeCatalog.usernames, "@jalapeno_business"
  end

  test "reroll excludes the current username when possible" do
    current = "@spicy_dude"
    results = Array.new(20) { PrototypeCatalog.random_username(excluding: current) }.uniq

    assert_not_includes results, current
    assert results.all? { |name| PrototypeCatalog.usernames.include?(name) }
  end
end
