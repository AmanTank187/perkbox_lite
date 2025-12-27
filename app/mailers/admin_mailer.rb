class AdminMailer < ApplicationMailer
  def big_redemption_alert(redemption)
    @redemption = redemption
  end
end
