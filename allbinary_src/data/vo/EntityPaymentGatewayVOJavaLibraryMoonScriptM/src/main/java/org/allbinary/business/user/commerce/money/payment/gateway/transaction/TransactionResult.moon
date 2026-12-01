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
-- package org.allbinary.business.user.commerce.money.payment.gateway.transaction
TransactionResult = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult'] = TransactionResult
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Tokenizer = java_lazy('org.allbinary.logic.string.tokens.Tokenizer')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TransactionResultInterface = require('org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface')
PaymentTransactionKeysFactory = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory')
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
TransactionResult.__index = TransactionResult
TransactionResult.className = 'TransactionResult'
TransactionResult.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult'
TransactionResult.java_implements = ' TransactionResultInterface '
TransactionResult.java_interfaces = ->
  return {TransactionResultInterface}
TransactionResult._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.keyValuePairs == nil
    self.keyValuePairs = nil
  if self.result == nil
    self.result = nil
  return
TransactionResult._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return TransactionResult._new1(self, ...)
  error('No constructor of TransactionResult takes ' .. count .. ' arguments')
  return
TransactionResult.new = (...) ->
  self = setmetatable({}, TransactionResult)
  TransactionResult._jinit(self, ...)
  return self
TransactionResult._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string')
    return TransactionResult._new1_1(self, ...)
  return TransactionResult._new1_2(self, ...)
TransactionResult._new1_1 = (self, result) ->
  TransactionResult._init_fields(self)
  jm_fn_3 = ->
    self.result = result
    tokenizer = Tokenizer.new(CommonSeps.getInstance().AMPERSAND)
    tokens = tokenizer\getTokensFromString(result, BasicArrayListD.new())
    tokenizer2 = Tokenizer.new(CommonSeps.getInstance().EQUALS)
    hashtable = tokenizer2\getTokens(tokens)
    self.keyValuePairs\putAll(hashtable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    exceptionMessage = 'TransactionResult Constructor Failed'
    self.logUtil\putF(exceptionMessage, self, self.commonStrings.CONSTRUCTOR)
  return self
TransactionResult._new1_2 = (self, keyValuePairs) ->
  TransactionResult._init_fields(self)
  keyValuePairs = keyValuePairs
  self.result = 'Needs to have the hashmap converted to string for other constructor'
  return self
TransactionResult.toString = =>
  return self.result
TransactionResult.__tostring = (self) ->
  return self\toString()
TransactionResult.toHashMap = =>
  return self.keyValuePairs
TransactionResult.getAllPossibleKeys = =>
  paymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance()
  verisignResponseKeys = BasicArrayListD.new()
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.RESULT))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.PNREF))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.RESPMSG))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.AUTHCODE))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.AVSADDR))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.AVSZIP))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.ORIGRESULT))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.STATUS))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.FRAUDCODE))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.FRAUDMSG))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.ERRCODE))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.SCORE))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.REASON1))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.REASON2))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.REASON3))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.EXCEPTION1))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.EXCEPTION2))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.EXCEPTION3))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.EXCEPTION4))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.EXCEPTION5))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.EXCEPTION6))
  verisignResponseKeys\add(tostring(paymentTransactionKeysFactory.EXCEPTION7))
  return verisignResponseKeys
TransactionResult.getValues = =>
  keyVector = self\getAllPossibleKeys()
  valueVector = BasicArrayListD.new()
  size = keyVector\size()
  for i = 0, size - 1
    key = keyVector\get(i)
    if self.keyValuePairs\containsKey(key)
      valueVector\add(self.keyValuePairs\get(key))
    else
      stringUtil = StringUtil.getInstance()
      valueVector\add(stringUtil.EMPTY_STRING)
  return valueVector
TransactionResult.getPnRef = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().PNREF))
TransactionResult.getRespMsg = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().RESPMSG))
TransactionResult.getResult = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().RESULT))
TransactionResult.getScore = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().SCORE))
TransactionResult.getStatus = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().STATUS))
TransactionResult.getFraudCode = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().FRAUDCODE))
TransactionResult.getFraudMsg = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().FRAUDMSG))
TransactionResult.getOrigResult = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().ORIGRESULT))
TransactionResult.getAvsAddr = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().AVSADDR))
TransactionResult.getAvsZip = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().AVSZIP))
TransactionResult.getErrCode = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().ERRCODE))
TransactionResult.getException1 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().EXCEPTION1))
TransactionResult.getException2 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().EXCEPTION2))
TransactionResult.getException3 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().EXCEPTION3))
TransactionResult.getException4 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().EXCEPTION4))
TransactionResult.getException5 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().EXCEPTION5))
TransactionResult.getException6 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().EXCEPTION6))
TransactionResult.getException7 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().EXCEPTION7))
TransactionResult.getReason1 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().REASON1))
TransactionResult.getReason2 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().REASON2))
TransactionResult.getReason3 = =>
  return self.keyValuePairs\get(tostring(PaymentTransactionKeysFactory.getInstance().REASON3))
return TransactionResult

