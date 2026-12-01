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
-- package org.allbinary.business.user
UserData = {}
package.loaded['org.allbinary.business.user.UserData'] = UserData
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
UserData.__index = UserData
UserData.className = 'UserData'
UserData.javaClassName = 'org.allbinary.business.user.UserData'
UserData._jinit = (self) ->
  return self
UserData.new = (...) ->
  self = setmetatable({}, UserData)
  UserData._jinit(self, ...)
  return self
UserData.MAXLEN = 250
UserData.NAME = 'USER_NAME'
UserData.USERNAME = 'CUSTOMER_USER_NAME'
UserData.PASSWORD = 'CUSTOMER_PASSWORD'
UserData.PREFIXNAME = 'CUSTOMER_PREFIX_NAME'
UserData.FIRSTNAME = 'CUSTOMER_FIRST_NAME'
UserData.LASTNAME = 'CUSTOMER_LAST_NAME'
UserData.MIDDLENAME = 'CUSTOMER_MIDDLE_NAME'
UserData.SUFFIXNAME = 'CUSTOMER_SUFFIX_NAME'
UserData.COMPANY = 'CUSTOMER_COMPANY'
UserData.POSITIONATCOMPANY = 'CUSTOMER_POSITION_AT_COMPANY'
UserData.MAINEMAIL = 'CUSTOMER_MAIN_EMAIL'
UserData.SECONDARYEMAIL = 'CUSTOMER_SECONDARY_EMAIL'
UserData.HOMEPHONE = 'CUSTOMER_HOME_PHONE'
UserData.CELLPHONE = 'CUSTOMER_CELL_PHONE'
UserData.WORKPHONE = 'CUSTOMER_WORK_PHONE'
UserData.OTHERCONTACT = 'CUSTOMER_OTHER_CONTACT'
UserData.ELECTRONICDEVICE = 'CUSTOMER_ELECTRONIC_DEVICE'
UserData.FAX = 'CUSTOMER_FAX'
UserData.SECRET = 'CUSTOMER_SECRET'
UserData.PERMISSIONS = 'CUSTOMER_PERMISSIONS'
UserData.CONFIGURATION = 'CUSTOMER_CONFIGURATION'
return UserData

