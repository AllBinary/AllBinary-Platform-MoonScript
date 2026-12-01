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
-- package org.allbinary.business.context.configuration
ContextConfigurationInterfaceFactory = {}
package.loaded['org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory'] = ContextConfigurationInterfaceFactory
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
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
ContextConfigurationData = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationData')
ContextConfigurationInterface = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationInterface')
ContextConfigurationPathUtil = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationPathUtil')
ContextConfigurationView = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationView')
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
ContextConfigurationInterfaceFactory.__index = ContextConfigurationInterfaceFactory
ContextConfigurationInterfaceFactory.className = 'ContextConfigurationInterfaceFactory'
ContextConfigurationInterfaceFactory.javaClassName = 'org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory'
ContextConfigurationInterfaceFactory.getInstance = ->
  return ContextConfigurationInterfaceFactory.instance_f
ContextConfigurationInterfaceFactory.getInstance__static = ContextConfigurationInterfaceFactory.getInstance
ContextConfigurationInterfaceFactory._jinit = (self) ->
  return self
ContextConfigurationInterfaceFactory.new = (...) ->
  self = setmetatable({}, ContextConfigurationInterfaceFactory)
  ContextConfigurationInterfaceFactory._jinit(self, ...)
  return self
ContextConfigurationInterfaceFactory.getInstance_j1_1 = (document) =>
  contextConfigurationData = ContextConfigurationData.getInstance()
  contextConfigurationNode = DomSearchHelper.getNode(contextConfigurationData.NAME, document\getChildNodes())
  return ContextConfigurationView.new(contextConfigurationNode)\getContextConfigurationInterface()
ContextConfigurationInterfaceFactory.getInstance_j1_2 = (contextName) =>
  abPath = ContextConfigurationPathUtil.getAbPath(contextName)
  contextConfigurationData = ContextConfigurationData.getInstance()
  documentString = CryptFileReader.new(contextConfigurationData.UNCRYPTED_EXTENSION, contextConfigurationData.ENCRYPTED_EXTENSION)\get(abPath)
  document = DomDocumentHelper.create(documentString)
  return self\getInstance(document)
ContextConfigurationInterfaceFactory.getInstance = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getInstance_j1(...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
ContextConfigurationInterfaceFactory.getInstance__jdispatcher = ContextConfigurationInterfaceFactory.getInstance
ContextConfigurationInterfaceFactory.getInstance_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Document'))
    return ContextConfigurationInterfaceFactory.getInstance_j1_1(self, ...)
  return ContextConfigurationInterfaceFactory.getInstance_j1_2(self, ...)
ContextConfigurationInterfaceFactory.getInstance__instance = ContextConfigurationInterfaceFactory.getInstance
ContextConfigurationInterfaceFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return ContextConfigurationInterfaceFactory.getInstance__static()
  return ContextConfigurationInterfaceFactory.getInstance__instance(...)
ContextConfigurationInterfaceFactory.instance_f = ContextConfigurationInterfaceFactory.new()
return ContextConfigurationInterfaceFactory

