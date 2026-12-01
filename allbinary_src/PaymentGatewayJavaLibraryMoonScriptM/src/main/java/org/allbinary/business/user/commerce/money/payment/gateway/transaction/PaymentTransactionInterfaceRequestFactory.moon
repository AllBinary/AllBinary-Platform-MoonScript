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
-- package org.allbinary.business.user.commerce.money.payment.gateway.transaction
PaymentTransactionInterfaceRequestFactory = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory'] = PaymentTransactionInterfaceRequestFactory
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
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
Basket = java_lazy('org.allbinary.business.user.commerce.inventory.basket.Basket')
OrderHistory = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistory')
OrderInterface = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderInterface')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
Payment = java_lazy('org.allbinary.business.user.commerce.money.payment.Payment')
PaymentData = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentData')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
TenderTypeFactory = java_lazy('org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory')
TransactionTypeFactory = java_lazy('org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory')
OrderIdGenerator = java_lazy('org.allbinary.data.generator.OrderIdGenerator')
OrderHistoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory')
OrderHistoryEntityInterface = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TransformInfoHttpInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
PaymentTransactionInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface')
PaymentTransactionInterfaceFactory = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory')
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
PaymentTransactionInterfaceRequestFactory.__index = PaymentTransactionInterfaceRequestFactory
PaymentTransactionInterfaceRequestFactory.className = 'PaymentTransactionInterfaceRequestFactory'
PaymentTransactionInterfaceRequestFactory.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory'
PaymentTransactionInterfaceRequestFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
PaymentTransactionInterfaceRequestFactory.getInstance = ->
  return PaymentTransactionInterfaceRequestFactory.instance_f
PaymentTransactionInterfaceRequestFactory.getInstance__static = PaymentTransactionInterfaceRequestFactory.getInstance
PaymentTransactionInterfaceRequestFactory._jinit = (self) ->
  PaymentTransactionInterfaceRequestFactory._init_fields(self)
  return self
PaymentTransactionInterfaceRequestFactory.new = (...) ->
  self = setmetatable({}, PaymentTransactionInterfaceRequestFactory)
  PaymentTransactionInterfaceRequestFactory._jinit(self, ...)
  return self
PaymentTransactionInterfaceRequestFactory.getInstance = (transformInfoInterface) =>
  jm_fn_3 = ->
    httpTransformInfoInterface = transformInfoInterface
    pageContext = httpTransformInfoInterface\getPageContext()
    httpServletRequest = pageContext\getRequest()
    command = httpServletRequest\getParameter(GLOBALS2.ADMINCOMMAND)
    if (not rawequal(command, nil)) and rawequal(((command < GLOBALS2.AUTHORIZEFORMEVALBODYONERROR and (-1)) or (command > GLOBALS2.AUTHORIZEFORMEVALBODYONERROR and 1) or 0), 0)
      do
        return '__jreturn', self\generateFromTestData(transformInfoInterface)
    else
      propertiesHashMap = httpTransformInfoInterface\getPropertiesHashMap()
      weblisketSession = WeblisketSession.new(propertiesHashMap, pageContext)
      storeFrontInterface = StoreFrontFactory.getInstance(weblisketSession\getStoreName())
      order = weblisketSession\getOrder()
      orderId = order\getId()
      orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance()
      orderReview = orderHistoryEntityInterface\getOrder(orderId)
      orderPaymentInfo = orderReview\getPaymentInfo()
      orderPaymentInfo\setTransactionType(tostring(TransactionTypeFactory.getInstance().SALE))
      orderPaymentInfo\setTenderType(tostring(TenderTypeFactory.getInstance().CREDITCARD))
      orderReview\setPaymentInfo(orderPaymentInfo)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENT)
        self.logUtil\putF(orderReview\getId(), self, 'getPaymentTransactionInterface()')
      paymentTransactionInterface = PaymentTransactionInterfaceFactory.getInstance()\getInstance(orderReview)
      do
        return '__jreturn', paymentTransactionInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENTERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getPaymentTransactionInterface()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PaymentTransactionInterfaceRequestFactory.getInstance__instance = PaymentTransactionInterfaceRequestFactory.getInstance
PaymentTransactionInterfaceRequestFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return PaymentTransactionInterfaceRequestFactory.getInstance__static()
  return PaymentTransactionInterfaceRequestFactory.getInstance__instance(...)
PaymentTransactionInterfaceRequestFactory.generateFromTestData = (transformInfoInterface) =>
  jm_fn_4 = ->
    httpTransformInfoInterface = transformInfoInterface
    propertiesHashMap = httpTransformInfoInterface\getPropertiesHashMap()
    pageContext = httpTransformInfoInterface\getPageContext()
    weblisketSession = WeblisketSession.new(propertiesHashMap, pageContext)
    storeFrontInterface = StoreFrontFactory.getInstance(weblisketSession\getStoreName())
    httpServletRequest = pageContext\getRequest()
    gatewayName = weblisketSession\getPaymentMethod()
    if StringValidationUtil.getInstance()\isEmpty(gatewayName)
      gatewayName = httpServletRequest\getParameter(tostring(PaymentGatewayData.NAME))
    transactionType = httpServletRequest\getParameter(PaymentData.TRANSACTIONTYPE)
    tenderType = httpServletRequest\getParameter(PaymentData.TENDERTYPE)
    payment = Payment.new()
    payment\setTransactionType(transactionType)
    payment\setTenderType(tenderType)
    orderReview = OrderHistory.new(Basket.new())
    orderReview\setStoreName(storeFrontInterface\getName())
    orderReview\setPaymentMethod(gatewayName)
    orderReview\setUserName('testing')
    orderId = httpServletRequest\getParameter('orderNumber')
    if rawequal(orderId, nil) or rawequal(((orderId < StringUtil.getInstance().EMPTY_STRING and (-1)) or (orderId > StringUtil.getInstance().EMPTY_STRING and 1) or 0), 0)
      orderId = OrderIdGenerator.new()\getNext()
      orderReview\setId(orderId)
      account = httpServletRequest\getParameter('account')
      expirationDate = httpServletRequest\getParameter('expirationDate')
      checkNumber = httpServletRequest\getParameter('checkNumber')
      driversLicense = httpServletRequest\getParameter('driversLicense')
      magneticInkCheckReader = httpServletRequest\getParameter('magneticInkCheckReader')
      aba = httpServletRequest\getParameter('aba')
      accountType = httpServletRequest\getParameter('accountType')
      name = httpServletRequest\getParameter('name')
      payment\setName(name)
      payment\setNumber(account)
      payment\setExpiration(expirationDate)
      payment\setCheckNumber(checkNumber)
      payment\setDriversLicense(driversLicense)
      payment\setMagneticInkCheckReader(magneticInkCheckReader)
      payment\setAba(aba)
      payment\setAccountType(accountType)
      street = httpServletRequest\getParameter('street')
      city = httpServletRequest\getParameter('city')
      state = httpServletRequest\getParameter('state')
      zip = httpServletRequest\getParameter('zip')
      streetAddress = StreetAddress.new()
      streetAddress\setName(name)
      streetAddress\setStreet(street)
      streetAddress\setCity(city)
      streetAddress\setState(state)
      streetAddress\setCode(zip)
      email = httpServletRequest\getParameter('email')
      amount = httpServletRequest\getParameter('amount')
      orderReview\setTotal(Money.new(amount))
      orderReview\setBillingAddress(streetAddress)
    else
      orderReview\setId(orderId)
    orderReview\setPaymentInfo(payment)
    paymentTransactionInterface = PaymentTransactionInterfaceFactory.getInstance()\getInstance(orderReview)
    do
      return '__jreturn', paymentTransactionInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENTERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'generatePaymentTransactionInterfaceFromTestData()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PaymentTransactionInterfaceRequestFactory.instance_f = PaymentTransactionInterfaceRequestFactory.new()
return PaymentTransactionInterfaceRequestFactory

