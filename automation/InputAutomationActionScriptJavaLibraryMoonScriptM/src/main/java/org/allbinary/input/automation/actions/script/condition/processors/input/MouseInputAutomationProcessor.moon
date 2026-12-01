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
-- package org.allbinary.input.automation.actions.script.condition.processors.input
MouseInputAutomationProcessor = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor'] = MouseInputAutomationProcessor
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
InputRobotInterface = java_lazy('org.allbinary.input.automation.robot.InputRobotInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
MouseActionScriptInputInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface')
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
MouseInputAutomationProcessor.__index = MouseInputAutomationProcessor
MouseInputAutomationProcessor.className = 'MouseInputAutomationProcessor'
MouseInputAutomationProcessor.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor'
MouseInputAutomationProcessor._jinit = (self) ->
  return self
MouseInputAutomationProcessor.new = (...) ->
  self = setmetatable({}, MouseInputAutomationProcessor)
  MouseInputAutomationProcessor._jinit(self, ...)
  return self
MouseInputAutomationProcessor.process = (mouseActionScriptInputInterface) ->
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  logUtil\putF(tostring(StringMaker.new()\append('Start - Processing Mouse Input at: ')\append(tostring(mouseActionScriptInputInterface\getPoint()))\append(' clicks: ')\appendint(java_int(mouseActionScriptInputInterface\getButtonClicks()))), 'MouseInputAutomationProcessor', commonStrings.PROCESS)
  inputRobotInterface = mouseActionScriptInputInterface\getInputRobotInterface()
  if (not rawequal(mouseActionScriptInputInterface\getPoint().x, -1)) and (not rawequal(mouseActionScriptInputInterface\getPoint().y, -1))
    inputRobotInterface\mouseMove(mouseActionScriptInputInterface\getPoint())
  require('java.lang.Thread').sleep(mouseActionScriptInputInterface\getTime())
  if not rawequal(mouseActionScriptInputInterface\getButtonClicks(), 0)
    inputRobotInterface\mousePress(mouseActionScriptInputInterface\getButtonClicks())
    require('java.lang.Thread').sleep(mouseActionScriptInputInterface\getTime())
    inputRobotInterface\mouseRelease(mouseActionScriptInputInterface\getButtonClicks())
  require('java.lang.Thread').sleep(mouseActionScriptInputInterface\getTime())
  return
return MouseInputAutomationProcessor

