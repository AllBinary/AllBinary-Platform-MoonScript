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
KeyboardInputAutomationProcessor = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor'] = KeyboardInputAutomationProcessor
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
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
KeyboardActionScriptInputInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface')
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
KeyboardInputAutomationProcessor.__index = KeyboardInputAutomationProcessor
KeyboardInputAutomationProcessor.className = 'KeyboardInputAutomationProcessor'
KeyboardInputAutomationProcessor.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor'
KeyboardInputAutomationProcessor._jinit = (self) ->
  return self
KeyboardInputAutomationProcessor.new = (...) ->
  self = setmetatable({}, KeyboardInputAutomationProcessor)
  KeyboardInputAutomationProcessor._jinit(self, ...)
  return self
KeyboardInputAutomationProcessor.process = (keyActionScriptInputInterface) ->
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START) .. require('allbinary_java').to_string(tostring(keyActionScriptInputInterface)), 'KeyInputAutomationProcessor', commonStrings.PROCESS)
  inputRobotInterface = keyActionScriptInputInterface\getInputRobotInterface()
  integer = keyActionScriptInputInterface\getKeyArray()
  if rawequal(keyActionScriptInputInterface\getDelayBetweenKeys(), 0)
    for index = 0, (keyActionScriptInputInterface\getKeyArray().n or (#keyActionScriptInputInterface\getKeyArray())) - 1
      if keyActionScriptInputInterface\isPress()
        inputRobotInterface\keyPress(integer[index + 1])
    require('java.lang.Thread').sleep(keyActionScriptInputInterface\getTime())
    for index = (keyActionScriptInputInterface\getKeyArray().n or (#keyActionScriptInputInterface\getKeyArray())) - 1, 0, -1
      if keyActionScriptInputInterface\isRelease()
        inputRobotInterface\keyRelease(integer[index + 1])
  else
    for index = 0, (keyActionScriptInputInterface\getKeyArray().n or (#keyActionScriptInputInterface\getKeyArray())) - 1
      if keyActionScriptInputInterface\isPress()
        inputRobotInterface\keyPress(integer[index + 1])
      require('java.lang.Thread').sleep(keyActionScriptInputInterface\getTime())
      if keyActionScriptInputInterface\isRelease()
        inputRobotInterface\keyRelease(integer[index + 1])
      timeHelper = TimeDelayHelper.new(keyActionScriptInputInterface\getDelayBetweenKeys())
      toLong = 0
      while (not (timeHelper\isTimeTNT())) or toLong > 6000
        toLong = toLong + 1
        require('java.lang.Thread').sleep(50)
  return
return KeyboardInputAutomationProcessor

