class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  include Pagy::Method

  before_action :authenticate_user!
  before_action :set_paper_trail_whodunnit
  before_action :enforce_admin_for_destroy, if: -> { action_name == "destroy" }
  before_action :configure_permitted_parameters, if: :devise_controller?

  helper_method :can_view_resource?, :can_create_resource?, :can_edit_resource?, :can_delete_resource?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: %i[email password password_confirmation])
    devise_parameter_sanitizer.permit(:account_update, keys: %i[email password password_confirmation current_password])
  end

  private

  def enforce_admin_for_destroy
    unless current_user&.admin?
      redirect_to root_path, alert: "Access denied. Only admins can delete records."
    end
  end

  def require_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: "Access denied. Admin privileges required."
    end
  end

  def require_teacher_or_admin!
    unless current_user&.teacher? || current_user&.admin?
      redirect_to root_path, alert: "Access denied. Teacher or Admin privileges required."
    end
  end

  def can_view_resource?(resource)
    return false unless current_user
    return true if current_user.admin?

    case resource.to_sym
    when :teacher
      false
    when :student
      current_user.teacher?
    when :department, :laboratory, :subject, :section, :classlist
      true
    else
      false
    end
  end

  def can_create_resource?(resource)
    return false unless current_user
    return true if current_user.admin?

    case resource.to_sym
    when :section
      current_user.teacher?
    when :classlist
      current_user.teacher? || current_user.student?
    else
      false
    end
  end

  def can_edit_resource?(resource)
    return false unless current_user
    return true if current_user.admin?

    case resource.to_sym
    when :student, :section, :classlist
      current_user.teacher?
    else
      false
    end
  end

  def can_delete_resource?(_resource = nil)
    current_user&.admin?
  end
end