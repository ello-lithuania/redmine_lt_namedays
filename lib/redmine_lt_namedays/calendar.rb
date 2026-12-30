# frozen_string_literal: true

require 'yaml'

module RedmineLtNamedays
  # Lithuanian name days by calendar day.
  module Calendar
    FILE = File.expand_path('../../config/namedays.yml', __dir__)

    def self.days
      @days ||= YAML.safe_load(File.read(FILE, :encoding => 'UTF-8')).transform_values { |names| names.split.freeze }.freeze
    end

    def self.names(date)
      days[date.strftime('%m-%d')] || []
    end

    # Members celebrating on the date, matched by first name.
    def self.celebrating(date, users)
      today = names(date).map { |name| name.unicode_normalize.downcase }
      users.select { |user| today.include?(user.firstname.to_s.split.first.to_s.unicode_normalize.downcase) }
    end
  end
end
