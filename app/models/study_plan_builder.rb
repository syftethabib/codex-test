class StudyPlanBuilder
  SESSION_CHUNK_HOURS = 1

  def initialize(tasks:, availability_slots:)
    @tasks = tasks
    @availability_slots = availability_slots
  end

  def build
    remaining = build_task_queue
    sessions = []
    slot_times.each_with_index do |slot_start, slot_index|
      available_chunks = @availability_slots[slot_index].duration_hours

      while available_chunks.positive? && remaining.any?
        task = remaining.first
        session_end = slot_start + SESSION_CHUNK_HOURS.hours

        sessions << StudySession.new(
          id: sessions.length + 1,
          task: task[:task],
          starts_at: slot_start,
          ends_at: session_end,
          status: default_status_for(task[:task])
        )

        slot_start = session_end
        task[:remaining_chunks] -= 1
        available_chunks -= 1

        remaining.shift if task[:remaining_chunks].zero?
      end
    end

    sessions
  end

  private

  def build_task_queue
    @tasks
      .sort_by { |task| [task.due_timestamp, -task.priority_score] }
      .map do |task|
        {
          task: task,
          remaining_chunks: task.estimated_hours
        }
      end
  end

  def slot_times
    monday = Date.current.beginning_of_week(:monday)

    @availability_slots.map.with_index do |slot, index|
      day_offset = Date::DAYNAMES.index(slot.day_name) - 1
      day_offset = index if day_offset.nil? || day_offset.negative?

      (monday + day_offset.days).to_time.change(hour: slot.start_hour, min: 0)
    end
  end

  def default_status_for(task)
    task.priority == 'high' ? 'done' : 'planned'
  end
end
