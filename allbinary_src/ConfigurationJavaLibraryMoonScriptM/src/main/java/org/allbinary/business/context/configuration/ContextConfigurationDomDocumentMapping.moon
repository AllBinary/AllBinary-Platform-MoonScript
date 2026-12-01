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
ContextConfigurationDomDocumentMapping = {}
package.loaded['org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping'] = ContextConfigurationDomDocumentMapping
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
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
DomDocumentMappingInterface = java_lazy('org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
ContextConfigurationInterface = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationInterface')
ContextConfigurationView = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationView')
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
ContextConfigurationDomDocumentMapping.__index = ContextConfigurationDomDocumentMapping
ContextConfigurationDomDocumentMapping.className = 'ContextConfigurationDomDocumentMapping'
ContextConfigurationDomDocumentMapping.javaClassName = 'org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping'
ContextConfigurationDomDocumentMapping.java_implements = ' DomDocumentMappingInterface '
ContextConfigurationDomDocumentMapping.java_interfaces = ->
  return {DomDocumentMappingInterface}
ContextConfigurationDomDocumentMapping._init_fields = =>
  if self.contextConfigurationInterface == nil
    self.contextConfigurationInterface = nil
  return
ContextConfigurationDomDocumentMapping._jinit = (self, contextConfigurationInterface) ->
  ContextConfigurationDomDocumentMapping._init_fields(self)
  self.contextConfigurationInterface = contextConfigurationInterface
  return self
ContextConfigurationDomDocumentMapping.new = (...) ->
  self = setmetatable({}, ContextConfigurationDomDocumentMapping)
  ContextConfigurationDomDocumentMapping._jinit(self, ...)
  return self
ContextConfigurationDomDocumentMapping.toXmlDoc = =>
  document = DomDocumentHelper.create()
  node = ContextConfigurationView.new(self.contextConfigurationInterface)\toXmlNode(document)
  document\appendChild(node)
  return document
ContextConfigurationDomDocumentMapping.toDomDocumentString = =>
  return XmlDocumentHelper.toString(self\toXmlDoc())
return ContextConfigurationDomDocumentMapping

