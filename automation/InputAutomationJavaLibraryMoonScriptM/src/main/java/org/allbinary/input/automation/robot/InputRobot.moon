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
InputRobot = {}
package.loaded['org.allbinary.input.automation.robot.InputRobot'] = InputRobot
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
Robot = java_lazy('java.awt.Robot')
GraphicsDevice = java_lazy('java.awt.GraphicsDevice')
MouseInfo = java_lazy('java.awt.MouseInfo')
Point = java_lazy('java.awt.Point')
Rectangle = java_lazy('java.awt.Rectangle')
Color = java_lazy('java.awt.Color')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
HelpSet = java_lazy('javax.help.HelpSet')
PointHelper = java_lazy('org.allbinary.input.automation.PointHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
InputRobot.__index = InputRobot
InputRobot.className = 'InputRobot'
InputRobot.javaClassName = 'org.allbinary.input.automation.robot.InputRobot'
InputRobot.java_implements = ' InputRobotInterface '
InputRobot.java_interfaces = ->
  return {InputRobotInterface}
InputRobot._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.robot == nil
    self.robot = nil
  return
InputRobot._jinit = (self, graphicsDevice) ->
  InputRobot._init_fields(self)
  self.robot = Robot.new(graphicsDevice)
  return self
InputRobot.new = (...) ->
  self = setmetatable({}, InputRobot)
  InputRobot._jinit(self, ...)
  return self
InputRobot.getName = =>
  return InputRobot.NAME
InputRobot.getHelpSet = =>
  return nil
InputRobot.getMousePoint = =>
  point = MouseInfo.getPointerInfo()\getLocation()
  return point
InputRobot.mouseMoveToTarget_j3 = (rectangle, x, y) =>
  point = PointHelper.getCenterPoint(rectangle)
  self.robot\mouseMove(point.x + x, point.y + y)
  message = tostring(StringMaker.new()\append('Moved Mouse To: x: ')\appendint(java_int(point.x))\append(' y: ')\appendint(java_int(point.y))\append(' in the middle of: ')\append(StringUtil.getInstance()\toString(rectangle)))
  self.logUtil\putF(message, self, 'moveMouseToTarget')
  return
InputRobot.mouseMove_j1 = (point) =>
  self\mouseMove(point.x, point.y)
  return
InputRobot.mouseMove_j2_1 = (x, y) =>
  self.robot\mouseMove(x, y)
  message = tostring(StringMaker.new()\append('Moved Mouse To: x: ')\appendint(x)\append(' y: ')\appendint(y))
  self.logUtil\putF(message, self, 'moveMouse')
  return
InputRobot.mouseMoveToTarget_j1 = (rectangle) =>
  self\mouseMoveToTarget(rectangle, 0, 0)
  return
InputRobot.mouseMoveToTarget = (...) =>
  count = select('#', ...)
  if count == 3
    return self\mouseMoveToTarget_j3(...)
  if count == 1
    return self\mouseMoveToTarget_j1(...)
  error('No method mouseMoveToTarget takes ' .. count .. ' arguments')
  return
InputRobot.mouseMoveToTarget__jdispatcher = InputRobot.mouseMoveToTarget
InputRobot.createScreenCapture = (screenRect) =>
  return self.robot\createScreenCapture(screenRect)
InputRobot.delay = (ms) =>
  self.robot\delay(ms)
  return
InputRobot.getAutoDelay = =>
  return self.robot\getAutoDelay()
InputRobot.getPixelColor = (x, y) =>
  return self.robot\getPixelColor(x, y)
InputRobot.isAutoWaitForIdle = =>
  return self.robot\isAutoWaitForIdle()
InputRobot.keyPress = (keycode) =>
  self.robot\keyPress(keycode)
  return
InputRobot.keyRelease = (keycode) =>
  self.robot\keyRelease(keycode)
  return
InputRobot.mouseMove_j2_2 = (x, y) =>
  self.robot\mouseMove(x, y)
  return
InputRobot.mouseMove = (...) =>
  count = select('#', ...)
  if count == 1
    return self\mouseMove_j1(...)
  if count == 2
    return self\mouseMove_j2(...)
  error('No method mouseMove takes ' .. count .. ' arguments')
  return
InputRobot.mouseMove__jdispatcher = InputRobot.mouseMove
InputRobot.mouseMove_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and math.type(java_a1) == 'integer' and math.type(java_a2) == 'integer'
    return InputRobot.mouseMove_j2_1(self, ...)
  return InputRobot.mouseMove_j2_2(self, ...)
InputRobot.mousePress = (buttons) =>
  self.robot\mousePress(buttons)
  return
InputRobot.mouseRelease = (buttons) =>
  self.robot\mouseRelease(buttons)
  return
InputRobot.mouseWheel = (wheelAmt) =>
  self.robot\mouseWheel(wheelAmt)
  return
InputRobot.setAutoDelay = (ms) =>
  self.robot\setAutoDelay(ms)
  return
InputRobot.setAutoWaitForIdle = (isOn) =>
  self.robot\setAutoWaitForIdle(isOn)
  return
InputRobot.toString = =>
  return tostring(self.robot)
InputRobot.__tostring = (self) ->
  return self\toString()
InputRobot.waitForIdle = =>
  self.robot\waitForIdle()
  return
InputRobot.on = =>
  return
InputRobot.off = =>
  return
InputRobot.NAME = 'Java Robot'
return InputRobot

