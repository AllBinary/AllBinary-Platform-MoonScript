-- Generated Code Do Not Modify
-- package org.allbinary.time
TimeTypeUtil = {}
package.loaded['org.allbinary.time.TimeTypeUtil'] = TimeTypeUtil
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
TimeZone = java_lazy('java.util.TimeZone')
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
TimeTypeUtil.__index = TimeTypeUtil
TimeTypeUtil.className = 'TimeTypeUtil'
TimeTypeUtil.javaClassName = 'org.allbinary.time.TimeTypeUtil'
TimeTypeUtil._init_fields = =>
  self.NIGHT = 'Night'
  self.DAY = 'Day'
  return
TimeTypeUtil._jinit = (self) ->
  TimeTypeUtil._init_fields(self)
  return self
TimeTypeUtil.new = ->
  return TimeTypeUtil._jinit(setmetatable({}, TimeTypeUtil))
TimeTypeUtil.getInstance = ->
  return TimeTypeUtil.instance_f
TimeTypeUtil.isNight_j0 = =>
  hoursOfDay = self\getHourOfDay()
  return hoursOfDay < 6 or hoursOfDay > 18
TimeTypeUtil.getHourOfDay_j0 = =>
  calendar = Calendar.getInstance()
  return calendar\get(Calendar.HOUR_OF_DAY)
TimeTypeUtil.getNightOrDay_j0 = =>
  jm_fn_3 = ->
    if self\isNight()
      return self.NIGHT
    else
      return self.DAY
    return
  return (jm_fn_3)()
TimeTypeUtil.getHourOfDay_j1 = (timeInMillis) =>
  calendar = Calendar.getInstance()
  calendar\setTimeInMillis(timeInMillis)
  return calendar\get(Calendar.HOUR_OF_DAY)
TimeTypeUtil.getHourOfDay = (...) =>
  count = select('#', ...)
  if count == 0
    return self\getHourOfDay_j0(...)
  if count == 1
    return self\getHourOfDay_j1(...)
  error('No method getHourOfDay takes ' .. count .. ' arguments')
  return
TimeTypeUtil.getHourOfDay__jdispatcher = TimeTypeUtil.getHourOfDay
TimeTypeUtil.isNight_j1 = (timeInMillis) =>
  hoursOfDay = self\getHourOfDay(timeInMillis)
  return hoursOfDay < 6 or hoursOfDay > 18
TimeTypeUtil.isNight = (...) =>
  count = select('#', ...)
  if count == 0
    return self\isNight_j0(...)
  if count == 1
    return self\isNight_j1(...)
  error('No method isNight takes ' .. count .. ' arguments')
  return
TimeTypeUtil.isNight__jdispatcher = TimeTypeUtil.isNight
TimeTypeUtil.getNightOrDay_j1 = (timeInMillis) =>
  jm_fn_4 = ->
    if self\isNight(timeInMillis)
      return self.NIGHT
    else
      return self.DAY
    return
  return (jm_fn_4)()
TimeTypeUtil.getNightOrDay = (...) =>
  count = select('#', ...)
  if count == 0
    return self\getNightOrDay_j0(...)
  if count == 1
    return self\getNightOrDay_j1(...)
  error('No method getNightOrDay takes ' .. count .. ' arguments')
  return
TimeTypeUtil.getNightOrDay__jdispatcher = TimeTypeUtil.getNightOrDay
TimeTypeUtil.instance_f = TimeTypeUtil.new()
return TimeTypeUtil

