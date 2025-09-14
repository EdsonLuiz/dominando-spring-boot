# Customers endpoints - status 200 checks

GET http://localhost:8080/v1/customers
HTTP 200

GET http://localhost:8080/v1/customers/
HTTP 200

# v1/customers/filter without required param should be 200 and empty array
GET http://localhost:8080/v1/customers/filter
HTTP 200
[Asserts]
body == "[]"

# v1/customers/filter?name=Edson should be 200 and contain "Edson"
GET http://localhost:8080/v1/customers/filter?name=Edson
HTTP 200
[Asserts]
body contains "Edson"

# v1/customers/filter?name=Rodrigues should be 200 and contain "Rodrigues"
GET http://localhost:8080/v1/customers/filter?name=Rodrigues
HTTP 200
[Asserts]
body contains "Rodrigues"

# v1/customers/filter?names=Edson&amp;names=Rodrigues should be 200 and contain "Edson", "Rodrigues"
GET http://localhost:8080/v1/customers/filterList
[QueryStringParams]
names: Edson
names: Rodrigues
HTTP 200
[Asserts]
body == "[\"Edson\",\"Rodrigues\"]"

# v1/customers/{name} should be 200 and contain "Luiz"
GET http://localhost:8080/v1/customers/Luiz
HTTP 200
[Asserts]
body == "Luiz"

# v1/customers/{name} should be 200 and contain ""
GET http://localhost:8080/v1/customers/nonexistent
HTTP 200
[Asserts]
body == ""