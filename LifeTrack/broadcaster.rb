require_relative 'output_handler'

class Broadcaster
  def initialize
    @handlers = []
  end

  def register(handler)
    unless handler.is_a?(OutputHandler)
      raise ArgumentError, "#{handler.class.name} must inherit from OutputHandler"
    end
    @handlers << handler
  end

  def broadcast(event)
    @handlers.each { |h| h.handle(event) }
  end
end