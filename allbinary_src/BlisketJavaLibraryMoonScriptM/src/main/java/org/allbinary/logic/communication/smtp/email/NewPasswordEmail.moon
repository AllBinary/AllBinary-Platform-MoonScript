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
NewPasswordEmail.__index = NewPasswordEmail
NewPasswordEmail.className = 'NewPasswordEmail'
NewPasswordEmail.javaClassName = 'org.allbinary.logic.communication.smtp.email.NewPasswordEmail'
NewPasswordEmail._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.abeClientInformation_pNewPasswordEmail == nil
    self.abeClientInformation_pNewPasswordEmail = nil
  if self.userInterface_pNewPasswordEmail == nil
    self.userInterface_pNewPasswordEmail = nil
  if self.newPassword_f_pNewPasswordEmail == nil
    self.newPassword_f_pNewPasswordEmail = nil
  return
NewPasswordEmail._jinit = (self, abeClientInformation, userInterface, newPassword) ->
  NewPasswordEmail._init_fields(self)
  self.abeClientInformation_pNewPasswordEmail = abeClientInformation
  self.userInterface_pNewPasswordEmail = userInterface
  self.newPassword_f_pNewPasswordEmail = newPassword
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
    emailSubject = 'New Password For User: ' .. require('allbinary_java').to_string(self.userInterface_pNewPasswordEmail\getUserName())
    emailBody = 'New Password: ' .. require('allbinary_java').to_string(self.newPassword_f_pNewPasswordEmail)
    basicEmailInfo = AdminEmailInfo.new(emailSubject, emailBody)
    emailInfo = EmailInfo.new(basicEmailInfo)
    adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation_pNewPasswordEmail, UserEmailEventNameData.NEWPASSWORD)
    adminUserEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.NEWPASSWORD, emailInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'emailAdmin', e)
  if not try_ok
    error(try_error, 0)
  return
NewPasswordEmail.notifyUser = =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
      self.logUtil\putF('Email User', self, 'notifyUser()')
    subject = 'New Password'
    body = 'New Password: ' .. require('allbinary_java').to_string(self.newPassword_f_pNewPasswordEmail)
    basicEmailInfo = AdminEmailInfo.new(subject, body)
    emailInfo = EmailInfo.new(basicEmailInfo)
    userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation_pNewPasswordEmail, UserEmailEventNameData.NEWPASSWORD, self.userInterface_pNewPasswordEmail)
    userEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.NEWPASSWORD, emailInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'notifyUser', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
return NewPasswordEmail

