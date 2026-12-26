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
InputRobotInterface = java_lazy('org.allbinary.input.automation.robot.InputRobotInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
KeyboardActionScriptInputInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface')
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
  logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START) .. require('allbinary_java').to_string(require('allbinary_java').to_string(keyActionScriptInputInterface)), 'KeyInputAutomationProcessor', commonStrings.PROCESS)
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
        toLong = (((toLong + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        require('java.lang.Thread').sleep(50)
  return
return KeyboardInputAutomationProcessor

