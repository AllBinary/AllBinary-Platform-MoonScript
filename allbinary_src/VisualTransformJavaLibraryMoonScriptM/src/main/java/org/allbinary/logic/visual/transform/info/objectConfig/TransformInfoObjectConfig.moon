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
-- package org.allbinary.logic.visual.transform.info.objectConfig
TransformInfoObjectConfig = {}
package.loaded['org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig'] = TransformInfoObjectConfig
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
InputOutputTypeData = java_lazy('org.allbinary.logic.io.InputOutputTypeData')
OutputTypeData = java_lazy('org.allbinary.logic.io.OutputTypeData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoDomNode = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoDomNode')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfosData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfosData')
XslData = java_lazy('org.allbinary.logic.visual.transform.template.XslData')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Attr = java_lazy('org.w3c.dom.Attr')
Document = java_lazy('org.w3c.dom.Document')
NamedNodeMap = java_lazy('org.w3c.dom.NamedNodeMap')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoObjectConfigInterface = require('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface')
TransformInfoObjectConfigData = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData')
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
TransformInfoObjectConfig.__index = TransformInfoObjectConfig
TransformInfoObjectConfig.className = 'TransformInfoObjectConfig'
TransformInfoObjectConfig.javaClassName = 'org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig'
TransformInfoObjectConfig.java_implements = ' TransformInfoObjectConfigInterface '
TransformInfoObjectConfig.java_interfaces = ->
  return {TransformInfoObjectConfigInterface}
TransformInfoObjectConfig._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pTransformInfoObjectConfig = CommonStrings.getInstance()
  if self.ownerTransformInfoInterface_pTransformInfoObjectConfig == nil
    self.ownerTransformInfoInterface_pTransformInfoObjectConfig = nil
  if self.document_pTransformInfoObjectConfig == nil
    self.document_pTransformInfoObjectConfig = nil
  if self.outputTypeName_pTransformInfoObjectConfig == nil
    self.outputTypeName_pTransformInfoObjectConfig = nil
  return
TransformInfoObjectConfig._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return TransformInfoObjectConfig._new1(self, ...)
  elseif count == 2
    return TransformInfoObjectConfig._new2(self, ...)
  elseif count == 3
    return TransformInfoObjectConfig._new3(self, ...)
  error('No constructor of TransformInfoObjectConfig takes ' .. count .. ' arguments')
  return
TransformInfoObjectConfig.new = (...) ->
  self = setmetatable({}, TransformInfoObjectConfig)
  TransformInfoObjectConfig._jinit(self, ...)
  return self
TransformInfoObjectConfig._new1 = (self, transformInfoInterface) ->
  TransformInfoObjectConfig._init_fields(self)
  self.ownerTransformInfoInterface_pTransformInfoObjectConfig = transformInfoInterface
  self\createDocument()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('TransformInfo: ')
    if not rawequal(self.ownerTransformInfoInterface_pTransformInfoObjectConfig, nil)
      stringBuffer\append(self.ownerTransformInfoInterface_pTransformInfoObjectConfig\getName())
    else
      stringBuffer\append('No Owner!?#@')
    stringBuffer\append('\nConstructed with document: ')
    stringBuffer\append(require('allbinary_java').to_string(self))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'Constructor(TransformInfoInterface)')
  return self
TransformInfoObjectConfig._new2 = (self, transformInfoInterface, document) ->
  TransformInfoObjectConfig._init_fields(self)
  self.ownerTransformInfoInterface_pTransformInfoObjectConfig = transformInfoInterface
  self.document_pTransformInfoObjectConfig = document
  node = DomSearchHelper.getNodeNoThrow(OutputTypeData.getInstance().NAME, self\getRootNode()\getChildNodes())
  if not rawequal(node, nil)
    self\setOutputTypeName(DomNodeHelper.getTextNodeValue(node))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('TransformInfo: ')
    if not rawequal(self.ownerTransformInfoInterface_pTransformInfoObjectConfig, nil)
      stringBuffer\append(self.ownerTransformInfoInterface_pTransformInfoObjectConfig\getName())
    else
      stringBuffer\append('No Owner!?#@')
    stringBuffer\append('\nConstructed with document: ')
    stringBuffer\append(require('allbinary_java').to_string(self))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'Constructor(TransformInfoInterface, Document)')
  return self
