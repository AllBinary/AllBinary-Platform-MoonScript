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
-- package org.allbinary.business.user.commerce.money.payment
Payment = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.Payment'] = Payment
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
HashMap = java_lazy('java.util.HashMap')
ServletRequest = java_lazy('javax.servlet.ServletRequest')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
SuperCrypt = java_lazy('org.allbinary.logic.control.crypt.SuperCrypt')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
CreditCardType = java_lazy('org.allbinary.business.user.commerce.money.payment.types.CreditCardType')
PaymentInterface = require('org.allbinary.business.user.commerce.money.payment.PaymentInterface')
PaymentData = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentData')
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
Payment.__index = Payment
Payment.className = 'Payment'
Payment.javaClassName = 'org.allbinary.business.user.commerce.money.payment.Payment'
Payment.java_implements = ' PaymentInterface DomNodeInterface '
Payment.java_interfaces = ->
  return {PaymentInterface, DomNodeInterface}
Payment._init_fields = =>
  if self.name_f_pPayment == nil
    self.name_f_pPayment = nil
  if self.expiration_pPayment == nil
    self.expiration_pPayment = nil
  if self.encryption_pPayment == nil
    self.encryption_pPayment = nil
  if self.number_pPayment == nil
    self.number_pPayment = nil
  if self.id_pPayment == nil
    self.id_pPayment = nil
  if self.type_pPayment == nil
    self.type_pPayment = nil
  if self.tenderType_pPayment == nil
    self.tenderType_pPayment = nil
  if self.transactionType_pPayment == nil
    self.transactionType_pPayment = nil
  if self.aba_pPayment == nil
    self.aba_pPayment = nil
  if self.account_pPayment == nil
    self.account_pPayment = nil
  if self.accountType_pPayment == nil
    self.accountType_pPayment = nil
  if self.authorizationCode_pPayment == nil
    self.authorizationCode_pPayment = nil
  if self.checkNumber_pPayment == nil
    self.checkNumber_pPayment = nil
  if self.checkType_pPayment == nil
    self.checkType_pPayment = nil
  if self.driversLicense_pPayment == nil
    self.driversLicense_pPayment = nil
  if self.magneticInkCheckReader_pPayment == nil
    self.magneticInkCheckReader_pPayment = nil
  self.isDefault_f_pPayment = false
  return
Payment._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return Payment._new1(self, ...)
  elseif count == 0
    return Payment._new0(self, ...)
  error('No constructor of Payment takes ' .. count .. ' arguments')
  return
Payment.new = (...) ->
  self = setmetatable({}, Payment)
  Payment._jinit(self, ...)
  return self
Payment._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
    return Payment._new1_1(self, ...)
  return Payment._new1_2(self, ...)
Payment._new1_1 = (self, payment) ->
  Payment._init_fields(self)
  self.name_f_pPayment = payment\get(PaymentData.NAME)
  self.type_pPayment = payment\get(PaymentData.TYPE)
  self.expiration_pPayment = payment\get(PaymentData.EXPIRATION)
  self.encryption_pPayment = payment\get(EntryData.getInstance().ENCRYPTION)
  self.number_pPayment = SuperCrypt.new(require('allbinary_java').number_value(self.encryption_pPayment, 'intValue'))\decrypt(payment\get(PaymentData.NUMBER))
  self.id_pPayment = payment\get(PaymentData.ID)
  def = payment\get(EntryData.getInstance().DEFAULT)
  if (not rawequal(def, nil)) and rawequal(((def < EntryData.getInstance().DEFAULT and (-1)) or (def > EntryData.getInstance().DEFAULT and 1) or 0), 0)
    self.isDefault_f_pPayment = true
  else
    self.isDefault_f_pPayment = false
  self.tenderType_pPayment = payment\get(PaymentData.TENDERTYPE)
  self.transactionType_pPayment = payment\get(PaymentData.TRANSACTIONTYPE)
  self.aba_pPayment = payment\get(PaymentData.ABA)
  self.account_pPayment = payment\get(PaymentData.ACCOUNT)
  self.accountType_pPayment = payment\get(PaymentData.ACCOUNTTYPE)
  self.authorizationCode_pPayment = payment\get(PaymentData.AUTHORIZATIONCODE)
  self.checkNumber_pPayment = payment\get(PaymentData.CHECKNUMBER)
  self.checkType_pPayment = payment\get(PaymentData.CHECKTYPE)
  self.driversLicense_pPayment = payment\get(PaymentData.DRIVERSLICENSE)
  self.magneticInkCheckReader_pPayment = payment\get(PaymentData.MAGNETICINKCHECKREADER)
  return self
