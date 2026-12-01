-- Generated Code Do Not Modify
-- package org.apache.xmlrpc
XmlRpcClient = {}
package.loaded['org.apache.xmlrpc.XmlRpcClient'] = XmlRpcClient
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
IOException = java_lazy('java.io.IOException')
MalformedURLException = java_lazy('java.net.MalformedURLException')
URL = java_lazy('java.net.URL')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CryptInterface = java_lazy('org.allbinary.init.crypt.jcehelper.CryptInterface')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
XmlRpcHandler = require('org.apache.xmlrpc.XmlRpcHandler')
XmlRpcException = java_lazy('org.apache.xmlrpc.XmlRpcException')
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
XmlRpcClient.__index = XmlRpcClient
XmlRpcClient.className = 'XmlRpcClient'
XmlRpcClient.javaClassName = 'org.apache.xmlrpc.XmlRpcClient'
XmlRpcClient.java_implements = ' XmlRpcHandler '
XmlRpcClient.java_interfaces = ->
  return {XmlRpcHandler}
XmlRpcClient._init_fields = =>
  if self.url == nil
    self.url = nil
  return
XmlRpcClient._jinit = (self, url) ->
  XmlRpcClient._init_fields(self)
  self.url = URL.new(url)
  return self
XmlRpcClient.new = (...) ->
  self = setmetatable({}, XmlRpcClient)
  XmlRpcClient._jinit(self, ...)
  return self
XmlRpcClient.getURL = =>
  return self.url
XmlRpcClient.setBasicAuthentication = (user, password) =>
  return
XmlRpcClient.execute = (method, params) =>
  return NullUtil.getInstance().NULL_OBJECT
XmlRpcClient.executeWithCrypt = (method, params, cryptInterface) =>
  return NullUtil.getInstance().NULL_OBJECT
return XmlRpcClient

