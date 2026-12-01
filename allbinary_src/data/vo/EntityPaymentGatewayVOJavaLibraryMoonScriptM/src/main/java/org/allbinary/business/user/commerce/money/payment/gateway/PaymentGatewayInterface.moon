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
PaymentGatewayInterface = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface'] = PaymentGatewayInterface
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
TableMappingInterface = require('org.allbinary.data.tables.TableMappingInterface')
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
PaymentGatewayInterface.__index = PaymentGatewayInterface
PaymentGatewayInterface.className = 'PaymentGatewayInterface'
PaymentGatewayInterface.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface'
setmetatable(PaymentGatewayInterface, {__index: TableMappingInterface})
PaymentGatewayInterface.java_interfaces = ->
  return {TableMappingInterface}
PaymentGatewayInterface.getEnable = =>
  error('abstract method getEnable')
  return
PaymentGatewayInterface.getStoreName = =>
  error('abstract method getStoreName')
  return
PaymentGatewayInterface.getName = =>
  error('abstract method getName')
  return
PaymentGatewayInterface.getPaymentMethod = =>
  error('abstract method getPaymentMethod')
  return
PaymentGatewayInterface.getMode = =>
  error('abstract method getMode')
  return
PaymentGatewayInterface.getTestProtocol = =>
  error('abstract method getTestProtocol')
  return
PaymentGatewayInterface.getTestServer = =>
  error('abstract method getTestServer')
  return
PaymentGatewayInterface.getTestPort = =>
  error('abstract method getTestPort')
  return
PaymentGatewayInterface.getTestPath = =>
  error('abstract method getTestPath')
  return
PaymentGatewayInterface.getServerProtocol = =>
  error('abstract method getServerProtocol')
  return
PaymentGatewayInterface.getServer = =>
  error('abstract method getServer')
  return
PaymentGatewayInterface.getServerPort = =>
  error('abstract method getServerPort')
  return
PaymentGatewayInterface.getServerPath = =>
  error('abstract method getServerPath')
  return
PaymentGatewayInterface.getUserName = =>
  error('abstract method getUserName')
  return
PaymentGatewayInterface.getPassword = =>
  error('abstract method getPassword')
  return
PaymentGatewayInterface.getProxyProtocol = =>
  error('abstract method getProxyProtocol')
  return
PaymentGatewayInterface.getProxyServer = =>
  error('abstract method getProxyServer')
  return
PaymentGatewayInterface.getProxyPath = =>
  error('abstract method getProxyPath')
  return
PaymentGatewayInterface.getProxyPort = =>
  error('abstract method getProxyPort')
  return
PaymentGatewayInterface.getProxyUserName = =>
  error('abstract method getProxyUserName')
  return
PaymentGatewayInterface.getProxyPassword = =>
  error('abstract method getProxyPassword')
  return
PaymentGatewayInterface.getTimeout = =>
  error('abstract method getTimeout')
  return
PaymentGatewayInterface.getProxyTimeout = =>
  error('abstract method getProxyTimeout')
  return
PaymentGatewayInterface.getSpecial1 = =>
  error('abstract method getSpecial1')
  return
PaymentGatewayInterface.getSpecial2 = =>
  error('abstract method getSpecial2')
  return
PaymentGatewayInterface.getSpecial3 = =>
  error('abstract method getSpecial3')
  return
PaymentGatewayInterface.getSpecial4 = =>
  error('abstract method getSpecial4')
  return
PaymentGatewayInterface.getSpecial5 = =>
  error('abstract method getSpecial5')
  return
PaymentGatewayInterface.getSpecial6 = =>
  error('abstract method getSpecial6')
  return
PaymentGatewayInterface.getSpecial7 = =>
  error('abstract method getSpecial7')
  return
PaymentGatewayInterface.getSpecial8 = =>
  error('abstract method getSpecial8')
  return
PaymentGatewayInterface.getSpecial9 = =>
  error('abstract method getSpecial9')
  return
PaymentGatewayInterface.getLastModified = =>
  error('abstract method getLastModified')
  return
