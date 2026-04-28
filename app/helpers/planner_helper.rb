module PlannerHelper
  def priority_badge(priority)
    case priority
    when 'high' then 'priority-high'
    when 'medium' then 'priority-medium'
    else 'priority-low'
    end
  end

  def session_status_badge(status)
    status == 'done' ? 'status-done' : 'status-planned'
  end
end
