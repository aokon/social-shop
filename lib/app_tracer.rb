module AppTracer
  def self.tracer
    return @tracer if defined?(@tracer)

    @tracer = OpenTelemetry.tracer_provider.tracer(
      Rails.application.config.opentelementry.tracer_name,
      Rails.application.config.opentelementry.service_version
    )
  end

  def self.in_span(name, &block)
    tracer.in_span(name, &block)
  end

  def self.add_attributes(attr = {})
    OpenTelemetry::Trace.current_span.add_attributes(attr)
  end
end