Payment._new1_2 = (self, request) ->
  Payment._init_fields(self)
  self.name_f_pPayment = request\getParameter(PaymentData.NAME)
  self.type_pPayment = request\getParameter(PaymentData.TYPE)
  self.expiration_pPayment = request\getParameter(PaymentData.EXPIRATION)
  self.number_pPayment = request\getParameter(PaymentData.NUMBER)
  self.tenderType_pPayment = request\getParameter(PaymentData.TENDERTYPE)
  self.transactionType_pPayment = request\getParameter(PaymentData.TRANSACTIONTYPE)
  self.aba_pPayment = request\getParameter(PaymentData.ABA)
  self.account_pPayment = request\getParameter(PaymentData.ACCOUNT)
  self.accountType_pPayment = request\getParameter(PaymentData.ACCOUNTTYPE)
  self.authorizationCode_pPayment = request\getParameter(PaymentData.AUTHORIZATIONCODE)
  self.checkNumber_pPayment = request\getParameter(PaymentData.CHECKNUMBER)
  self.checkType_pPayment = request\getParameter(PaymentData.CHECKTYPE)
  self.driversLicense_pPayment = request\getParameter(PaymentData.DRIVERSLICENSE)
  self.magneticInkCheckReader_pPayment = request\getParameter(PaymentData.MAGNETICINKCHECKREADER)
  return self
Payment._new0 = (self) ->
  Payment._init_fields(self)
  return self
