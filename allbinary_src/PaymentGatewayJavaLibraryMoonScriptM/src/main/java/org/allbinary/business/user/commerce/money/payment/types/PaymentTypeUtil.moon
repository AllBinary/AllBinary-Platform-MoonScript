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
-- package org.allbinary.business.user.commerce.money.payment.types
PaymentTypeUtil = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil'] = PaymentTypeUtil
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
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
PaymentGatewaysData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TransformInfoObjectConfigData = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
PaymentType = java_lazy('org.allbinary.business.user.commerce.money.payment.types.PaymentType')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
PaymentTypeUtil.__index = PaymentTypeUtil
PaymentTypeUtil.className = 'PaymentTypeUtil'
PaymentTypeUtil.javaClassName = 'org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil'
PaymentTypeUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.PAYMENTGATEWAYFILEPATHSTRING == nil
    self.PAYMENTGATEWAYFILEPATHSTRING = nil
  self.SHIPPINGMETHODSFILENAME = 'paymentGatewayTypes.xml'
  self.defaultName = nil
  self.paymentTypeVector = BasicArrayListD.new()
  return
PaymentTypeUtil.getInstance = ->
  return PaymentTypeUtil.instance_f
PaymentTypeUtil._jinit = (self) ->
  PaymentTypeUtil._init_fields(self)
  stringBuffer = StringMaker.new()
  sep = AbPathData.getInstance().SEPARATOR
  stringBuffer\append(sep)
  stringBuffer\append('generic')
  stringBuffer\append(sep)
  stringBuffer\append('user')
  stringBuffer\append(sep)
  stringBuffer\append('commerce')
  stringBuffer\append(sep)
  stringBuffer\append('money')
  stringBuffer\append(sep)
  stringBuffer\append('payment')
  stringBuffer\append(sep)
  stringBuffer\append('gateway')
  stringBuffer\append(sep)
  self.PAYMENTGATEWAYFILEPATHSTRING = tostring(stringBuffer)
  return self
PaymentTypeUtil.new = (...) ->
  self = setmetatable({}, PaymentTypeUtil)
  PaymentTypeUtil._jinit(self, ...)
  return self
PaymentTypeUtil.add = (paymentType) =>
  self.paymentTypeVector\add(paymentType)
  return
PaymentTypeUtil.get = (paymentTypeString) =>
  size = self.paymentTypeVector\size()
  for i = 0, size - 1
    paymentType = self.paymentTypeVector\get(i)
    if rawequal(paymentType\getBasicPaymentType()\getName()\compareTo(paymentTypeString), 0)
      return paymentType
  error(require('java.lang.Exception').new(require('allbinary_java').to_string('Unknown PaymentType: ') .. require('allbinary_java').to_string(paymentTypeString)), 0)
  return
PaymentTypeUtil.initDefault = (storeName) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENT)
    self.logUtil\putF(require('allbinary_java').to_string('initDefault Payment: ') .. require('allbinary_java').to_string(self.defaultName), self, 'initDefault')
  if StringValidationUtil.getInstance()\isEmpty(self.defaultName)
    stringBuffer = StringMaker.new()
    stringBuffer\append(URLGLOBALS.getMainPath())
    stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
    stringBuffer\append(storeName)
    stringBuffer\append(AbPathData.getInstance().SEPARATOR)
    stringBuffer\append(self.PAYMENTGATEWAYFILEPATHSTRING)
    abPath = AbPath.new(tostring(stringBuffer), self.SHIPPINGMETHODSFILENAME)
    data = CryptFileReader.new(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION)\get(abPath)
    document = DomDocumentHelper.create(data)
    nodeList = document\getElementsByTagName(PaymentGatewaysData.NAME)
    for index = 0, nodeList\getLength() - 1
      node = nodeList\item(index)
      defaultPaymentGatewayNode = DomSearchHelper.getNode(EntryData.getInstance().DEFAULT, node\getChildNodes())
      defaultPaymentGatewayNodeValue = DomNodeHelper.getTextNodeValue(defaultPaymentGatewayNode)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENT)
        self.logUtil\putF(require('allbinary_java').to_string('DefaultPaymentGatewayNodeValue: ') .. require('allbinary_java').to_string(defaultPaymentGatewayNodeValue), self, 'initDefault')
      if not (StringValidationUtil.getInstance()\isEmpty(defaultPaymentGatewayNodeValue))
        self.defaultName = defaultPaymentGatewayNodeValue
  return
PaymentTypeUtil.getDefault = (storeName) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENT)
    self.logUtil\putF(self.commonStrings.START, self, 'getDefault')
  self\initDefault(storeName)
  if not (StringValidationUtil.getInstance()\isEmpty(self.defaultName))
    return self\get(self.defaultName)
  error(require('java.lang.Exception').new(require('allbinary_java').to_string('No Default: ') .. require('allbinary_java').to_string(self.defaultName)), 0)
  return
PaymentTypeUtil.isContain = (paymentType) =>
  return self.paymentTypeVector\contains(paymentType)
PaymentTypeUtil.difference = (a_PaymentTypeVector) =>
  diff = BasicArrayListD.new()
  size = self.paymentTypeVector\size()
  for i = 0, size - 1
    paymentType = self.paymentTypeVector\get(i)
    if not (a_PaymentTypeVector\contains(paymentType))
      diff\add(paymentType)
  return diff
PaymentTypeUtil.instance_f = PaymentTypeUtil.new()
do
  nil
return PaymentTypeUtil

