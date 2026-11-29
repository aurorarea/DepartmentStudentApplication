module ApplicationHelper
  def sidebar_link(label, path, controller)
    css = "nav-link text-white"
    css += " active" if controller_name == controller

    link_to label, path, class: css
  end

  def authorized_action_button(label, path, allowed:, method: nil, active_class: "btn btn-sm btn-success rounded-pill px-3", data: {})
    if allowed
      if method
        button_to label, path, method: method, class: active_class, data: data
      else
        link_to label, path, class: active_class, data: data
      end
    else
      content_tag :button, label,
                  type: "button",
                  class: "btn btn-sm btn-secondary rounded-pill px-3 opacity-50",
                  style: "background-color: #9ca3af; border-color: #9ca3af; color: #ffffff; cursor: not-allowed;",
                  disabled: true,
                  aria: { disabled: true },
                  title: "Restricted for your role"
    end
  end

  def authorized_nav_link(label, path, icon_class:, allowed:)
    if allowed
      active = current_page?(path)
      link_to path,
              class: "nav-link text-white rounded d-flex align-items-center gap-2 #{'active' if active}",
              style: (active ? "background-color: #15370D; border-left: 3px solid #E5CD82;" : "") do
        concat content_tag(:i, "", class: "#{icon_class} text-white-50")
        concat content_tag(:span, label)
      end
    else
      content_tag :span,
                  class: "nav-link rounded d-flex align-items-center gap-2 opacity-50",
                  style: "color: #9ca3af; cursor: not-allowed;",
                  title: "Restricted for your role" do
        concat content_tag(:i, "", class: icon_class)
        concat content_tag(:span, label)
      end
    end
  end
end