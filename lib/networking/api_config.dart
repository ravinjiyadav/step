enum Environment { dev, live }

class ApiConfig {
  static const Environment currentEnvironment =
      Environment.live; // Change to 'live' for production

  // -------========------------- Start SERVER-1 ----For Testing New docker Dev urls ------------------ API URL

  // static final String _baseURL1Dev =
  //     "https://stepsmints.espsofttechnologies.com/stepApi/user"; // server ec2

  // static final String _baseURL1Dev =
  //  "https://stepapp.stepmint.ai/stepApi/user";
  static final String _baseURL1Dev = "https://devapi.stepmint.io/stepApi/user";

  // static final String _baseURL1Dev =
  //     "https://wciz2akeay.us-east-1.awsapprunner.com/stepApi/user"; // Staging server

  static final String _referralLinkBaseUrlDev =
      "https://stepsmints.espsofttechnologies.com/signup/";

  // static final String _webBaseUrlDev =
  //     "https://stepsmints.espsofttechnologies.com/stepmint";

  static final String _webBaseUrlDev =
      "https://stepsmints.espsofttechnologies.com";

  // static final String _metamaskDAppBaseUrlDev = "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/stepmint";

  // static final String _metamaskDAppBaseUrlDev =
  //     "$metaMaskDAppUrl/stepsmints.espsofttechnologies.com";

  static final String _metamaskDAppBaseUrlDev =
      "$metaMaskDAppUrl/stepmint.ai";  // new server shift dev url



//  -------========------------- Start SERVER-2 ----For Publish  Live Urls------------------ New docker ------------------ API URL
//
 // static final String _baseURL1Live = "https://stepapp.stepmint.in/stepApi/user";  // App runner
  static final String _baseURL1Live = "https://stepapptemp.stepmint.in/stepApi/user"; //Ec2

  static final String _referralLinkBaseUrlLive =
      "https://www.stepmint.io/signup/";

  static final String _webBaseUrlLive = "https://stepmint.io";

  // static final String _metamaskDAppBaseUrlLive = "https://metamask.app.link/dapp/stepmint.io";

  static final String _metamaskDAppBaseUrlLive = "$metaMaskDAppUrl/stepmint.io";

  //==================    End  SERVER-2 ----====================

  // static final metaMaskDAppUrl = "https://metamask.app.link/dapp";
  static final metaMaskDAppUrl = "dapp://";

  static String get baseUrl {
    switch (currentEnvironment) {
      case Environment.dev:
        return _baseURL1Dev;
      case Environment.live:
        return _baseURL1Live;
    }
  }

  static String get referralLinkBaseUrl {
    switch (currentEnvironment) {
      case Environment.dev:
        return _referralLinkBaseUrlDev;
      case Environment.live:
        return _referralLinkBaseUrlLive;
    }
  }

  static String get webBaseUrl {
    switch (currentEnvironment) {
      case Environment.dev:
        return _webBaseUrlDev;
      case Environment.live:
        return _webBaseUrlLive;
    }
  }

  static String get metamaskDAppBaseUrl {
    switch (currentEnvironment) {
      case Environment.dev:
        return _metamaskDAppBaseUrlDev;
      case Environment.live:
        return _metamaskDAppBaseUrlLive;
    }
  }
}
