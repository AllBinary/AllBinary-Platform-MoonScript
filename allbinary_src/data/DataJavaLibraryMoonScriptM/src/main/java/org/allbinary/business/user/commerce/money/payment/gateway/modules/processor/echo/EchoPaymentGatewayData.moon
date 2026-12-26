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
-- package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo
EchoPaymentGatewayData = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.EchoPaymentGatewayData'] = EchoPaymentGatewayData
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
EchoPaymentGatewayData.__index = EchoPaymentGatewayData
EchoPaymentGatewayData.className = 'EchoPaymentGatewayData'
EchoPaymentGatewayData.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.EchoPaymentGatewayData'
EchoPaymentGatewayData._jinit = (self) ->
  return self
EchoPaymentGatewayData.new = (...) ->
  self = setmetatable({}, EchoPaymentGatewayData)
  EchoPaymentGatewayData._jinit(self, ...)
  return self
EchoPaymentGatewayData.TRANSACTION_TYPE = 'transaction_type'
EchoPaymentGatewayData.MERCHANT_ECHO_ID = 'merchant_echo_id'
EchoPaymentGatewayData.ORDER_TYPE = 'order_type'
EchoPaymentGatewayData.MERCHANT_PIN = 'merchant_pin'
EchoPaymentGatewayData.ISP_ECHO_ID = 'isp_echo_id'
EchoPaymentGatewayData.ISP_PIN = 'isp_pin'
EchoPaymentGatewayData.BILLING_IP_ADDRESS = 'billing_ip_address'
EchoPaymentGatewayData.MERCHANT_EMAIL = 'merchant_email'
EchoPaymentGatewayData.AUTHORIZATION = 'authorization'
EchoPaymentGatewayData.BILLING_PREFIX = 'billing_prefix'
EchoPaymentGatewayData.BILLING_NAME = 'billing_name'
EchoPaymentGatewayData.BILLING_FIRST_NAME = 'billing_first_name'
EchoPaymentGatewayData.BILLING_LAST_NAME = 'billing_last_name'
EchoPaymentGatewayData.BILLING_COMPANY_NAME = 'billing_company_name'
EchoPaymentGatewayData.BILLING_ADDRESS1 = 'billing_address1'
EchoPaymentGatewayData.BILLING_ADDRESS2 = 'billing_address2'
EchoPaymentGatewayData.BILLING_CITY = 'billing_city'
EchoPaymentGatewayData.BILLING_STATE = 'billing_state'
EchoPaymentGatewayData.BILLING_ZIP = 'billing_zip'
EchoPaymentGatewayData.BILLING_COUNTRY = 'billing_country'
EchoPaymentGatewayData.BILLING_PHONE = 'billing_phone'
EchoPaymentGatewayData.BILLING_FAX = 'billing_fax'
EchoPaymentGatewayData.BILLING_EMAIL = 'billing_email'
EchoPaymentGatewayData.CC_NUMBER = 'cc_number'
EchoPaymentGatewayData.CCEXP_MONTH = 'ccexp_month'
EchoPaymentGatewayData.CCEXP_YEAR = 'ccexp_year'
EchoPaymentGatewayData.CNP_RECURRING = 'cnp_recurring'
EchoPaymentGatewayData.cnp_security = 'cnp_security'
EchoPaymentGatewayData.COUNTER = 'counter'
EchoPaymentGatewayData.DEBUG = 'debug'
EchoPaymentGatewayData.EC_ACCOUNT = 'ec_account'
EchoPaymentGatewayData.EC_ACCOUNT_TYPE = 'ec_account_type'
EchoPaymentGatewayData.EC_ADDRESS1 = 'ec_address1'
EchoPaymentGatewayData.EC_ADDRESS2 = 'ec_address2'
EchoPaymentGatewayData.EC_BANK_NAME = 'ec_bank_name'
EchoPaymentGatewayData.EC_CITY = 'ec_city'
EchoPaymentGatewayData.EC_EMAIL = 'ec_email'
EchoPaymentGatewayData.EC_FIRST_NAME = 'ec_first_name'
EchoPaymentGatewayData.EC_ID_COUNTRY = 'ec_id_country'
EchoPaymentGatewayData.EC_ID_EXP_MM = 'ec_id_exp_mm'
EchoPaymentGatewayData.EC_ID_EXP_DD = 'ec_id_exp_dd'
EchoPaymentGatewayData.EC_ID_EXP_YY = 'ec_id_exp_yy'
EchoPaymentGatewayData.EC_ID_NUMBER = 'ec_id_number'
EchoPaymentGatewayData.EC_ID_STATE = 'ec_id_state'
EchoPaymentGatewayData.EC_ID_TYPE = 'ec_id_type'
EchoPaymentGatewayData.EC_LAST_NAME = 'ec_last_name'
EchoPaymentGatewayData.EC_BUSINESS_NAME = 'ec_BUSINESS_NAME'
EchoPaymentGatewayData.EC_LICENSE_NUMBER = 'ec_LICENSE_NUMBER'
EchoPaymentGatewayData.EC_LICENSE_STATE = 'ec_LICENSE_STATE'
EchoPaymentGatewayData.EC_MERCHANT_REF = 'ec_MERCHANT_REF'
EchoPaymentGatewayData.EC_NBDS_CODE = 'ec_NBDS_CODE'
EchoPaymentGatewayData.EC_OTHER_NAME = 'ec_other_name'
EchoPaymentGatewayData.EC_PAYEE = 'ec_payee'
EchoPaymentGatewayData.EC_PAYMENT_TYPE = 'ec_payment_type'
EchoPaymentGatewayData.EC_RT = 'ec_rt'
EchoPaymentGatewayData.EC_SERIAL_NUMBER = 'ec_serial_number'
EchoPaymentGatewayData.EC_STATE = 'ec_state'
EchoPaymentGatewayData.EC_TRANSACTION_DT = 'ec_transaction_dt'
EchoPaymentGatewayData.EC_ZIP = 'ec_zip'
EchoPaymentGatewayData.GRAND_TOTAL = 'grand_total'
EchoPaymentGatewayData.MERCHANT_TRACE_NBR = 'merchant_trace_nbr'
EchoPaymentGatewayData.ORDER_NUMBER = 'order_number'
EchoPaymentGatewayData.ORIGINAL_AMOUNT = 'original_amount'
EchoPaymentGatewayData.ORIGINAL_TRANDATE_MM = 'original_trandate_mm'
EchoPaymentGatewayData.ORIGINAL_TRANDATE_DD = 'original_trandate_dd'
EchoPaymentGatewayData.ORIGINAL_TRANDATE_YYYY = 'original_trandate_yyyy'
EchoPaymentGatewayData.ORIGINAL_REFERENCE = 'original_reference'
EchoPaymentGatewayData.PRODUCT_DESCRIPTION = 'product_description'
EchoPaymentGatewayData.PURCHASE_ORDER_NUMBER = 'purchase_order_number'
EchoPaymentGatewayData.SALES_TAX = 'sales_tax'
return EchoPaymentGatewayData

