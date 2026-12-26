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
PaymentTransactionKeysFactory = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory'] = PaymentTransactionKeysFactory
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
PaymentTransactionKeys = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeys')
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
PaymentTransactionKeysFactory.__index = PaymentTransactionKeysFactory
PaymentTransactionKeysFactory.className = 'PaymentTransactionKeysFactory'
PaymentTransactionKeysFactory.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory'
PaymentTransactionKeysFactory._init_fields = =>
  self.TRXTYPE = PaymentTransactionKeys.new('TRXTYPE')
  self.TENDER = PaymentTransactionKeys.new('TENDER')
  self.ACCT = PaymentTransactionKeys.new('ACCT')
  self.EXPDATE = PaymentTransactionKeys.new('EXPDATE')
  self.AMT = PaymentTransactionKeys.new('AMT')
  self.AUTHCODE = PaymentTransactionKeys.new('AUTHCODE')
  self.MICR = PaymentTransactionKeys.new('MICR')
  self.CHECKNUM = PaymentTransactionKeys.new('CHECKNUM')
  self.NAME = PaymentTransactionKeys.new('NAME')
  self.STREET = PaymentTransactionKeys.new('STREET')
  self.CITY = PaymentTransactionKeys.new('CITY')
  self.STATE = PaymentTransactionKeys.new('STATE')
  self.ZIP = PaymentTransactionKeys.new('ZIP')
  self.DL = PaymentTransactionKeys.new('DL')
  self.EMAIL = PaymentTransactionKeys.new('EMAIL')
  self.COMMENT1 = PaymentTransactionKeys.new('COMMENT1')
  self.COMMENT2 = PaymentTransactionKeys.new('COMMENT2')
  self.ORIGID = PaymentTransactionKeys.new('ORIGID')
  self.PONUM = PaymentTransactionKeys.new('PONUM')
  self.DESC = PaymentTransactionKeys.new('PaymentTransactionDESC')
  self.DESC1TO4 = PaymentTransactionKeys.new('DESC1TO4')
  self.INVNUM = PaymentTransactionKeys.new('INVNUM')
  self.SHIPTOZIP = PaymentTransactionKeys.new('SHIPTOZIP')
  self.SWIPE = PaymentTransactionKeys.new('SWIPE')
  self.TAXAMT = PaymentTransactionKeys.new('TAXAMT')
  self.COMMCARD = PaymentTransactionKeys.new('COMMCARD')
  self.DUTYAMT = PaymentTransactionKeys.new('DUTYAMT')
  self.FRIEGHTAMT = PaymentTransactionKeys.new('FRIEGHTAMT')
  self.ORDERDATE = PaymentTransactionKeys.new('ORDERDATE')
  self.TAXEXEMPT = PaymentTransactionKeys.new('TAXEXEMPT')
  self.COUNTRYCODE = PaymentTransactionKeys.new('COUNTRYCODE')
  self.CUSTCODE = PaymentTransactionKeys.new('CUSTCODE')
  self.CVV2 = PaymentTransactionKeys.new('CVV2')
  self.ABA = PaymentTransactionKeys.new('ABA')
  self.ACCTTYPE = PaymentTransactionKeys.new('ACCTTYPE')
  self.DISCOUNT = PaymentTransactionKeys.new('DISCOUNT')
  self.FIRSTNAME = PaymentTransactionKeys.new('FIRSTNAME')
  self.LASTNAME = PaymentTransactionKeys.new('LASNAME')
  self.SHIPFROMZIP = PaymentTransactionKeys.new('SHIPFROMZIP')
  self.PRENOTE = PaymentTransactionKeys.new('PRENOTE')
  self.CHKTYPE = PaymentTransactionKeys.new('CHKTYPE')
  self.DOB = PaymentTransactionKeys.new('DOB')
  self.PHONENUM = PaymentTransactionKeys.new('PHONENUM')
  self.SS = PaymentTransactionKeys.new('SS')
  self.COMPANYNAME = PaymentTransactionKeys.new('COMPANYNAME')
  self.COUNTRY = PaymentTransactionKeys.new('COUNTRY')
  self.FREIGHTAMT = PaymentTransactionKeys.new('FREIGHTAMT')
  self.SHIPTOCITY = PaymentTransactionKeys.new('SHIPTOCITY')
  self.SHIPTOFIRSTNAME = PaymentTransactionKeys.new('SHIPTOFIRSTNAME')
  self.SHIPTOLASTNAME = PaymentTransactionKeys.new('SHIPTOLASTNAME')
  self.SHIPTOSTATE = PaymentTransactionKeys.new('SHIPTOSTATE')
  self.SHIPTOSTREET = PaymentTransactionKeys.new('SHIPTOSTREET')
  self.SPECIAL1 = PaymentTransactionKeys.new('SPECIAL1')
  self.SPECIAL2 = PaymentTransactionKeys.new('SPECIAL2')
  self.SPECIAL3 = PaymentTransactionKeys.new('SPECIAL3')
  self.PARTNER = PaymentTransactionKeys.new('PARTNER')
  self.VENDOR = PaymentTransactionKeys.new('VENDOR')
  self.USER = PaymentTransactionKeys.new('USER')
  self.PWD = PaymentTransactionKeys.new('PWD')
  self.CHKNUM = PaymentTransactionKeys.new('CHKNUM')
  self.AVSADDR = PaymentTransactionKeys.new('AVSADDR')
  self.AVSZIP = PaymentTransactionKeys.new('AVSZIP')
  self.PNREF = PaymentTransactionKeys.new('PNREF')
  self.RESPMSG = PaymentTransactionKeys.new('RESPMSG')
  self.RESULT = PaymentTransactionKeys.new('RESULT')
  self.ORIGRESULT = PaymentTransactionKeys.new('ORIGRESULT')
  self.STATUS = PaymentTransactionKeys.new('STATUS')
  self.FRAUDCODE = PaymentTransactionKeys.new('FRAUDCODE')
  self.FRAUDMSG = PaymentTransactionKeys.new('FRAUDMSG')
  self.ERRCODE = PaymentTransactionKeys.new('ERRCODE')
  self.SCORE = PaymentTransactionKeys.new('SCORE')
  self.REASON1 = PaymentTransactionKeys.new('REASON1')
  self.REASON2 = PaymentTransactionKeys.new('REASON2')
  self.REASON3 = PaymentTransactionKeys.new('REASON3')
  self.EXCEPTION1 = PaymentTransactionKeys.new('EXCEPTION1')
  self.EXCEPTION2 = PaymentTransactionKeys.new('EXCEPTION2')
  self.EXCEPTION3 = PaymentTransactionKeys.new('EXCEPTION3')
  self.EXCEPTION4 = PaymentTransactionKeys.new('EXCEPTION4')
  self.EXCEPTION5 = PaymentTransactionKeys.new('EXCEPTION5')
  self.EXCEPTION6 = PaymentTransactionKeys.new('EXCEPTION6')
  self.EXCEPTION7 = PaymentTransactionKeys.new('EXCEPTION7')
  return
PaymentTransactionKeysFactory._jinit = (self) ->
  PaymentTransactionKeysFactory._init_fields(self)
  return self
PaymentTransactionKeysFactory.new = ->
  return PaymentTransactionKeysFactory._jinit(setmetatable({}, PaymentTransactionKeysFactory))
PaymentTransactionKeysFactory.getInstance = ->
  return PaymentTransactionKeysFactory.instance_f
PaymentTransactionKeysFactory.instance_f = PaymentTransactionKeysFactory.new()
return PaymentTransactionKeysFactory

