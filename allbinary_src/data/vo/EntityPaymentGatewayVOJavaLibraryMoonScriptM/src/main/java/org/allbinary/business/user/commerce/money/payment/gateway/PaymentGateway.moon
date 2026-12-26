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
-- package org.allbinary.business.user.commerce.money.payment.gateway
PaymentGateway = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway'] = PaymentGateway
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
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserData = java_lazy('org.allbinary.business.user.UserData')
PaymentData = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentData')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
SuperCrypt = java_lazy('org.allbinary.logic.control.crypt.SuperCrypt')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
PaymentGatewayInterface = require('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
PaymentGatewayPrimaryKey = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey')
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
PaymentGateway.__index = PaymentGateway
PaymentGateway.className = 'PaymentGateway'
PaymentGateway.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway'
PaymentGateway.java_implements = ' PaymentGatewayInterface '
PaymentGateway.java_interfaces = ->
  return {PaymentGatewayInterface}
PaymentGateway._init_fields = =>
  if self.storeName_pPaymentGateway == nil
    self.storeName_pPaymentGateway = nil
  if self.name_f_pPaymentGateway == nil
    self.name_f_pPaymentGateway = nil
  if self.enable_f_pPaymentGateway == nil
    self.enable_f_pPaymentGateway = nil
  if self.paymentMethod_pPaymentGateway == nil
    self.paymentMethod_pPaymentGateway = nil
  if self.mode_pPaymentGateway == nil
    self.mode_pPaymentGateway = nil
  if self.testProtocol_pPaymentGateway == nil
    self.testProtocol_pPaymentGateway = nil
  if self.testServer_pPaymentGateway == nil
    self.testServer_pPaymentGateway = nil
  if self.testPort_pPaymentGateway == nil
    self.testPort_pPaymentGateway = nil
  if self.testPath_pPaymentGateway == nil
    self.testPath_pPaymentGateway = nil
  if self.serverProtocol_pPaymentGateway == nil
    self.serverProtocol_pPaymentGateway = nil
  if self.server_pPaymentGateway == nil
    self.server_pPaymentGateway = nil
  if self.serverPort_pPaymentGateway == nil
    self.serverPort_pPaymentGateway = nil
  if self.serverPath_pPaymentGateway == nil
    self.serverPath_pPaymentGateway = nil
  if self.timeout_pPaymentGateway == nil
    self.timeout_pPaymentGateway = nil
  if self.userName_pPaymentGateway == nil
    self.userName_pPaymentGateway = nil
  if self.password_pPaymentGateway == nil
    self.password_pPaymentGateway = nil
  if self.proxyProtocol_pPaymentGateway == nil
    self.proxyProtocol_pPaymentGateway = nil
  if self.proxyServer_pPaymentGateway == nil
    self.proxyServer_pPaymentGateway = nil
  if self.proxyPort_pPaymentGateway == nil
    self.proxyPort_pPaymentGateway = nil
  if self.proxyPath_pPaymentGateway == nil
    self.proxyPath_pPaymentGateway = nil
  if self.proxyUserName_pPaymentGateway == nil
    self.proxyUserName_pPaymentGateway = nil
  if self.proxyPassword_pPaymentGateway == nil
    self.proxyPassword_pPaymentGateway = nil
  if self.proxyTimeout_pPaymentGateway == nil
    self.proxyTimeout_pPaymentGateway = nil
  if self.special1_pPaymentGateway == nil
    self.special1_pPaymentGateway = nil
  if self.special2_pPaymentGateway == nil
    self.special2_pPaymentGateway = nil
  if self.special3_pPaymentGateway == nil
    self.special3_pPaymentGateway = nil
  if self.special4_pPaymentGateway == nil
    self.special4_pPaymentGateway = nil
  if self.special5_pPaymentGateway == nil
    self.special5_pPaymentGateway = nil
  if self.special6_pPaymentGateway == nil
    self.special6_pPaymentGateway = nil
  if self.special7_pPaymentGateway == nil
    self.special7_pPaymentGateway = nil
  if self.special8_pPaymentGateway == nil
    self.special8_pPaymentGateway = nil
  if self.special9_pPaymentGateway == nil
    self.special9_pPaymentGateway = nil
  if self.lastModified_pPaymentGateway == nil
    self.lastModified_pPaymentGateway = nil
  if self.timeEntered_pPaymentGateway == nil
    self.timeEntered_pPaymentGateway = nil
  return
PaymentGateway._jinit = (self, hashMap) ->
  PaymentGateway._init_fields(self)
  self\getFormData(hashMap)
  return self
PaymentGateway.new = (...) ->
  self = setmetatable({}, PaymentGateway)
  PaymentGateway._jinit(self, ...)
  return self
PaymentGateway.getFormData = (hashMap) =>
  stringUtil = StringUtil.getInstance()
  empty = stringUtil.EMPTY_STRING
  self.storeName_pPaymentGateway = hashMap\get(StoreFrontData.getInstance().NAME)
  self.name_f_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.NAME))
  self.enable_f_pPaymentGateway = stringUtil\getNonNull(hashMap\get(EntryData.getInstance().ENABLE))
  self.paymentMethod_pPaymentGateway = stringUtil\getNonNull(hashMap\get(PaymentData.METHOD))
  self.mode_pPaymentGateway = stringUtil\getNonNull(hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.MODE)))
  self.testProtocol_pPaymentGateway = stringUtil\getNonNull(hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.TESTPROTOCOL)))
  self.testServer_pPaymentGateway = stringUtil\getNonNull(hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.TESTSERVER)))
  self.testPort_pPaymentGateway = stringUtil\getNonNull(hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.TESTPORT)))
  self.testPath_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.TESTPATH))
  if rawequal(self.testPath_pPaymentGateway, nil)
    self.testPath_pPaymentGateway = empty
  self.serverProtocol_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SERVERPROTOCOL))
  if rawequal(self.serverProtocol_pPaymentGateway, nil)
    self.serverProtocol_pPaymentGateway = empty
  self.server_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SERVER))
  if rawequal(self.server_pPaymentGateway, nil)
    self.server_pPaymentGateway = empty
  self.serverPort_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SERVERPORT))
  if rawequal(self.serverPort_pPaymentGateway, nil)
    self.serverPort_pPaymentGateway = empty
  self.serverPath_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SERVERPATH))
  if rawequal(self.serverPath_pPaymentGateway, nil)
    self.serverPath_pPaymentGateway = empty
  self.userName_pPaymentGateway = hashMap\get(UserData.USERNAME)
  if rawequal(self.userName_pPaymentGateway, nil)
    self.userName_pPaymentGateway = empty
  self.password_pPaymentGateway = hashMap\get(UserData.PASSWORD)
  if rawequal(self.password_pPaymentGateway, nil)
    self.password_pPaymentGateway = empty
  self.timeout_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.TIMEOUT))
  if rawequal(self.timeout_pPaymentGateway, nil)
    self.timeout_pPaymentGateway = empty
  self.proxyProtocol_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.PROXYPROTOCOL))
  if rawequal(self.proxyProtocol_pPaymentGateway, nil)
    self.proxyProtocol_pPaymentGateway = empty
  self.proxyServer_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.PROXYSERVER))
  if rawequal(self.proxyServer_pPaymentGateway, nil)
    self.proxyServer_pPaymentGateway = empty
  self.proxyPort_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.PROXYPORT))
  if rawequal(self.proxyPort_pPaymentGateway, nil)
    self.proxyPort_pPaymentGateway = empty
  self.proxyPath_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.PROXYPATH))
  if rawequal(self.proxyPath_pPaymentGateway, nil)
    self.proxyPath_pPaymentGateway = empty
  self.proxyUserName_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.PROXYUSERNAME))
  if rawequal(self.proxyUserName_pPaymentGateway, nil)
    self.proxyUserName_pPaymentGateway = empty
  self.proxyPassword_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.PROXYPASSWORD))
  if rawequal(self.proxyPassword_pPaymentGateway, nil)
    self.proxyPassword_pPaymentGateway = empty
  self.proxyTimeout_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.PROXYTIMEOUT))
  if rawequal(self.proxyTimeout_pPaymentGateway, nil)
    self.proxyTimeout_pPaymentGateway = empty
  self.special1_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL1))
  if rawequal(self.special1_pPaymentGateway, nil)
    self.special1_pPaymentGateway = empty
  self.special2_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL2))
  if rawequal(self.special2_pPaymentGateway, nil)
    self.special2_pPaymentGateway = empty
  self.special3_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL3))
  if rawequal(self.special3_pPaymentGateway, nil)
    self.special3_pPaymentGateway = empty
  self.special4_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL4))
  if rawequal(self.special4_pPaymentGateway, nil)
    self.special4_pPaymentGateway = empty
  self.special5_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL5))
  if rawequal(self.special5_pPaymentGateway, nil)
    self.special5_pPaymentGateway = empty
  self.special6_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL6))
  if rawequal(self.special6_pPaymentGateway, nil)
    self.special6_pPaymentGateway = empty
  self.special7_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL7))
  if rawequal(self.special7_pPaymentGateway, nil)
    self.special7_pPaymentGateway = empty
  self.special8_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL8))
  if rawequal(self.special8_pPaymentGateway, nil)
    self.special8_pPaymentGateway = empty
  self.special9_pPaymentGateway = hashMap\get(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL9))
  if rawequal(self.special9_pPaymentGateway, nil)
    self.special9_pPaymentGateway = empty
  self.lastModified_pPaymentGateway = hashMap\get(EntryData.getInstance().LASTMODIFIED)
  if rawequal(self.lastModified_pPaymentGateway, nil)
    self.lastModified_pPaymentGateway = empty
  self.timeEntered_pPaymentGateway = hashMap\get(EntryData.getInstance().TIMECREATED)
  if rawequal(self.timeEntered_pPaymentGateway, nil)
    self.timeEntered_pPaymentGateway = empty
  return
