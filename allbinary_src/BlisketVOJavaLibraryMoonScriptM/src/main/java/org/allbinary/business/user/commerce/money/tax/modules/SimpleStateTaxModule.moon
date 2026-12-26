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
-- package org.allbinary.business.user.commerce.money.tax.modules
SimpleStateTaxModule = {}
package.loaded['org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule'] = SimpleStateTaxModule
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
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
StreetAddressData = java_lazy('org.allbinary.business.user.address.StreetAddressData')
TaxData = java_lazy('org.allbinary.business.user.commerce.money.tax.components.TaxData')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TransformInfoObjectConfigData = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TaxModuleInterface = require('org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface')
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
SimpleStateTaxModule.__index = SimpleStateTaxModule
SimpleStateTaxModule.className = 'SimpleStateTaxModule'
SimpleStateTaxModule.javaClassName = 'org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule'
SimpleStateTaxModule.java_implements = ' TaxModuleInterface '
SimpleStateTaxModule.java_interfaces = ->
  return {TaxModuleInterface}
SimpleStateTaxModule._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.streetAddress_pSimpleStateTaxModule == nil
    self.streetAddress_pSimpleStateTaxModule = nil
  if self.storeFrontInterface_pSimpleStateTaxModule == nil
    self.storeFrontInterface_pSimpleStateTaxModule = nil
  self.ALL_pSimpleStateTaxModule = CommonPhoneStrings.getInstance().STAR
  self.STATETAXPATH_pSimpleStateTaxModule = '/generic/taxes/'
  self.STATETAXFILE_pSimpleStateTaxModule = 'stateTaxation.xml'
  if self.document_pSimpleStateTaxModule == nil
    self.document_pSimpleStateTaxModule = nil
  return
SimpleStateTaxModule._jinit = (self) ->
  SimpleStateTaxModule._init_fields(self)
  return self
SimpleStateTaxModule.new = (...) ->
  self = setmetatable({}, SimpleStateTaxModule)
  SimpleStateTaxModule._jinit(self, ...)
  return self
SimpleStateTaxModule.getTaxRate = (streetAddress, storeFrontInterface) =>
  self.streetAddress_pSimpleStateTaxModule = streetAddress
  self.storeFrontInterface_pSimpleStateTaxModule = storeFrontInterface
  fileAbPath = AbPath.new(require('allbinary_java').to_string(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH) .. require('allbinary_java').to_string(self.storeFrontInterface_pSimpleStateTaxModule\getName()) .. require('allbinary_java').to_string(self.STATETAXPATH_pSimpleStateTaxModule), self.STATETAXFILE_pSimpleStateTaxModule)
  data = CryptFileReader.new(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION)\get(fileAbPath)
  self.document_pSimpleStateTaxModule = DomDocumentHelper.create(data)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAX)
    self.logUtil\putF('Tax Doc: ' .. require('allbinary_java').to_string(XmlDocumentHelper.toString(self.document_pSimpleStateTaxModule)), self, 'getTaxRate')
  state = self.streetAddress_pSimpleStateTaxModule\getState()
  country = self.streetAddress_pSimpleStateTaxModule\getCountry()
  state = string.upper(state)
  nodeList = self.document_pSimpleStateTaxModule\getElementsByTagName(TaxData.NAME)
  for index = 0, nodeList\getLength() - 1
    node = nodeList\item(index)
    taxNodeChildren = node\getChildNodes()
    streetAddressNode = DomSearchHelper.getNode(StreetAddressData.NAME, taxNodeChildren)
    taxableStreetAddress = StreetAddress.new(streetAddressNode)
    stringValidationUtil = StringValidationUtil.getInstance()
    if (not (stringValidationUtil\isEmpty(country))) and (not (stringValidationUtil\isEmpty(taxableStreetAddress\getCountry()))) and rawequal(((country < taxableStreetAddress\getCountry() and (-1)) or (country > taxableStreetAddress\getCountry() and 1) or 0), 0)
      if (not rawequal(state, nil)) and (not rawequal(taxableStreetAddress\getState(), nil)) and rawequal(((state < taxableStreetAddress\getState() and (-1)) or (state > taxableStreetAddress\getState() and 1) or 0), 0)
        rateNode = DomSearchHelper.getNode(TaxData.RATE, taxNodeChildren)
        taxRate = DomNodeHelper.getTextNodeValue(rateNode)
        taxRateFloat = (taxRate + 0.0) * .01
        return taxRateFloat
  return 0
SimpleStateTaxModule.isValid = (streetAddress, storeFrontInterface) =>
  jm_fn_3 = ->
    self.streetAddress_pSimpleStateTaxModule = streetAddress
    self.storeFrontInterface_pSimpleStateTaxModule = storeFrontInterface
    fileAbPath = AbPath.new(require('allbinary_java').to_string(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH) .. require('allbinary_java').to_string(self.storeFrontInterface_pSimpleStateTaxModule\getName()) .. require('allbinary_java').to_string(self.STATETAXPATH_pSimpleStateTaxModule), self.STATETAXFILE_pSimpleStateTaxModule)
    data = CryptFileReader.new(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION)\get(fileAbPath)
    self.document_pSimpleStateTaxModule = DomDocumentHelper.create(data)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAX)
      self.logUtil\putF('Tax Doc: ' .. require('allbinary_java').to_string(XmlDocumentHelper.toString(self.document_pSimpleStateTaxModule)), self, self.commonStrings.IS_VALID)
    country = self.streetAddress_pSimpleStateTaxModule\getCountry()
    rootNode = self.document_pSimpleStateTaxModule\getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME)\item(0)
    nodeList = self.document_pSimpleStateTaxModule\getElementsByTagName(TaxData.NAME)
    for index = 0, nodeList\getLength() - 1
      node = nodeList\item(index)
      taxNodeChildren = node\getChildNodes()
      streetAddressNode = DomSearchHelper.getNode(StreetAddressData.NAME, taxNodeChildren)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAX)
        stringBuffer = StringMaker.new()
        stringBuffer\append('StreetAddress Node: ')
        stringBuffer\append(streetAddressNode\getNodeName())
        stringBuffer\append(' Value: ')
        stringBuffer\append(streetAddressNode\getNodeValue())
        stringBuffer\append(' Number Of Children: ')
        stringBuffer\appendint(streetAddressNode\getChildNodes()\getLength())
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings.IS_VALID)
      taxableStreetAddress = StreetAddress.new(streetAddressNode)
      stringValidationUtil = StringValidationUtil.getInstance()
      if (not (stringValidationUtil\isEmpty(country))) and (not (stringValidationUtil\isEmpty(taxableStreetAddress\getCountry()))) and rawequal(((taxableStreetAddress\getCountry() < self.ALL_pSimpleStateTaxModule and (-1)) or (taxableStreetAddress\getCountry() > self.ALL_pSimpleStateTaxModule and 1) or 0), 0)
        do
          return '__jreturn', true
      if (not (stringValidationUtil\isEmpty(country))) and (not (stringValidationUtil\isEmpty(taxableStreetAddress\getCountry()))) and rawequal(((country < taxableStreetAddress\getCountry() and (-1)) or (country > taxableStreetAddress\getCountry() and 1) or 0), 0)
        state = self.streetAddress_pSimpleStateTaxModule\getState()
        if not rawequal(state, nil)
          do
            return '__jreturn', true
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put('Failed to validate', self, self.commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return SimpleStateTaxModule

