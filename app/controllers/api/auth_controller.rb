class Api::AuthController < ApplicationController

  before_action :authenticate_user, only: [:profile]
  skip_before_action :verify_authenticity_token, only: [:login, :register]

  def register
    user = User.new(user_params)

    if user.save
      token = JwtHelper.encode(user_id: user.id)
      render json: { user: user, token: token }, status: :created
    else
      render json: { error: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def login
    user = User.find_by(email: params[:email])

    if user && user.authenticate(params[:password])
      token = JwtHelper.encode(user_id: user.id)
      render json: { token: token }, status: :ok
    else
      render json: { error: 'Invalid email or password' }, status: :unauthorized
    end
  end

  def profile
    render json: { 
      user: {
        first_name: @current_user.first_name,
        last_name: @current_user.last_name,
        email: @current_user.email,
        username: @current_user.username
      }
    }, status: :ok
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :username, :first_name, :last_name)
  end

  def authenticate_user
    header = request.headers['Authorization']
    token = header.split(' ').last if header

    decoded = JwtHelper.decode(token)
    @current_user = User.find_by(id: decoded[:user_id]) if decoded

    render json: { error: 'Unauthorized' }, status: :unauthorized unless @current_user
  end
end
