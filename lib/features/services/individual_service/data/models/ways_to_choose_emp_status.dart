class UpdateDeliveryEmployeeStatus {
  bool formAppSelect;
  bool fromCompanySelect;
  bool formAppSelectAndDelivery;
  bool fromAppSelectAndReceiveFromCompany;
  bool showPaymentDelivery;

  UpdateDeliveryEmployeeStatus({
    this.formAppSelect = false,
    this.formAppSelectAndDelivery = false,
    this.fromAppSelectAndReceiveFromCompany = false,
    this.fromCompanySelect = false,
    this.showPaymentDelivery = false,
  });
}