PaymentGateway.getStoreName = =>
  return self.storeName_pPaymentGateway
PaymentGateway.getName = =>
  return self.name_f_pPaymentGateway
PaymentGateway.getEnable = =>
  return self.enable_f_pPaymentGateway
PaymentGateway.getPaymentMethod = =>
  return self.paymentMethod_pPaymentGateway
PaymentGateway.getMode = =>
  return self.mode_pPaymentGateway
PaymentGateway.getTestProtocol = =>
  return self.testProtocol_pPaymentGateway
PaymentGateway.getTestServer = =>
  return self.testServer_pPaymentGateway
PaymentGateway.getTestPort = =>
  return self.testPort_pPaymentGateway
PaymentGateway.getTestPath = =>
  return self.testPath_pPaymentGateway
PaymentGateway.getServerProtocol = =>
  return self.serverProtocol_pPaymentGateway
PaymentGateway.getServer = =>
  return self.server_pPaymentGateway
PaymentGateway.getServerPort = =>
  return self.serverPort_pPaymentGateway
PaymentGateway.getServerPath = =>
  return self.serverPath_pPaymentGateway
PaymentGateway.getUserName = =>
  return self.userName_pPaymentGateway
PaymentGateway.getPassword = =>
  return self.password_pPaymentGateway
