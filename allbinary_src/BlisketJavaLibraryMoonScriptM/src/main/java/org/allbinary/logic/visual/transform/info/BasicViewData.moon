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
-- package org.allbinary.logic.visual.transform.info
BasicViewData = {}
package.loaded['org.allbinary.logic.visual.transform.info.BasicViewData'] = BasicViewData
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
BasicViewData.__index = BasicViewData
BasicViewData.className = 'BasicViewData'
BasicViewData.javaClassName = 'org.allbinary.logic.visual.transform.info.BasicViewData'
BasicViewData._init_fields = =>
  self.GENERICDIR = 'generic/'
  self.USERDIR = require('allbinary_java').to_string(self.GENERICDIR) .. 'user/'
  self.ADDRESSDIR = require('allbinary_java').to_string(self.USERDIR) .. 'address/'
  self.BILLINGADDRESSDIR = require('allbinary_java').to_string(self.ADDRESSDIR) .. 'billing/'
  self.SHIPPINGADDRESSDIR = require('allbinary_java').to_string(self.ADDRESSDIR) .. 'shipping/'
  self.COMMERCEDIR = require('allbinary_java').to_string(self.USERDIR) .. 'commerce/'
  self.INVENTORYDIR = require('allbinary_java').to_string(self.COMMERCEDIR) .. 'inventory/'
  self.BASKETDIR = require('allbinary_java').to_string(self.INVENTORYDIR) .. 'basket/'
  self.ITEMDIR = require('allbinary_java').to_string(self.INVENTORYDIR) .. 'item/'
  self.MONEYDIR = require('allbinary_java').to_string(self.COMMERCEDIR) .. 'money/'
  self.SHIPPINGDIR = require('allbinary_java').to_string(self.COMMERCEDIR) .. 'shipping/'
  self.ORDERDIR = require('allbinary_java').to_string(self.INVENTORYDIR) .. 'order/'
  self.ORDEREMAILDIR = require('allbinary_java').to_string(self.ORDERDIR) .. 'email/'
  self.ORDERHISTORYDIR = require('allbinary_java').to_string(self.ORDERDIR) .. 'history/'
  self.ORDERREVIEWDIR = require('allbinary_java').to_string(self.ORDERDIR) .. 'review/'
  self.PAYMENTDIR = require('allbinary_java').to_string(self.MONEYDIR) .. 'payment/'
  self.GENERATIONDIR = require('allbinary_java').to_string(self.GENERICDIR) .. 'generation/'
  self.PRODUCTSDIR = require('allbinary_java').to_string(self.GENERICDIR) .. 'products/'
  self.IGNOREXMLXSL = require('allbinary_java').to_string(self.GENERICDIR) .. 'ignoreXmlView.xsl'
  self.REVIEWORDERVIEWXSL = require('allbinary_java').to_string(self.ORDERREVIEWDIR) .. 'reviewOrderView.xsl'
  self.ORDERVIEWXSL = self.REVIEWORDERVIEWXSL
  self.INVENTORYXSL = require('allbinary_java').to_string(self.INVENTORYDIR) .. 'inventory.xsl'
  self.BASKETXSL = require('allbinary_java').to_string(self.BASKETDIR) .. 'basket.xsl'
  self.CHECKOUTBASKETXSL = require('allbinary_java').to_string(self.BASKETDIR) .. 'staticBasket.xsl'
  self.MINIBASKETXSL = require('allbinary_java').to_string(self.BASKETDIR) .. 'miniBasket.xsl'
  self.BILLINGADDRESSCHANGEFORMXSL = require('allbinary_java').to_string(self.BILLINGADDRESSDIR) .. 'billingAddressChangeForm.xsl'
  self.BILLINGADDRESSINPUTFORMXSL = require('allbinary_java').to_string(self.BILLINGADDRESSDIR) .. 'billingAddressInputForm.xsl'
  self.BILLINGADDRESSVIEWXSL = require('allbinary_java').to_string(self.BILLINGADDRESSDIR) .. 'billingAddressView.xsl'
  self.SHIPPINGADDRESSCHANGEFORMXSL = require('allbinary_java').to_string(self.SHIPPINGADDRESSDIR) .. 'shippingAddressChangeForm.xsl'
  self.SHIPPINGADDRESSINPUTFORMXSL = require('allbinary_java').to_string(self.SHIPPINGADDRESSDIR) .. 'shippingAddressInputForm.xsl'
  self.SHIPPINGADDRESSVIEWXSL = require('allbinary_java').to_string(self.SHIPPINGADDRESSDIR) .. 'shippingAddressView.xsl'
  self.NEWTAXADDRESSXSL = require('allbinary_java').to_string(self.SHIPPINGADDRESSDIR) .. 'newTaxAddressView.xsl'
  self.EDITTAXADDRESSXSL = require('allbinary_java').to_string(self.SHIPPINGADDRESSDIR) .. 'editTaxAddressView.xsl'
  self.SHIPPINGMETHODSXSL = require('allbinary_java').to_string(self.SHIPPINGDIR) .. 'shippingMethods.xsl'
  self.ORDERCUSTOMEREMAILVIEWXSL = require('allbinary_java').to_string(self.ORDEREMAILDIR) .. 'orderCustomerEmailView.xsl'
  self.ORDERMANAGEREMAILVIEWXSL = require('allbinary_java').to_string(self.ORDEREMAILDIR) .. 'orderManagerEmailView.xsl'
  self.EDITCUSTOMERXSL = require('allbinary_java').to_string(self.USERDIR) .. 'editCustomerInputForm.xsl'
  self.ORDERHISTORYXSL = require('allbinary_java').to_string(self.ORDERHISTORYDIR) .. 'orderHistory.xsl'
  self.PAYMENTVIEWXSL = require('allbinary_java').to_string(self.PAYMENTDIR) .. 'paymentView.xsl'
  self.SUMMARYXSL = require('allbinary_java').to_string(self.ITEMDIR) .. 'summary/summary.xsl'
  self.PAYMENTGATEWAYOPTIONSXSL = require('allbinary_java').to_string(self.PAYMENTDIR) .. 'paymentGatewayOptions.xsl'
  self.MAKEPAYMENTVIEWXSL = require('allbinary_java').to_string(self.PAYMENTDIR) .. 'invoice/' .. 'makePayment.xsl'
  return
BasicViewData.getInstance = ->
  return BasicViewData.instance_f
BasicViewData._jinit = (self) ->
  BasicViewData._init_fields(self)
  return self
BasicViewData.new = (...) ->
  self = setmetatable({}, BasicViewData)
  BasicViewData._jinit(self, ...)
  return self
BasicViewData.instance_f = BasicViewData.new()
return BasicViewData

