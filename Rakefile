# frozen_string_literal: true

require "bundler/setup"
require "bundler/gem_tasks"
require "rake/testtask"

Rake::TestTask.new(:test) do |t|
  t.libs << "test"
  t.libs << "lib"
  t.test_files = FileList["test/**/*_test.rb"]
  t.warning = false
end

desc "Build the JavaScript that ships inside the gem"
task :javascript do
  sh "yarn install --frozen-lockfile"
  sh "yarn build"
end

task build: :javascript

require "rubocop/rake_task"

RuboCop::RakeTask.new

task default: %i[test rubocop]
