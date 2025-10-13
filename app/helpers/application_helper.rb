module ApplicationHelper
  def local_time(time)
    time.in_time_zone('Asia/Kolkata').strftime("%d %b %Y, %I:%M %p")
  end

  def time_display(time)
    seconds = Time.zone.now - time
    if seconds < 60
      "just now"
    elsif seconds < 3600
      "#{(seconds / 60).to_i} minutes ago"
    elsif seconds < 86400
      "#{(seconds / 3600).to_i} hours ago"
    else
      "#{(seconds / 86400).to_i} days ago"
    end
  end

end
