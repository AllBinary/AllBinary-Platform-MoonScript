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
PaymentGateway.__index = PaymentGateway
PaymentGateway.className = 'PaymentGateway'
PaymentGateway.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway'
PaymentGateway.java_implements = ' PaymentGatewayInterface '
PaymentGateway.java_interfaces = ->
  return {PaymentGatewayInterface}
PaymentGateway._init_fields = =>
  if self.storeName == nil
    self.storeName = nil
  if self.name_f == nil
    self.name_f = nil
  if self.enable_f == nil
    self.enable_f = nil
  if self.paymentMethod == nil
    self.paymentMethod = nil
  if self.mode == nil
    self.mode = nil
  if self.testProtocol == nil
    self.testProtocol = nil
  if self.testServer == nil
    self.testServer = nil
  if self.testPort == nil
    self.testPort = nil
  if self.testPath == nil
    self.testPath = nil
  if self.serverProtocol == nil
    self.serverProtocol = nil
  if self.server == nil
    self.server = nil
  if self.serverPort == nil
    self.serverPort = nil
  if self.serverPath == nil
    self.serverPath = nil
  if self.timeout == nil
    self.timeout = nil
  if self.userName == nil
    self.userName = nil
  if self.password == nil
    self.password = nil
  if self.proxyProtocol == nil
    self.proxyProtocol = nil
  if self.proxyServer == nil
    self.proxyServer = nil
  if self.proxyPort == nil
    self.proxyPort = nil
  if self.proxyPath == nil
    self.proxyPath = nil
  if self.proxyUserName == nil
    self.proxyUserName = nil
  if self.proxyPassword == nil
    self.proxyPassword = nil
  if self.proxyTimeout == nil
    self.proxyTimeout = nil
  if self.special1 == nil
    self.special1 = nil
  if self.special2 == nil
    self.special2 = nil
  if self.special3 == nil
    self.special3 = nil
  if self.special4 == nil
    self.special4 = nil
  if self.special5 == nil
    self.special5 = nil
  if self.special6 == nil
    self.special6 = nil
  if self.special7 == nil
    self.special7 = nil
  if self.special8 == nil
    self.special8 = nil
  if self.special9 == nil
    self.special9 = nil
  if self.lastModified == nil
    self.lastModified = nil
  if self.timeEntered == nil
    self.timeEntered = nil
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
  self.storeName = hashMap\get(tostring(StoreFrontData.getInstance().NAME))
  self.name_f = hashMap\get(tostring(PaymentGatewayData.NAME))
  self.enable_f = stringUtil\getNonNull(hashMap\get(tostring(EntryData.getInstance().ENABLE)))
  self.paymentMethod = stringUtil\getNonNull(hashMap\get(tostring(PaymentData.METHOD)))
  self.mode = stringUtil\getNonNull(hashMap\get(tostring(PaymentGatewayData.MODE)))
  self.testProtocol = stringUtil\getNonNull(hashMap\get(tostring(PaymentGatewayData.TESTPROTOCOL)))
  self.testServer = stringUtil\getNonNull(hashMap\get(tostring(PaymentGatewayData.TESTSERVER)))
  self.testPort = stringUtil\getNonNull(hashMap\get(tostring(PaymentGatewayData.TESTPORT)))
  self.testPath = hashMap\get(tostring(PaymentGatewayData.TESTPATH))
  if rawequal(self.testPath, nil)
    self.testPath = empty
  self.serverProtocol = hashMap\get(tostring(PaymentGatewayData.SERVERPROTOCOL))
  if rawequal(self.serverProtocol, nil)
    self.serverProtocol = empty
  self.server = hashMap\get(tostring(PaymentGatewayData.SERVER))
  if rawequal(self.server, nil)
    self.server = empty
  self.serverPort = hashMap\get(tostring(PaymentGatewayData.SERVERPORT))
  if rawequal(self.serverPort, nil)
    self.serverPort = empty
  self.serverPath = hashMap\get(tostring(PaymentGatewayData.SERVERPATH))
  if rawequal(self.serverPath, nil)
    self.serverPath = empty
  self.userName = hashMap\get(tostring(UserData.USERNAME))
  if rawequal(self.userName, nil)
    self.userName = empty
  self.password = hashMap\get(tostring(UserData.PASSWORD))
  if rawequal(self.password, nil)
    self.password = empty
  self.timeout = hashMap\get(tostring(PaymentGatewayData.TIMEOUT))
  if rawequal(self.timeout, nil)
    self.timeout = empty
  self.proxyProtocol = hashMap\get(tostring(PaymentGatewayData.PROXYPROTOCOL))
  if rawequal(self.proxyProtocol, nil)
    self.proxyProtocol = empty
  self.proxyServer = hashMap\get(tostring(PaymentGatewayData.PROXYSERVER))
  if rawequal(self.proxyServer, nil)
    self.proxyServer = empty
  self.proxyPort = hashMap\get(tostring(PaymentGatewayData.PROXYPORT))
  if rawequal(self.proxyPort, nil)
    self.proxyPort = empty
  self.proxyPath = hashMap\get(tostring(PaymentGatewayData.PROXYPATH))
  if rawequal(self.proxyPath, nil)
    self.proxyPath = empty
  self.proxyUserName = hashMap\get(tostring(PaymentGatewayData.PROXYUSERNAME))
  if rawequal(self.proxyUserName, nil)
    self.proxyUserName = empty
  self.proxyPassword = hashMap\get(tostring(PaymentGatewayData.PROXYPASSWORD))
  if rawequal(self.proxyPassword, nil)
    self.proxyPassword = empty
  self.proxyTimeout = hashMap\get(tostring(PaymentGatewayData.PROXYTIMEOUT))
  if rawequal(self.proxyTimeout, nil)
    self.proxyTimeout = empty
  self.special1 = hashMap\get(tostring(PaymentGatewayData.SPECIAL1))
  if rawequal(self.special1, nil)
    self.special1 = empty
  self.special2 = hashMap\get(tostring(PaymentGatewayData.SPECIAL2))
  if rawequal(self.special2, nil)
    self.special2 = empty
  self.special3 = hashMap\get(tostring(PaymentGatewayData.SPECIAL3))
  if rawequal(self.special3, nil)
    self.special3 = empty
  self.special4 = hashMap\get(tostring(PaymentGatewayData.SPECIAL4))
  if rawequal(self.special4, nil)
    self.special4 = empty
  self.special5 = hashMap\get(tostring(PaymentGatewayData.SPECIAL5))
  if rawequal(self.special5, nil)
    self.special5 = empty
  self.special6 = hashMap\get(tostring(PaymentGatewayData.SPECIAL6))
  if rawequal(self.special6, nil)
    self.special6 = empty
  self.special7 = hashMap\get(tostring(PaymentGatewayData.SPECIAL7))
  if rawequal(self.special7, nil)
    self.special7 = empty
  self.special8 = hashMap\get(tostring(PaymentGatewayData.SPECIAL8))
  if rawequal(self.special8, nil)
    self.special8 = empty
  self.special9 = hashMap\get(tostring(PaymentGatewayData.SPECIAL9))
  if rawequal(self.special9, nil)
    self.special9 = empty
  self.lastModified = hashMap\get(tostring(EntryData.getInstance().LASTMODIFIED))
  if rawequal(self.lastModified, nil)
    self.lastModified = empty
  self.timeEntered = hashMap\get(tostring(EntryData.getInstance().TIMECREATED))
  if rawequal(self.timeEntered, nil)
    self.timeEntered = empty
  return
