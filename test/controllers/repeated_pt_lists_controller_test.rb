require "test_helper"

class RepeatedPtListsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get repeated_pt_lists_index_url
    assert_response :success
  end

  test "should get show" do
    get repeated_pt_lists_show_url
    assert_response :success
  end

  test "should get new" do
    get repeated_pt_lists_new_url
    assert_response :success
  end

  test "should get create" do
    get repeated_pt_lists_create_url
    assert_response :success
  end

  test "should get edit" do
    get repeated_pt_lists_edit_url
    assert_response :success
  end

  test "should get update" do
    get repeated_pt_lists_update_url
    assert_response :success
  end

  test "should get destroy" do
    get repeated_pt_lists_destroy_url
    assert_response :success
  end
end
