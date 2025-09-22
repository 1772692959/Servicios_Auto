function fn() {
  var env = karate.env; // get system property 'karate.env'
  var baseUrl = ''
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }

  if (env == 'dev') {
    // customize
    // e.g. config.foo = 'bar';
    baseUrl = 'https://bensg.com/test-qalab/'
  } else if (env == 'e2e') {
    // customize
    baseUrl = 'https://bensg.com/test-qalab/'
  }
  var config = {
      baseUrl: baseUrl,
      env: env,
      myVarName: 'someValue'
    }
  return config;
}