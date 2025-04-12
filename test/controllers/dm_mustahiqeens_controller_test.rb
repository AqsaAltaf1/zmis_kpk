require "test_helper"

class DmMustahiqeensControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get dm_mustahiqeens_index_url
    assert_response :success
  end

  test "should get show" do
    get dm_mustahiqeens_show_url
    assert_response :success
  end

  test "should get new" do
    get dm_mustahiqeens_new_url
    assert_response :success
  end

  test "should get create" do
    get dm_mustahiqeens_create_url
    assert_response :success
  end

  test "should get edit" do
    get dm_mustahiqeens_edit_url
    assert_response :success
  end

  test "should get update" do
    get dm_mustahiqeens_update_url
    assert_response :success
  end

  test "should get destroy" do
    get dm_mustahiqeens_destroy_url
    assert_response :success
  end
end
