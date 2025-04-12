require "test_helper"

class LzcListsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get lzc_lists_index_url
    assert_response :success
  end

  test "should get show" do
    get lzc_lists_show_url
    assert_response :success
  end

  test "should get new" do
    get lzc_lists_new_url
    assert_response :success
  end

  test "should get create" do
    get lzc_lists_create_url
    assert_response :success
  end

  test "should get edit" do
    get lzc_lists_edit_url
    assert_response :success
  end

  test "should get update" do
    get lzc_lists_update_url
    assert_response :success
  end

  test "should get destroy" do
    get lzc_lists_destroy_url
    assert_response :success
  end
end