PaymentGateway.getProxyProtocol = =>
  return self.proxyProtocol_pPaymentGateway
PaymentGateway.getProxyServer = =>
  return self.proxyServer_pPaymentGateway
PaymentGateway.getProxyPath = =>
  return self.proxyPath_pPaymentGateway
PaymentGateway.getProxyPort = =>
  return self.proxyPort_pPaymentGateway
PaymentGateway.getProxyUserName = =>
  return self.proxyUserName_pPaymentGateway
PaymentGateway.getProxyPassword = =>
  return self.proxyPassword_pPaymentGateway
PaymentGateway.getTimeout = =>
  return self.timeout_pPaymentGateway
PaymentGateway.getProxyTimeout = =>
  return self.proxyTimeout_pPaymentGateway
PaymentGateway.getSpecial1 = =>
  return self.special1_pPaymentGateway
PaymentGateway.getSpecial2 = =>
  return self.special2_pPaymentGateway
PaymentGateway.getSpecial3 = =>
  return self.special3_pPaymentGateway
PaymentGateway.getSpecial4 = =>
  return self.special4_pPaymentGateway
PaymentGateway.getSpecial5 = =>
  return self.special5_pPaymentGateway
PaymentGateway.getSpecial6 = =>
  return self.special6_pPaymentGateway
