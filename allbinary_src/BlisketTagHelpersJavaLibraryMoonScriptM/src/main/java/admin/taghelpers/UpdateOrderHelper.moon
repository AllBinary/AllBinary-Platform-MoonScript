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
UpdateOrderHelper = {}
package.loaded['admin.taghelpers.UpdateOrderHelper'] = UpdateOrderHelper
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserData = java_lazy('org.allbinary.business.user.UserData')
BillingAddressData = java_lazy('org.allbinary.business.user.address.BillingAddressData')
ShippingAddressData = java_lazy('org.allbinary.business.user.address.ShippingAddressData')
OrderData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderData')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
PaymentData = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentData')
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
OrderHistoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
UpdateOrderHelper.__index = UpdateOrderHelper
UpdateOrderHelper.className = 'UpdateOrderHelper'
UpdateOrderHelper.javaClassName = 'admin.taghelpers.UpdateOrderHelper'
setmetatable(UpdateOrderHelper, {__index: TagHelper})
UpdateOrderHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.request == nil
    self.request = nil
  if self.entryId == nil
    self.entryId = nil
  if self.orderId == nil
    self.orderId = nil
  if self.userName == nil
    self.userName = nil
  if self.storeName == nil
    self.storeName = nil
  if self.shipDate == nil
    self.shipDate = nil
  if self.orderDate == nil
    self.orderDate = nil
  if self.transDate == nil
    self.transDate = nil
  if self.cancelDate == nil
    self.cancelDate = nil
  if self.status == nil
    self.status = nil
  if self.paymentMethod == nil
    self.paymentMethod = nil
  if self.name_f == nil
    self.name_f = nil
  if self.type == nil
    self.type = nil
  if self.expiration == nil
    self.expiration = nil
  if self.number == nil
    self.number = nil
  if self.encryption == nil
    self.encryption = nil
  if self.billingName == nil
    self.billingName = nil
  if self.billingStreet == nil
    self.billingStreet = nil
  if self.billingCity == nil
    self.billingCity = nil
  if self.billingState == nil
    self.billingState = nil
  if self.billingCode == nil
    self.billingCode = nil
  if self.billingCountry == nil
    self.billingCountry = nil
  if self.shippingName == nil
    self.shippingName = nil
  if self.shippingStreet == nil
    self.shippingStreet = nil
  if self.shippingCity == nil
    self.shippingCity = nil
  if self.shippingState == nil
    self.shippingState = nil
  if self.shippingCode == nil
    self.shippingCode = nil
  if self.shippingCountry == nil
    self.shippingCountry = nil
  if self.shippingMethodName == nil
    self.shippingMethodName = nil
  if self.subTotal == nil
    self.subTotal = nil
  if self.shippingCost == nil
    self.shippingCost = nil
  if self.tax == nil
    self.tax = nil
  if self.total == nil
    self.total = nil
  if self.special == nil
    self.special = nil
  if self.userComment == nil
    self.userComment = nil
  if self.userCancelComment == nil
    self.userCancelComment = nil
  if self.storeComment == nil
    self.storeComment = nil
  if self.storeCancelComment == nil
    self.storeCancelComment = nil
  return
UpdateOrderHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(TagHelper, self)
  UpdateOrderHelper._init_fields(self)
  self.request = pageContext\getRequest()
  self\getFormData()
  return self
UpdateOrderHelper.new = (...) ->
  self = setmetatable({}, UpdateOrderHelper)
  UpdateOrderHelper._jinit(self, ...)
  return self
