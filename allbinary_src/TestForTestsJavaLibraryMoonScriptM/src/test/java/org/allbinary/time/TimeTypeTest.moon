-- Generated Code Do Not Modify
-- package org.allbinary.time
TimeTypeTest = {}
package.loaded['org.allbinary.time.TimeTypeTest'] = TimeTypeTest
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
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
  if self.hour_pTestableTimeTypeUtil == nil
    self.hour_pTestableTimeTypeUtil = 0
  return
TestableTimeTypeUtil._jinit = (self, hour) ->
  java_super_init(TimeTypeUtil, self)
  TestableTimeTypeUtil._init_fields(self)
  self.hour_pTestableTimeTypeUtil = hour
  return self
TestableTimeTypeUtil.new = (...) ->
  self = setmetatable({}, TestableTimeTypeUtil)
  TestableTimeTypeUtil._jinit(self, ...)
  return self
TestableTimeTypeUtil.getHourOfDay = =>
  return self.hour_pTestableTimeTypeUtil
java_overload(TestableTimeTypeUtil, 'getHourOfDay', 0, nil, '')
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
  for java_i_N66160, h in require('allbinary_java').each({jt: 'I', 0, 1, 2, 3, 4, 5})
    util = TestableTimeTypeUtil.new(h)
    Assertions.assertTrue(util\isNight(), 'Expected night for hour=' .. require('allbinary_java').to_string(h))
  return
TimeTypeTest.isNight_returnsTrue_for_hours_greater_than_18 = =>
  for java_i_N66382, h in require('allbinary_java').each({jt: 'I', 19, 20, 21, 22, 23})
    util = TestableTimeTypeUtil.new(h)
    Assertions.assertTrue(util\isNight(), 'Expected night for hour=' .. require('allbinary_java').to_string(h))
  return
TimeTypeTest.isNight_returnsFalse_for_boundary_hours_6_and_18 = =>
  for java_i_N66600, h in require('allbinary_java').each({jt: 'I', 6, 18})
    util = TestableTimeTypeUtil.new(h)
    Assertions.assertFalse(util\isNight(), 'Expected day for boundary hour=' .. require('allbinary_java').to_string(h))
  return
TimeTypeTest.getNightOrDay_returns_expected_label = =>
  nightUtil = TestableTimeTypeUtil.new(0)
  Assertions.assertEquals(nightUtil.NIGHT, nightUtil\getNightOrDay())
  dayUtil = TestableTimeTypeUtil.new(12)
  Assertions.assertEquals(dayUtil.DAY, dayUtil\getNightOrDay())
  return
TimeTypeTest.getHourOfDay_long_converts_epoch_to_local_hour = =>
  util = TimeTypeUtil.new()
  for java_i_N67088, h in require('allbinary_java').each({jt: 'I', 0, 6, 12, 18, 23})
    millis = TimeTypeTest.millisForHourLocal(h)
    Assertions.assertEquals(h, util\getHourOfDay(millis), 'Hour mismatch for h=' .. require('allbinary_java').to_string(h))
  return
TimeTypeTest.isNight_long_expected_ranges = =>
  util = TimeTypeUtil.new()
  for java_i_N67364, h in require('allbinary_java').each({jt: 'I', 0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23})
    millis = TimeTypeTest.millisForHourLocal(h)
    Assertions.assertTrue(util\isNight(millis), 'Expected night for hour=' .. require('allbinary_java').to_string(h))
  for java_i_N67580, h in require('allbinary_java').each({jt: 'I', 6, 7, 12, 18})
    millis = TimeTypeTest.millisForHourLocal(h)
    Assertions.assertFalse(util\isNight(millis), 'Expected day for hour=' .. require('allbinary_java').to_string(h))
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
  for java_i_N68152, h in require('allbinary_java').each({jt: 'I', 6, 18})
    millis = TimeTypeTest.millisForHourLocal(h)
    Assertions.assertFalse(util\isNight(millis))
    Assertions.assertEquals(util.DAY, util\getNightOrDay(millis))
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

