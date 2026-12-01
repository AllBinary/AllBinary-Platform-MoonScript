-- Generated Code Do Not Modify
AppTest = {}
package.loaded['AppTest'] = AppTest
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
Assertions = java_lazy('org.junit.jupiter.api.Assertions')
DisplayName = java_lazy('org.junit.jupiter.api.DisplayName')
Test = java_lazy('org.junit.jupiter.api.Test')
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
AppTest.__index = AppTest
AppTest.className = 'AppTest'
AppTest.javaClassName = 'AppTest'
AppTest._jinit = (self) ->
  return self
AppTest.new = ->
  return AppTest._jinit(setmetatable({}, AppTest))
AppTest.testAddition = =>
  Assertions.assertEquals(2, 1 + 1)
  return
AppTest.testStringEquality = =>
  expected = 'Hello World!'
  actual = 'Hello World!'
  Assertions.assertEquals(expected, actual)
  return
AppTest.testBooleanAssertions = =>
  Assertions.assertTrue(true)
  Assertions.assertFalse(false)
  return
return AppTest

