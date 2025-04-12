require "test_helper"

class SecUsersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get sec_users_index_url
    assert_response :success
  end

  test "should get show" do
    get sec_users_show_url
    assert_response :success
  end

  test "should get new" do
    get sec_users_new_url
    assert_response :success
  end

  test "should get create" do
    get sec_users_create_url
    assert_response :success
  end

  test "should get edit" do
    get sec_users_edit_url
    assert_response :success
  end

  test "should get update" do
    get sec_users_update_url
    assert_response :success
  end

  test "should get destroy" do
    get sec_users_destroy_url
    assert_response :success
  end
end
