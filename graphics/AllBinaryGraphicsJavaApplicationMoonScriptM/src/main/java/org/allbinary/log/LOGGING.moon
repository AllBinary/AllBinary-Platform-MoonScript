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
-- package org.allbinary.log
LOGGING = {}
package.loaded['org.allbinary.log.LOGGING'] = LOGGING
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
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
LOGGING.__index = LOGGING
LOGGING.className = 'LOGGING'
LOGGING.javaClassName = 'org.allbinary.log.LOGGING'
LOGGING._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  return
LOGGING._jinit = (self, value) ->
  LOGGING._init_fields(self)
  self.name_f = value
  LOGGING.logging\add(value)
  return self
LOGGING.new = (...) ->
  self = setmetatable({}, LOGGING)
  LOGGING._jinit(self, ...)
  return self
LOGGING.contains = (logType) ->
  return LOGGING.logging\contains(tostring(logType))
LOGGING.toString = =>
  return self.name_f
LOGGING.__tostring = (self) ->
  return self\toString()
LOGGING.logging = BasicArrayListD.new()
LOGGING.GRAPHICSPAINT = LOGGING.new('Graphics Paint')
LOGGING.GRAPHICSCREATION = LOGGING.new('Graphics Creation')
LOGGING.GRAPHICSDELETION = LOGGING.new('Graphics Deletion')
LOGGING.LOADINGERROR = LOGGING.new('Loading Error')
LOGGING.MENUEVENT = LOGGING.new('Menu Action Event')
LOGGING.MOUSEEVENT = LOGGING.new('Mouse Action Event')
LOGGING.KEYEVENT = LOGGING.new('Keyboard Action Event')
LOGGING.ACTIONEVENT = LOGGING.new('Action Event')
LOGGING.ADJUSTMENTEVENT = LOGGING.new('Adjustment Action Event')
LOGGING.COMPONENTEVENT = LOGGING.new('Component Action Event')
LOGGING.CONTAINEREVENT = LOGGING.new('Container Action Event')
LOGGING.FOCUSEVENT = LOGGING.new('Focus Action Event')
LOGGING.HIERARCHYEVENT = LOGGING.new('Hierarchy Action Event')
LOGGING.INPUTEVENT = LOGGING.new('Input Action Event')
LOGGING.INVOCATIONEVENT = LOGGING.new('Invocation Action Event')
LOGGING.ITEMEVENT = LOGGING.new('Item Action Event')
LOGGING.PAINTEVENT = LOGGING.new('Paint Action Event')
LOGGING.TEXTEVENT = LOGGING.new('Text Action Event')
LOGGING.WINDOWEVENT = LOGGING.new('Window Action Event')
return LOGGING

