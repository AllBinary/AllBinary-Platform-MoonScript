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
-- package org.allbinary.logic.communication.http.request
RequestParams = {}
package.loaded['org.allbinary.logic.communication.http.request.RequestParams'] = RequestParams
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
Map = java_lazy('java.util.Map')
Set = java_lazy('java.util.Set')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
RequestData = java_lazy('org.allbinary.logic.communication.http.request.RequestData')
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
RequestParams.__index = RequestParams
RequestParams.className = 'RequestParams'
RequestParams.javaClassName = 'org.allbinary.logic.communication.http.request.RequestParams'
RequestParams._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.map == nil
    self.map = nil
  self.KEY = 'Key: '
  self.VALUE = ' Value: '
  return
RequestParams._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return RequestParams._new0(self, ...)
  elseif count == 1
    return RequestParams._new1(self, ...)
  error('No constructor of RequestParams takes ' .. count .. ' arguments')
  return
RequestParams.new = (...) ->
  self = setmetatable({}, RequestParams)
  RequestParams._jinit(self, ...)
  return self
RequestParams._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest'))
    return RequestParams._new1_1(self, ...)
  return RequestParams._new1_2(self, ...)
RequestParams._new0 = (self) ->
  RequestParams._init_fields(self)
  self.logUtil\putF('New RequestParams Size: 0', self, self.commonStrings.CONSTRUCTOR)
  return self
RequestParams._new1_1 = (self, request) ->
  RequestParams._init_fields(self)
  self.map = request\getParameterMap()
  self.logUtil\putF(require('allbinary_java').to_string('RequestParams Size: ') .. require('allbinary_java').to_string(self\getMap()\keySet()\size()), self, self.commonStrings.CONSTRUCTOR)
  return self
RequestParams._new1_2 = (self, pageContext) ->
  RequestParams._init_fields(self)
  self.map = pageContext\getRequest()\getParameterMap()
  self.logUtil\putF(require('allbinary_java').to_string('Request Params Size: ') .. require('allbinary_java').to_string(self\getMap()\keySet()\size()), self, self.commonStrings.CONSTRUCTOR)
  return self
RequestParams.setMap = (map) =>
  self.map = map
  return
RequestParams.getMap = =>
  return self.map
RequestParams.toXmlNode = (document) =>
  jm_fn_3 = ->
    node = document\createElement(RequestData.REQUEST)
    stringBuffer = StringMaker.new()
    keys = self.map\keySet()
    keyArray = keys\toArray()
    size = (keyArray.n or (#keyArray))
    for i = 0, size - 1
      key = keyArray[i + 1]
      values = self.map\get(key)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(self.KEY)
      stringBuffer\append(key)
      stringBuffer\append(self.VALUE)
      stringBuffer\append(values[1])
      self.logUtil\putF(tostring(stringBuffer), self, 'toXmlNode(document)')
      node\appendChild(ModDomHelper.createNameValueNodes(document, RequestData.PARAMETER, tostring(key), tostring(values[1])))
    do
      return '__jreturn', node
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'toXmlNode(document)', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
RequestParams.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  keys = self.map\keySet()
  keyArray = keys\toArray()
  size = (keyArray.n or (#keyArray))
  stringBuffer = StringMaker.new()
  for i = 0, size - 1
    key = keyArray[i + 1]
    values = self.map\get(key)
    hashMap\put(tostring(key), tostring(values[1]))
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append('RequestParams: ')
  stringBuffer\append(tostring(self.map))
  stringBuffer\append('\ntoHashMap: ')
  stringBuffer\append(tostring(hashMap))
  self.logUtil\putF(tostring(stringBuffer), self, 'toHashMap()')
  return hashMap
return RequestParams

