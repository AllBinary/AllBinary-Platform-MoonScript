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
-- package org.allbinary.business.user.commerce.shipping
ShippingMethodsFactory = {}
package.loaded['org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory'] = ShippingMethodsFactory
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DynamicObjectData = java_lazy('org.allbinary.business.DynamicObjectData')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
BasicWeightShippingModuleView = java_lazy('org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView')
NoShippingModuleView = java_lazy('org.allbinary.business.user.commerce.shipping.modules.NoShippingModuleView')
ShippingInterface = java_lazy('org.allbinary.business.user.commerce.shipping.modules.ShippingInterface')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeFactory = java_lazy('org.allbinary.logic.system.loader.AbeFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
TransformInfoObjectConfigData = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
ShippingMethodsData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodsData')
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
ShippingMethodsFactory.__index = ShippingMethodsFactory
ShippingMethodsFactory.className = 'ShippingMethodsFactory'
ShippingMethodsFactory.javaClassName = 'org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory'
ShippingMethodsFactory._init_fields = =>
  if self.defaultShippingMethodInterface == nil
    self.defaultShippingMethodInterface = nil
  if self.document == nil
    self.document = nil
  if self.shippingVector == nil
    self.shippingVector = nil
  return
ShippingMethodsFactory._jinit = (self, abeClientInformation, storeFrontInterface) ->
  ShippingMethodsFactory._init_fields(self)
  stringBuffer = StringMaker.new()
  sep = AbPathData.getInstance().SEPARATOR
  stringBuffer\append(URLGLOBALS.getMainPath())
  stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
  stringBuffer\append(storeFrontInterface\getName())
  stringBuffer\append(sep)
  stringBuffer\append(ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING)
  abPath = AbPath.new(tostring(stringBuffer), ShippingMethodsFactory.SHIPPINGMETHODSFILENAME)
  data = CryptFileReader.new(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION)\get(abPath)
  self.document = DomDocumentHelper.create(data)
  self.shippingVector = BasicArrayListD.new()
  nodeList = self.document\getElementsByTagName(ShippingMethodsData.NAME)
  for index = 0, nodeList\getLength() - 1
    node = nodeList\item(index)
    shippingMethodNodeChildren = node\getChildNodes()
    shippingMethodNameNode = DomSearchHelper.getNode(ShippingMethodData.NAME, shippingMethodNodeChildren)
    classNameNode = DomSearchHelper.getNode(DynamicObjectData.NAME, shippingMethodNameNode\getChildNodes())
    shippingMethodClassName = DomNodeHelper.getTextNodeValue(classNameNode)
    shippingMethodInterface = AbeFactory.getInstance()\getInstance(abeClientInformation, shippingMethodClassName)
    self.shippingVector\add(shippingMethodInterface)
    defaultShippingMethodNameNode = DomSearchHelper.getNode(ShippingMethodData.DEFAULT, shippingMethodNameNode\getChildNodes())
    defaultShippingMethodNameNodeValue = DomNodeHelper.getTextNodeValue(defaultShippingMethodNameNode)
    if (not rawequal(defaultShippingMethodNameNodeValue, nil)) and rawequal(((defaultShippingMethodNameNodeValue < ShippingMethodData.DEFAULT and (-1)) or (defaultShippingMethodNameNodeValue > ShippingMethodData.DEFAULT and 1) or 0), 0)
      self.defaultShippingMethodInterface = shippingMethodInterface
  if self.shippingVector\size() < 1
    self.defaultShippingMethodInterface = BasicWeightShippingModuleView.new()
    self.shippingVector\add(self.defaultShippingMethodInterface)
    self.shippingVector\add(NoShippingModuleView.new())
  return self
ShippingMethodsFactory.new = (...) ->
  self = setmetatable({}, ShippingMethodsFactory)
  ShippingMethodsFactory._jinit(self, ...)
  return self
ShippingMethodsFactory.getInstance = =>
  return self.shippingVector
ShippingMethodsFactory.getDefaultInstance = =>
  return self.defaultShippingMethodInterface
ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING = nil
do
  stringBuffer = StringMaker.new()
  sep = AbPathData.getInstance().SEPARATOR
  stringBuffer\append(sep)
  stringBuffer\append('generic')
  stringBuffer\append(sep)
  stringBuffer\append('shipping')
  stringBuffer\append(sep)
  ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING = tostring(stringBuffer)
ShippingMethodsFactory.SHIPPINGMETHODSFILENAME = 'shippingMethods.xml'
return ShippingMethodsFactory

