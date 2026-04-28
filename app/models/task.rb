class Task
  PRIORITY_SCORE = {
    'high' => 3,
    'medium' => 2,
    'low' => 1
  }.freeze

  attr_reader :id, :title, :subject_name, :due_on, :estimated_hours, :priority

  def initialize(id:, title:, subject_name:, due_on:, estimated_hours:, priority:)
    @id = id
    @title = title
    @subject_name = subject_name
    @due_on = due_on
    @estimated_hours = estimated_hours
    @priority = priority
  end

  def priority_score
    PRIORITY_SCORE.fetch(priority, 1)
  end

  def due_timestamp
    due_on.to_time.to_i
  end

  def self.sample_tasks
    today = Date.current

    [
      new(id: 1, title: 'Calculus Problem Set', subject_name: 'Mathematics', due_on: today + 2.days, estimated_hours: 4, priority: 'high'),
      new(id: 2, title: 'Cell Structure Quiz Prep', subject_name: 'Biology', due_on: today + 1.day, estimated_hours: 2, priority: 'high'),
      new(id: 3, title: 'World War II Reading Notes', subject_name: 'History', due_on: today + 4.days, estimated_hours: 3, priority: 'medium'),
      new(id: 4, title: 'Ruby Arrays Coding Challenge', subject_name: 'Computer Science', due_on: today + 3.days, estimated_hours: 2, priority: 'medium'),
      new(id: 5, title: 'Biology Flashcards', subject_name: 'Biology', due_on: today + 5.days, estimated_hours: 1, priority: 'low')
    ]
  end
end
