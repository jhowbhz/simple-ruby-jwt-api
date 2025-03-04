require 'jwt'

module JwtHelper

  # get from .env file or Rails credentials
  SECRET_KEY = ENV['SECRET_KEY'] || Rails.application.credentials.secret_key_base

  if SECRET_KEY.nil? || SECRET_KEY.empty?
    raise "SECRET_KEY is missing from environment variables or credentials"
  end

  def self.encode(payload, exp = 24.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, SECRET_KEY)
  end

  def self.decode(token)
    body, = JWT.decode(token, SECRET_KEY)
    HashWithIndifferentAccess.new(body)
  rescue JWT::DecodeError => e
    Rails.logger.error("JWT Decode Error: #{e.message}")
    nil
  end
end
