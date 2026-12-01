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
SimpleStateTaxModule.__index = SimpleStateTaxModule
SimpleStateTaxModule.className = 'SimpleStateTaxModule'
SimpleStateTaxModule.javaClassName = 'org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule'
SimpleStateTaxModule.java_implements = ' TaxModuleInterface '
SimpleStateTaxModule.java_interfaces = ->
  return {TaxModuleInterface}
SimpleStateTaxModule._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.streetAddress == nil
    self.streetAddress = nil
  if self.storeFrontInterface == nil
    self.storeFrontInterface = nil
  self.ALL = CommonPhoneStrings.getInstance().STAR
  self.STATETAXPATH = '/generic/taxes/'
  self.STATETAXFILE = 'stateTaxation.xml'
  if self.document == nil
    self.document = nil
  return
SimpleStateTaxModule._jinit = (self) ->
  SimpleStateTaxModule._init_fields(self)
  return self
SimpleStateTaxModule.new = (...) ->
  self = setmetatable({}, SimpleStateTaxModule)
  SimpleStateTaxModule._jinit(self, ...)
  return self
SimpleStateTaxModule.getTaxRate = (streetAddress, storeFrontInterface) =>
  self.streetAddress = streetAddress
  self.storeFrontInterface = storeFrontInterface
  fileAbPath = AbPath.new(require('allbinary_java').to_string(require('allbinary_java').to_string(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH) .. require('allbinary_java').to_string(self.storeFrontInterface\getName())) .. require('allbinary_java').to_string(self.STATETAXPATH), self.STATETAXFILE)
  data = CryptFileReader.new(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION)\get(fileAbPath)
  self.document = DomDocumentHelper.create(data)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAX)
    self.logUtil\putF(require('allbinary_java').to_string('Tax Doc: ') .. require('allbinary_java').to_string(XmlDocumentHelper.toString(self.document)), self, 'getTaxRate')
  state = self.streetAddress\getState()
  country = self.streetAddress\getCountry()
  state = string.upper(state)
  nodeList = self.document\getElementsByTagName(TaxData.NAME)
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
    self.streetAddress = streetAddress
    self.storeFrontInterface = storeFrontInterface
    fileAbPath = AbPath.new(require('allbinary_java').to_string(require('allbinary_java').to_string(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH) .. require('allbinary_java').to_string(self.storeFrontInterface\getName())) .. require('allbinary_java').to_string(self.STATETAXPATH), self.STATETAXFILE)
    data = CryptFileReader.new(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION)\get(fileAbPath)
    self.document = DomDocumentHelper.create(data)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAX)
      self.logUtil\putF(require('allbinary_java').to_string('Tax Doc: ') .. require('allbinary_java').to_string(XmlDocumentHelper.toString(self.document)), self, self.commonStrings.IS_VALID)
    country = self.streetAddress\getCountry()
    rootNode = self.document\getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME)\item(0)
    nodeList = self.document\getElementsByTagName(TaxData.NAME)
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
        stringBuffer\appendint(java_int(streetAddressNode\getChildNodes()\getLength()))
        self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.IS_VALID)
      taxableStreetAddress = StreetAddress.new(streetAddressNode)
      stringValidationUtil = StringValidationUtil.getInstance()
      if (not (stringValidationUtil\isEmpty(country))) and (not (stringValidationUtil\isEmpty(taxableStreetAddress\getCountry()))) and rawequal(taxableStreetAddress\getCountry()\compareTo(self.ALL), 0)
        do
          return '__jreturn', true
      if (not (stringValidationUtil\isEmpty(country))) and (not (stringValidationUtil\isEmpty(taxableStreetAddress\getCountry()))) and rawequal(((country < taxableStreetAddress\getCountry() and (-1)) or (country > taxableStreetAddress\getCountry() and 1) or 0), 0)
        state = self.streetAddress\getState()
        if not rawequal(state, nil)
          do
            return '__jreturn', true
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put('Failed to validate', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return SimpleStateTaxModule

