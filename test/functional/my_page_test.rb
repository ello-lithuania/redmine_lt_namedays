# frozen_string_literal: true

require File.expand_path('../../../../test/test_helper', __dir__)

class LtNamedaysMyPageTest < Redmine::ControllerTest
  tests MyController
  fixtures :all

  def test_block_shows_three_days_and_the_colleague
    User.find(3).update_columns(:firstname => 'Jonas')
    User.any_instance.stubs(:today).returns(Date.new(2027, 6, 24))
    preference = User.find(2).pref
    preference.my_page_layout = { 'top' => ['lt_namedays'] }
    preference.save!
    @request.session[:user_id] = 2

    get :page

    assert_response :success
    assert_select '#block-lt_namedays' do
      assert_select 'dt', 3
      assert_select 'dd', :text => /Janina/
      assert_select 'a.user', :text => /Jonas/, :count => 1
    end
  end
end
