-- Generated Code Do Not Modify
-- package org.allbinary.time
TimeTypeTest = {}
package.loaded['org.allbinary.time.TimeTypeTest'] = TimeTypeTest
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
Calendar = java_lazy('java.util.Calendar')
Assertions = java_lazy('org.junit.jupiter.api.Assertions')
DisplayName = java_lazy('org.junit.jupiter.api.DisplayName')
Test = java_lazy('org.junit.jupiter.api.Test')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
TimeTypeTest.__index = TimeTypeTest
TimeTypeTest.className = 'TimeTypeTest'
TimeTypeTest.javaClassName = 'org.allbinary.time.TimeTypeTest'
TestableTimeTypeUtil = {}
TestableTimeTypeUtil.__index = TestableTimeTypeUtil
TestableTimeTypeUtil.className = 'TestableTimeTypeUtil'
TestableTimeTypeUtil.javaClassName = 'org.allbinary.time.TimeTypeTest$TestableTimeTypeUtil'
setmetatable(TestableTimeTypeUtil, {__index: TimeTypeUtil})
TimeTypeTest.TestableTimeTypeUtil = TestableTimeTypeUtil
TestableTimeTypeUtil._init_fields = =>
  if self.hour == nil
    self.hour = 0
  return
TestableTimeTypeUtil._jinit = (self, hour) ->
  java_super_init(TimeTypeUtil, self)
  TestableTimeTypeUtil._init_fields(self)
  self.hour = hour
  return self
TestableTimeTypeUtil.new = (...) ->
  self = setmetatable({}, TestableTimeTypeUtil)
  TestableTimeTypeUtil._jinit(self, ...)
  return self
TestableTimeTypeUtil.getHourOfDay = =>
  return self.hour
java_overload(TestableTimeTypeUtil, 'getHourOfDay', 0)
TimeTypeTest._jinit = (self) ->
  return self
TimeTypeTest.new = ->
  return TimeTypeTest._jinit(setmetatable({}, TimeTypeTest))
TimeTypeTest.millisForHourLocal = (hour) ->
  cal = Calendar.getInstance()
  cal\set(Calendar.HOUR_OF_DAY, hour)
  cal\set(Calendar.MINUTE, 0)
  cal\set(Calendar.SECOND, 0)
  cal\set(Calendar.MILLISECOND, 0)
  return cal\getTimeInMillis()
TimeTypeTest.isNight_returnsTrue_for_hours_less_than_6 = =>
  return
TimeTypeTest.isNight_returnsTrue_for_hours_greater_than_18 = =>
  return
TimeTypeTest.isNight_returnsFalse_for_boundary_hours_6_and_18 = =>
  return
TimeTypeTest.getNightOrDay_returns_expected_label = =>
  nightUtil = TestableTimeTypeUtil.new(0)
  Assertions.assertEquals(nightUtil.NIGHT, nightUtil\getNightOrDay())
  dayUtil = TestableTimeTypeUtil.new(12)
  Assertions.assertEquals(dayUtil.DAY, dayUtil\getNightOrDay())
  return
TimeTypeTest.getHourOfDay_long_converts_epoch_to_local_hour = =>
  util = TimeTypeUtil.new()
  return
TimeTypeTest.isNight_long_expected_ranges = =>
  util = TimeTypeUtil.new()
  return
TimeTypeTest.getNightOrDay_long_consistency = =>
  util = TimeTypeUtil.new()
  nightMillis = TimeTypeTest.millisForHourLocal(0)
  dayMillis = TimeTypeTest.millisForHourLocal(12)
  Assertions.assertEquals(util.NIGHT, util\getNightOrDay(nightMillis))
  Assertions.assertEquals(util.DAY, util\getNightOrDay(dayMillis))
  return
TimeTypeTest.boundaries_day_for_long_based_api = =>
  util = TimeTypeUtil.new()
  return
TimeTypeTest.constants_accessible_and_stable = =>
  util = TimeTypeUtil.new()
  Assertions.assertEquals('Night', util.NIGHT)
  Assertions.assertEquals('Day', util.DAY)
  return
TimeTypeTest.getInstance_returns_same_singleton = =>
  a = TimeTypeUtil.getInstance()
  b = TimeTypeUtil.getInstance()
  Assertions.assertSame(a, b)
  return
return TimeTypeTest

