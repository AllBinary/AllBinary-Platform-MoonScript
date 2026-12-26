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
-- package org.allbinary.logic.communication.smtp.event
UserEmailEventNameData = {}
package.loaded['org.allbinary.logic.communication.smtp.event.UserEmailEventNameData'] = UserEmailEventNameData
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
HashMap = java_lazy('java.util.HashMap')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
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
UserEmailEventNameData.__index = UserEmailEventNameData
UserEmailEventNameData.className = 'UserEmailEventNameData'
UserEmailEventNameData.javaClassName = 'org.allbinary.logic.communication.smtp.event.UserEmailEventNameData'
UserEmailEventNameData._init_fields = =>
  if self.eventNameId_pUserEmailEventNameData == nil
    self.eventNameId_pUserEmailEventNameData = 0
  if self.eventHandlerName_pUserEmailEventNameData == nil
    self.eventHandlerName_pUserEmailEventNameData = nil
  return
UserEmailEventNameData._jinit = (self, eventHandlerName) ->
  UserEmailEventNameData._init_fields(self)
  self.eventHandlerName_pUserEmailEventNameData = eventHandlerName
  self\initNextId()
  UserEmailEventNameData.userNameEvenNameHashMap\put(self.eventHandlerName_pUserEmailEventNameData, self)
  return self
UserEmailEventNameData.new = (...) ->
  self = setmetatable({}, UserEmailEventNameData)
  UserEmailEventNameData._jinit(self, ...)
  return self
UserEmailEventNameData.initNextId = =>
  self.eventNameId_pUserEmailEventNameData = UserEmailEventNameData.nextId
  UserEmailEventNameData.nextId = (((UserEmailEventNameData.nextId + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
UserEmailEventNameData.isEvent = (userEmailEventNameString) =>
  return UserEmailEventNameData.userNameEvenNameHashMap\containsKey(userEmailEventNameString)
UserEmailEventNameData.getInstance = (userEmailEventNameString) ->
  userEmailEventNameData = UserEmailEventNameData.userNameEvenNameHashMap\get(userEmailEventNameString)
  if rawequal(userEmailEventNameData, nil)
    error(require('java.lang.Exception').new(), 0)
  else
    return userEmailEventNameData
  return
UserEmailEventNameData.toString = =>
  return self.eventHandlerName_pUserEmailEventNameData
UserEmailEventNameData.__tostring = (self) ->
  return self\toString()
UserEmailEventNameData.userNameEvenNameHashMap = StdUtil.getInstance()\createHashMap()
UserEmailEventNameData.nextId = 0
UserEmailEventNameData.INSTALLER = UserEmailEventNameData.new('Installer')
UserEmailEventNameData.EXCEPTION = UserEmailEventNameData.new('Exception')
UserEmailEventNameData.LOGGEDEXCEPTION = UserEmailEventNameData.new('Logged Exception')
UserEmailEventNameData.ERROR = UserEmailEventNameData.new('Error')
UserEmailEventNameData.OUTOFMEMORY = UserEmailEventNameData.new('Out Of Memory Error')
UserEmailEventNameData.ADMINGENERATINGSTATICPAGES = UserEmailEventNameData.new('Admin Generating Static Pages')
UserEmailEventNameData.STOREERROROCCURRED = UserEmailEventNameData.new('Store Error Occurred')
UserEmailEventNameData.STOREOUTOFMEMORY = UserEmailEventNameData.new('Store Out Of Memory Error')
UserEmailEventNameData.STORECREATED = UserEmailEventNameData.new('Store Created')
UserEmailEventNameData.STOREOPENED = UserEmailEventNameData.new('Store Opened')
UserEmailEventNameData.STORECLOSED = UserEmailEventNameData.new('Store Closed')
UserEmailEventNameData.STOREGENERATINGSTATICPAGES = UserEmailEventNameData.new('Store Generating Static Pages')
UserEmailEventNameData.PRODUCTISOUT = UserEmailEventNameData.new('Product Is Out')
UserEmailEventNameData.PRODUCTISAVAILABLE = UserEmailEventNameData.new('Product Is Available')
UserEmailEventNameData.PRODUCTISOLD = UserEmailEventNameData.new('Product Is Old')
UserEmailEventNameData.PRODUCTISONSALE = UserEmailEventNameData.new('Product Is On Sale')
UserEmailEventNameData.PRODUCTSALEISOVER = UserEmailEventNameData.new('Product Sale Is Over')
UserEmailEventNameData.ORDERPREPROCESSING = UserEmailEventNameData.new(OrderHistoryData.PREPROCESSING)
UserEmailEventNameData.ORDERPROCESSING = UserEmailEventNameData.new(OrderHistoryData.PROCESSING)
UserEmailEventNameData.ORDERCANCELLED = UserEmailEventNameData.new(OrderHistoryData.CANCELLED)
UserEmailEventNameData.ORDERPARTIALLYSHIPPED = UserEmailEventNameData.new(OrderHistoryData.PARTIALLYSHIPPED)
UserEmailEventNameData.ORDERSHIPPED = UserEmailEventNameData.new(OrderHistoryData.SHIPPED)
UserEmailEventNameData.QUOTEREQUEST = UserEmailEventNameData.new('Quote Request')
UserEmailEventNameData.NEWPASSWORD = UserEmailEventNameData.new('New Password')
return UserEmailEventNameData

