require "test_helper"

class OrphansControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get orphans_index_url
    assert_response :success
  end

  test "should get show" do
    get orphans_show_url
    assert_response :success
  end

  test "should get new" do
    get orphans_new_url
    assert_response :success
  end

  test "should get create" do
    get orphans_create_url
    assert_response :success
  end

  test "should get edit" do
    get orphans_edit_url
    assert_response :success
  end

  test "should get update" do
    get orphans_update_url
    assert_response :success
  end

  test "should get destroy" do
    get orphans_destroy_url
    assert_response :success
  end
end
