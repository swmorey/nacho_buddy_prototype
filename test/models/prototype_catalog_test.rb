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

  test "area code queries resolve to regions with substantial feed inventory" do
    chicago_region = PrototypeCatalog.region_for_query("312")
    atlanta_region = PrototypeCatalog.region_for_query("404")

    assert_equal "Chicago", chicago_region[:key]
    assert_equal "Atlanta", atlanta_region[:key]
    assert_operator PrototypeCatalog.feed_items_for("312").length, :>=, 20
    assert_operator PrototypeCatalog.feed_items_for("404").length, :>=, 20
  end

  test "venue details can be resolved from the selected region" do
    venue = PrototypeCatalog.venue_details("Austin", "Hotel Cantina")

    assert_equal "401 Congress Ave, Austin, TX", venue[:address]
  end
end
