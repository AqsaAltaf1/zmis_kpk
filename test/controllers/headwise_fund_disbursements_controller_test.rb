require "test_helper"

class HeadwiseFundDisbursementsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get headwise_fund_disbursements_index_url
    assert_response :success
  end

  test "should get show" do
    get headwise_fund_disbursements_show_url
    assert_response :success
  end

  test "should get new" do
    get headwise_fund_disbursements_new_url
    assert_response :success
  end

  test "should get create" do
    get headwise_fund_disbursements_create_url
    assert_response :success
  end

  test "should get edit" do
    get headwise_fund_disbursements_edit_url
    assert_response :success
  end

  test "should get update" do
    get headwise_fund_disbursements_update_url
    assert_response :success
  end

  test "should get destroy" do
    get headwise_fund_disbursements_destroy_url
    assert_response :success
  end
end
