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
-- package org.allbinary.business.user.password
Password = {}
package.loaded['org.allbinary.business.user.password.Password'] = Password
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
HashMap = java_lazy('java.util.HashMap')
Random = java_lazy('java.util.Random')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserData = java_lazy('org.allbinary.business.user.UserData')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SuperCrypt = java_lazy('org.allbinary.logic.control.crypt.SuperCrypt')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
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
Password.__index = Password
Password.className = 'Password'
Password.javaClassName = 'org.allbinary.business.user.password.Password'
Password._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.password == nil
    self.password = nil
  return
Password._jinit = (self, password) ->
  Password._init_fields(self)
  self.password = password
  return self
Password.new = (...) ->
  self = setmetatable({}, Password)
  Password._jinit(self, ...)
  return self
Password.set = (value) =>
  self.password = value
  return
Password.get = =>
  return self.password
Password.isValid = =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    valid = true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VALIDATION)
      self.logUtil\putF(require('allbinary_java').to_string('Password: ') .. require('allbinary_java').to_string(self.password), self, commonStrings.IS_VALID)
    if not (StringValidationUtil.getInstance()\isValidRequired(self.password, 6, UserData.MAXLEN))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VALIDATION)
        self.logUtil\putF('Password is invalid', self, commonStrings.IS_VALID)
      valid = false
    do
      return '__jreturn', valid
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VALIDATIONERROR)
      self.logUtil\put('Failed to validate form', 'Password', commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
Password.getValidationInfo = =>
  if not (StringValidationUtil.getInstance()\isValidRequired(self.password, 6, UserData.MAXLEN))
    return 'Please enter a Password with more than 6 characters.<br />'
  stringUtil = StringUtil.getInstance()
  return stringUtil.EMPTY_STRING
Password.toVector = (secret) =>
  self.password = StringUtil.getInstance()\getNonNull(self.password)
  random = Random.new()\nextInt(SuperCrypt.KEYMAX)
  vector = BasicArrayListD.new()
  vector\add(tostring(random))
  vector\add(secret)
  vector\add(SuperCrypt.new(random)\encrypt(self.password))
  return vector
Password.toHashMap = (secret) =>
  self.password = StringUtil.getInstance()\getNonNull(self.password)
  values = StdUtil.getInstance()\createHashMap()
  random = Random.new()\nextInt(SuperCrypt.KEYMAX)
  values\put(EntryData.getInstance().ENCRYPTION, tostring(random))
  values\put(UserData.SECRET, secret)
  values\put(UserData.PASSWORD, SuperCrypt.new(random)\encrypt(self.password))
  return values
return Password

