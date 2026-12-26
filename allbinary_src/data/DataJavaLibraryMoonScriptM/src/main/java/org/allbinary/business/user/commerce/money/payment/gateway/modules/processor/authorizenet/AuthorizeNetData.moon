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
-- package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet
AuthorizeNetData = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.AuthorizeNetData'] = AuthorizeNetData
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
AuthorizeNetData.__index = AuthorizeNetData
AuthorizeNetData.className = 'AuthorizeNetData'
AuthorizeNetData.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.AuthorizeNetData'
AuthorizeNetData._jinit = (self) ->
  return self
AuthorizeNetData.new = (...) ->
  self = setmetatable({}, AuthorizeNetData)
  AuthorizeNetData._jinit(self, ...)
  return self
AuthorizeNetData.X_LOGIN = 'x_login'
AuthorizeNetData.X_TRAN_KEY = 'x_tran_key'
AuthorizeNetData.X_VERSION = 'x_version'
AuthorizeNetData.X_TEST_REQUEST = 'x_test_request'
AuthorizeNetData.X_RELAY_RESPONSE = 'x_relay_response'
AuthorizeNetData.X_DUPLICATE_WINDOW = 'x_duplicate_window'
AuthorizeNetData.X_FIRST_NAME = 'x_first_name'
AuthorizeNetData.X_LAST_NAME = 'x_last_name'
AuthorizeNetData.X_COMPANY = 'x_company'
AuthorizeNetData.X_ADDRESS = 'x_address'
AuthorizeNetData.X_CITY = 'x_city'
AuthorizeNetData.X_STATE = 'x_state'
AuthorizeNetData.X_ZIP = 'x_zip'
AuthorizeNetData.X_COUNTRY = 'x_country'
AuthorizeNetData.X_PHONE = 'x_phone'
AuthorizeNetData.X_FAX = 'x_fax'
AuthorizeNetData.X_CUST_ID = 'x_cust_id'
AuthorizeNetData.X_CUSTOMER_IP = 'x_customer_ip'
AuthorizeNetData.X_CUSTOMER_TAX_ID = 'x_customer_tax_id'
AuthorizeNetData.X_EMAIL_CUSTOMER = 'x_email_customer'
AuthorizeNetData.X_EMAIL = 'x_email'
AuthorizeNetData.X_EMAIL_MERCHANT = 'x_email_merchant'
AuthorizeNetData.X_INVOICE_NUM = 'x_invoice_num'
AuthorizeNetData.X_DESCRIPTION = 'x_description'
AuthorizeNetData.X_SHIP_TO_FIRST_NAME = 'x_ship_to_first_name'
AuthorizeNetData.X_SHIP_TO_LAST_NAME = 'x_ship_to_last_name'
AuthorizeNetData.X_SHIP_TO_COMPANY = 'x_ship_to_company'
AuthorizeNetData.X_SHIP_TO_ADDRESS = 'x_ship_to_address'
AuthorizeNetData.X_SHIP_TO_CITY = 'x_ship_to_city'
AuthorizeNetData.X_SHIP_TO_STATE = 'x_ship_to_state'
AuthorizeNetData.X_SHIP_TO_ZIP = 'x_ship_to_zip'
AuthorizeNetData.X_SHIP_TO_COUNTRY = 'x_ship_to_country'
AuthorizeNetData.X_AMOUNT = 'x_amount'
AuthorizeNetData.X_CURRENCY_CODE = 'x_currency_code'
AuthorizeNetData.X_METHOD = 'x_method'
AuthorizeNetData.X_TYPE = 'x_type'
AuthorizeNetData.X_RECURRING_BILLING = 'x_recurring_billing'
AuthorizeNetData.X_BANK_ABA_CODE = 'x_bank_aba_code'
AuthorizeNetData.X_BANK_ACCT_NUM = 'x_bank_acct_num'
AuthorizeNetData.X_BANK_ACCT_TYPE = 'x_bank_acct_type'
AuthorizeNetData.X_BANK_NAME = 'x_bank_name'
AuthorizeNetData.X_BANK_ACCT_NAME = 'x_bank_acct_name'
AuthorizeNetData.X_ECHECK_TYPE = 'x_echeck_type'
AuthorizeNetData.X_CARD_NUM = 'x_card_num'
AuthorizeNetData.X_EXP_DATE = 'x_exp_date'
AuthorizeNetData.X_CARD_CODE = 'x_card_code'
AuthorizeNetData.X_TRANS_ID = 'x_trans_id'
AuthorizeNetData.X_AUTH_CODE = 'x_auth_code'
AuthorizeNetData.X_PO_NUM = 'x_po_num'
AuthorizeNetData.X_TAX = 'x_tax'
AuthorizeNetData.X_TAX_EXEMPT = 'x_tax_exempt'
AuthorizeNetData.X_FREIGHT = 'x_freight'
AuthorizeNetData.X_DUTY = 'x_duty'
return AuthorizeNetData

