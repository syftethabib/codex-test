class AvailabilitySlot
  attr_reader :day_name, :start_hour, :duration_hours

  def initialize(day_name:, start_hour:, duration_hours:)
    @day_name = day_name
    @start_hour = start_hour
    @duration_hours = duration_hours
  end

  def self.weekly_defaults
    [
      new(day_name: 'Monday', start_hour: 18, duration_hours: 2),
      new(day_name: 'Tuesday', start_hour: 19, duration_hours: 2),
      new(day_name: 'Wednesday', start_hour: 17, duration_hours: 1),
      new(day_name: 'Thursday', start_hour: 18, duration_hours: 2),
      new(day_name: 'Saturday', start_hour: 10, duration_hours: 3)
    ]
  end
end
