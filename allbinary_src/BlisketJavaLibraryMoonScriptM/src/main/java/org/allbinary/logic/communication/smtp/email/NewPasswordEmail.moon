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
-- package org.allbinary.logic.communication.smtp.email
NewPasswordEmail = {}
package.loaded['org.allbinary.logic.communication.smtp.email.NewPasswordEmail'] = NewPasswordEmail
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
UserEmailEventNameData = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventNameData')
UserEmailEventHandler = java_lazy('org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler')
AdminUserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons')
UserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons')
AdminEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.AdminEmailInfo')
BasicEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.BasicEmailInfo')
EmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.EmailInfo')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
NewPasswordEmail.__index = NewPasswordEmail
NewPasswordEmail.className = 'NewPasswordEmail'
NewPasswordEmail.javaClassName = 'org.allbinary.logic.communication.smtp.email.NewPasswordEmail'
NewPasswordEmail._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  if self.userInterface == nil
    self.userInterface = nil
  if self.newPassword_f == nil
    self.newPassword_f = nil
  return
NewPasswordEmail._jinit = (self, abeClientInformation, userInterface, newPassword) ->
  NewPasswordEmail._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self.userInterface = userInterface
  self.newPassword_f = newPassword
  return self
NewPasswordEmail.new = (...) ->
  self = setmetatable({}, NewPasswordEmail)
  NewPasswordEmail._jinit(self, ...)
  return self
NewPasswordEmail.process = =>
  self\notifyStoreAdmin()
  self\notifyUser()
  return
NewPasswordEmail.notifyStoreAdmin = =>
  jm_fn_3 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
      self.logUtil\putF('notifyStoreAdmin', self, 'notifyStoreAdmin')
    emailSubject = require('allbinary_java').to_string('New Password For User: ') .. require('allbinary_java').to_string(self.userInterface\getUserName())
    emailBody = require('allbinary_java').to_string('New Password: ') .. require('allbinary_java').to_string(self.newPassword_f)
    basicEmailInfo = AdminEmailInfo.new(emailSubject, emailBody)
    emailInfo = EmailInfo.new(basicEmailInfo)
    adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation, UserEmailEventNameData.NEWPASSWORD)
    adminUserEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.NEWPASSWORD, emailInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'emailAdmin', e)
  return
NewPasswordEmail.notifyUser = =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
      self.logUtil\putF('Email User', self, 'notifyUser()')
    subject = 'New Password'
    body = require('allbinary_java').to_string('New Password: ') .. require('allbinary_java').to_string(self.newPassword_f)
    basicEmailInfo = AdminEmailInfo.new(subject, body)
    emailInfo = EmailInfo.new(basicEmailInfo)
    userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation, UserEmailEventNameData.NEWPASSWORD, self.userInterface)
    userEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.NEWPASSWORD, emailInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'notifyUser', e)
    error(e, 0)
  return
return NewPasswordEmail

