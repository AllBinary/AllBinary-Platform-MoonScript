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
-- package org.allbinary.logic.visual.transform.info
TransformInfoPropertiesFactory = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory'] = TransformInfoPropertiesFactory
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
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
Attr = java_lazy('org.w3c.dom.Attr')
NamedNodeMap = java_lazy('org.w3c.dom.NamedNodeMap')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoProperties = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoProperties')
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
TransformInfoPropertiesFactory.__index = TransformInfoPropertiesFactory
TransformInfoPropertiesFactory.className = 'TransformInfoPropertiesFactory'
TransformInfoPropertiesFactory.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory'
TransformInfoPropertiesFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
TransformInfoPropertiesFactory.getInstance = ->
  return TransformInfoPropertiesFactory.instance_f
TransformInfoPropertiesFactory.getInstance__static = TransformInfoPropertiesFactory.getInstance
TransformInfoPropertiesFactory._jinit = (self) ->
  TransformInfoPropertiesFactory._init_fields(self)
  return self
TransformInfoPropertiesFactory.new = (...) ->
  self = setmetatable({}, TransformInfoPropertiesFactory)
  TransformInfoPropertiesFactory._jinit(self, ...)
  return self
TransformInfoPropertiesFactory.getInstance = (node) =>
  transformInfoChildNodeList = node\getChildNodes()
  transformInfoData = TransformInfoData.getInstance()
  attributes = node\getAttributes()
  attrNode = attributes\getNamedItem(transformInfoData.NAME)
  name = attrNode\getValue()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(CommonLabels.getInstance().NEXT) .. require('allbinary_java').to_string(' View Name: ')) .. require('allbinary_java').to_string(name), self, 'toTransformInfoPropertiesHashMap()')
  labelNode = DomSearchHelper.getNodeNoThrow(transformInfoData.LABEL, transformInfoChildNodeList)
  label = DomNodeHelper.getTextNodesValue(labelNode)
  if rawequal(label, nil)
    label = name
  descriptionNode = DomSearchHelper.getNode(transformInfoData.DESCRIPTION, transformInfoChildNodeList)
  description = DomNodeHelper.getTextNodesValue(descriptionNode)
  objectFileNode = DomSearchHelper.getNode(transformInfoData.OBJECTFILENAME, transformInfoChildNodeList)
  objectFileName = DomNodeHelper.getTextNodeValue(objectFileNode)
  objectConfigFileNode = DomSearchHelper.getNode(transformInfoData.OBJECTCONFIGFILENAME, transformInfoChildNodeList)
  objectConfigFileName = DomNodeHelper.getTextNodeValue(objectConfigFileNode)
  templateFileNode = DomSearchHelper.getNode(transformInfoData.TEMPLATEFILENAME, transformInfoChildNodeList)
  templateFileName = DomNodeHelper.getTextNodeValue(templateFileNode)
  transformInfoProperties = TransformInfoProperties.new(name, label, description, objectFileName, objectConfigFileName, templateFileName)
  return transformInfoProperties
TransformInfoPropertiesFactory.getInstance__instance = TransformInfoPropertiesFactory.getInstance
TransformInfoPropertiesFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return TransformInfoPropertiesFactory.getInstance__static()
  return TransformInfoPropertiesFactory.getInstance__instance(...)
TransformInfoPropertiesFactory.instance_f = TransformInfoPropertiesFactory.new()
return TransformInfoPropertiesFactory

