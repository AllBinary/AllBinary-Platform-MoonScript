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
TaxFactory.__index = TaxFactory
TaxFactory.className = 'TaxFactory'
TaxFactory.javaClassName = 'org.allbinary.business.user.commerce.money.tax.TaxFactory'
TaxFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.TAXATIONFILENAME_pTaxFactory = 'taxationMethod.xml'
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
  abPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), self.TAXATIONFILENAME_pTaxFactory)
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

