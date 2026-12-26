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
-- package org.allbinary.logic.communication.http.request.session
WeblisketSession = {}
package.loaded['org.allbinary.logic.communication.http.request.session.WeblisketSession'] = WeblisketSession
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
HttpSession = java_lazy('javax.servlet.http.HttpSession')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
UserData = java_lazy('org.allbinary.business.user.UserData')
Basket = java_lazy('org.allbinary.business.user.commerce.inventory.basket.Basket')
Order = java_lazy('org.allbinary.business.user.commerce.inventory.order.Order')
OrderInterface = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderInterface')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
UserRoleB = java_lazy('org.allbinary.business.user.role.UserRoleB')
UserRoleData = java_lazy('org.allbinary.business.user.role.UserRoleData')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
WeblisketSessionInterface = require('org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface')
WeblisketSessionData = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionData')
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
WeblisketSession.__index = WeblisketSession
WeblisketSession.className = 'WeblisketSession'
WeblisketSession.javaClassName = 'org.allbinary.logic.communication.http.request.session.WeblisketSession'
WeblisketSession.java_implements = ' WeblisketSessionInterface '
WeblisketSession.java_interfaces = ->
  return {WeblisketSessionInterface}
WeblisketSession._init_fields = =>
  if self.session_pWeblisketSession == nil
    self.session_pWeblisketSession = nil
  return
WeblisketSession._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return WeblisketSession._new2(self, ...)
  error('No constructor of WeblisketSession takes ' .. count .. ' arguments')
  return
WeblisketSession.new = (...) ->
  self = setmetatable({}, WeblisketSession)
  WeblisketSession._jinit(self, ...)
  return self
WeblisketSession._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HashMap')) and (java_a2 == nil or java_is(java_a2, 'PageContext'))
    return WeblisketSession._new2_1(self, ...)
  return WeblisketSession._new2_2(self, ...)
WeblisketSession._new2_1 = (self, hashMap, pageContext) ->
  WeblisketSession._jinit(self, hashMap, pageContext\getRequest())
  return self
WeblisketSession._new2_2 = (self, hashMap, httpServletRequest) ->
  WeblisketSession._init_fields(self)
  propertiesHashMap = hashMap
  request = httpServletRequest
  self.session_pWeblisketSession = request\getSession(true)
  if rawequal(self\getStoreName(), nil)
    self\setStoreName(propertiesHashMap\get(StoreFrontData.getInstance().NAME))
  return self
WeblisketSession.getId = =>
  return self.session_pWeblisketSession\getId()
WeblisketSession.setPassword = (password) =>
  self.session_pWeblisketSession\setAttribute(UserData.PASSWORD, password)
  return
WeblisketSession.setUserName = (userName) =>
  self.session_pWeblisketSession\setAttribute(UserData.USERNAME, userName)
  return
WeblisketSession.setPaymentMethod = (value) =>
  self.session_pWeblisketSession\setAttribute(require('allbinary_java').to_string(PaymentGatewayData.NAME), value)
  return
WeblisketSession.setAuthenticated_j0 = =>
  self.session_pWeblisketSession\setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().TRUE_STRING)
  return
WeblisketSession.setRole = (aRole) =>
  self.session_pWeblisketSession\setAttribute(UserRoleData.NAME, aRole)
  return
WeblisketSession.setAttempts = (value) =>
  self.session_pWeblisketSession\setAttribute(WeblisketSessionData.ATTEMPTS, value)
  return
WeblisketSession.setTimeout = (value) =>
  self.session_pWeblisketSession\setAttribute(WeblisketSessionData.TIMEOUT, value)
  return
WeblisketSession.setStoreName = (value) =>
  self.session_pWeblisketSession\setAttribute(StoreFrontData.getInstance().NAME, value)
  return
WeblisketSession.getWebAppPath = =>
  return self.session_pWeblisketSession\getAttribute(GLOBALS2.WEBAPPPATH)
WeblisketSession.getUserName = =>
  return self.session_pWeblisketSession\getAttribute(UserData.USERNAME)
WeblisketSession.getPassword = =>
  return self.session_pWeblisketSession\getAttribute(UserData.PASSWORD)
WeblisketSession.getPaymentMethod = =>
  return self.session_pWeblisketSession\getAttribute(require('allbinary_java').to_string(PaymentGatewayData.NAME))
WeblisketSession.getAuthentication = =>
  return self.session_pWeblisketSession\getAttribute(WeblisketSessionData.AUTHENTICATED)
WeblisketSession.getAttempts = =>
  return self.session_pWeblisketSession\getAttribute(WeblisketSessionData.ATTEMPTS)
WeblisketSession.getTimeout = =>
  return self.session_pWeblisketSession\getAttribute(WeblisketSessionData.TIMEOUT)
WeblisketSession.getStoreName = =>
  return self.session_pWeblisketSession\getAttribute(StoreFrontData.getInstance().NAME)
WeblisketSession.getRole = =>
  userRole = self.session_pWeblisketSession\getAttribute(UserRoleData.NAME)
  if not rawequal(userRole, nil)
    return UserRoleB.getRole(userRole\getBasicUserRole()\getRole())
  else
    return nil
  return
WeblisketSession.getOrder = =>
  storeFrontInterface = StoreFrontFactory.getInstance(self\getStoreName())
  basketName = storeFrontInterface\getBasketName()
  if not (StringValidationUtil.getInstance()\isEmpty(basketName))
    orderInterface = self.session_pWeblisketSession\getAttribute(basketName)
    if rawequal(orderInterface, nil)
      orderInterface = Order.new(Basket.new())
    self.session_pWeblisketSession\setAttribute(basketName, orderInterface)
    return orderInterface
  else
    error(require('java.lang.Exception').new('Basket Name Not Found'), 0)
  return
WeblisketSession.setAuthenticated_j1 = (value) =>
  self.session_pWeblisketSession\setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().FALSE_STRING)
  return
WeblisketSession.setAuthenticated = (...) =>
  count = select('#', ...)
  if count == 0
    return self\setAuthenticated_j0(...)
  if count == 1
    return self\setAuthenticated_j1(...)
  error('No method setAuthenticated takes ' .. count .. ' arguments')
  return
WeblisketSession.setAuthenticated__jdispatcher = WeblisketSession.setAuthenticated
WeblisketSession.clear = =>
  self.session_pWeblisketSession\removeAttribute(WeblisketSessionData.AUTHENTICATED)
  self.session_pWeblisketSession\removeAttribute(WeblisketSessionData.TIMEOUT)
  self.session_pWeblisketSession\removeAttribute(UserRoleData.NAME)
  self.session_pWeblisketSession\removeAttribute(UserData.USERNAME)
  return
WeblisketSession.getCreationTime = =>
  return self.session_pWeblisketSession\getCreationTime()
WeblisketSession.getLastAccessedTime = =>
  return self.session_pWeblisketSession\getLastAccessedTime()
WeblisketSession.removeBasket = =>
  storeFrontInterface = StoreFrontFactory.getInstance(self\getStoreName())
  basketName = storeFrontInterface\getBasketName()
  if not (StringValidationUtil.getInstance()\isEmpty(basketName))
    self.session_pWeblisketSession\removeAttribute(basketName)
  return
return WeblisketSession