PaymentGateway.getSpecial7 = =>
  return self.special7_pPaymentGateway
PaymentGateway.getSpecial8 = =>
  return self.special8_pPaymentGateway
PaymentGateway.getSpecial9 = =>
  return self.special9_pPaymentGateway
PaymentGateway.getLastModified = =>
  return self.lastModified_pPaymentGateway
PaymentGateway.getTimeEntered = =>
  return self.timeEntered_pPaymentGateway
PaymentGateway.setEnable = (value) =>
  self.enable_f_pPaymentGateway = value
  return
PaymentGateway.setStoreName = (value) =>
  self.storeName_pPaymentGateway = value
  return
PaymentGateway.setName = (value) =>
  self.name_f_pPaymentGateway = value
  return
PaymentGateway.setPaymentMethod = (value) =>
  self.paymentMethod_pPaymentGateway = value
  return
PaymentGateway.setMode = (value) =>
  self.mode_pPaymentGateway = value
  return
PaymentGateway.setTestProtocol = (value) =>
  self.testProtocol_pPaymentGateway = value
  return
PaymentGateway.setTestServer = (value) =>
  self.testServer_pPaymentGateway = value
  return
PaymentGateway.setTestPort = (value) =>
  self.testPort_pPaymentGateway = value
  return
PaymentGateway.setTestPath = (value) =>
  self.testPath_pPaymentGateway = value
  return
PaymentGateway.setServerProtocol = (value) =>
  self.serverProtocol_pPaymentGateway = value
  return
PaymentGateway.setServer = (value) =>
  self.server_pPaymentGateway = value
  return
PaymentGateway.setServerPort = (value) =>
  self.serverPort_pPaymentGateway = value
  return
PaymentGateway.setServerPath = (value) =>
  self.serverPath_pPaymentGateway = value
  return
PaymentGateway.setTimeout = (value) =>
  self.timeout_pPaymentGateway = value
  return
PaymentGateway.setUserName = (value) =>
  self.userName_pPaymentGateway = value
  return
PaymentGateway.setPassword = (value) =>
  self.password_pPaymentGateway = value
  return
PaymentGateway.setProxyProtocol = (value) =>
  self.proxyProtocol_pPaymentGateway = value
  return
PaymentGateway.setProxyServer = (value) =>
  self.proxyServer_pPaymentGateway = value
  return
PaymentGateway.setProxyPort = (value) =>
  self.proxyPort_pPaymentGateway = value
  return
PaymentGateway.setProxyPath = (value) =>
  self.proxyPath_pPaymentGateway = value
  return
PaymentGateway.setProxyUserName = (value) =>
  self.proxyUserName_pPaymentGateway = value
  return
PaymentGateway.setProxyPassword = (value) =>
  self.proxyPassword_pPaymentGateway = value
  return
PaymentGateway.setProxyTimeout = (value) =>
  self.proxyTimeout_pPaymentGateway = value
  return
PaymentGateway.setSpecial1 = (value) =>
  self.special1_pPaymentGateway = value
  return
PaymentGateway.setSpecial2 = (value) =>
  self.special2_pPaymentGateway = value
  return
PaymentGateway.setSpecial3 = (value) =>
  self.special3_pPaymentGateway = value
  return
PaymentGateway.setSpecial4 = (value) =>
  self.special4_pPaymentGateway = value
  return
