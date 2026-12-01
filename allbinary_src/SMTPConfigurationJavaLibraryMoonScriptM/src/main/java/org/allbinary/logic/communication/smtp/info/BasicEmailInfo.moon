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
-- package org.allbinary.logic.communication.smtp.info
BasicEmailInfo = {}
package.loaded['org.allbinary.logic.communication.smtp.info.BasicEmailInfo'] = BasicEmailInfo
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
EmailServerConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
BasicEmailInfo.__index = BasicEmailInfo
BasicEmailInfo.className = 'BasicEmailInfo'
BasicEmailInfo.javaClassName = 'org.allbinary.logic.communication.smtp.info.BasicEmailInfo'
BasicEmailInfo._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.subject == nil
    self.subject = nil
  if self.textBody == nil
    self.textBody = nil
  if self.emailServerConfigurationInterface == nil
    self.emailServerConfigurationInterface = nil
  return
BasicEmailInfo._jinit = (self, subject, textBody) ->
  BasicEmailInfo._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.START, self, commonStrings.CONSTRUCTOR)
  self.subject = subject
  self.textBody = textBody
  return self
BasicEmailInfo.new = (...) ->
  self = setmetatable({}, BasicEmailInfo)
  BasicEmailInfo._jinit(self, ...)
  return self
BasicEmailInfo.getSubject = =>
  return self.subject
BasicEmailInfo.getTextBody = =>
  return self.textBody
BasicEmailInfo.getEmailServerConfigurationInterface = =>
  return self.emailServerConfigurationInterface
BasicEmailInfo.setEmailServerConfigurationInterface = (emailServerConfigurationInterface) =>
  self.emailServerConfigurationInterface = emailServerConfigurationInterface
  return
BasicEmailInfo.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(self\getEmailServerConfigurationInterface()))
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append('Subject: \n')
  stringBuffer\append(self\getSubject())
  stringBuffer\append('\nText Body: \n')
  stringBuffer\append(self\getTextBody())
  return tostring(stringBuffer)
BasicEmailInfo.__tostring = (self) ->
  return self\toString()
BasicEmailInfo.init = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
return BasicEmailInfo

