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
-- package org.allbinary.logic.communication.ftp.configuration
FtpConfigurationView = {}
package.loaded['org.allbinary.logic.communication.ftp.configuration.FtpConfigurationView'] = FtpConfigurationView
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
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
FtpConfiguration = java_lazy('org.allbinary.logic.communication.ftp.configuration.FtpConfiguration')
FtpConfigurationData = java_lazy('org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData')
FtpConfigurationInterface = java_lazy('org.allbinary.logic.communication.ftp.configuration.FtpConfigurationInterface')
FtpConfigurationMapping = java_lazy('org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping')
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
FtpConfigurationView.__index = FtpConfigurationView
FtpConfigurationView.className = 'FtpConfigurationView'
FtpConfigurationView.javaClassName = 'org.allbinary.logic.communication.ftp.configuration.FtpConfigurationView'
FtpConfigurationView.java_implements = ' DomNodeInterface '
FtpConfigurationView.java_interfaces = ->
  return {DomNodeInterface}
FtpConfigurationView._init_fields = =>
  if self.ftpConfigurationInterface == nil
    self.ftpConfigurationInterface = nil
  return
FtpConfigurationView._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return FtpConfigurationView._new1(self, ...)
  error('No constructor of FtpConfigurationView takes ' .. count .. ' arguments')
  return
FtpConfigurationView.new = (...) ->
  self = setmetatable({}, FtpConfigurationView)
  FtpConfigurationView._jinit(self, ...)
  return self
FtpConfigurationView._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return FtpConfigurationView._new1_1(self, ...)
  return FtpConfigurationView._new1_2(self, ...)
FtpConfigurationView._new1_1 = (self, node) ->
  FtpConfigurationView._init_fields(self)
  self\setFtpConfigurationInterface(FtpConfiguration.new())
  chileNodeList = node\getChildNodes()
  server = DomNodeHelper.getTextNodeValue(FtpConfigurationData.SERVER, chileNodeList)
  self\getFtpConfigurationInterface()\setServer(server)
  userName = DomNodeHelper.getTextNodeValue(FtpConfigurationData.USERNAME, chileNodeList)
  self\getFtpConfigurationInterface()\setUserName(userName)
  password = DomNodeHelper.getTextNodeValue(FtpConfigurationData.PASSWORD, chileNodeList)
  self\getFtpConfigurationInterface()\setPassword(password)
  path = DomNodeHelper.getTextNodeValue(FtpConfigurationData.PATH, chileNodeList)
  self\getFtpConfigurationInterface()\setPath(path)
  return self
FtpConfigurationView._new1_2 = (self, ftpConfigurationInterface) ->
  FtpConfigurationView._init_fields(self)
  self\setFtpConfigurationInterface(ftpConfigurationInterface)
  return self
FtpConfigurationView.toXmlNode = (document) =>
  ftpConfigurationMapping = FtpConfigurationMapping.new(self\getFtpConfigurationInterface())
  hashMap = ftpConfigurationMapping\toHashMap()
  node = ModDomHelper.createNameValueNodes(document, FtpConfigurationData.NAME, hashMap)
  return node
FtpConfigurationView.getFtpConfigurationInterface = =>
  return self.ftpConfigurationInterface
FtpConfigurationView.setFtpConfigurationInterface = (ftpConfigurationInterface) =>
  self.ftpConfigurationInterface = ftpConfigurationInterface
  return
return FtpConfigurationView

