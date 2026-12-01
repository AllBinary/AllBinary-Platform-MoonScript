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
UserEmailEventNameData.__index = UserEmailEventNameData
UserEmailEventNameData.className = 'UserEmailEventNameData'
UserEmailEventNameData.javaClassName = 'org.allbinary.logic.communication.smtp.event.UserEmailEventNameData'
UserEmailEventNameData._init_fields = =>
  if self.eventNameId == nil
    self.eventNameId = 0
  if self.eventHandlerName == nil
    self.eventHandlerName = nil
  return
UserEmailEventNameData._jinit = (self, eventHandlerName) ->
  UserEmailEventNameData._init_fields(self)
  self.eventHandlerName = eventHandlerName
  self\initNextId()
  UserEmailEventNameData.userNameEvenNameHashMap\put(self.eventHandlerName, self)
  return self
UserEmailEventNameData.new = (...) ->
  self = setmetatable({}, UserEmailEventNameData)
  UserEmailEventNameData._jinit(self, ...)
  return self
UserEmailEventNameData.initNextId = =>
  self.eventNameId = UserEmailEventNameData.nextId
  UserEmailEventNameData.nextId = UserEmailEventNameData.nextId + 1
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
  return self.eventHandlerName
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

