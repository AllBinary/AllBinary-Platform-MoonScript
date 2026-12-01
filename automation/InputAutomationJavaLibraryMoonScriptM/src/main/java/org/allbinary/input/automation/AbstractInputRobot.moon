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
-- package org.allbinary.input.automation
AbstractInputRobot = {}
package.loaded['org.allbinary.input.automation.AbstractInputRobot'] = AbstractInputRobot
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
Point = java_lazy('java.awt.Point')
Rectangle = java_lazy('java.awt.Rectangle')
HelpSet = java_lazy('javax.help.HelpSet')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PointHelper = java_lazy('org.allbinary.input.automation.PointHelper')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
AbstractInputRobot.__index = AbstractInputRobot
AbstractInputRobot.className = 'AbstractInputRobot'
AbstractInputRobot.javaClassName = 'org.allbinary.input.automation.AbstractInputRobot'
AbstractInputRobot._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.helpSet == nil
    self.helpSet = nil
  return
AbstractInputRobot._jinit = (self, helpSet) ->
  AbstractInputRobot._init_fields(self)
  self\setHelpSet(helpSet)
  return self
AbstractInputRobot.new = (...) ->
  self = setmetatable({}, AbstractInputRobot)
  AbstractInputRobot._jinit(self, ...)
  return self
AbstractInputRobot.getHelpSet = =>
  return self.helpSet
AbstractInputRobot.mouseMove_j1 = (point) =>
  self\mouseMove(point.x, point.y)
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Moved Mouse To: x: ') .. require('allbinary_java').to_string(point.x)) .. require('allbinary_java').to_string(' y: ')) .. require('allbinary_java').to_string(point.y), self, 'moveMouse')
  return
AbstractInputRobot.mouseMoveToTarget_j3 = (rectangle, x, y) =>
  point = PointHelper.getCenterPoint(rectangle)
  self\mouseMove(point.x + x, point.y + y)
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Moved Mouse To: x: ') .. require('allbinary_java').to_string(point.x)) .. require('allbinary_java').to_string(' y: ')) .. require('allbinary_java').to_string(point.y)) .. require('allbinary_java').to_string(' in the middle of: ')) .. require('allbinary_java').to_string(rectangle), self, 'moveMouseToTarget')
  return
AbstractInputRobot.mouseMoveToTarget_j1 = (rectangle) =>
  self\mouseMoveToTarget(rectangle, 0, 0)
  return
AbstractInputRobot.mouseMoveToTarget = (...) =>
  count = select('#', ...)
  if count == 3
    return self\mouseMoveToTarget_j3(...)
  if count == 1
    return self\mouseMoveToTarget_j1(...)
  error('No method mouseMoveToTarget takes ' .. count .. ' arguments')
  return
AbstractInputRobot.mouseMoveToTarget__jdispatcher = AbstractInputRobot.mouseMoveToTarget
AbstractInputRobot.mouseMove_j2 = (x, y) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
AbstractInputRobot.mouseMove = (...) =>
  count = select('#', ...)
  if count == 1
    return self\mouseMove_j1(...)
  if count == 2
    return self\mouseMove_j2(...)
  error('No method mouseMove takes ' .. count .. ' arguments')
  return
AbstractInputRobot.mouseMove__jdispatcher = AbstractInputRobot.mouseMove
AbstractInputRobot.setHelpSet = (helpSet) =>
  self.helpSet = helpSet
  return
return AbstractInputRobot

