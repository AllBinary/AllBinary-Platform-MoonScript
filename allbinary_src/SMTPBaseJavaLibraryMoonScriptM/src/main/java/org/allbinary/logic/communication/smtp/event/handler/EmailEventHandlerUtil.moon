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
    self.logUtil\putF(tostring(stringBuffer), self, 'getEventHandler')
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

