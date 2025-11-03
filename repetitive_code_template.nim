# Template for generating repetitive code in Nim
# This template demonstrates how to create reusable code patterns

import std/strformat

# Generic template for creating getter and setter methods
template makeProperty*(T: typedesc, name: untyped): untyped =
  var `name`Value: T
  
  proc `name`() : T =
    result = `name`Value
  
  proc `name`=(val: T) =
    `name`Value = val

# Template for creating multiple similar procedures
template createOperations*(baseName: untyped, T: typedesc) =
  proc `baseName`Add(x, y: T): T =
    result = x + y
  
  proc `baseName`Sub(x, y: T): T =
    result = x - y
  
  proc `baseName`Mul(x, y: T): T =
    result = x * y
  
  proc `baseName`Div(x, y: T): T =
    result = x / y

# Template for generating repetitive print statements
template repeatPrint*(msg: string, count: int) =
  for i in 0..<count:
    echo fmt"{msg} - iteration {i+1}"

# Example usage of the templates
when isMainModule:
  # Using property template
  makeProperty(int, age)
  age = 25
  echo "Age is: ", age()
  
  # Using operations template
  createOperations(calc, float)
  echo "Calc Add: ", calcAdd(10.5, 5.2)
  echo "Calc Sub: ", calcSub(10.5, 5.2)
  
  # Using print repetition template
  repeatPrint("Hello World", 3)