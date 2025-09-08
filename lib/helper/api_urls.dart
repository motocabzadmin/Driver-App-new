class ApiUrl {
  //BASE URl
  static String baseUrl = "https://api.stripe.com/v1";

  static String createCustomer = "$baseUrl/customers";
  static String getCustomer = "$baseUrl/customers?email=";
  static String getCustomerWallet = "$baseUrl/customers/";


  static String distanceMatrix = "https://maps.googleapis.com/maps/api/distancematrix/json?";

}
