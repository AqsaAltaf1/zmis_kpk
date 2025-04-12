require "test_helper"

class MustahiqeensControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get mustahiqeens_index_url
    assert_response :success
  end

  test "should get show" do
    get mustahiqeens_show_url
    assert_response :success
  end

  test "should get new" do
    get mustahiqeens_new_url
    assert_response :success
  end

  test "should get create" do
    get mustahiqeens_create_url
    assert_response :success
  end

  test "should get edit" do
    get mustahiqeens_edit_url
    assert_response :success
  end

  test "should get update" do
    get mustahiqeens_update_url
    assert_response :success
  end

  test "should get destroy" do
    get mustahiqeens_destroy_url
    assert_response :success
  end
end
