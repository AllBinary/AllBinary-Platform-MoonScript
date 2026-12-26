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
BasicWeblisketSession = {}
package.loaded['org.allbinary.logic.communication.http.request.session.BasicWeblisketSession'] = BasicWeblisketSession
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
HttpSession = java_lazy('javax.servlet.http.HttpSession')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
UserData = java_lazy('org.allbinary.business.user.UserData')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
BasicUserRole = java_lazy('org.allbinary.business.user.role.BasicUserRole')
BasicUserRoleData = java_lazy('org.allbinary.business.user.role.BasicUserRoleData')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
WeblisketSessionData = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionData')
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
BasicWeblisketSession.__index = BasicWeblisketSession
BasicWeblisketSession.className = 'BasicWeblisketSession'
BasicWeblisketSession.javaClassName = 'org.allbinary.logic.communication.http.request.session.BasicWeblisketSession'
BasicWeblisketSession._init_fields = =>
  if self.session_pBasicWeblisketSession == nil
    self.session_pBasicWeblisketSession = nil
  if self.pageContext_pBasicWeblisketSession == nil
    self.pageContext_pBasicWeblisketSession = nil
  return
BasicWeblisketSession._jinit = (self, pageContext) ->
  BasicWeblisketSession._init_fields(self)
  self.pageContext_pBasicWeblisketSession = pageContext
  request = pageContext\getRequest()
  self.session_pBasicWeblisketSession = request\getSession(true)
  return self
BasicWeblisketSession.new = (...) ->
  self = setmetatable({}, BasicWeblisketSession)
  BasicWeblisketSession._jinit(self, ...)
  return self
BasicWeblisketSession.setRole = (aRole) =>
  self.session_pBasicWeblisketSession\setAttribute(BasicUserRoleData.NAME, aRole)
  return
BasicWeblisketSession.getRole = =>
  return self.session_pBasicWeblisketSession\getAttribute(BasicUserRoleData.NAME)
BasicWeblisketSession.setPassword = (password) =>
  self.session_pBasicWeblisketSession\setAttribute(UserData.PASSWORD, password)
  return
BasicWeblisketSession.setUserName = (userName) =>
  self.session_pBasicWeblisketSession\setAttribute(UserData.USERNAME, userName)
  return
BasicWeblisketSession.setPaymentMethod = (value) =>
  self.session_pBasicWeblisketSession\setAttribute(require('allbinary_java').to_string(PaymentGatewayData.NAME), value)
  return
BasicWeblisketSession.setAuthenticated_j0 = =>
  self.session_pBasicWeblisketSession\setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().TRUE_STRING)
  return
BasicWeblisketSession.setAttempts = (value) =>
  self.session_pBasicWeblisketSession\setAttribute(WeblisketSessionData.ATTEMPTS, value)
  return
BasicWeblisketSession.setTimeout = (value) =>
  self.session_pBasicWeblisketSession\setAttribute(WeblisketSessionData.TIMEOUT, value)
  return
BasicWeblisketSession.setStoreName = (value) =>
  self.session_pBasicWeblisketSession\setAttribute(StoreFrontData.getInstance().NAME, value)
  return
BasicWeblisketSession.getWebAppPath = =>
  return self.session_pBasicWeblisketSession\getAttribute(GLOBALS2.WEBAPPPATH)
BasicWeblisketSession.getUserName = =>
  return self.session_pBasicWeblisketSession\getAttribute(UserData.USERNAME)
BasicWeblisketSession.getPassword = =>
  return self.session_pBasicWeblisketSession\getAttribute(UserData.PASSWORD)
BasicWeblisketSession.getPaymentMethod = =>
  return self.session_pBasicWeblisketSession\getAttribute(require('allbinary_java').to_string(PaymentGatewayData.NAME))
BasicWeblisketSession.getAuthentication = =>
  return self.session_pBasicWeblisketSession\getAttribute(WeblisketSessionData.AUTHENTICATED)
BasicWeblisketSession.getAttempts = =>
  return self.session_pBasicWeblisketSession\getAttribute(WeblisketSessionData.ATTEMPTS)
BasicWeblisketSession.getTimeout = =>
  return self.session_pBasicWeblisketSession\getAttribute(WeblisketSessionData.TIMEOUT)
BasicWeblisketSession.getStoreName = =>
  return self.session_pBasicWeblisketSession\getAttribute(StoreFrontData.getInstance().NAME)
BasicWeblisketSession.setAuthenticated_j1 = (value) =>
  self.session_pBasicWeblisketSession\setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().FALSE_STRING)
  return
BasicWeblisketSession.setAuthenticated = (...) =>
  count = select('#', ...)
  if count == 0
    return self\setAuthenticated_j0(...)
  if count == 1
    return self\setAuthenticated_j1(...)
  error('No method setAuthenticated takes ' .. count .. ' arguments')
  return
BasicWeblisketSession.setAuthenticated__jdispatcher = BasicWeblisketSession.setAuthenticated
BasicWeblisketSession.clear = =>
  self.session_pBasicWeblisketSession\removeAttribute(WeblisketSessionData.AUTHENTICATED)
  self.session_pBasicWeblisketSession\removeAttribute(WeblisketSessionData.TIMEOUT)
  self.session_pBasicWeblisketSession\removeAttribute(BasicUserRoleData.NAME)
  self.session_pBasicWeblisketSession\removeAttribute(UserData.USERNAME)
  return
BasicWeblisketSession.getCreationTime = =>
  return self.session_pBasicWeblisketSession\getCreationTime()
BasicWeblisketSession.getLastAccessedTime = =>
  lastAccessedTime = self.session_pBasicWeblisketSession\getLastAccessedTime()
  return lastAccessedTime
return BasicWeblisketSession

