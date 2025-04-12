require "test_helper"

class PzaAdminsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get pza_admins_index_url
    assert_response :success
  end

  test "should get show" do
    get pza_admins_show_url
    assert_response :success
  end

  test "should get new" do
    get pza_admins_new_url
    assert_response :success
  end

  test "should get create" do
    get pza_admins_create_url
    assert_response :success
  end

  test "should get edit" do
    get pza_admins_edit_url
    assert_response :success
  end

  test "should get update" do
    get pza_admins_update_url
    assert_response :success
  end

  test "should get destroy" do
    get pza_admins_destroy_url
    assert_response :success
  end
end
