require "test_helper"

class MaMustahiqeensControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get ma_mustahiqeens_index_url
    assert_response :success
  end

  test "should get show" do
    get ma_mustahiqeens_show_url
    assert_response :success
  end

  test "should get new" do
    get ma_mustahiqeens_new_url
    assert_response :success
  end

  test "should get create" do
    get ma_mustahiqeens_create_url
    assert_response :success
  end

  test "should get edit" do
    get ma_mustahiqeens_edit_url
    assert_response :success
  end

  test "should get update" do
    get ma_mustahiqeens_update_url
    assert_response :success
  end

  test "should get destroy" do
    get ma_mustahiqeens_destroy_url
    assert_response :success
  end
end
