module Admin
  class ApplicationController < ActionController::Base
    layout "admin" # Optional: use a separate admin layout
    before_action :require_admin

    private

    def require_admin
      unless session[:admin_logged_in]
        redirect_to admin_login_path, alert: "Not authorized"
      end
    end
  end
end
