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
-- package admin.taghelpers
OrderHistoryRequestHelper = {}
package.loaded['admin.taghelpers.OrderHistoryRequestHelper'] = OrderHistoryRequestHelper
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
OrderData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderData')
OrderHistory = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistory')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
OrderStatusEmail = java_lazy('org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail')
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
OrderHistoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory')
OrderItemsEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TagHelper = require('admin.taghelpers.TagHelper')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
OrderHistoryRequestHelper.__index = OrderHistoryRequestHelper
OrderHistoryRequestHelper.className = 'OrderHistoryRequestHelper'
OrderHistoryRequestHelper.javaClassName = 'admin.taghelpers.OrderHistoryRequestHelper'
setmetatable(OrderHistoryRequestHelper, {__index: TagHelper})
OrderHistoryRequestHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  if self.request == nil
    self.request = nil
  if self.id == nil
    self.id = nil
  if self.groupId == nil
    self.groupId = nil
  if self.status == nil
    self.status = nil
  return
OrderHistoryRequestHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(TagHelper, self)
  OrderHistoryRequestHelper._init_fields(self)
  self.request = pageContext\getRequest()
  self\getFormData()
  return self
OrderHistoryRequestHelper.new = (...) ->
  self = setmetatable({}, OrderHistoryRequestHelper)
  OrderHistoryRequestHelper._jinit(self, ...)
  return self
OrderHistoryRequestHelper.getFormData = =>
  self.id = self.request\getParameter(OrderData.ID)
  self.groupId = self.request\getParameter(ShippingMethodData.GROUP)
  self.status = self.request\getParameter(OrderHistoryData.STATUS)
  return
java_overload(OrderHistoryRequestHelper, 'getFormData', 0)
OrderHistoryRequestHelper.setOrderStatus_j0 = =>
  jm_fn_3 = ->
    if not rawequal(((self.groupId < CommonPhoneStrings.getInstance().ZERO and (-1)) or (self.groupId > CommonPhoneStrings.getInstance().ZERO and 1) or 0), 0)
      if OrderItemsEntityFactory.getInstance()\isEverythingShipped(self.id)
        self.status = OrderHistoryData.SHIPPED
      else
        self.status = OrderHistoryData.PARTIALLYSHIPPED
    success = require('allbinary_java').to_string('Status successfully set to: ') .. require('allbinary_java').to_string(self.status)
    OrderHistoryEntityFactory.getInstance()\setStatus(self.id, self.status)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF('Success', self, 'setOrderStatus()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to set order status'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setOrderStatus()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
OrderHistoryRequestHelper.setOrderStatus_j1 = (newStatus) =>
  jm_fn_4 = ->
    if rawequal(newStatus, nil)
      newStatus = self.status
    success = require('allbinary_java').to_string('Status successfully set to: ') .. require('allbinary_java').to_string(newStatus)
    OrderHistoryEntityFactory.getInstance()\setStatus(self.id, newStatus)
    orderHistory = OrderHistoryEntityFactory.getInstance()\getOrder(self.id)
    OrderStatusEmail.new(self.abeClientInformation, orderHistory)\process()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF('Success', self, 'setOrderStatus()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to view order table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setOrderStatus(newStatus)', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
OrderHistoryRequestHelper.setOrderStatus = (...) =>
  count = select('#', ...)
  if count == 0
    return self\setOrderStatus_j0(...)
  if count == 1
    return self\setOrderStatus_j1(...)
  parent = getmetatable(OrderHistoryRequestHelper).__index
  if parent.setOrderStatus
    return parent.setOrderStatus(self, ...)
  error('No method setOrderStatus takes ' .. count .. ' arguments')
  return
OrderHistoryRequestHelper.setOrderStatus__jdispatcher = OrderHistoryRequestHelper.setOrderStatus
return OrderHistoryRequestHelper

