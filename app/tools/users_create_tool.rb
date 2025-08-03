# frozen_string_literal: true

class UsersCreateTool < ApplicationTool
  description "Create a user"

  arguments do
    required(:name).filled(:string).description("Name of the user")
    required(:email).filled(:string).description("Email of the user")
    required(:age).filled(:integer).description("Age of the user")
  end

  def call(name:, email:, age:)
    user = User.create!(name: name, email: email, age: age)

    "User created: #{user.inspect}"
  end
end
