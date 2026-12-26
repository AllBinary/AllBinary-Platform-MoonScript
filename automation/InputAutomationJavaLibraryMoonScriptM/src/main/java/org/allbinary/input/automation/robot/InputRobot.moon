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
InputRobot.__index = InputRobot
InputRobot.className = 'InputRobot'
InputRobot.javaClassName = 'org.allbinary.input.automation.robot.InputRobot'
InputRobot.java_implements = ' InputRobotInterface '
InputRobot.java_interfaces = ->
  return {InputRobotInterface}
InputRobot._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.robot_pInputRobot == nil
    self.robot_pInputRobot = nil
  return
InputRobot._jinit = (self, graphicsDevice) ->
  InputRobot._init_fields(self)
  self.robot_pInputRobot = Robot.new(graphicsDevice)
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
  self.robot_pInputRobot\mouseMove(point.x + x, point.y + y)
  message = require('allbinary_java').to_string(StringMaker.new()\append('Moved Mouse To: x: ')\appendint(java_int(point.x))\append(' y: ')\appendint(java_int(point.y))\append(' in the middle of: ')\append(StringUtil.getInstance()\toString(rectangle)))
  self.logUtil\putF(message, self, 'moveMouseToTarget')
  return
InputRobot.mouseMove_j1 = (point) =>
  self\mouseMove(point.x, point.y)
  return
InputRobot.mouseMove_j2_1 = (x, y) =>
  self.robot_pInputRobot\mouseMove(x, y)
  message = require('allbinary_java').to_string(StringMaker.new()\append('Moved Mouse To: x: ')\appendint(x)\append(' y: ')\appendint(y))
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
  return self.robot_pInputRobot\createScreenCapture(screenRect)
InputRobot.delay = (ms) =>
  self.robot_pInputRobot\delay(ms)
  return
InputRobot.getAutoDelay = =>
  return self.robot_pInputRobot\getAutoDelay()
InputRobot.getPixelColor = (x, y) =>
  return self.robot_pInputRobot\getPixelColor(x, y)
InputRobot.isAutoWaitForIdle = =>
  return self.robot_pInputRobot\isAutoWaitForIdle()
InputRobot.keyPress = (keycode) =>
  self.robot_pInputRobot\keyPress(keycode)
  return
InputRobot.keyRelease = (keycode) =>
  self.robot_pInputRobot\keyRelease(keycode)
  return
InputRobot.mouseMove_j2_2 = (x, y) =>
  self.robot_pInputRobot\mouseMove(x, y)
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
  self.robot_pInputRobot\mousePress(buttons)
  return
InputRobot.mouseRelease = (buttons) =>
  self.robot_pInputRobot\mouseRelease(buttons)
  return
InputRobot.mouseWheel = (wheelAmt) =>
  self.robot_pInputRobot\mouseWheel(wheelAmt)
  return
InputRobot.setAutoDelay = (ms) =>
  self.robot_pInputRobot\setAutoDelay(ms)
  return
InputRobot.setAutoWaitForIdle = (isOn) =>
  self.robot_pInputRobot\setAutoWaitForIdle(isOn)
  return
InputRobot.toString = =>
  return require('allbinary_java').to_string(self.robot_pInputRobot)
InputRobot.__tostring = (self) ->
  return self\toString()
InputRobot.waitForIdle = =>
  self.robot_pInputRobot\waitForIdle()
  return
InputRobot.on = =>
  return
InputRobot.off = =>
  return
InputRobot.NAME = 'Java Robot'
return InputRobot

