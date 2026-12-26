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
TransactionResult.__index = TransactionResult
TransactionResult.className = 'TransactionResult'
TransactionResult.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult'
TransactionResult.java_implements = ' TransactionResultInterface '
TransactionResult.java_interfaces = ->
  return {TransactionResultInterface}
TransactionResult._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.keyValuePairs_pTransactionResult == nil
    self.keyValuePairs_pTransactionResult = nil
  if self.result_pTransactionResult == nil
    self.result_pTransactionResult = nil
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
    self.result_pTransactionResult = result
    tokenizer = Tokenizer.new(CommonSeps.getInstance().AMPERSAND)
    tokens = tokenizer\getTokensFromString(result, BasicArrayListD.new())
    tokenizer2 = Tokenizer.new(CommonSeps.getInstance().EQUALS)
    hashtable = tokenizer2\getTokens(tokens)
    self.keyValuePairs_pTransactionResult\putAll(hashtable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      exceptionMessage = 'TransactionResult Constructor Failed'
      self.logUtil\putF(exceptionMessage, self, self.commonStrings.CONSTRUCTOR)
  if not try_ok
    error(try_error, 0)
  return self
TransactionResult._new1_2 = (self, keyValuePairs) ->
  TransactionResult._init_fields(self)
  keyValuePairs = keyValuePairs
  self.result_pTransactionResult = 'Needs to have the hashmap converted to string for other constructor'
  return self
TransactionResult.toString = =>
  return self.result_pTransactionResult
TransactionResult.__tostring = (self) ->
  return self\toString()
TransactionResult.toHashMap = =>
  return self.keyValuePairs_pTransactionResult
TransactionResult.getAllPossibleKeys = =>
  paymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance()
  verisignResponseKeys = BasicArrayListD.new()
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.RESULT))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.PNREF))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.RESPMSG))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.AUTHCODE))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.AVSADDR))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.AVSZIP))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.ORIGRESULT))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.STATUS))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.FRAUDCODE))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.FRAUDMSG))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.ERRCODE))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.SCORE))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.REASON1))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.REASON2))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.REASON3))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION1))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION2))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION3))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION4))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION5))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION6))
  verisignResponseKeys\add(require('allbinary_java').to_string(paymentTransactionKeysFactory.EXCEPTION7))
  return verisignResponseKeys
TransactionResult.getValues = =>
  keyVector = self\getAllPossibleKeys()
  valueVector = BasicArrayListD.new()
  size = keyVector\size()
  for i = 0, size - 1
    key = keyVector\get(i)
    if self.keyValuePairs_pTransactionResult\containsKey(key)
      valueVector\add(self.keyValuePairs_pTransactionResult\get(key))
    else
      stringUtil = StringUtil.getInstance()
      valueVector\add(stringUtil.EMPTY_STRING)
  return valueVector
TransactionResult.getPnRef = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().PNREF))
TransactionResult.getRespMsg = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().RESPMSG))
TransactionResult.getResult = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().RESULT))
TransactionResult.getScore = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().SCORE))
TransactionResult.getStatus = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().STATUS))
TransactionResult.getFraudCode = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().FRAUDCODE))
TransactionResult.getFraudMsg = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().FRAUDMSG))
TransactionResult.getOrigResult = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().ORIGRESULT))
TransactionResult.getAvsAddr = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().AVSADDR))
TransactionResult.getAvsZip = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().AVSZIP))
TransactionResult.getErrCode = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().ERRCODE))
TransactionResult.getException1 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().EXCEPTION1))
TransactionResult.getException2 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().EXCEPTION2))
TransactionResult.getException3 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().EXCEPTION3))
TransactionResult.getException4 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().EXCEPTION4))
TransactionResult.getException5 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().EXCEPTION5))
TransactionResult.getException6 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().EXCEPTION6))
TransactionResult.getException7 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().EXCEPTION7))
TransactionResult.getReason1 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().REASON1))
TransactionResult.getReason2 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().REASON2))
TransactionResult.getReason3 = =>
  return self.keyValuePairs_pTransactionResult\get(require('allbinary_java').to_string(PaymentTransactionKeysFactory.getInstance().REASON3))
return TransactionResult

