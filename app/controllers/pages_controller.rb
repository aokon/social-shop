class PagesController < ApplicationController
  def show
    AppTracer.in_span("http.pages.show") do |span|
      span.add_attributes({"page_id" => params[:id]})
      span.add_event("prepare to find page")
      @page = Page.find(params[:id])
      span.add_event("success!")
    rescue => e
      span.status = OpenTelemetry::Trace::Status.error("error message here!")
      span.record_exception(e)
    end
  end
end
