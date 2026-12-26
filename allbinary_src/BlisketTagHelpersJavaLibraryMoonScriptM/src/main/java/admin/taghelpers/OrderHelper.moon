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
    requestPaymentGateway = self.request\getParameter(require('allbinary_java').to_string(PaymentGatewayData.NAME))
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
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'setPaymentGateway()')
    do
      return '__jreturn', paymentGatewayBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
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
          try_error_jm6 = require('allbinary_java').throwable(try_error_jm6)
          if require('allbinary_java').catches(try_error_jm6, 'Exception')
            try_ok_jm5 = true
            ex = try_error_jm6
            stringBuffer\append(' Exception Getting')
        if not try_ok_jm5
          error(try_error_jm6, 0)
        self.logUtil\put(require('allbinary_java').to_string(stringBuffer), self, 'setPaymentGateway()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(OrderHelper, 'setPaymentGateway', 0, nil, '')
OrderHelper.process = =>
  jm_fn_8 = ->
    order = self.weblisketSession\getOrder()
    order\setStoreName(self.storeFrontInterface\getName())
    result = OrderProcessorUtil.getInstance()\process(self.weblisketSession\getUserName(), order)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF('Successfully Processed Order: ' .. require('allbinary_java').to_string(result), self, 'processOrder()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      stringBuffer = StringMaker.new()
      stringBuffer\append('Failed to Process Order: ')
      jm_fn_9 = ->
        stringBuffer\append(self.weblisketSession\getOrder()\getId())
        return
      try_ok_jm10, try_error_jm11, try_value_jm12 = pcall(jm_fn_9)
      if not try_ok_jm10
        try_error_jm11 = require('allbinary_java').throwable(try_error_jm11)
        if require('allbinary_java').catches(try_error_jm11, 'Exception')
          try_ok_jm10 = true
          ex = try_error_jm11
          stringBuffer\append(' Exception Getting Id')
      if not try_ok_jm10
        error(try_error_jm11, 0)
      error = require('allbinary_java').to_string(stringBuffer)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(OrderHelper, 'process', 0, nil, '')
return OrderHelper

