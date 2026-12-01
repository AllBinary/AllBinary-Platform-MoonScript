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
-- package org.allbinary.logic.system.security.licensing
PartnerIdentifierFileUtil = {}
package.loaded['org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil'] = PartnerIdentifierFileUtil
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
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
PartnerIdentifierFileUtil.__index = PartnerIdentifierFileUtil
PartnerIdentifierFileUtil.className = 'PartnerIdentifierFileUtil'
PartnerIdentifierFileUtil.javaClassName = 'org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil'
PartnerIdentifierFileUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.FILE_NAME = 'partner.txt'
  return
PartnerIdentifierFileUtil._jinit = (self) ->
  PartnerIdentifierFileUtil._init_fields(self)
  return self
PartnerIdentifierFileUtil.new = ->
  return PartnerIdentifierFileUtil._jinit(setmetatable({}, PartnerIdentifierFileUtil))
PartnerIdentifierFileUtil.getInstance = ->
  return PartnerIdentifierFileUtil.instance_f
PartnerIdentifierFileUtil.get = =>
  jm_fn_3 = ->
    resourceUtil = ResourceUtil.getInstance()
    partnerString = StringUtil.getInstance().EMPTY_STRING
    do
      return '__jreturn', partnerString
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET, e)
    return StringUtil.getInstance().NULL_STRING
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PartnerIdentifierFileUtil.instance_f = PartnerIdentifierFileUtil.new()
return PartnerIdentifierFileUtil