UpdateOrderHelper.getFormData = =>
  self.entryId = self.request\getParameter(EntryData.getInstance().ID)
  self.orderId = self.request\getParameter(OrderData.ID)
  self.userName = self.request\getParameter(UserData.USERNAME)
  self.storeName = self.request\getParameter(StoreFrontData.getInstance().NAME)
  self.shipDate = self.request\getParameter(OrderHistoryData.SHIPPEDDATE)
  self.orderDate = self.request\getParameter(OrderHistoryData.ORDERDATE)
  self.transDate = self.request\getParameter(OrderHistoryData.TRANSDATE)
  self.cancelDate = self.request\getParameter(OrderHistoryData.CANCELDATE)
  self.status = self.request\getParameter(OrderHistoryData.STATUS)
  self.paymentMethod = self.request\getParameter(PaymentData.METHOD)
  self.name_f = self.request\getParameter(PaymentData.NAME)
  self.type = self.request\getParameter(PaymentData.TYPE)
  self.expiration = self.request\getParameter(PaymentData.EXPIRATION)
  self.number = self.request\getParameter(PaymentData.NUMBER)
  self.encryption = self.request\getParameter(EntryData.getInstance().ENCRYPTION)
  self.billingName = self.request\getParameter(BillingAddressData.NAME)
  self.billingStreet = self.request\getParameter(BillingAddressData.STREET)
  self.billingCity = self.request\getParameter(BillingAddressData.CITY)
  self.billingState = self.request\getParameter(BillingAddressData.STATE)
  self.billingCode = self.request\getParameter(BillingAddressData.CODE)
  self.billingCountry = self.request\getParameter(BillingAddressData.COUNTRY)
  self.shippingName = self.request\getParameter(ShippingAddressData.NAME)
  self.shippingStreet = self.request\getParameter(ShippingAddressData.STREET)
  self.shippingCity = self.request\getParameter(ShippingAddressData.CITY)
  self.shippingState = self.request\getParameter(ShippingAddressData.STATE)
  self.shippingCode = self.request\getParameter(ShippingAddressData.CODE)
  self.shippingCountry = self.request\getParameter(ShippingAddressData.COUNTRY)
  self.shippingMethodName = self.request\getParameter(ShippingMethodData.NAME)
  self.subTotal = self.request\getParameter(OrderHistoryData.SUBTOTAL)
  self.shippingCost = self.request\getParameter(OrderHistoryData.SHIPPINGCOST)
  self.tax = self.request\getParameter(OrderHistoryData.TAX)
  self.total = self.request\getParameter(OrderHistoryData.TOTAL)
  self.special = self.request\getParameter(EntryData.getInstance().SPECIAL)
  self.userComment = self.request\getParameter(OrderData.CUSTOMERCOMMENT)
  self.userCancelComment = self.request\getParameter(OrderData.CUSTOMERCANCELCOMMENT)
  self.storeComment = self.request\getParameter(OrderData.STORECOMMENT)
  self.storeCancelComment = self.request\getParameter(OrderData.STORECANCELCOMMENT)
  return
java_overload(UpdateOrderHelper, 'getFormData', 0, nil, '')
UpdateOrderHelper.update = =>
  jm_fn_3 = ->
    success = 'Successful update'
    orderHashMap = StdUtil.getInstance()\createHashMap()
    whereHashMap = StdUtil.getInstance()\createHashMap()
    orderHashMap\put(EntryData.getInstance().ID, self.entryId)
    orderHashMap\put(OrderData.ID, self.orderId)
    orderHashMap\put(UserData.USERNAME, self.userName)
    orderHashMap\put(StoreFrontData.getInstance().NAME, self.storeName)
    orderHashMap\put(OrderHistoryData.SHIPPEDDATE, self.shipDate)
    orderHashMap\put(OrderHistoryData.ORDERDATE, self.orderDate)
    orderHashMap\put(OrderHistoryData.TRANSDATE, self.transDate)
    orderHashMap\put(OrderHistoryData.CANCELDATE, self.cancelDate)
    orderHashMap\put(OrderHistoryData.STATUS, self.status)
    orderHashMap\put(PaymentData.METHOD, self.paymentMethod)
    orderHashMap\put(PaymentData.NAME, self.name_f)
    orderHashMap\put(PaymentData.TYPE, self.type)
    orderHashMap\put(PaymentData.EXPIRATION, self.expiration)
    orderHashMap\put(BillingAddressData.NAME, self.billingName)
    orderHashMap\put(BillingAddressData.STREET, self.billingStreet)
    orderHashMap\put(BillingAddressData.CITY, self.billingCity)
    orderHashMap\put(BillingAddressData.STATE, self.billingState)
    orderHashMap\put(BillingAddressData.CODE, self.billingCode)
    orderHashMap\put(BillingAddressData.COUNTRY, self.billingCountry)
    orderHashMap\put(ShippingAddressData.NAME, self.shippingName)
    orderHashMap\put(ShippingAddressData.STREET, self.shippingStreet)
    orderHashMap\put(ShippingAddressData.CITY, self.shippingCity)
    orderHashMap\put(ShippingAddressData.STATE, self.shippingState)
    orderHashMap\put(ShippingAddressData.CODE, self.shippingCode)
    orderHashMap\put(ShippingAddressData.COUNTRY, self.shippingCountry)
    orderHashMap\put(ShippingMethodData.NAME, self.shippingMethodName)
    orderHashMap\put(OrderHistoryData.SUBTOTAL, self.subTotal)
    orderHashMap\put(OrderHistoryData.SHIPPINGCOST, self.shippingCost)
    orderHashMap\put(OrderHistoryData.TAX, self.tax)
    orderHashMap\put(OrderHistoryData.TOTAL, self.total)
    orderHashMap\put(EntryData.getInstance().SPECIAL, self.special)
    orderHashMap\put(OrderData.CUSTOMERCOMMENT, self.userComment)
    orderHashMap\put(OrderData.CUSTOMERCANCELCOMMENT, self.userCancelComment)
    orderHashMap\put(OrderData.STORECOMMENT, self.storeComment)
    orderHashMap\put(OrderData.STORECANCELCOMMENT, self.storeCancelComment)
    whereHashMap\put(OrderData.ID, self.orderId)
    OrderHistoryEntityFactory.getInstance()\update(whereHashMap, orderHashMap)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'update()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to update order table'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(UpdateOrderHelper, 'update', 0, nil, '')
return UpdateOrderHelper

