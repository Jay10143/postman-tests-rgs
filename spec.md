npx allure run -- newman run е2е.postman_collection.json -e Sales.postman_environment.json -g workspace.postman_stage.json -r allure --reporter-allure-export allure-results


npx allure run -- newman run е2е.postman_collection.json -e Sales.postman_environment.json -g workspace.postman_dev.json -r allure --reporter-allure-export allure-results

./run-all-tests.sh


npx allure watch allure-results