TransformInfoObjectConfig._new3 = (self, transformInfoInterface, name, type) ->
  TransformInfoObjectConfig._init_fields(self)
  self.ownerTransformInfoInterface_pTransformInfoObjectConfig = transformInfoInterface
  self\createDocument()
  configNameAttr = self.document_pTransformInfoObjectConfig\createAttribute(TransformInfoObjectConfigData.getInstance().NAME)
  configNameAttr\setValue(name)
  objectConfigNode = self.document_pTransformInfoObjectConfig\getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME)\item(0)
  objectConfigNode\appendChild(configNameAttr)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('TransformInfo: ')
    if not rawequal(self.ownerTransformInfoInterface_pTransformInfoObjectConfig, nil)
      stringBuffer\append(self.ownerTransformInfoInterface_pTransformInfoObjectConfig\getName())
    else
      stringBuffer\append('No Owner!?#@')
    stringBuffer\append('\nConstructed with document: ')
    stringBuffer\append(require('allbinary_java').to_string(self))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'Constructor(TransformInfoInterface, name, type)')
  return self
TransformInfoObjectConfig.createDocument = =>
  self.document_pTransformInfoObjectConfig = DomDocumentHelper.create()
  objectConfigNode = self.document_pTransformInfoObjectConfig\createElement(TransformInfoObjectConfigData.getInstance().NAME)
  self.document_pTransformInfoObjectConfig\appendChild(objectConfigNode)
  return
TransformInfoObjectConfig.getTransformInfoInterface = =>
  return self.ownerTransformInfoInterface_pTransformInfoObjectConfig
TransformInfoObjectConfig.toXmlDoc = =>
  return self.document_pTransformInfoObjectConfig
TransformInfoObjectConfig.setDocument = (document) =>
  self.document_pTransformInfoObjectConfig = document
  return
TransformInfoObjectConfig.containsView = (transformInfoInterface) =>
  objectConfigNode = self.document_pTransformInfoObjectConfig\getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME)\item(0)
  viewNodeList = objectConfigNode\getChildNodes()
  numberOfViews = viewNodeList\getLength()
  for index = 0, numberOfViews - 1
    viewNode = viewNodeList\item(index)
    viewAttributes = viewNode\getAttributes()
    attrNode = viewAttributes\getNamedItem(TransformInfoData.getInstance().NAME)
    if rawequal(((transformInfoInterface\getName() < attrNode\getValue() and (-1)) or (transformInfoInterface\getName() > attrNode\getValue() and 1) or 0), 0)
      return true
  return false
TransformInfoObjectConfig.getTemplateAttributes = =>
  componentNode = self.document_pTransformInfoObjectConfig\getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME)\item(0)
  return componentNode\getAttributes()
TransformInfoObjectConfig.getName = =>
  attrNode = self\getTemplateAttributes()\getNamedItem(TransformInfoObjectConfigData.getInstance().NAME)
  return attrNode\getValue()
TransformInfoObjectConfig.setName = (name) =>
  attrNode = self\getTemplateAttributes()\getNamedItem(TransformInfoObjectConfigData.getInstance().NAME)
  attrNode\setValue(name)
  return
TransformInfoObjectConfig.getNodeVector = (nodeName) =>
  componentsNodeList = self.document_pTransformInfoObjectConfig\getElementsByTagName(nodeName)
  if (not rawequal(componentsNodeList, nil)) and componentsNodeList\getLength() > 0
    viewNodeVector = DomSearchHelper.getAllNodes(TransformInfoData.getInstance().NAME, componentsNodeList\item(0)\getChildNodes())
    numberOfViews = viewNodeVector\size()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Number Of ')
      stringBuffer\append(nodeName)
      stringBuffer\append(' Nodes: ')
      stringBuffer\appendint(numberOfViews)
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'getNodeVector(nodename)')
    return viewNodeVector
  return BasicArrayListD.new()
TransformInfoObjectConfig.getTransformDomNodes_j1 = (nodeName) =>
  viewVector = BasicArrayListD.new()
  viewNodeVector = self\getNodeVector(nodeName)
  size = viewNodeVector\size()
  for index = 0, size - 1
    viewNode = viewNodeVector\get(index)
    viewVector\add(TransformInfoDomNode.new(viewNode))
  return viewVector
TransformInfoObjectConfig.getTransforms_j1 = (nodeName) =>
  viewVector = BasicArrayListD.new()
  viewNodeVector = self\getNodeVector(nodeName)
  size = viewNodeVector\size()
  for index = 0, size - 1
    viewNode = viewNodeVector\get(index)
    viewVector\add(TransformInfoDomNode.new(viewNode)\getTransformInfoInterface())
  return viewVector
