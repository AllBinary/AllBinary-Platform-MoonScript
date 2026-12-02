-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.canvas
AndroidGameStatistics = {}
package.loaded['org.allbinary.canvas.AndroidGameStatistics'] = AndroidGameStatistics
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
View = java_lazy('android.view.View')
BaseViewWrapper = java_lazy('org.allbinary.android.view.BaseViewWrapper')
ViewWrapper = java_lazy('org.allbinary.android.view.ViewWrapper')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BaseGameStatistics = require('org.allbinary.canvas.BaseGameStatistics')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
AndroidGameStatistics.__index = AndroidGameStatistics
AndroidGameStatistics.className = 'AndroidGameStatistics'
AndroidGameStatistics.javaClassName = 'org.allbinary.canvas.AndroidGameStatistics'
setmetatable(AndroidGameStatistics, {__index: BaseGameStatistics})
AndroidGameStatistics._init_fields = =>
  self.view = BaseViewWrapper.NULL_VIEW_WRAPPER
  if self.totalOnDraws == nil
    self.totalOnDraws = 0
  self.ANDROID_STRING_ARRAY = java_new_array(nil, 14)
  self.TOTAL_ONDRAWS = ' Total onDraws: '
  self.ONDRAWS_RATE = ' onDraws(/10) Sec: '
  return
AndroidGameStatistics._jinit = (self) ->
  java_super_init(BaseGameStatistics, self)
  AndroidGameStatistics._init_fields(self)
  stringUtil = StringUtil.getInstance()
  for index = 0, (self.ANDROID_STRING_ARRAY.n or (#self.ANDROID_STRING_ARRAY)) - 1
    self.ANDROID_STRING_ARRAY[index + 1] = stringUtil.EMPTY_STRING
  return self
AndroidGameStatistics.new = (...) ->
  self = setmetatable({}, AndroidGameStatistics)
  AndroidGameStatistics._jinit(self, ...)
  return self
AndroidGameStatistics.initView = (view) =>
  java_super(BaseGameStatistics, 'init', 0)(self)
  self.view = ViewWrapper.new(view)
  self.totalOnDraws = 0
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'View'))
  java_overload(AndroidGameStatistics, 'initView', 1, jm_fn_3)
AndroidGameStatistics.process = =>
  self.view\postInvalidate()
  return
java_overload(AndroidGameStatistics, 'process', 0)
AndroidGameStatistics.nextOnDraw = =>
  self.totalOnDraws = self.totalOnDraws + 1
  return
java_overload(AndroidGameStatistics, 'nextOnDraw', 0)
AndroidGameStatistics.toStringArray = =>
  stringArray = java_super(BaseGameStatistics, 'toStringArray', 0)(self)
  for index = 0, (stringArray.n or (#stringArray)) - 1
    self.ANDROID_STRING_ARRAY[index + 1] = stringArray[index + 1]
  totalTime = self\getTimeDelayHelper()\getElapsed(self.gameTickTimeDelayHelper.startTime)
  totalTime = (java_idiv(totalTime, 10000))
  self.ANDROID_STRING_ARRAY[11] = self.TOTAL_ONDRAWS
  self.ANDROID_STRING_ARRAY[12] = tostring(self.totalOnDraws)
  self.ANDROID_STRING_ARRAY[13] = self.ONDRAWS_RATE
  self.ANDROID_STRING_ARRAY[14] = tostring(java_idiv(self.totalOnDraws, totalTime))
  return self.ANDROID_STRING_ARRAY
java_overload(AndroidGameStatistics, 'toStringArray', 0)
AndroidGameStatistics.toString = =>
  totalTime = self\getTimeDelayHelper()\getElapsed(self.gameTickTimeDelayHelper.startTime)
  totalTime = (java_idiv(totalTime, 1000))
  if totalTime > 0
    stringBuffer = StringMaker.new()
    stringBuffer\append(java_super(BaseGameStatistics, 'toStringAt', 1)(self, totalTime))
    if self.totalOnDraws > 0
      stringBuffer\append(self.TOTAL_ONDRAWS)
      stringBuffer\append(tostring(self.totalOnDraws))
      stringBuffer\append(self.ONDRAWS_RATE)
      drawsOverTime = tostring(java_idiv(self.totalOnDraws, totalTime))
      stringBuffer\append(drawsOverTime)
    return tostring(stringBuffer)
  else
    return self.NOT
  return
java_overload(AndroidGameStatistics, 'toString', 0)
AndroidGameStatistics.__tostring = (self) ->
  return self\toString()
return AndroidGameStatistics

