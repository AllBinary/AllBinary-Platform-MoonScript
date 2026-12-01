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
Payment.__index = Payment
Payment.className = 'Payment'
Payment.javaClassName = 'org.allbinary.business.user.commerce.money.payment.Payment'
Payment.java_implements = ' PaymentInterface DomNodeInterface '
Payment.java_interfaces = ->
  return {PaymentInterface, DomNodeInterface}
Payment._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.expiration == nil
    self.expiration = nil
  if self.encryption == nil
    self.encryption = nil
  if self.number == nil
    self.number = nil
  if self.id == nil
    self.id = nil
  if self.type == nil
    self.type = nil
  if self.tenderType == nil
    self.tenderType = nil
  if self.transactionType == nil
    self.transactionType = nil
  if self.aba == nil
    self.aba = nil
  if self.account == nil
    self.account = nil
  if self.accountType == nil
    self.accountType = nil
  if self.authorizationCode == nil
    self.authorizationCode = nil
  if self.checkNumber == nil
    self.checkNumber = nil
  if self.checkType == nil
    self.checkType = nil
  if self.driversLicense == nil
    self.driversLicense = nil
  if self.magneticInkCheckReader == nil
    self.magneticInkCheckReader = nil
  self.isDefault_f = false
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
  self.name_f = payment\get(PaymentData.NAME)
  self.type = payment\get(PaymentData.TYPE)
  self.expiration = payment\get(PaymentData.EXPIRATION)
  self.encryption = payment\get(EntryData.getInstance().ENCRYPTION)
  self.number = SuperCrypt.new(require('allbinary_java').number_value(self.encryption, 'intValue'))\decrypt(payment\get(PaymentData.NUMBER))
  self.id = payment\get(PaymentData.ID)
  def = payment\get(EntryData.getInstance().DEFAULT)
  if (not rawequal(def, nil)) and rawequal(((def < EntryData.getInstance().DEFAULT and (-1)) or (def > EntryData.getInstance().DEFAULT and 1) or 0), 0)
    self.isDefault_f = true
  else
    self.isDefault_f = false
  self.tenderType = payment\get(PaymentData.TENDERTYPE)
  self.transactionType = payment\get(PaymentData.TRANSACTIONTYPE)
  self.aba = payment\get(PaymentData.ABA)
  self.account = payment\get(PaymentData.ACCOUNT)
  self.accountType = payment\get(PaymentData.ACCOUNTTYPE)
  self.authorizationCode = payment\get(PaymentData.AUTHORIZATIONCODE)
  self.checkNumber = payment\get(PaymentData.CHECKNUMBER)
  self.checkType = payment\get(PaymentData.CHECKTYPE)
  self.driversLicense = payment\get(PaymentData.DRIVERSLICENSE)
  self.magneticInkCheckReader = payment\get(PaymentData.MAGNETICINKCHECKREADER)
  return self
Payment._new1_2 = (self, request) ->
  Payment._init_fields(self)
  self.name_f = request\getParameter(PaymentData.NAME)
  self.type = request\getParameter(PaymentData.TYPE)
  self.expiration = request\getParameter(PaymentData.EXPIRATION)
  self.number = request\getParameter(PaymentData.NUMBER)
  self.tenderType = request\getParameter(PaymentData.TENDERTYPE)
  self.transactionType = request\getParameter(PaymentData.TRANSACTIONTYPE)
  self.aba = request\getParameter(PaymentData.ABA)
  self.account = request\getParameter(PaymentData.ACCOUNT)
  self.accountType = request\getParameter(PaymentData.ACCOUNTTYPE)
  self.authorizationCode = request\getParameter(PaymentData.AUTHORIZATIONCODE)
  self.checkNumber = request\getParameter(PaymentData.CHECKNUMBER)
  self.checkType = request\getParameter(PaymentData.CHECKTYPE)
  self.driversLicense = request\getParameter(PaymentData.DRIVERSLICENSE)
  self.magneticInkCheckReader = request\getParameter(PaymentData.MAGNETICINKCHECKREADER)
  return self
Payment._new0 = (self) ->
  Payment._init_fields(self)
  return self