PaymentGatewayInterface.getTimeEntered = =>
  error('abstract method getTimeEntered')
  return
PaymentGatewayInterface.setEnable = (value) =>
  error('abstract method setEnable')
  return
PaymentGatewayInterface.setStoreName = (value) =>
  error('abstract method setStoreName')
  return
PaymentGatewayInterface.setName = (value) =>
  error('abstract method setName')
  return
PaymentGatewayInterface.setPaymentMethod = (value) =>
  error('abstract method setPaymentMethod')
  return
PaymentGatewayInterface.setMode = (value) =>
  error('abstract method setMode')
  return
PaymentGatewayInterface.setTestProtocol = (value) =>
  error('abstract method setTestProtocol')
  return
PaymentGatewayInterface.setTestServer = (value) =>
  error('abstract method setTestServer')
  return
PaymentGatewayInterface.setTestPort = (value) =>
  error('abstract method setTestPort')
  return
PaymentGatewayInterface.setTestPath = (value) =>
  error('abstract method setTestPath')
  return
PaymentGatewayInterface.setServerProtocol = (value) =>
  error('abstract method setServerProtocol')
  return
PaymentGatewayInterface.setServer = (value) =>
  error('abstract method setServer')
  return
PaymentGatewayInterface.setServerPort = (value) =>
  error('abstract method setServerPort')
  return
PaymentGatewayInterface.setServerPath = (value) =>
  error('abstract method setServerPath')
  return
PaymentGatewayInterface.setUserName = (value) =>
  error('abstract method setUserName')
  return
PaymentGatewayInterface.setPassword = (value) =>
  error('abstract method setPassword')
  return
PaymentGatewayInterface.setProxyProtocol = (value) =>
  error('abstract method setProxyProtocol')
  return
PaymentGatewayInterface.setProxyServer = (value) =>
  error('abstract method setProxyServer')
  return
PaymentGatewayInterface.setProxyPath = (value) =>
  error('abstract method setProxyPath')
  return
PaymentGatewayInterface.setProxyPort = (value) =>
  error('abstract method setProxyPort')
  return
PaymentGatewayInterface.setProxyUserName = (value) =>
  error('abstract method setProxyUserName')
  return
PaymentGatewayInterface.setProxyPassword = (value) =>
  error('abstract method setProxyPassword')
  return
PaymentGatewayInterface.setTimeout = (value) =>
  error('abstract method setTimeout')
  return
PaymentGatewayInterface.setProxyTimeout = (value) =>
  error('abstract method setProxyTimeout')
  return
PaymentGatewayInterface.setSpecial1 = (value) =>
  error('abstract method setSpecial1')
  return
PaymentGatewayInterface.setSpecial2 = (value) =>
  error('abstract method setSpecial2')
  return
PaymentGatewayInterface.setSpecial3 = (value) =>
  error('abstract method setSpecial3')
  return
PaymentGatewayInterface.setSpecial4 = (value) =>
  error('abstract method setSpecial4')
  return
PaymentGatewayInterface.setSpecial5 = (value) =>
  error('abstract method setSpecial5')
  return
PaymentGatewayInterface.setSpecial6 = (value) =>
  error('abstract method setSpecial6')
  return
PaymentGatewayInterface.setSpecial7 = (value) =>
  error('abstract method setSpecial7')
  return
PaymentGatewayInterface.setSpecial8 = (value) =>
  error('abstract method setSpecial8')
  return
PaymentGatewayInterface.setSpecial9 = (value) =>
  error('abstract method setSpecial9')
  return
PaymentGatewayInterface.setLastModified = (value) =>
  error('abstract method setLastModified')
  return
PaymentGatewayInterface.setTimeEntered = (value) =>
  error('abstract method setTimeEntered')
  return
PaymentGatewayInterface.toHashMap = (isEncrypted) =>
  error('abstract method toHashMap')
  return
PaymentGatewayInterface.toVector = (isEncrypted) =>
  error('abstract method toVector')
  return
return PaymentGatewayInterface

