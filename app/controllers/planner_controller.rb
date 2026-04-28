class PlannerController < ApplicationController
  def index
    @subjects = Subject.default_subjects
    @tasks = Task.sample_tasks
    @availability_slots = AvailabilitySlot.weekly_defaults
    @sessions = StudyPlanBuilder.new(tasks: @tasks, availability_slots: @availability_slots).build
    @completion = session_completion_stats(@sessions)
  end

  def generate_schedule
    redirect_to planner_path, notice: 'Schedule regenerated using due dates and priority rules.'
  end

  def toggle_session
    redirect_to planner_path, notice: "Session ##{params[:id]} toggled. (Persistence requires DB-backed models.)"
  end

  private

  def session_completion_stats(sessions)
    completed = sessions.count { |session| session.status == 'done' }
    total = sessions.size
    percentage = total.zero? ? 0 : ((completed.to_f / total) * 100).round

    {
      completed: completed,
      total: total,
      percentage: percentage
    }
  end
end
