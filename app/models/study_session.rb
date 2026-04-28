class StudySession
  attr_reader :id, :task, :starts_at, :ends_at, :status

  def initialize(id:, task:, starts_at:, ends_at:, status: 'planned')
    @id = id
    @task = task
    @starts_at = starts_at
    @ends_at = ends_at
    @status = status
  end

  def duration_hours
    ((ends_at - starts_at) / 1.hour).round(1)
  end
end
