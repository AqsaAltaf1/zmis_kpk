require "test_helper"

class PzfDisbursementsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get pzf_disbursements_index_url
    assert_response :success
  end

  test "should get show" do
    get pzf_disbursements_show_url
    assert_response :success
  end

  test "should get new" do
    get pzf_disbursements_new_url
    assert_response :success
  end

  test "should get create" do
    get pzf_disbursements_create_url
    assert_response :success
  end

  test "should get edit" do
    get pzf_disbursements_edit_url
    assert_response :success
  end

  test "should get update" do
    get pzf_disbursements_update_url
    assert_response :success
  end

  test "should get destroy" do
    get pzf_disbursements_destroy_url
    assert_response :success
  end
end
