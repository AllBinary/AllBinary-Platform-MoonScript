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
OrderHelper = {}
package.loaded['admin.taghelpers.OrderHelper'] = OrderHelper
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
Order = java_lazy('org.allbinary.business.user.commerce.inventory.order.Order')
OrderInterface = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderInterface')
OrderProcessorUtil = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
PaymentGatewayInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface')
BasicPaymentType = java_lazy('org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType')
PaymentGatewayEntity = java_lazy('org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity')
PaymentGatewayEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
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
OrderHelper.__index = OrderHelper
OrderHelper.className = 'OrderHelper'
OrderHelper.javaClassName = 'admin.taghelpers.OrderHelper'
setmetatable(OrderHelper, {__index: TagHelper})
OrderHelper._init_fields = =>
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
  return
OrderHelper._jinit = (self, propertiesHashMap, pageContext) ->
  java_super_init(TagHelper, self)
  OrderHelper._init_fields(self)
  self.propertiesHashMap = propertiesHashMap
  self.pageContext = pageContext
  self.request = pageContext\getRequest()
  storeName = propertiesHashMap\get(StoreFrontData.getInstance().NAME)
  if not (StringValidationUtil.getInstance()\isEmpty(storeName))
    self.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
  self.weblisketSession = WeblisketSession.new(self.propertiesHashMap, self.pageContext)
  return self
OrderHelper.new = (...) ->
  self = setmetatable({}, OrderHelper)
  OrderHelper._jinit(self, ...)
  return self
OrderHelper.setPaymentGateway = =>
  jm_fn_3 = ->
    paymentGatewayBoolean = false
    orderInterface = self.weblisketSession\getOrder()
    requestPaymentGateway = self.request\getParameter(tostring(PaymentGatewayData.NAME))
    if not (StringValidationUtil.getInstance()\isEmpty(requestPaymentGateway))
      self.weblisketSession\setPaymentMethod(requestPaymentGateway)
      orderInterface\setPaymentMethod(requestPaymentGateway)
      paymentGatewayBoolean = true
    paymentGatewayEntityInterface = PaymentGatewayEntityFactory.getInstance()
    paymentTypeVector = paymentGatewayEntityInterface\findPaymentTypeVectorByStore(self.weblisketSession\getStoreName())
    if rawequal(paymentTypeVector\size(), 1)
      paymentType = paymentTypeVector\get(0)
      paymentGatewayInterface = paymentGatewayEntityInterface\getPaymentGatewayInterface(self.weblisketSession\getStoreName(), paymentType)
      paymentGateway = paymentGatewayInterface\getName()
      self.weblisketSession\setPaymentMethod(paymentGateway)
      orderInterface\setPaymentMethod(paymentGateway)
      paymentGatewayBoolean = true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Successfully set PaymentGateway Order: ')
      stringBuffer\append(orderInterface\getId())
      stringBuffer\append(' to: ')
      stringBuffer\append(orderInterface\getPaymentMethod())
      self.logUtil\putF(tostring(stringBuffer), self, 'setPaymentGateway()')
    do
      return '__jreturn', paymentGatewayBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Failed to set PaymentGateway for Order: ')
      jm_fn_4 = ->
        orderInterface = self.weblisketSession\getOrder()
        if not rawequal(orderInterface, nil)
          stringBuffer\append(orderInterface\getId())
          stringBuffer\append(' to: ')
          stringBuffer\append(orderInterface\getPaymentMethod())
        return
      try_ok_jm5, try_error_jm6, try_value_jm7 = pcall(jm_fn_4)
      if not try_ok_jm5
        ex = try_error_jm6
        if type(ex) != 'table'
          ex = require('java.lang.RuntimeException').new(tostring(ex))
        stringBuffer\append(' Exception Getting')
      self.logUtil\put(tostring(stringBuffer), self, 'setPaymentGateway()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(OrderHelper, 'setPaymentGateway', 0)
OrderHelper.process = =>
  jm_fn_8 = ->
    order = self.weblisketSession\getOrder()
    order\setStoreName(self.storeFrontInterface\getName())
    result = OrderProcessorUtil.getInstance()\process(self.weblisketSession\getUserName(), order)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(require('allbinary_java').to_string('Successfully Processed Order: ') .. require('allbinary_java').to_string(result), self, 'processOrder()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    stringBuffer = StringMaker.new()
    stringBuffer\append('Failed to Process Order: ')
    jm_fn_9 = ->
      stringBuffer\append(self.weblisketSession\getOrder()\getId())
      return
    try_ok_jm10, try_error_jm11, try_value_jm12 = pcall(jm_fn_9)
    if not try_ok_jm10
      ex = try_error_jm11
      if type(ex) != 'table'
        ex = require('java.lang.RuntimeException').new(tostring(ex))
      stringBuffer\append(' Exception Getting Id')
    error = tostring(stringBuffer)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(OrderHelper, 'process', 0)
return OrderHelper

