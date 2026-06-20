class ActivityRecord
  attr_reader :category, :description, :duration, :timestamp

  def initialize(category, description, duration, timestamp = Time.now)
    @category = category
    @description = description
    @duration = duration
    @timestamp = timestamp
  end

  def to_s
    "[#{@timestamp.strftime('%Y-%m-%d %H:%M')}] #{@category} — #{@description} (#{@duration} min)"
  end

  def to_h
    {
      category: @category,
      description: @description,
      duration: @duration,
      timestamp: @timestamp.to_s
    }
  end
end