Payment.isValid = =>
  stringUtil = StringUtil.getInstance()
  aFalse = false
  if rawequal(self.name_f, nil) or rawequal(((self.name_f < stringUtil.EMPTY_STRING and (-1)) or (self.name_f > stringUtil.EMPTY_STRING and 1) or 0), 0)
    return aFalse
  if rawequal(self.type, nil) or rawequal(((self.type < stringUtil.EMPTY_STRING and (-1)) or (self.type > stringUtil.EMPTY_STRING and 1) or 0), 0)
    return aFalse
  if rawequal(self.expiration, nil) or rawequal(((self.expiration < stringUtil.EMPTY_STRING and (-1)) or (self.expiration > stringUtil.EMPTY_STRING and 1) or 0), 0)
    return aFalse
  if rawequal(self.number, nil) or rawequal(((self.number < stringUtil.EMPTY_STRING and (-1)) or (self.number > stringUtil.EMPTY_STRING and 1) or 0), 0)
    return aFalse
  if (#self.number) > CreditCardType.MAXLEN
    return aFalse
  return true
Payment.setTenderType = (value) =>
  self.tenderType = value
  return
Payment.setTransactionType = (value) =>
  self.transactionType = value
  return
Payment.setAuthorizationCode = (value) =>
  self.authorizationCode = value
  return
Payment.setCheckType = (value) =>
  self.checkType = value
  return
Payment.setCheckNumber = (value) =>
  self.checkNumber = value
  return
Payment.setDriversLicense = (value) =>
  self.driversLicense = value
  return
Payment.setMagneticInkCheckReader = (value) =>
  self.magneticInkCheckReader = value
  return
Payment.setAba = (value) =>
  self.aba = value
  return
Payment.setAccountType = (value) =>
  self.accountType = value
  return
Payment.setName = (value) =>
  self.name_f = value
  return
Payment.setType = (value) =>
  self.type = value
  return
Payment.setExpiration = (value) =>
  self.expiration = value
  return
Payment.setNumber = (value) =>
  self.number = value
  return
Payment.getId = =>
  return self.id
Payment.getName = =>
  return self.name_f
Payment.getType = =>
  return self.type
Payment.getExpiration = =>
  return self.expiration
Payment.getEncryption = =>
  return self.encryption
Payment.getNumber = =>
  return self.number
Payment.getTenderType = =>
  return self.tenderType
Payment.getTransactionType = =>
  return self.transactionType
Payment.getAba = =>
  return self.aba
Payment.getAccount = =>
  return self.account
Payment.getAccountType = =>
  return self.accountType
Payment.getAuthorizationCode = =>
  return self.authorizationCode
Payment.getCheckNumber = =>
  return self.checkNumber
Payment.getCheckType = =>
  return self.checkType
Payment.getDriversLicense = =>
  return self.driversLicense
Payment.getMagneticInkCheckReader = =>
  return self.magneticInkCheckReader
Payment.getLastFour = =>
  if (#self.number) > PaymentData.MIN and (#self.number) <= PaymentData.MAX
    return string.sub(self.number, ((#self.number) - 4) + 1)
  else
    return 'Invalid #'
  return
Payment.isDefault = =>
  return self.isDefault_f
Payment.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(PaymentData.NAME, self.name_f)
  hashMap\put(PaymentData.TYPE, self.type)
  hashMap\put(PaymentData.EXPIRATION, self.expiration)
  hashMap\put(PaymentData.NUMBER, self\getLastFour())
  hashMap\put(PaymentData.TENDERTYPE, self.tenderType)
  hashMap\put(PaymentData.TRANSACTIONTYPE, self.transactionType)
  hashMap\put(PaymentData.ABA, self.aba)
  hashMap\put(PaymentData.ACCOUNT, self.account)
  hashMap\put(PaymentData.ACCOUNTTYPE, self.accountType)
  hashMap\put(PaymentData.AUTHORIZATIONCODE, self.authorizationCode)
  hashMap\put(PaymentData.CHECKNUMBER, self.checkNumber)
  hashMap\put(PaymentData.DRIVERSLICENSE, self.driversLicense)
  hashMap\put(PaymentData.MAGNETICINKCHECKREADER, self.magneticInkCheckReader)
  if self.isDefault_f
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

