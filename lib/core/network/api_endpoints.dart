class ApiEndpoints {
  ApiEndpoints._();

  // static const String baseUrl = 'https://crmtest.massadrhr.com:8006/';
  static const String baseUrl = 'https://mueen-apitest.azurewebsites.net/';

  static const String login = 'Account/Login';
  static const String firstStep = 'Steps/FirstStep';
  static const String stepDetailsByActionName = 'Steps/StepDetailsByActionName';
  static const String servicesForService = 'Service/ServicesForService';
  static const String savedAddresses =
      'SavedContactLocation/ContactSavedAddress';

  // static const String chooseAddress = 'HourlyContract/SavedAddresses';
  static const String resourceGroupsByService =
      'ResourceGroup/GetResourceGroupsByService';
  static const String numOfVisitsHourlyContract = 'HourlyContract/NumOfVisits';
  static const String numOfWorkersHourlyContract =
      'HourlyContract/NumOfWorkers';
  static const String shiftsHourlyContract = 'HourlyContract/Shifts';
  static const String contractDurationHourlyContract =
      'HourlyContract/ContractDuration';
  static const String shiftHoursHourlyContract = 'HourlyContract/ShiftHours';
  static const String timeSlotByServiceId =
      'HourlyTimeSlot/GetTimeSlotByServiceIdForDDL';
  static const String arrivalTime = 'HourlyTimeSlot/GetArrivalTime';
  static const String fixedPackages = 'HourlyContract/FixedPackage';
  static const String availableDaysWithDate =
      'HourlyPricing/AvailableDaysWithDate';
  static const String hourlyPricing = 'HourlyPricing/HourlyPricing';
  static const String hourlyContractSuccess =
      'HourlyContract/contractSuccessData';
  static const String shopperResult = 'Payment/ShopperResult';
  static const String checkOutId = 'Payment/CheckOutId';
  static const String availableProfessions =
      'ProfessionGroups/AvailableProfessions';
  static const String indiviAvailableResourceGroups =
      'IndividualContractRequest/AvailableResourceGroups';
  static const String indiviPricing = 'IndividualContractRequest/Pricing';
  static const String waysToChooseEmp =
      'IndividualContractRequest/WaysToChooseEmp';
  static const String availableEmployees =
      'Employee/AvailableEmployeesFroIndividualRequest';
  static const String indiviContractDetails =
      'IndividualContractRequest/GetContractDetails';
  static const String employeeSkillFilter =
      'IndividualContractRequest/EmployeeSkillFilter';
  static const String indiviFilteredEmployees =
      'IndividualContractRequest/FilterEmployees';
  static const String activeCities = 'City/ActiveCities';
  static const String cityDistricts = 'City/CityDistricts';
  static const String housingTypes = 'ContactAddress/HousingTypes';
  static const String housingFloors = 'ContactAddress/HousingFloors';
  static const String checkCityAvailability =
      'City/CheckCityAvailabilityForService';
  static const String checkDistrictAvailability =
      'City/CheckDistrictAvailabilityForService';
  static const String getPolygonPath =
      'City/GetPolygonPath';
}
