require "test_helper"

class PostingTransfersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get posting_transfers_index_url
    assert_response :success
  end

  test "should get show" do
    get posting_transfers_show_url
    assert_response :success
  end

  test "should get new" do
    get posting_transfers_new_url
    assert_response :success
  end

  test "should get create" do
    get posting_transfers_create_url
    assert_response :success
  end

  test "should get edit" do
    get posting_transfers_edit_url
    assert_response :success
  end

  test "should get update" do
    get posting_transfers_update_url
    assert_response :success
  end

  test "should get destroy" do
    get posting_transfers_destroy_url
    assert_response :success
  end
end
