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
-- package org.allbinary.input.automation.robot
NullInputRobot = {}
package.loaded['org.allbinary.input.automation.robot.NullInputRobot'] = NullInputRobot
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
Color = java_lazy('java.awt.Color')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
HelpSet = java_lazy('javax.help.HelpSet')
AbstractInputRobot = require('org.allbinary.input.automation.AbstractInputRobot')
PointFactory = java_lazy('org.allbinary.input.automation.PointFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
InputRobotInterface = require('org.allbinary.input.automation.robot.InputRobotInterface')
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
NullInputRobot.__index = NullInputRobot
NullInputRobot.className = 'NullInputRobot'
NullInputRobot.javaClassName = 'org.allbinary.input.automation.robot.NullInputRobot'
setmetatable(NullInputRobot, {__index: AbstractInputRobot})
NullInputRobot.java_implements = ' InputRobotInterface '
NullInputRobot.java_interfaces = ->
  return {InputRobotInterface}
NullInputRobot._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
NullInputRobot._jinit = (self) ->
  java_super_init(AbstractInputRobot, self, nil)
  NullInputRobot._init_fields(self)
  return self
NullInputRobot.new = (...) ->
  self = setmetatable({}, NullInputRobot)
  NullInputRobot._jinit(self, ...)
  return self
NullInputRobot.getName = =>
  return NullInputRobot.NAME
java_overload(NullInputRobot, 'getName', 0)
NullInputRobot.getHelpSet = =>
  return nil
java_overload(NullInputRobot, 'getHelpSet', 0)
NullInputRobot.getMousePoint = =>
  return PointFactory.getInstance(0, 0)
java_overload(NullInputRobot, 'getMousePoint', 0)
NullInputRobot.keyPress = (keycode) =>
  self.logUtil\putF(require('allbinary_java').to_string('KeyCode: ') .. require('allbinary_java').to_string(keycode), self, 'keyPress')
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(NullInputRobot, 'keyPress', 1, jm_fn_3)
NullInputRobot.keyRelease = (keycode) =>
  self.logUtil\putF(require('allbinary_java').to_string('KeyCode: ') .. require('allbinary_java').to_string(keycode), self, 'keyRelease')
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(NullInputRobot, 'keyRelease', 1, jm_fn_4)
NullInputRobot.mouseMove_j2 = (x, y) =>
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('X: ') .. require('allbinary_java').to_string(x)) .. require('allbinary_java').to_string(' Y: ')) .. require('allbinary_java').to_string(y), self, 'mouseMove')
  return
NullInputRobot.mousePress = (buttons) =>
  self.logUtil\putF(require('allbinary_java').to_string('Buttons: ') .. require('allbinary_java').to_string(buttons), self, 'mousePress')
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(NullInputRobot, 'mousePress', 1, jm_fn_5)
NullInputRobot.mouseRelease = (buttons) =>
  self.logUtil\putF(require('allbinary_java').to_string('Buttons: ') .. require('allbinary_java').to_string(buttons), self, 'mouseRelease')
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(NullInputRobot, 'mouseRelease', 1, jm_fn_6)
NullInputRobot.createScreenCapture = (screenRect) =>
  return nil
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle'))
  java_overload(NullInputRobot, 'createScreenCapture', 1, jm_fn_7)
NullInputRobot.delay = (ms) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(NullInputRobot, 'delay', 1, jm_fn_8)
NullInputRobot.getAutoDelay = =>
  return -1
java_overload(NullInputRobot, 'getAutoDelay', 0)
NullInputRobot.getPixelColor = (x, y) =>
  return nil
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer') and (java_a2 == nil or math.type(java_a2) == 'integer')
  java_overload(NullInputRobot, 'getPixelColor', 2, jm_fn_9)
NullInputRobot.isAutoWaitForIdle = =>
  return false
java_overload(NullInputRobot, 'isAutoWaitForIdle', 0)
NullInputRobot.mouseWheel = (wheelAmt) =>
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(NullInputRobot, 'mouseWheel', 1, jm_fn_10)
NullInputRobot.setAutoDelay = (ms) =>
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(NullInputRobot, 'setAutoDelay', 1, jm_fn_11)
NullInputRobot.setAutoWaitForIdle = (isOn) =>
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(NullInputRobot, 'setAutoWaitForIdle', 1, jm_fn_12)
NullInputRobot.toString = =>
  return 'DirectXWindowsInputRobot'
java_overload(NullInputRobot, 'toString', 0)
NullInputRobot.__tostring = (self) ->
  return self\toString()
NullInputRobot.waitForIdle = =>
  return
java_overload(NullInputRobot, 'waitForIdle', 0)
NullInputRobot.mouseMove_j1 = (point) =>
  java_super(AbstractInputRobot, 'mouseMove', 1)(self, point)
  return
NullInputRobot.mouseMove = (...) =>
  count = select('#', ...)
  if count == 2
    return self\mouseMove_j2(...)
  if count == 1
    return self\mouseMove_j1(...)
  parent = getmetatable(NullInputRobot).__index
  if parent.mouseMove
    return parent.mouseMove(self, ...)
  error('No method mouseMove takes ' .. count .. ' arguments')
  return
NullInputRobot.mouseMove__jdispatcher = NullInputRobot.mouseMove
NullInputRobot.mouseMoveToTarget_j1 = (rectangle) =>
  java_super(AbstractInputRobot, 'mouseMoveToTarget', 1)(self, rectangle)
  return
NullInputRobot.mouseMoveToTarget_j3 = (rectangle, x, y) =>
  java_super(AbstractInputRobot, 'mouseMoveToTarget', 3)(self, rectangle, x, y)
  return
NullInputRobot.mouseMoveToTarget = (...) =>
  count = select('#', ...)
  if count == 1
    return self\mouseMoveToTarget_j1(...)
  if count == 3
    return self\mouseMoveToTarget_j3(...)
  parent = getmetatable(NullInputRobot).__index
  if parent.mouseMoveToTarget
    return parent.mouseMoveToTarget(self, ...)
  error('No method mouseMoveToTarget takes ' .. count .. ' arguments')
  return
NullInputRobot.mouseMoveToTarget__jdispatcher = NullInputRobot.mouseMoveToTarget
NullInputRobot.LIBRARY_NAME = 'null'
NullInputRobot.NAME = 'NULL'
return NullInputRobot

