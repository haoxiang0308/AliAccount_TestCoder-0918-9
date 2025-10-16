# Filtered DataFrame
import pandas as pd

data = {
  "columns":[
    "Name",
    "Age",
    "City",
    "Salary"
  ],
  "index":[
    1,
    2,
    4
  ],
  "data":[
    [
      "Bob",
      30,
      "London",
      60000
    ],
    [
      "Charlie",
      35,
      "Paris",
      70000
    ],
    [
      "Eve",
      32,
      "Sydney",
      65000
    ]
  ]
}
filtered_data = pd.DataFrame(data['data'], columns=data['columns'])

print('Filtered DataFrame loaded from file')
print(filtered_data)
