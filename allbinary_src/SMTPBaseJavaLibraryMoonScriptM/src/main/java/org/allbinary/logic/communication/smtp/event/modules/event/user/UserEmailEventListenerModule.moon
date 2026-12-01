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
-- package org.allbinary.logic.communication.smtp.event.modules.event.user
UserEmailEventListenerModule = {}
package.loaded['org.allbinary.logic.communication.smtp.event.modules.event.user.UserEmailEventListenerModule'] = UserEmailEventListenerModule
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
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BasicEmail = java_lazy('org.allbinary.logic.communication.smtp.BasicEmail')
EmailInterface = java_lazy('org.allbinary.logic.communication.smtp.EmailInterface')
EmailEvent = java_lazy('org.allbinary.logic.communication.smtp.event.EmailEvent')
UserEmailEventListenerInterface = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface')
EmailQueueFactory = java_lazy('org.allbinary.logic.communication.smtp.queue.EmailQueueFactory')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
UserEmailEventListenerModule.__index = UserEmailEventListenerModule
UserEmailEventListenerModule.className = 'UserEmailEventListenerModule'
UserEmailEventListenerModule.javaClassName = 'org.allbinary.logic.communication.smtp.event.modules.event.user.UserEmailEventListenerModule'
UserEmailEventListenerModule.java_implements = ' UserEmailEventListenerInterface '
UserEmailEventListenerModule.java_interfaces = ->
  return {UserEmailEventListenerInterface}
UserEmailEventListenerModule._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.userInterface == nil
    self.userInterface = nil
  return
UserEmailEventListenerModule._jinit = (self, userInterface) ->
  UserEmailEventListenerModule._init_fields(self)
  self.userInterface = userInterface
  return self
UserEmailEventListenerModule.new = (...) ->
  self = setmetatable({}, UserEmailEventListenerModule)
  UserEmailEventListenerModule._jinit(self, ...)
  return self
UserEmailEventListenerModule.onEmailSendFailure = (emailEvent) =>
  to = self.userInterface\getSecondaryEmail()
  email = BasicEmail.new(emailEvent\getEmailInfo(), to)
  EmailQueueFactory.getInstance()\offer(email\getEmail())
  return
UserEmailEventListenerModule.onEmailSendRequest = (emailEvent) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    self.logUtil\putF(require('allbinary_java').to_string('Add Email To Que For Sending: ') .. require('allbinary_java').to_string(tostring(emailEvent)), self, 'onEmailSendRequest')
  to = self.userInterface\getMainEmail()
  email = BasicEmail.new(emailEvent\getEmailInfo(), to)
  EmailQueueFactory.getInstance()\offer(email\getEmail())
  return
return UserEmailEventListenerModule

