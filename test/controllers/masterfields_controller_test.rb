require "test_helper"

class MasterfieldsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get masterfields_index_url
    assert_response :success
  end

  test "should get show" do
    get masterfields_show_url
    assert_response :success
  end

  test "should get new" do
    get masterfields_new_url
    assert_response :success
  end

  test "should get create" do
    get masterfields_create_url
    assert_response :success
  end

  test "should get edit" do
    get masterfields_edit_url
    assert_response :success
  end

  test "should get update" do
    get masterfields_update_url
    assert_response :success
  end

  test "should get destroy" do
    get masterfields_destroy_url
    assert_response :success
  end
end