Payment.isValid = =>
  stringUtil = StringUtil.getInstance()
  aFalse = false
  if rawequal(self.name_f_pPayment, nil) or rawequal(((self.name_f_pPayment < stringUtil.EMPTY_STRING and (-1)) or (self.name_f_pPayment > stringUtil.EMPTY_STRING and 1) or 0), 0)
    return aFalse
  if rawequal(self.type_pPayment, nil) or rawequal(((self.type_pPayment < stringUtil.EMPTY_STRING and (-1)) or (self.type_pPayment > stringUtil.EMPTY_STRING and 1) or 0), 0)
    return aFalse
  if rawequal(self.expiration_pPayment, nil) or rawequal(((self.expiration_pPayment < stringUtil.EMPTY_STRING and (-1)) or (self.expiration_pPayment > stringUtil.EMPTY_STRING and 1) or 0), 0)
    return aFalse
  if rawequal(self.number_pPayment, nil) or rawequal(((self.number_pPayment < stringUtil.EMPTY_STRING and (-1)) or (self.number_pPayment > stringUtil.EMPTY_STRING and 1) or 0), 0)
    return aFalse
  if (#self.number_pPayment) > CreditCardType.MAXLEN
    return aFalse
  return true
Payment.setTenderType = (value) =>
  self.tenderType_pPayment = value
  return
Payment.setTransactionType = (value) =>
  self.transactionType_pPayment = value
  return
Payment.setAuthorizationCode = (value) =>
  self.authorizationCode_pPayment = value
  return
Payment.setCheckType = (value) =>
  self.checkType_pPayment = value
  return
Payment.setCheckNumber = (value) =>
  self.checkNumber_pPayment = value
  return
Payment.setDriversLicense = (value) =>
  self.driversLicense_pPayment = value
  return
Payment.setMagneticInkCheckReader = (value) =>
  self.magneticInkCheckReader_pPayment = value
  return
Payment.setAba = (value) =>
  self.aba_pPayment = value
  return
Payment.setAccountType = (value) =>
  self.accountType_pPayment = value
  return
Payment.setName = (value) =>
  self.name_f_pPayment = value
  return
Payment.setType = (value) =>
  self.type_pPayment = value
  return
Payment.setExpiration = (value) =>
  self.expiration_pPayment = value
  return
Payment.setNumber = (value) =>
  self.number_pPayment = value
  return
Payment.getId = =>
  return self.id_pPayment
Payment.getName = =>
  return self.name_f_pPayment
Payment.getType = =>
  return self.type_pPayment
Payment.getExpiration = =>
  return self.expiration_pPayment
Payment.getEncryption = =>
  return self.encryption_pPayment
Payment.getNumber = =>
  return self.number_pPayment
Payment.getTenderType = =>
  return self.tenderType_pPayment
Payment.getTransactionType = =>
  return self.transactionType_pPayment
Payment.getAba = =>
  return self.aba_pPayment
Payment.getAccount = =>
  return self.account_pPayment
Payment.getAccountType = =>
  return self.accountType_pPayment
Payment.getAuthorizationCode = =>
  return self.authorizationCode_pPayment
Payment.getCheckNumber = =>
  return self.checkNumber_pPayment
Payment.getCheckType = =>
  return self.checkType_pPayment
Payment.getDriversLicense = =>
  return self.driversLicense_pPayment
Payment.getMagneticInkCheckReader = =>
  return self.magneticInkCheckReader_pPayment
Payment.getLastFour = =>
  if (#self.number_pPayment) > PaymentData.MIN and (#self.number_pPayment) <= PaymentData.MAX
    return string.sub(self.number_pPayment, ((#self.number_pPayment) - 4) + 1)
  else
    return 'Invalid #'
  return
Payment.isDefault = =>
  return self.isDefault_f_pPayment
Payment.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(PaymentData.NAME, self.name_f_pPayment)
  hashMap\put(PaymentData.TYPE, self.type_pPayment)
  hashMap\put(PaymentData.EXPIRATION, self.expiration_pPayment)
  hashMap\put(PaymentData.NUMBER, self\getLastFour())
  hashMap\put(PaymentData.TENDERTYPE, self.tenderType_pPayment)
  hashMap\put(PaymentData.TRANSACTIONTYPE, self.transactionType_pPayment)
  hashMap\put(PaymentData.ABA, self.aba_pPayment)
  hashMap\put(PaymentData.ACCOUNT, self.account_pPayment)
  hashMap\put(PaymentData.ACCOUNTTYPE, self.accountType_pPayment)
  hashMap\put(PaymentData.AUTHORIZATIONCODE, self.authorizationCode_pPayment)
  hashMap\put(PaymentData.CHECKNUMBER, self.checkNumber_pPayment)
  hashMap\put(PaymentData.DRIVERSLICENSE, self.driversLicense_pPayment)
  hashMap\put(PaymentData.MAGNETICINKCHECKREADER, self.magneticInkCheckReader_pPayment)
  if self.isDefault_f_pPayment
    hashMap\put(EntryData.getInstance().DEFAULT, EntryData.getInstance().DEFAULT)
  else
    hashMap\put(EntryData.getInstance().DEFAULT, StringUtil.getInstance().EMPTY_STRING)
  return hashMap
Payment.toXmlNode = (document) =>
  hashMap = self\toHashMap()
  node = ModDomHelper.createNameValueNodes(document, PaymentData.PAYMENT, hashMap)
  return node
Payment.toXmlDoc = =>
  return nil
Payment.view = =>
  return nil
Payment.toValidationInfoDoc = =>
  return nil
Payment.toValidationInfoNode = (document) =>
  return nil
Payment.validationInfo = =>
  return nil
return Payment

