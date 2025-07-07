# #!/bin/bash

# # Первая команда
# echo "Запуск тестов для workspace.postman_stage.json"
# rm -rf allure-results # Очищаем папку с результатами
# rm -rf allure-report # Очищаем папку с отчетом
# newman run е2е.postman_collection.json -e Sales.postman_environment.json -g workspace.postman_stage.json -r allure --reporter-allure-export allure-results
# npx allure generate allure-results -o allure-report # Генерируем отчет

# # Вторая команда
# echo "Запуск тестов для workspace.postman_dev.json"
# rm -rf allure-results # Очищаем папку с результатами
# rm -rf allure-report # Очищаем папку с отчетом
# newman run е2е.postman_collection.json -e Sales.postman_environment.json -g workspace.postman_dev.json -r allure --reporter-allure-export allure-results
# npx allure generate allure-results -o allure-report # Генерируем отчет

# echo "Все тесты завершены."

#!/bin/bash

# Первая команда
echo "Запуск тестов для Sales.postman_environment.json"
npx allure run -- newman run е2е.postman_collection.json -e Sales.postman_environment.json -g workspace.postman_stage.json -r allure --reporter-allure-export allure-results

# Вторая команда
echo "Запуск тестов для workspace.postman_dev.json"
npx allure run -- newman run е2е.postman_collection.json -e Sales.postman_environment.json -g workspace.postman_dev.json -r allure --reporter-allure-export allure-results

echo "Все тесты завершены."