# Template for generating repetitive code in Nim
# This template can be used to generate repetitive structures, functions, or code blocks

import macros

# Template to generate repetitive function definitions
template generateRepeatedFunctions(count: static[int], prefix: string) =
  ## Generates 'count' number of functions with a given prefix
  when count > 0:
    # Generate the functions
    {.pragma: exportc.}
    
    # Using static for compile-time generation
    proc genFuncName(i: int): string = 
      prefix & $i
    
    # Generate functions at compile time
    for i in 0..<count:
      block:
        let funcName = prefix & $(i)
        # Create the function using macros
        proc `funcName`() = 
          echo "This is function number ", i, " with prefix '", prefix, "'"
        
        # Export the function if needed
        {.exportc: `funcName`.}

# Alternative template for generating repetitive data structures
template generateRepeatedStructures(count: static[int], typeName: untyped) =
  ## Generates 'count' number of similar data structures
  when count > 0:
    # Define a base type
    type 
      typeName = object
        id: int
        name: string
    
    # Generate multiple instances
    const instances = [
      when count > 9: typeName(id: 9, name: "Instance 9"),
      when count > 8: typeName(id: 8, name: "Instance 8"),
      when count > 7: typeName(id: 7, name: "Instance 7"),
      when count > 6: typeName(id: 6, name: "Instance 6"),
      when count > 5: typeName(id: 5, name: "Instance 5"),
      when count > 4: typeName(id: 4, name: "Instance 4"),
      when count > 3: typeName(id: 3, name: "Instance 3"),
      when count > 2: typeName(id: 2, name: "Instance 2"),
      when count > 1: typeName(id: 1, name: "Instance 1"),
      when count > 0: typeName(id: 0, name: "Instance 0")
    ]

# Example of template for generating repetitive method calls
template repeatCall(obj: untyped, method: untyped, times: static[int]) =
  ## Repeats a method call 'times' number of times
  when times > 0:
    for i in 0..<times:
      obj.method()

# Example of template for generating repetitive assignments
template assignRepeatedValues(varName: untyped, count: static[int], valuePrefix: string) =
  ## Assigns values to repeated variables
  when count > 0:
    for i in 0..<count:
      varName & $i = valuePrefix & $i

# Example usage of the templates
when isMainModule:
  # Generate 5 functions with prefix "test"
  generateRepeatedFunctions(5, "test")
  
  # Call the generated functions
  test0()
  test1()
  test2()
  test3()
  test4()
  
  # Example of using the repeatCall template
  var counter = 0
  template increment = 
    counter += 1
    echo "Counter is now: ", counter
  
  repeatCall(counter, increment, 3)