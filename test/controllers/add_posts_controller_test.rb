require "test_helper"

class AddPostsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get add_posts_index_url
    assert_response :success
  end

  test "should get show" do
    get add_posts_show_url
    assert_response :success
  end

  test "should get new" do
    get add_posts_new_url
    assert_response :success
  end

  test "should get create" do
    get add_posts_create_url
    assert_response :success
  end

  test "should get edit" do
    get add_posts_edit_url
    assert_response :success
  end

  test "should get update" do
    get add_posts_update_url
    assert_response :success
  end

  test "should get destroy" do
    get add_posts_destroy_url
    assert_response :success
  end
end