PaymentGateway.setSpecial5 = (value) =>
  self.special5_pPaymentGateway = value
  return
PaymentGateway.setSpecial6 = (value) =>
  self.special6_pPaymentGateway = value
  return
PaymentGateway.setSpecial7 = (value) =>
  self.special7_pPaymentGateway = value
  return
PaymentGateway.setSpecial8 = (value) =>
  self.special8_pPaymentGateway = value
  return
PaymentGateway.setSpecial9 = (value) =>
  self.special9_pPaymentGateway = value
  return
PaymentGateway.setLastModified = (value) =>
  self.lastModified_pPaymentGateway = value
  return
PaymentGateway.setTimeEntered = (value) =>
  self.timeEntered_pPaymentGateway = value
  return
PaymentGateway.toHashMap_j0 = =>
  return self\toHashMap(true)
PaymentGateway.toHashMap_j1 = (isEncrypted) =>
  paymentGatewayHashMap = StdUtil.getInstance()\createHashMap()
  paymentGatewayHashMap\put(EntryData.getInstance().ENABLE, self.enable_f_pPaymentGateway)
  paymentGatewayHashMap\put(StoreFrontData.getInstance().NAME, self.storeName_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.NAME), self\getName())
  paymentGatewayHashMap\put(PaymentData.METHOD, self.paymentMethod_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.MODE), self.mode_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.TESTPROTOCOL), self.testProtocol_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.TESTSERVER), self.testServer_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.TESTPORT), self.testPort_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.TESTPATH), self.testPath_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SERVERPROTOCOL), self.serverProtocol_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SERVER), self.server_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SERVERPORT), self.serverPort_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SERVERPATH), self.serverPath_pPaymentGateway)
  if isEncrypted
    superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
    paymentGatewayHashMap\put(UserData.USERNAME, superCrypt\encrypt(self.userName_pPaymentGateway))
    paymentGatewayHashMap\put(UserData.PASSWORD, superCrypt\encrypt(self.password_pPaymentGateway))
  else
    paymentGatewayHashMap\put(UserData.USERNAME, self.userName_pPaymentGateway)
    paymentGatewayHashMap\put(UserData.PASSWORD, self.password_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.TIMEOUT), self.timeout_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.PROXYPROTOCOL), self.proxyProtocol_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.PROXYSERVER), self.proxyServer_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.PROXYPORT), self.proxyPort_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.PROXYPATH), self.proxyPath_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.PROXYUSERNAME), self.proxyUserName_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.PROXYPASSWORD), self.proxyPassword_pPaymentGateway)
  paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.PROXYTIMEOUT), self.proxyTimeout_pPaymentGateway)
  if isEncrypted
    superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL1), superCrypt\encrypt(self.special1_pPaymentGateway))
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL2), superCrypt\encrypt(self.special2_pPaymentGateway))
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL3), superCrypt\encrypt(self.special3_pPaymentGateway))
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL4), superCrypt\encrypt(self.special4_pPaymentGateway))
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL5), superCrypt\encrypt(self.special5_pPaymentGateway))
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL6), superCrypt\encrypt(self.special6_pPaymentGateway))
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL7), superCrypt\encrypt(self.special7_pPaymentGateway))
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL8), superCrypt\encrypt(self.special8_pPaymentGateway))
  else
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL1), self.special1_pPaymentGateway)
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL2), self.special2_pPaymentGateway)
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL3), self.special3_pPaymentGateway)
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL4), self.special4_pPaymentGateway)
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL5), self.special5_pPaymentGateway)
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL6), self.special6_pPaymentGateway)
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL7), self.special7_pPaymentGateway)
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL8), self.special8_pPaymentGateway)
    paymentGatewayHashMap\put(require('allbinary_java').to_string(PaymentGatewayData.SPECIAL9), self.special9_pPaymentGateway)
  paymentGatewayHashMap\put(EntryData.getInstance().LASTMODIFIED, self.lastModified_pPaymentGateway)
  return paymentGatewayHashMap
