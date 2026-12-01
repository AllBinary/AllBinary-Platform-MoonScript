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
-- package org.allbinary.logic.communication.smtp.event.modules.log
LogUserEmailEventListenerModule = {}
package.loaded['org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule'] = LogUserEmailEventListenerModule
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
EmailEvent = java_lazy('org.allbinary.logic.communication.smtp.event.EmailEvent')
UserEmailEventListenerInterface = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface')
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
LogUserEmailEventListenerModule.__index = LogUserEmailEventListenerModule
LogUserEmailEventListenerModule.className = 'LogUserEmailEventListenerModule'
LogUserEmailEventListenerModule.javaClassName = 'org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule'
LogUserEmailEventListenerModule.java_implements = ' UserEmailEventListenerInterface '
LogUserEmailEventListenerModule.java_interfaces = ->
  return {UserEmailEventListenerInterface}
LogUserEmailEventListenerModule._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
LogUserEmailEventListenerModule._jinit = (self) ->
  LogUserEmailEventListenerModule._init_fields(self)
  return self
LogUserEmailEventListenerModule.new = (...) ->
  self = setmetatable({}, LogUserEmailEventListenerModule)
  LogUserEmailEventListenerModule._jinit(self, ...)
  return self
LogUserEmailEventListenerModule.onEmailSendRequest = (userEmailInfoEvent) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    message = require('allbinary_java').to_string('Logging EmailEvent - Temporary Listener for debugging.\n\n') .. require('allbinary_java').to_string(tostring(userEmailInfoEvent))
    self.logUtil\putF(message, self, 'onEmailSendRequest')
  return
return LogUserEmailEventListenerModule

