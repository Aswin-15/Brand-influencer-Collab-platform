module ApplicationHelper
  def local_time(time)
    time.in_time_zone('Asia/Kolkata').strftime("%d %b %Y, %I:%M %p")
  end
end