PaymentGateway.toHashMap = (...) =>
  count = select('#', ...)
  if count == 0
    return self\toHashMap_j0(...)
  if count == 1
    return self\toHashMap_j1(...)
  error('No method toHashMap takes ' .. count .. ' arguments')
  return
PaymentGateway.toHashMap__jdispatcher = PaymentGateway.toHashMap
PaymentGateway.toVector_j0 = =>
  return self\toVector(true)
PaymentGateway.toVector_j1 = (isEncrypted) =>
  updateVector = BasicArrayListD.new()
  updateVector\add(self.enable_f_pPaymentGateway)
  updateVector\add(self.storeName_pPaymentGateway)
  updateVector\add(self\getName())
  updateVector\add(self.paymentMethod_pPaymentGateway)
  updateVector\add(self.mode_pPaymentGateway)
  updateVector\add(self.testProtocol_pPaymentGateway)
  updateVector\add(self.testServer_pPaymentGateway)
  updateVector\add(self.testPort_pPaymentGateway)
  updateVector\add(self.testPath_pPaymentGateway)
  updateVector\add(self.serverProtocol_pPaymentGateway)
  updateVector\add(self.server_pPaymentGateway)
  updateVector\add(self.serverPort_pPaymentGateway)
  updateVector\add(self.serverPath_pPaymentGateway)
  if isEncrypted
    superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
    updateVector\add(superCrypt\encrypt(self.userName_pPaymentGateway))
    updateVector\add(superCrypt\encrypt(self.password_pPaymentGateway))
  else
    updateVector\add(self.userName_pPaymentGateway)
    updateVector\add(self.password_pPaymentGateway)
  updateVector\add(self.timeout_pPaymentGateway)
  updateVector\add(self.proxyProtocol_pPaymentGateway)
  updateVector\add(self.proxyServer_pPaymentGateway)
  updateVector\add(self.proxyPort_pPaymentGateway)
  updateVector\add(self.proxyPath_pPaymentGateway)
  updateVector\add(self.proxyUserName_pPaymentGateway)
  updateVector\add(self.proxyPassword_pPaymentGateway)
  updateVector\add(self.proxyTimeout_pPaymentGateway)
  if isEncrypted
    superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
    updateVector\add(superCrypt\encrypt(self.special1_pPaymentGateway))
    updateVector\add(superCrypt\encrypt(self.special2_pPaymentGateway))
    updateVector\add(superCrypt\encrypt(self.special3_pPaymentGateway))
    updateVector\add(superCrypt\encrypt(self.special4_pPaymentGateway))
    updateVector\add(superCrypt\encrypt(self.special5_pPaymentGateway))
    updateVector\add(superCrypt\encrypt(self.special6_pPaymentGateway))
    updateVector\add(superCrypt\encrypt(self.special7_pPaymentGateway))
    updateVector\add(superCrypt\encrypt(self.special8_pPaymentGateway))
    updateVector\add(superCrypt\encrypt(self.special9_pPaymentGateway))
  else
    updateVector\add(self.special1_pPaymentGateway)
    updateVector\add(self.special2_pPaymentGateway)
    updateVector\add(self.special3_pPaymentGateway)
    updateVector\add(self.special4_pPaymentGateway)
    updateVector\add(self.special5_pPaymentGateway)
    updateVector\add(self.special6_pPaymentGateway)
    updateVector\add(self.special7_pPaymentGateway)
    updateVector\add(self.special8_pPaymentGateway)
    updateVector\add(self.special9_pPaymentGateway)
  return updateVector
PaymentGateway.toVector = (...) =>
  count = select('#', ...)
  if count == 0
    return self\toVector_j0(...)
  if count == 1
    return self\toVector_j1(...)
  error('No method toVector takes ' .. count .. ' arguments')
  return
PaymentGateway.toVector__jdispatcher = PaymentGateway.toVector
PaymentGateway.getKey = =>
  return PaymentGatewayPrimaryKey.new(self\getStoreName(), self\getName())
return PaymentGateway

