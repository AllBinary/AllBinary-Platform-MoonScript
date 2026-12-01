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
-- package org.allbinary.business.user.commerce.money.tax
TaxFactory = {}
package.loaded['org.allbinary.business.user.commerce.money.tax.TaxFactory'] = TaxFactory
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
DynamicObjectData = java_lazy('org.allbinary.business.DynamicObjectData')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
TaxData = java_lazy('org.allbinary.business.user.commerce.money.tax.components.TaxData')
SimpleStateTaxModule = java_lazy('org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule')
TaxModuleInterface = java_lazy('org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeFactory = java_lazy('org.allbinary.logic.system.loader.AbeFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
TransformInfoObjectConfigData = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
TaxFactory.__index = TaxFactory
TaxFactory.className = 'TaxFactory'
TaxFactory.javaClassName = 'org.allbinary.business.user.commerce.money.tax.TaxFactory'
TaxFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.TAXATIONFILENAME = 'taxationMethod.xml'
  return
TaxFactory.getInstance = ->
  return TaxFactory.instance_f
TaxFactory.getInstance__static = TaxFactory.getInstance
TaxFactory._jinit = (self) ->
  TaxFactory._init_fields(self)
  return self
TaxFactory.new = (...) ->
  self = setmetatable({}, TaxFactory)
  TaxFactory._jinit(self, ...)
  return self
TaxFactory.getInstance = (abeClientInformation, storeFrontInterface) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getMainPath())
  stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
  stringBuffer\append(storeFrontInterface\getName())
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append('generic')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append('taxes')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  abPath = AbPath.new(tostring(stringBuffer), self.TAXATIONFILENAME)
  transformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance()
  data = CryptFileReader.new(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.ENCRYPTED_EXTENSION)\get(abPath)
  document = DomDocumentHelper.create(data)
  taxNameNodeList = document\getElementsByTagName(TaxData.NAME)
  for index = 0, taxNameNodeList\getLength() - 1
    node = taxNameNodeList\item(index)
    nodeList = node\getChildNodes()
    if not rawequal(nodeList, nil)
      classNameNode = DomSearchHelper.getNode(DynamicObjectData.NAME, nodeList)
      if not rawequal(classNameNode, nil)
        className = DomNodeHelper.getTextNodeValue(classNameNode)
        return AbeFactory.getInstance()\getInstance(abeClientInformation, className)
      else
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAX)
          self.logUtil\putF('Class Node Null', self, self.commonStrings.GET_INSTANCE)
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAX)
        self.logUtil\putF('Tax Name Node Node Children', self, self.commonStrings.GET_INSTANCE)
  return SimpleStateTaxModule.new()
TaxFactory.getInstance__instance = TaxFactory.getInstance
TaxFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return TaxFactory.getInstance__static()
  return TaxFactory.getInstance__instance(...)
TaxFactory.instance_f = TaxFactory.new()
return TaxFactory

