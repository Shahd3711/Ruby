class OutputHandler
  def handle(event)
    raise NotImplementedError, "#{self.class.name} must implement handle"
  end
end