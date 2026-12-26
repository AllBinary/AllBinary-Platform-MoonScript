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
PaymentTypeUtil.__index = PaymentTypeUtil
PaymentTypeUtil.className = 'PaymentTypeUtil'
PaymentTypeUtil.javaClassName = 'org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil'
PaymentTypeUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pPaymentTypeUtil = CommonStrings.getInstance()
  if self.PAYMENTGATEWAYFILEPATHSTRING_pPaymentTypeUtil == nil
    self.PAYMENTGATEWAYFILEPATHSTRING_pPaymentTypeUtil = nil
  self.SHIPPINGMETHODSFILENAME_pPaymentTypeUtil = 'paymentGatewayTypes.xml'
  self.defaultName_pPaymentTypeUtil = nil
  self.paymentTypeVector_pPaymentTypeUtil = BasicArrayListD.new()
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
  self.PAYMENTGATEWAYFILEPATHSTRING_pPaymentTypeUtil = require('allbinary_java').to_string(stringBuffer)
  return self
PaymentTypeUtil.new = (...) ->
  self = setmetatable({}, PaymentTypeUtil)
  PaymentTypeUtil._jinit(self, ...)
  return self
PaymentTypeUtil.add = (paymentType) =>
  self.paymentTypeVector_pPaymentTypeUtil\add(paymentType)
  return
PaymentTypeUtil.get = (paymentTypeString) =>
  size = self.paymentTypeVector_pPaymentTypeUtil\size()
  for i = 0, size - 1
    paymentType = self.paymentTypeVector_pPaymentTypeUtil\get(i)
    if rawequal(((paymentType\getBasicPaymentType()\getName() < paymentTypeString and (-1)) or (paymentType\getBasicPaymentType()\getName() > paymentTypeString and 1) or 0), 0)
      return paymentType
  error(require('java.lang.Exception').new('Unknown PaymentType: ' .. require('allbinary_java').to_string(paymentTypeString)), 0)
  return
PaymentTypeUtil.initDefault = (storeName) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENT)
    self.logUtil\putF('initDefault Payment: ' .. require('allbinary_java').to_string(self.defaultName_pPaymentTypeUtil), self, 'initDefault')
  if StringValidationUtil.getInstance()\isEmpty(self.defaultName_pPaymentTypeUtil)
    stringBuffer = StringMaker.new()
    stringBuffer\append(URLGLOBALS.getMainPath())
    stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
    stringBuffer\append(storeName)
    stringBuffer\append(AbPathData.getInstance().SEPARATOR)
    stringBuffer\append(self.PAYMENTGATEWAYFILEPATHSTRING_pPaymentTypeUtil)
    abPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), self.SHIPPINGMETHODSFILENAME_pPaymentTypeUtil)
    data = CryptFileReader.new(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION)\get(abPath)
    document = DomDocumentHelper.create(data)
    nodeList = document\getElementsByTagName(PaymentGatewaysData.NAME)
    for index = 0, nodeList\getLength() - 1
      node = nodeList\item(index)
      defaultPaymentGatewayNode = DomSearchHelper.getNode(EntryData.getInstance().DEFAULT, node\getChildNodes())
      defaultPaymentGatewayNodeValue = DomNodeHelper.getTextNodeValue(defaultPaymentGatewayNode)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENT)
        self.logUtil\putF('DefaultPaymentGatewayNodeValue: ' .. require('allbinary_java').to_string(defaultPaymentGatewayNodeValue), self, 'initDefault')
      if not (StringValidationUtil.getInstance()\isEmpty(defaultPaymentGatewayNodeValue))
        self.defaultName_pPaymentTypeUtil = defaultPaymentGatewayNodeValue
  return
PaymentTypeUtil.getDefault = (storeName) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENT)
    self.logUtil\putF(self.commonStrings_pPaymentTypeUtil.START, self, 'getDefault')
  self\initDefault(storeName)
  if not (StringValidationUtil.getInstance()\isEmpty(self.defaultName_pPaymentTypeUtil))
    return self\get(self.defaultName_pPaymentTypeUtil)
  error(require('java.lang.Exception').new('No Default: ' .. require('allbinary_java').to_string(self.defaultName_pPaymentTypeUtil)), 0)
  return
PaymentTypeUtil.isContain = (paymentType) =>
  return self.paymentTypeVector_pPaymentTypeUtil\contains(paymentType)
PaymentTypeUtil.difference = (a_PaymentTypeVector) =>
  diff = BasicArrayListD.new()
  size = self.paymentTypeVector_pPaymentTypeUtil\size()
  for i = 0, size - 1
    paymentType = self.paymentTypeVector_pPaymentTypeUtil\get(i)
    if not (a_PaymentTypeVector\contains(paymentType))
      diff\add(paymentType)
  return diff
PaymentTypeUtil.instance_f = PaymentTypeUtil.new()
do
  nil
return PaymentTypeUtil

