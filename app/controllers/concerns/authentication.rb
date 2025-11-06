module Authentication
  extend ActiveSupport::Concern

  included do
    before_action :require_authentication
    helper_method :authenticated?, :admin?
  end

  class_methods do
    def allow_unauthenticated_access(**options)
      skip_before_action :require_authentication, **options
    end

    def only_unauthenticated_access(**options)
      skip_before_action :require_authentication, **options
      before_action :require_unauthenticated, **options
    end

    def only_admin(**options)
      before_action :require_admin, **options
    end
  end

  private
    def admin?
      resume_session&.user.admin
    end

    def require_admin
      !admin? && redirect_to(root_path)
    end

    def authenticated?
      resume_session
    end

    def require_authentication
      resume_session || request_authentication
    end

    def require_unauthenticated
      if authenticated?
        redirect_to(root_path)
      end
    end

    def resume_session
      Current.session ||= find_session_by_cookie
    end

    def find_session_by_cookie
      Session.find_by(id: cookies.encrypted[:golib]) if cookies.encrypted[:golib]
    end

    def request_authentication
      session[:return_to_after_authenticating] = request.url
      redirect_to login_path
    end

    def after_authentication_url
      session.delete(:return_to_after_authenticating) || root_url
    end

    def start_new_session_for(user)
      user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip).tap do |session|
        Current.session = session
        cookies.encrypted.permanent[:golib] = { value: session.id, httponly: true, same_site: :lax }
      end
    end

    def terminate_session
      Current.session.destroy
      cookies.delete(:golib)
    end
end
