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
-- package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim
AuthorizeNetSimData = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim.AuthorizeNetSimData'] = AuthorizeNetSimData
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
AuthorizeNetSimData.__index = AuthorizeNetSimData
AuthorizeNetSimData.className = 'AuthorizeNetSimData'
AuthorizeNetSimData.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim.AuthorizeNetSimData'
AuthorizeNetSimData._jinit = (self) ->
  return self
AuthorizeNetSimData.new = (...) ->
  self = setmetatable({}, AuthorizeNetSimData)
  AuthorizeNetSimData._jinit(self, ...)
  return self
AuthorizeNetSimData.X_FP_HASH = 'x_fp_hash'
AuthorizeNetSimData.X_FP_SEQUENCE = 'x_fp_sequence'
AuthorizeNetSimData.X_FP_TIMESTAMP = 'x_fp_timestamp'
AuthorizeNetSimData.X_SHOW_FORM = 'x_show_form'
AuthorizeNetSimData.X_HEADER_HTML_PAYMENT_FORM = 'x_header_html_payment_form'
AuthorizeNetSimData.X_FOOTER_HTML_PAYMENT_FORM = 'x_footer_html_payment_form'
AuthorizeNetSimData.X_HEADER_HTML_RECEIPT = 'x_header_html_receipt'
AuthorizeNetSimData.X_FOOTER_HTML_RECEIPT = 'x_footer_html_receipt'
AuthorizeNetSimData.X_RECEIPT_LINK_TEXT = 'x_receipt_link_text'
AuthorizeNetSimData.X_RECEIPT_LINK_URL = 'x_receipt_link_url'
AuthorizeNetSimData.X_LOGO_URL = 'x_logo_url'
AuthorizeNetSimData.X_BACKGROUND_URL = 'x_background_url'
AuthorizeNetSimData.X_COLOR_BACKGROUND = 'x_color_background'
AuthorizeNetSimData.X_COLOR_LINK = 'x_color_link'
AuthorizeNetSimData.X_COLOR_TEXT = 'x_color_text'
AuthorizeNetSimData.X_RELAY_URL = 'x_relay_url'
return AuthorizeNetSimData

