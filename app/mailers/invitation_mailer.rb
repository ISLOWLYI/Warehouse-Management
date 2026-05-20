class InvitationMailer < ApplicationMailer
  default from: "noreply@warehouse.local"

  def invite(warehouse_user)
    @warehouse_user = warehouse_user
    @warehouse = warehouse_user.warehouse
    @token = warehouse_user.invitation_token
    mail(to: warehouse_user.user.email, subject: "Приглашение в склад #{@warehouse.name}")
  end
end
