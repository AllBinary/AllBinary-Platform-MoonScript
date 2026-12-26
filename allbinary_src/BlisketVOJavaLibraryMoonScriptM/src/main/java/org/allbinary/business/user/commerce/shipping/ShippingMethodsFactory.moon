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
ShippingMethodsFactory.__index = ShippingMethodsFactory
ShippingMethodsFactory.className = 'ShippingMethodsFactory'
ShippingMethodsFactory.javaClassName = 'org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory'
ShippingMethodsFactory._init_fields = =>
  if self.defaultShippingMethodInterface_pShippingMethodsFactory == nil
    self.defaultShippingMethodInterface_pShippingMethodsFactory = nil
  if self.document_pShippingMethodsFactory == nil
    self.document_pShippingMethodsFactory = nil
  if self.shippingVector_pShippingMethodsFactory == nil
    self.shippingVector_pShippingMethodsFactory = nil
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
  abPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), ShippingMethodsFactory.SHIPPINGMETHODSFILENAME)
  data = CryptFileReader.new(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION)\get(abPath)
  self.document_pShippingMethodsFactory = DomDocumentHelper.create(data)
  self.shippingVector_pShippingMethodsFactory = BasicArrayListD.new()
  nodeList = self.document_pShippingMethodsFactory\getElementsByTagName(ShippingMethodsData.NAME)
  do
    index = 0
    while index < nodeList\getLength()
      node = nodeList\item(index)
      shippingMethodNodeChildren = node\getChildNodes()
      shippingMethodNameNode = DomSearchHelper.getNode(ShippingMethodData.NAME, shippingMethodNodeChildren)
      classNameNode = DomSearchHelper.getNode(DynamicObjectData.NAME, shippingMethodNameNode\getChildNodes())
      shippingMethodClassName = DomNodeHelper.getTextNodeValue(classNameNode)
      shippingMethodInterface = AbeFactory.getInstance()\getInstance(abeClientInformation, shippingMethodClassName)
      self.shippingVector_pShippingMethodsFactory\add(shippingMethodInterface)
      defaultShippingMethodNameNode = DomSearchHelper.getNode(ShippingMethodData.DEFAULT, shippingMethodNameNode\getChildNodes())
      defaultShippingMethodNameNodeValue = DomNodeHelper.getTextNodeValue(defaultShippingMethodNameNode)
      if (not rawequal(defaultShippingMethodNameNodeValue, nil)) and rawequal(((defaultShippingMethodNameNodeValue < ShippingMethodData.DEFAULT and (-1)) or (defaultShippingMethodNameNodeValue > ShippingMethodData.DEFAULT and 1) or 0), 0)
        self.defaultShippingMethodInterface_pShippingMethodsFactory = shippingMethodInterface
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if self.shippingVector_pShippingMethodsFactory\size() < 1
    self.defaultShippingMethodInterface_pShippingMethodsFactory = BasicWeightShippingModuleView.new()
    self.shippingVector_pShippingMethodsFactory\add(self.defaultShippingMethodInterface_pShippingMethodsFactory)
    self.shippingVector_pShippingMethodsFactory\add(NoShippingModuleView.new())
  return self
ShippingMethodsFactory.new = (...) ->
  self = setmetatable({}, ShippingMethodsFactory)
  ShippingMethodsFactory._jinit(self, ...)
  return self
ShippingMethodsFactory.getInstance = =>
  return self.shippingVector_pShippingMethodsFactory
ShippingMethodsFactory.getDefaultInstance = =>
  return self.defaultShippingMethodInterface_pShippingMethodsFactory
ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING = nil
do
  stringBuffer = StringMaker.new()
  sep = AbPathData.getInstance().SEPARATOR
  stringBuffer\append(sep)
  stringBuffer\append('generic')
  stringBuffer\append(sep)
  stringBuffer\append('shipping')
  stringBuffer\append(sep)
  ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING = require('allbinary_java').to_string(stringBuffer)
ShippingMethodsFactory.SHIPPINGMETHODSFILENAME = 'shippingMethods.xml'
return ShippingMethodsFactory

