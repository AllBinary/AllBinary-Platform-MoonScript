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
-- package taghelpers
OrderHistoryHelper = {}
package.loaded['taghelpers.OrderHistoryHelper'] = OrderHistoryHelper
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
TagHelper = require('admin.taghelpers.TagHelper')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
OrderData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderData')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
OrderHistoryFactory = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory')
OrderHistoryInterface = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface')
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
OrderHistoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory')
OrderHistoryEntityInterface = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
OrderHistoryHelper.__index = OrderHistoryHelper
OrderHistoryHelper.className = 'OrderHistoryHelper'
OrderHistoryHelper.javaClassName = 'taghelpers.OrderHistoryHelper'
setmetatable(OrderHistoryHelper, {__index: TagHelper})
OrderHistoryHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.weblisketSession == nil
    self.weblisketSession = nil
  if self.storeFrontInterface == nil
    self.storeFrontInterface = nil
  if self.propertiesHashMap == nil
    self.propertiesHashMap = nil
  if self.pageContext == nil
    self.pageContext = nil
  if self.request == nil
    self.request = nil
  if self.streetAddress == nil
    self.streetAddress = nil
  if self.id == nil
    self.id = nil
  if self.groupId == nil
    self.groupId = nil
  if self.status == nil
    self.status = nil
  if self.newStatus == nil
    self.newStatus = nil
  return
OrderHistoryHelper._jinit = (self, propertiesHashMap, pageContext) ->
  java_super_init(TagHelper, self)
  OrderHistoryHelper._init_fields(self)
  self.propertiesHashMap = propertiesHashMap
  self.pageContext = pageContext
  self.request = pageContext\getRequest()
  storeName = propertiesHashMap\get(StoreFrontData.getInstance().NAME)
  self.newStatus = propertiesHashMap\get(OrderHistoryData.STATUS)
  if not rawequal(storeName, nil)
    self.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
  self\getFormData()
  return self
OrderHistoryHelper.new = (...) ->
  self = setmetatable({}, OrderHistoryHelper)
  OrderHistoryHelper._jinit(self, ...)
  return self
OrderHistoryHelper.getFormData = =>
  self.id = self.request\getParameter(OrderData.ID)
  self.groupId = self.request\getParameter(ShippingMethodData.GROUP)
  if rawequal(self.newStatus, nil)
    self.newStatus = self.request\getParameter(OrderHistoryData.STATUS)
  return
java_overload(OrderHistoryHelper, 'getFormData', 0)
OrderHistoryHelper.setOrderStatus = =>
  jm_fn_3 = ->
    success = require('allbinary_java').to_string('Status successfully set to: ') .. require('allbinary_java').to_string(self.status)
    orderReviewInterface = OrderHistoryFactory.getInstance(self.id)
    status = orderReviewInterface\getStatus()
    if rawequal(((status < OrderHistoryData.CANCELLED and (-1)) or (status > OrderHistoryData.CANCELLED and 1) or 0), 0)
      do
        return '__jreturn', require('allbinary_java').to_string(require('allbinary_java').to_string('Order ') .. require('allbinary_java').to_string(self.id)) .. require('allbinary_java').to_string(' Already Cancelled<br/>')
    elseif rawequal(((status < OrderHistoryData.SHIPPED and (-1)) or (status > OrderHistoryData.SHIPPED and 1) or 0), 0)
      do
        return '__jreturn', require('allbinary_java').to_string(require('allbinary_java').to_string('Order ') .. require('allbinary_java').to_string(self.id)) .. require('allbinary_java').to_string(' Already Shipped. You can\'t cancel a shipped order.<br/>')
    elseif rawequal(((status < OrderHistoryData.PREPROCESSING and (-1)) or (status > OrderHistoryData.PREPROCESSING and 1) or 0), 0)
      do
        return '__jreturn', require('allbinary_java').to_string(require('allbinary_java').to_string('Order ') .. require('allbinary_java').to_string(self.id)) .. require('allbinary_java').to_string(' has been cancelled.<br/>')
    elseif rawequal(((status < OrderHistoryData.PARTIALLYSHIPPED and (-1)) or (status > OrderHistoryData.PARTIALLYSHIPPED and 1) or 0), 0)
      do
        return '__jreturn', require('allbinary_java').to_string(require('allbinary_java').to_string('Order ') .. require('allbinary_java').to_string(self.id)) .. require('allbinary_java').to_string(' Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>')
    elseif rawequal(((status < OrderHistoryData.PROCESSING and (-1)) or (status > OrderHistoryData.PROCESSING and 1) or 0), 0)
      orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance()
      orderHistoryEntityInterface\setStatus(self.id, self.newStatus)
      do
        return '__jreturn', require('allbinary_java').to_string(require('allbinary_java').to_string('Order ') .. require('allbinary_java').to_string(self.id)) .. require('allbinary_java').to_string(' has been cancelled.<br/>')
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'setOrderStatus()')
    do
      return '__jreturn', 'Error Setting Order Status'
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to set order status'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setOrderStatus()', e)
    return require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(error) .. require('allbinary_java').to_string('<br/>')) .. require('allbinary_java').to_string('Exception: ')) .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('<br/>')
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(OrderHistoryHelper, 'setOrderStatus', 0)
return OrderHistoryHelper