PaymentGateway.getStoreName = =>
  return self.storeName
PaymentGateway.getName = =>
  return self.name_f
PaymentGateway.getEnable = =>
  return self.enable_f
PaymentGateway.getPaymentMethod = =>
  return self.paymentMethod
PaymentGateway.getMode = =>
  return self.mode
PaymentGateway.getTestProtocol = =>
  return self.testProtocol
PaymentGateway.getTestServer = =>
  return self.testServer
PaymentGateway.getTestPort = =>
  return self.testPort
PaymentGateway.getTestPath = =>
  return self.testPath
PaymentGateway.getServerProtocol = =>
  return self.serverProtocol
PaymentGateway.getServer = =>
  return self.server
PaymentGateway.getServerPort = =>
  return self.serverPort
PaymentGateway.getServerPath = =>
  return self.serverPath
PaymentGateway.getUserName = =>
  return self.userName
PaymentGateway.getPassword = =>
  return self.password
PaymentGateway.getProxyProtocol = =>
  return self.proxyProtocol
PaymentGateway.getProxyServer = =>
  return self.proxyServer
PaymentGateway.getProxyPath = =>
  return self.proxyPath
PaymentGateway.getProxyPort = =>
  return self.proxyPort
PaymentGateway.getProxyUserName = =>
  return self.proxyUserName
