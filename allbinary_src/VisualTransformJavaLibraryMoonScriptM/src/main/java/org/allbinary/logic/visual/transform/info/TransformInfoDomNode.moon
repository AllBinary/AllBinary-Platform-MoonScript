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
TransformInfoDomNode = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoDomNode'] = TransformInfoDomNode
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
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
Attr = java_lazy('org.w3c.dom.Attr')
NamedNodeMap = java_lazy('org.w3c.dom.NamedNodeMap')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfo = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfo')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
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
TransformInfoDomNode.__index = TransformInfoDomNode
TransformInfoDomNode.className = 'TransformInfoDomNode'
TransformInfoDomNode.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoDomNode'
TransformInfoDomNode._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.transformInfoInterface_pTransformInfoDomNode == nil
    self.transformInfoInterface_pTransformInfoDomNode = nil
  if self.mappedName_pTransformInfoDomNode == nil
    self.mappedName_pTransformInfoDomNode = nil
  return
TransformInfoDomNode._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return TransformInfoDomNode._new1(self, ...)
  elseif count == 2
    return TransformInfoDomNode._new2(self, ...)
  error('No constructor of TransformInfoDomNode takes ' .. count .. ' arguments')
  return
TransformInfoDomNode.new = (...) ->
  self = setmetatable({}, TransformInfoDomNode)
  TransformInfoDomNode._jinit(self, ...)
  return self
TransformInfoDomNode._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return TransformInfoDomNode._new1_1(self, ...)
  return TransformInfoDomNode._new1_2(self, ...)
TransformInfoDomNode._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or type(java_a2) == 'string')
    return TransformInfoDomNode._new2_1(self, ...)
  return TransformInfoDomNode._new2_2(self, ...)
TransformInfoDomNode._new1_1 = (self, node) ->
  TransformInfoDomNode._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Constructing TransformInfo From TransformInfoDomNode: ' .. require('allbinary_java').to_string(node\getNodeName()), self, 'TransformInfoDomNode(Node node)')
  transformInfoData = TransformInfoData.getInstance()
  attributes = node\getAttributes()
  attrNode = attributes\getNamedItem(transformInfoData.NAME)
  name = attrNode\getValue()
  nodeList = node\getChildNodes()
  if nodeList\getLength() > 1
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Constructing Complete TransformInfo Node For: ')
      stringBuffer\append(name)
      stringBuffer\append(' with ')
      stringBuffer\appendint(nodeList\getLength())
      stringBuffer\append(' children')
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'TransformInfoObjectConfigComponent(Node node)')
    objectFileNameNode = DomSearchHelper.getNode(transformInfoData.OBJECTFILENAME, nodeList)
    objectFileName = DomNodeHelper.getTextNodeValue(objectFileNameNode)
    objectConfigFileNameNode = DomSearchHelper.getNode(transformInfoData.OBJECTCONFIGFILENAME, nodeList)
    objectConfigFileName = DomNodeHelper.getTextNodeValue(objectConfigFileNameNode)
    templateFileNameNode = DomSearchHelper.getNode(transformInfoData.TEMPLATEFILENAME, nodeList)
    templateFileName = DomNodeHelper.getTextNodeValue(templateFileNameNode)
    dataFileNameNode = DomSearchHelper.getNode(transformInfoData.DATAFILENAME, nodeList)
    dataFileName = DomNodeHelper.getTextNodeValue(dataFileNameNode)
    self.transformInfoInterface_pTransformInfoDomNode = TransformInfo.new(name, objectFileName, objectConfigFileName, templateFileName, dataFileName)
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Constructing Partial TransformInfo Node For: ')
      stringBuffer\append(name)
      stringBuffer\append(' with ')
      stringBuffer\appendint(nodeList\getLength())
      stringBuffer\append(' children')
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'TransformInfoObjectConfigComponent(Node node)')
    self.transformInfoInterface_pTransformInfoDomNode = TransformInfo.new(name)
  templateAttrNode = attributes\getNamedItem(transformInfoData.MAPPED)
  if not rawequal(templateAttrNode, nil)
    self.mappedName_pTransformInfoDomNode = templateAttrNode\getValue()
  else
    self.mappedName_pTransformInfoDomNode = self\getTransformInfoInterface()\getName()
  return self
TransformInfoDomNode._new1_2 = (self, transformInfoInterface) ->
  TransformInfoDomNode._init_fields(self)
  self.transformInfoInterface_pTransformInfoDomNode = transformInfoInterface
  self.mappedName_pTransformInfoDomNode = transformInfoInterface\getName()
  return self
TransformInfoDomNode._new2_1 = (self, transformInfoInterface, mappedName) ->
  TransformInfoDomNode._init_fields(self)
  self.transformInfoInterface_pTransformInfoDomNode = transformInfoInterface
  self.mappedName_pTransformInfoDomNode = mappedName
  return self
TransformInfoDomNode._new2_2 = (self, name, mappedName) ->
  TransformInfoDomNode._init_fields(self)
  self.transformInfoInterface_pTransformInfoDomNode = TransformInfo.new(name)
  self.mappedName_pTransformInfoDomNode = mappedName
  return self
TransformInfoDomNode.getTransformInfoInterface = =>
  return self.transformInfoInterface_pTransformInfoDomNode
TransformInfoDomNode.getMappedName = =>
  return self.mappedName_pTransformInfoDomNode
TransformInfoDomNode.getReplaceKey = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('<transform:component name=\"')
  stringBuffer\append('body')
  stringBuffer\append('\"/>')
  key = require('allbinary_java').to_string(stringBuffer)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Component Key: ' .. require('allbinary_java').to_string(key), self, 'getReplaceKey()')
  return key
return TransformInfoDomNode

