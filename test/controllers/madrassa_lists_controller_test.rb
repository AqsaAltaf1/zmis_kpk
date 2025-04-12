require "test_helper"

class MadrassaListsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get madrassa_lists_index_url
    assert_response :success
  end

  test "should get show" do
    get madrassa_lists_show_url
    assert_response :success
  end

  test "should get new" do
    get madrassa_lists_new_url
    assert_response :success
  end

  test "should get create" do
    get madrassa_lists_create_url
    assert_response :success
  end

  test "should get edit" do
    get madrassa_lists_edit_url
    assert_response :success
  end

  test "should get update" do
    get madrassa_lists_update_url
    assert_response :success
  end

  test "should get destroy" do
    get madrassa_lists_destroy_url
    assert_response :success
  end
end