PaymentGateway.getProxyPassword = =>
  return self.proxyPassword
PaymentGateway.getTimeout = =>
  return self.timeout
PaymentGateway.getProxyTimeout = =>
  return self.proxyTimeout
PaymentGateway.getSpecial1 = =>
  return self.special1
PaymentGateway.getSpecial2 = =>
  return self.special2
PaymentGateway.getSpecial3 = =>
  return self.special3
PaymentGateway.getSpecial4 = =>
  return self.special4
PaymentGateway.getSpecial5 = =>
  return self.special5
PaymentGateway.getSpecial6 = =>
  return self.special6
PaymentGateway.getSpecial7 = =>
  return self.special7
PaymentGateway.getSpecial8 = =>
  return self.special8
PaymentGateway.getSpecial9 = =>
  return self.special9
PaymentGateway.getLastModified = =>
  return self.lastModified
PaymentGateway.getTimeEntered = =>
  return self.timeEntered
PaymentGateway.setEnable = (value) =>
  self.enable_f = value
  return
PaymentGateway.setStoreName = (value) =>
  self.storeName = value
  return
PaymentGateway.setName = (value) =>
  self.name_f = value
  return
PaymentGateway.setPaymentMethod = (value) =>
  self.paymentMethod = value
  return
PaymentGateway.setMode = (value) =>
  self.mode = value
  return
PaymentGateway.setTestProtocol = (value) =>
  self.testProtocol = value
  return
PaymentGateway.setTestServer = (value) =>
  self.testServer = value
  return
PaymentGateway.setTestPort = (value) =>
  self.testPort = value
  return
PaymentGateway.setTestPath = (value) =>
  self.testPath = value
  return
PaymentGateway.setServerProtocol = (value) =>
  self.serverProtocol = value
  return
PaymentGateway.setServer = (value) =>
  self.server = value
  return
PaymentGateway.setServerPort = (value) =>
  self.serverPort = value
  return
PaymentGateway.setServerPath = (value) =>
  self.serverPath = value
  return
PaymentGateway.setTimeout = (value) =>
  self.timeout = value
  return
PaymentGateway.setUserName = (value) =>
  self.userName = value
  return
PaymentGateway.setPassword = (value) =>
  self.password = value
  return
PaymentGateway.setProxyProtocol = (value) =>
  self.proxyProtocol = value
  return
PaymentGateway.setProxyServer = (value) =>
  self.proxyServer = value
  return
PaymentGateway.setProxyPort = (value) =>
  self.proxyPort = value
  return
PaymentGateway.setProxyPath = (value) =>
  self.proxyPath = value
  return
PaymentGateway.setProxyUserName = (value) =>
  self.proxyUserName = value
  return
PaymentGateway.setProxyPassword = (value) =>
  self.proxyPassword = value
  return
PaymentGateway.setProxyTimeout = (value) =>
  self.proxyTimeout = value
  return
PaymentGateway.setSpecial1 = (value) =>
  self.special1 = value
  return
PaymentGateway.setSpecial2 = (value) =>
  self.special2 = value
  return
PaymentGateway.setSpecial3 = (value) =>
  self.special3 = value
  return
PaymentGateway.setSpecial4 = (value) =>
  self.special4 = value
  return
PaymentGateway.setSpecial5 = (value) =>
  self.special5 = value
  return
PaymentGateway.setSpecial6 = (value) =>
  self.special6 = value
  return
PaymentGateway.setSpecial7 = (value) =>
  self.special7 = value
  return
PaymentGateway.setSpecial8 = (value) =>
  self.special8 = value
  return
PaymentGateway.setSpecial9 = (value) =>
  self.special9 = value
  return
PaymentGateway.setLastModified = (value) =>
  self.lastModified = value
  return
PaymentGateway.setTimeEntered = (value) =>
  self.timeEntered = value
  return
PaymentGateway.toHashMap_j0 = =>
  return self\toHashMap(true)
