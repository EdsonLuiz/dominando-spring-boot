# v1/animes/ with no request param should be 200 and return list of animes
GET http://localhost:8080/v1/animes


HTTP 200
[Asserts]
jsonpath "$[0].id" == 1
jsonpath "$[0].name" == "Anime 01"
jsonpath "$[1].id" == 2
jsonpath "$[1].name" == "Anime 02"
jsonpath "$[2].id" == 3
jsonpath "$[2].name" == "Anime 03"
jsonpath "$[3].id" == 4
jsonpath "$[3].name" == "Anime 04"


# v1/animes/ with request param name should be 200 and return correct anime entry
GET http://localhost:8080/v1/animes
[Query]
name: anime 01

HTTP 200
[Asserts]
jsonpath "$[0].id" == 1
jsonpath "$[0].name" == "Anime 01"

# v1/animes/ with request param name with no correspondence should be 200 and return empty array
GET http://localhost:8080/v1/animes
[Query]
name: no correspondence

HTTP 200
[Asserts]
body == "[]"

# v1/animes/1 should be 200 and return correct anime entry by id
GET http://localhost:8080/v1/animes/1

HTTP 200
[Asserts]
jsonpath "$.id" == 1
jsonpath "$.name" == "Anime 01"

# v1/animes/11 with invalid id should be 200 and return No response body
GET http://localhost:8080/v1/animes/11

HTTP 200
[Asserts]
body == ""