TransformInfoObjectConfig.getTransformsGroup = (group) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Started: ' .. require('allbinary_java').to_string(group), self, 'getTransformsGroup()')
  viewVector = BasicArrayListD.new()
  GROUP = TransformInfosData.getInstance().GROUP
  componentsNodeList = self.document_pTransformInfoObjectConfig\getElementsByTagName(GROUP)
  if (not rawequal(componentsNodeList, nil)) and componentsNodeList\getLength() > 0
    componentsNode = componentsNodeList\item(0)
    length = componentsNodeList\getLength()
    for index = 0, length - 1
      node = componentsNodeList\item(index)
      attributes = node\getAttributes()
      attrNode = attributes\getNamedItem(GROUP)
      value = attrNode\getValue()
      if rawequal(((value < group and (-1)) or (value > group and 1) or 0), 0)
        componentsNode = node
        break
    viewNodeVector = DomSearchHelper.getAllNodes(TransformInfoData.getInstance().NAME, componentsNode\getChildNodes())
    numberOfViews = viewNodeVector\size()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('Number Of Nodes: ' .. require('allbinary_java').to_string(numberOfViews), self, 'getTransformsGroup()')
    size = viewNodeVector\size()
    for index = 0, size - 1
      viewNode = viewNodeVector\get(index)
      viewVector\add(TransformInfoDomNode.new(viewNode))
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      if rawequal(componentsNodeList, nil)
        self.logUtil\putF('Number Of Nodes: NULL', self, 'getTransformsGroup()')
      else
        self.logUtil\putF('Number Of Nodes: 0', self, 'getTransformsGroup()')
  return viewVector
TransformInfoObjectConfig.getTransformDomNodes_j0 = =>
  return self\getTransformDomNodes(TransformInfosData.getInstance().GROUP)
TransformInfoObjectConfig.getTransformDomNodes = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getTransformDomNodes_j1(...)
  if count == 0
    return self\getTransformDomNodes_j0(...)
  error('No method getTransformDomNodes takes ' .. count .. ' arguments')
  return
TransformInfoObjectConfig.getTransformDomNodes__jdispatcher = TransformInfoObjectConfig.getTransformDomNodes
TransformInfoObjectConfig.getTransforms_j0 = =>
  return self\getTransforms(TransformInfosData.getInstance().NAME)
TransformInfoObjectConfig.getTransforms = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getTransforms_j1(...)
  if count == 0
    return self\getTransforms_j0(...)
  error('No method getTransforms takes ' .. count .. ' arguments')
  return
TransformInfoObjectConfig.getTransforms__jdispatcher = TransformInfoObjectConfig.getTransforms
TransformInfoObjectConfig.getGroupTransforms = =>
  return self\getTransforms(TransformInfosData.getInstance().GROUP)
TransformInfoObjectConfig.getParentTransforms = =>
  return self\getTransforms(TransformInfoData.getInstance().PARENT)
TransformInfoObjectConfig.getRootNode = =>
  return self.document_pTransformInfoObjectConfig\getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME)\item(0)
TransformInfoObjectConfig.setOutputTypeName = (outputTypeName) =>
  self.outputTypeName_pTransformInfoObjectConfig = outputTypeName
  return
TransformInfoObjectConfig.getOutputTypeName = =>
  return self.outputTypeName_pTransformInfoObjectConfig
TransformInfoObjectConfig.getInputOutputTypeName = =>
  node = DomSearchHelper.getNode(InputOutputTypeData.getInstance().NAME, self\getRootNode()\getChildNodes())
  return DomNodeHelper.getTextNodeValue(node)
TransformInfoObjectConfig.getInputOutputTypeFile = =>
  node = DomSearchHelper.getNode(InputOutputTypeData.getInstance().FILE, self\getRootNode()\getChildNodes())
  return DomNodeHelper.getTextNodeValue(node)
TransformInfoObjectConfig.getImportUriPath = =>
  node = DomSearchHelper.getNode(XslData.getInstance().ROOT_IMPORT_URI, self\getRootNode()\getChildNodes())
  return DomNodeHelper.getTextNodeValue(node)
TransformInfoObjectConfig.toString = =>
  jm_fn_3 = ->
    if not rawequal(self.document_pTransformInfoObjectConfig, nil)
      do
        return '__jreturn', XmlDocumentHelper.toString(self.document_pTransformInfoObjectConfig)
    else
      do
        return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\putF('DOM Document error', self, self.commonStrings_pTransformInfoObjectConfig.TOSTRING)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
TransformInfoObjectConfig.__tostring = (self) ->
  return self\toString()
return TransformInfoObjectConfig

