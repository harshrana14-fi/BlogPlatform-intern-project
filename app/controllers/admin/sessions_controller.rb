module Admin
  class SessionsController < ApplicationController
    skip_before_action :require_admin, only: [ :new, :create, :destroy ]
    layout false, only: [ :new ]  # ✅ Disable layout just for the login page

    def new; end

    def create
      if params[:username] == "admin" && params[:password] == "password123"
        session[:admin_logged_in] = true
        redirect_to admin_posts_path, notice: "Logged in"
      else
        flash.now[:alert] = "Invalid credentials"
        render :new
      end
    end

    def destroy
      session[:admin_logged_in] = nil
      reset_session
      redirect_to admin_login_path, notice: "Logged out"
    end
  end
end
