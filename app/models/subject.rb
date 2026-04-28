class Subject
  attr_reader :name, :color

  def initialize(name:, color:)
    @name = name
    @color = color
  end

  def self.default_subjects
    [
      new(name: 'Mathematics', color: '#6366F1'),
      new(name: 'Biology', color: '#14B8A6'),
      new(name: 'History', color: '#F97316'),
      new(name: 'Computer Science', color: '#EC4899')
    ]
  end
end