PaymentGateway.toHashMap_j1 = (isEncrypted) =>
  paymentGatewayHashMap = StdUtil.getInstance()\createHashMap()
  paymentGatewayHashMap\put(EntryData.getInstance().ENABLE, self.enable_f)
  paymentGatewayHashMap\put(tostring(StoreFrontData.getInstance().NAME), self.storeName)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.NAME), self\getName())
  paymentGatewayHashMap\put(tostring(PaymentData.METHOD), self.paymentMethod)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.MODE), self.mode)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.TESTPROTOCOL), self.testProtocol)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.TESTSERVER), self.testServer)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.TESTPORT), self.testPort)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.TESTPATH), self.testPath)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.SERVERPROTOCOL), self.serverProtocol)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.SERVER), self.server)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.SERVERPORT), self.serverPort)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.SERVERPATH), self.serverPath)
  if isEncrypted
    superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
    paymentGatewayHashMap\put(tostring(UserData.USERNAME), superCrypt\encrypt(self.userName))
    paymentGatewayHashMap\put(tostring(UserData.PASSWORD), superCrypt\encrypt(self.password))
  else
    paymentGatewayHashMap\put(tostring(UserData.USERNAME), self.userName)
    paymentGatewayHashMap\put(tostring(UserData.PASSWORD), self.password)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.TIMEOUT), self.timeout)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.PROXYPROTOCOL), self.proxyProtocol)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.PROXYSERVER), self.proxyServer)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.PROXYPORT), self.proxyPort)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.PROXYPATH), self.proxyPath)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.PROXYUSERNAME), self.proxyUserName)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.PROXYPASSWORD), self.proxyPassword)
  paymentGatewayHashMap\put(tostring(PaymentGatewayData.PROXYTIMEOUT), self.proxyTimeout)
  if isEncrypted
    superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL1), superCrypt\encrypt(self.special1))
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL2), superCrypt\encrypt(self.special2))
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL3), superCrypt\encrypt(self.special3))
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL4), superCrypt\encrypt(self.special4))
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL5), superCrypt\encrypt(self.special5))
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL6), superCrypt\encrypt(self.special6))
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL7), superCrypt\encrypt(self.special7))
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL8), superCrypt\encrypt(self.special8))
  else
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL1), self.special1)
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL2), self.special2)
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL3), self.special3)
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL4), self.special4)
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL5), self.special5)
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL6), self.special6)
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL7), self.special7)
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL8), self.special8)
    paymentGatewayHashMap\put(tostring(PaymentGatewayData.SPECIAL9), self.special9)
  paymentGatewayHashMap\put(tostring(EntryData.getInstance().LASTMODIFIED), self.lastModified)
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
  updateVector\add(self.enable_f)
  updateVector\add(self.storeName)
  updateVector\add(self\getName())
  updateVector\add(self.paymentMethod)
  updateVector\add(self.mode)
  updateVector\add(self.testProtocol)
  updateVector\add(self.testServer)
  updateVector\add(self.testPort)
  updateVector\add(self.testPath)
  updateVector\add(self.serverProtocol)
  updateVector\add(self.server)
  updateVector\add(self.serverPort)
  updateVector\add(self.serverPath)
  if isEncrypted
    superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
    updateVector\add(superCrypt\encrypt(self.userName))
    updateVector\add(superCrypt\encrypt(self.password))
  else
    updateVector\add(self.userName)
    updateVector\add(self.password)
  updateVector\add(self.timeout)
  updateVector\add(self.proxyProtocol)
  updateVector\add(self.proxyServer)
  updateVector\add(self.proxyPort)
  updateVector\add(self.proxyPath)
  updateVector\add(self.proxyUserName)
  updateVector\add(self.proxyPassword)
  updateVector\add(self.proxyTimeout)
  if isEncrypted
    superCrypt = SuperCrypt.new(PaymentGatewayData.CRYPTNUM)
    updateVector\add(superCrypt\encrypt(self.special1))
    updateVector\add(superCrypt\encrypt(self.special2))
    updateVector\add(superCrypt\encrypt(self.special3))
    updateVector\add(superCrypt\encrypt(self.special4))
    updateVector\add(superCrypt\encrypt(self.special5))
    updateVector\add(superCrypt\encrypt(self.special6))
    updateVector\add(superCrypt\encrypt(self.special7))
    updateVector\add(superCrypt\encrypt(self.special8))
    updateVector\add(superCrypt\encrypt(self.special9))
  else
    updateVector\add(self.special1)
    updateVector\add(self.special2)
    updateVector\add(self.special3)
    updateVector\add(self.special4)
    updateVector\add(self.special5)
    updateVector\add(self.special6)
    updateVector\add(self.special7)
    updateVector\add(self.special8)
    updateVector\add(self.special9)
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

