# frozen_string_literal: true

Redmine::Plugin.register :redmine_lt_namedays do
  name 'Lithuanian name days'
  author 'dovanasuvardu.lt'
  author_url 'https://dovanasuvardu.lt/'
  description 'Adds a "My page" block with the Lithuanian name days of today and the next days.'
  version '1.0.0'
  url 'https://github.com/ello-lithuania/redmine_lt_namedays'
  requires_redmine version_or_higher: '5.1.0'
end
