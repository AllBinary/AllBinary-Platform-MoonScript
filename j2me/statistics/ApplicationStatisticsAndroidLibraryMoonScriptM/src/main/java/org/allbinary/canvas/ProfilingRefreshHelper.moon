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
ProfilingRefreshHelper = {}
package.loaded['org.allbinary.canvas.ProfilingRefreshHelper'] = ProfilingRefreshHelper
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AndroidGameStatistics = require('org.allbinary.canvas.AndroidGameStatistics')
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
ProfilingRefreshHelper.__index = ProfilingRefreshHelper
ProfilingRefreshHelper.className = 'ProfilingRefreshHelper'
ProfilingRefreshHelper.javaClassName = 'org.allbinary.canvas.ProfilingRefreshHelper'
setmetatable(ProfilingRefreshHelper, {__index: AndroidGameStatistics})
ProfilingRefreshHelper._init_fields = =>
  self.firstTime = true
  if self.bestFrameProcessingTime == nil
    self.bestFrameProcessingTime = 0
  if self.worstFrameProcessingTime == nil
    self.worstFrameProcessingTime = 0
  if self.frameProcessingTimeElapsed == nil
    self.frameProcessingTimeElapsed = 0
  return
ProfilingRefreshHelper.getInstance = ->
  return ProfilingRefreshHelper.instance_f
ProfilingRefreshHelper._jinit = (self) ->
  java_super_init(AndroidGameStatistics, self)
  ProfilingRefreshHelper._init_fields(self)
  return self
ProfilingRefreshHelper.new = (...) ->
  self = setmetatable({}, ProfilingRefreshHelper)
  ProfilingRefreshHelper._jinit(self, ...)
  return self
ProfilingRefreshHelper.initView = (view) =>
  java_super(AndroidGameStatistics, 'initView', 1)(self, view)
  self.frameProcessingTimeElapsed = self\getTimeDelayHelper()\getStartTime()
  self.bestFrameProcessingTime = require('java.lang.Integer').MAX_VALUE
  self.worstFrameProcessingTime = 0
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'View'))
  java_overload(ProfilingRefreshHelper, 'initView', 1, jm_fn_3)
ProfilingRefreshHelper.nextFrame = =>
  self.frameProcessingTimeElapsed = require('java.lang.System').currentTimeMillis() - self.frameProcessingTimeElapsed
  if not rawequal(self.firstTime, true)
    if self.frameProcessingTimeElapsed > self.worstFrameProcessingTime
      self.worstFrameProcessingTime = self.frameProcessingTimeElapsed
    if self.frameProcessingTimeElapsed < self.bestFrameProcessingTime
      self.bestFrameProcessingTime = self.frameProcessingTimeElapsed
  else
    self.firstTime = false
  java_super(AndroidGameStatistics, 'nextFrame', 0)(self)
  return
java_overload(ProfilingRefreshHelper, 'nextFrame', 0)
ProfilingRefreshHelper.toString = =>
  return tostring(StringMaker.new()\append(tostring(AndroidGameStatistics))\append(' Worst: ')\appendint(self.worstFrameProcessingTime)\append(' Best: ')\appendint(self.bestFrameProcessingTime))
java_overload(ProfilingRefreshHelper, 'toString', 0)
ProfilingRefreshHelper.__tostring = (self) ->
  return self\toString()
ProfilingRefreshHelper.instance_f = ProfilingRefreshHelper.new()
return ProfilingRefreshHelper

