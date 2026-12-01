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
-- package org.allbinary.business.user.commerce.inventory.order.status
OrderStatusEmail = {}
package.loaded['org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail'] = OrderStatusEmail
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
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
OrderHistory = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistory')
UserEntityFactory = java_lazy('org.allbinary.data.tables.user.UserEntityFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
UserEmailEventNameData = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventNameData')
UserEmailEventHandler = java_lazy('org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler')
AdminUserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons')
StoreAdminUserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons')
UserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons')
AdminEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.AdminEmailInfo')
BasicEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.BasicEmailInfo')
EmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.EmailInfo')
StoreEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.StoreEmailInfo')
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
OrderStatusEmail.__index = OrderStatusEmail
OrderStatusEmail.className = 'OrderStatusEmail'
OrderStatusEmail.javaClassName = 'org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail'
OrderStatusEmail._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  if self.orderHistory == nil
    self.orderHistory = nil
  if self.storeFrontInterface == nil
    self.storeFrontInterface = nil
  if self.user == nil
    self.user = nil
  return
OrderStatusEmail._jinit = (self, abeClientInformation, orderHistory) ->
  OrderStatusEmail._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self.orderHistory = orderHistory
  storeName = orderHistory\getStoreName()
  self.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
  self.user = UserEntityFactory.getInstance()\getUser(orderHistory\getUserName())
  return self
OrderStatusEmail.new = (...) ->
  self = setmetatable({}, OrderStatusEmail)
  OrderStatusEmail._jinit(self, ...)
  return self
OrderStatusEmail.process = =>
  self\notifyStoreAdmin()
  self\notifyUser()
  return
OrderStatusEmail.notifyStoreAdmin = =>
  jm_fn_3 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
      self.logUtil\putF('Order Email', self, 'emailStoreAdmin')
    adminEmailSubject = require('allbinary_java').to_string(require('allbinary_java').to_string('Order ') .. require('allbinary_java').to_string(self.orderHistory\getStatus())) .. require('allbinary_java').to_string(' Attempt')
    adminEmailTextBody = require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Order attempt: ') .. require('allbinary_java').to_string(self.orderHistory\getId())) .. require('allbinary_java').to_string(' Preprocessing by: ')) .. require('allbinary_java').to_string(self.user\getUserName())
    adminBasicEmailInfo = AdminEmailInfo.new(adminEmailSubject, adminEmailTextBody)
    storeAdminBasicEmailInfo = StoreEmailInfo.new(self.storeFrontInterface, adminEmailSubject, adminEmailTextBody)
    storeAdminEmailInfo = EmailInfo.new(storeAdminBasicEmailInfo)
    adminEmailInfo = EmailInfo.new(adminBasicEmailInfo)
    userEmailEventNameData = UserEmailEventNameData.getInstance(self.orderHistory\getStatus())
    adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation, userEmailEventNameData)
    storeAdminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance()\getInstance(userEmailEventNameData, self.abeClientInformation, self.storeFrontInterface)
    storeAdminUserEmailEventHandler\receiveEmailInfo(userEmailEventNameData, storeAdminEmailInfo)
    adminUserEmailEventHandler\receiveEmailInfo(userEmailEventNameData, adminEmailInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'emailAdmin', e)
  return
OrderStatusEmail.notifyUser = =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
      self.logUtil\putF('Email User', self, 'notifyUser()')
    subject = require('allbinary_java').to_string(require('allbinary_java').to_string('Order ') .. require('allbinary_java').to_string(self.orderHistory\getStatus())) .. require('allbinary_java').to_string(' Attempt')
    textBody = require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Order attempt: ') .. require('allbinary_java').to_string(self.orderHistory\getId())) .. require('allbinary_java').to_string(' Preprocessing by: ')) .. require('allbinary_java').to_string(self.user\getUserName())
    basicEmailInfo = StoreEmailInfo.new(self.storeFrontInterface, subject, textBody)
    emailInfo = EmailInfo.new(basicEmailInfo)
    userEmailEventNameData = UserEmailEventNameData.getInstance(self.orderHistory\getStatus())
    userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation, userEmailEventNameData, self.user)
    userEmailEventHandler\receiveEmailInfo(userEmailEventNameData, emailInfo)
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
return OrderStatusEmail

