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
-- package org.allbinary.logic.communication.smtp.event.handler
EmailEventHandlerUtil = {}
package.loaded['org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil'] = EmailEventHandlerUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
UserConfigurationInterface = java_lazy('org.allbinary.business.user.modules.configuration.UserConfigurationInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
UserEmailConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface')
UserEmailEventsConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface')
UserEmailEventListenerInterface = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface')
UserEmailEventNameData = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventNameData')
LogUserEmailEventListenerModule = java_lazy('org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
UserEmailEventHandler = java_lazy('org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler')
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
EmailEventHandlerUtil.__index = EmailEventHandlerUtil
EmailEventHandlerUtil.className = 'EmailEventHandlerUtil'
EmailEventHandlerUtil.javaClassName = 'org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil'
EmailEventHandlerUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
EmailEventHandlerUtil.getInstance = ->
  return EmailEventHandlerUtil.instance_f
EmailEventHandlerUtil._jinit = (self) ->
  EmailEventHandlerUtil._init_fields(self)
  return self
EmailEventHandlerUtil.new = (...) ->
  self = setmetatable({}, EmailEventHandlerUtil)
  EmailEventHandlerUtil._jinit(self, ...)
  return self
EmailEventHandlerUtil.getEventHandler = (abeClientInformation, userEmailEventNameData, userVector) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Returning UserEmailEventHandler for ')
    stringBuffer\appendint(userVector\size())
    stringBuffer\append(' users.')
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'getEventHandler')
  userEmailEventHandler = UserEmailEventHandler.new()
  userEmailEventHandler\addListener(LogUserEmailEventListenerModule.new())
  size = userVector\size()
  for index = 0, size - 1
    userInterface = userVector\get(index)
    vector = EmailEventHandlerUtil.getUserEmailEventListenerVector(abeClientInformation, userEmailEventNameData, userInterface)
    userEmailEventHandler\addListener(vector)
  return userEmailEventHandler
EmailEventHandlerUtil.getUserEmailEventListenerVector = (abeClientInformation, userEmailEventNameData, userInterface) ->
  userConfigurationInterface = userInterface\getUserConfigurationInterface()
  userEmailConfigurationInterface = userConfigurationInterface\getUserEmailConfigurationInterface()
  userEmailEventsConfigurationInterface = userEmailConfigurationInterface\getUserEmailEventsConfigurationInterface()
  userEmailEventListenerInterface = userEmailEventsConfigurationInterface\getEventListener(abeClientInformation, userEmailEventNameData, userInterface)
  vector = BasicArrayListD.new()
  vector\add(userEmailEventListenerInterface)
  return vector
EmailEventHandlerUtil.instance_f = EmailEventHandlerUtil.new()
return EmailEventHandlerUtil

