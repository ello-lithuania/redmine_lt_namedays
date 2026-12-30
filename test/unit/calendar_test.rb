# frozen_string_literal: true

require File.expand_path('../../../../test/test_helper', __dir__)

class CalendarTest < ActiveSupport::TestCase
  Calendar = RedmineLtNamedays::Calendar

  def test_every_day_of_a_leap_year_has_names
    (Date.new(2028, 1, 1)..Date.new(2028, 12, 31)).each { |date| assert Calendar.names(date).any?, date.to_s }
    assert_equal 366, Calendar.days.size
  end

  def test_midsummer
    names = Calendar.names(Date.new(2027, 6, 24))
    assert_includes names, 'Jonas'
    assert_includes names, 'Janina'
  end

  def test_celebrating_uses_the_first_word_of_the_first_name
    users = [User.new(:firstname => 'jonas Petras'), User.new(:firstname => 'Jonaitis'), User.new(:firstname => 'JANINA')]
    assert_equal [users[0], users[2]], Calendar.celebrating(Date.new(2027, 6, 24), users)
  end
end
