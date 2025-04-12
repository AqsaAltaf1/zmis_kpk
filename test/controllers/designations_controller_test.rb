require "test_helper"

class DesignationsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get designations_index_url
    assert_response :success
  end

  test "should get show" do
    get designations_show_url
    assert_response :success
  end

  test "should get new" do
    get designations_new_url
    assert_response :success
  end

  test "should get create" do
    get designations_create_url
    assert_response :success
  end

  test "should get edit" do
    get designations_edit_url
    assert_response :success
  end

  test "should get update" do
    get designations_update_url
    assert_response :success
  end

  test "should get destroy" do
    get designations_destroy_url
    assert_response :success
  end
end
