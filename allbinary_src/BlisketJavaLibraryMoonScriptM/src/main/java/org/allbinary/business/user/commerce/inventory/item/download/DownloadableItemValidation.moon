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
-- package org.allbinary.business.user.commerce.inventory.item.download
DownloadableItemValidation = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation'] = DownloadableItemValidation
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlData = java_lazy('org.allbinary.logic.communication.sql.AbSqlData')
Validation = require('org.allbinary.logic.control.validate.Validation')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
DownloadableItem = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
DownloadableItemValidation.__index = DownloadableItemValidation
DownloadableItemValidation.className = 'DownloadableItemValidation'
DownloadableItemValidation.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation'
setmetatable(DownloadableItemValidation, {__index: Validation})
DownloadableItemValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.downloadableItem == nil
    self.downloadableItem = nil
  return
DownloadableItemValidation._jinit = (self, downloadableItem) ->
  java_super_init(Validation, self)
  DownloadableItemValidation._init_fields(self)
  self.downloadableItem = downloadableItem
  return self
DownloadableItemValidation.new = (...) ->
  self = setmetatable({}, DownloadableItemValidation)
  DownloadableItemValidation._jinit(self, ...)
  return self
DownloadableItemValidation.isValid = =>
  jm_fn_3 = ->
    if rawequal(self.downloadableItem\getId(), nil) or self.downloadableItem\getId()\length() < 1 or self.downloadableItem\getId()\length() > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if (not rawequal(self.downloadableItem\getId(), nil)) and (not (StringValidationUtil.getInstance()\isNumber(self.downloadableItem\getId())))
      do
        return '__jreturn', false
    if rawequal(self.downloadableItem\getSystem(), nil) or self.downloadableItem\getSystem()\length() < 1 or self.downloadableItem\getSystem()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.downloadableItem\getPlatform(), nil) or self.downloadableItem\getPlatform()\length() < 1 or self.downloadableItem\getPlatform()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.downloadableItem\getSpecialName(), nil) or self.downloadableItem\getSpecialName()\length() < 0 or self.downloadableItem\getSpecialName()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.downloadableItem\getVersion(), nil) or self.downloadableItem\getVersion()\length() < 1 or self.downloadableItem\getVersion()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.downloadableItem\getChanges(), nil) or self.downloadableItem\getChanges()\length() < 1 or self.downloadableItem\getChanges()\length() > AbSqlData.MAXBLOB
      do
        return '__jreturn', false
    if rawequal(self.downloadableItem\getSize(), nil)
      do
        return '__jreturn', false
    else
      size = tostring(self.downloadableItem\getSize())
      if (#size) < 1 or (#size) > AbSqlData.MAXNUM
        do
          return '__jreturn', false
    if rawequal(self.downloadableItem\getValidTime(), nil)
      do
        return '__jreturn', false
    else
      size = tostring(self.downloadableItem\getValidTime())
      if (#size) < 1 or (#size) > AbSqlData.MAXNUM
        do
          return '__jreturn', false
    if rawequal(self.downloadableItem\getRetries(), nil)
      do
        return '__jreturn', false
    else
      size = tostring(self.downloadableItem\getRetries())
      if (#size) < 1 or (#size) > AbSqlData.MAXNUM
        do
          return '__jreturn', false
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to validate form', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DownloadableItemValidation, 'isValid', 0)
DownloadableItemValidation.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    if rawequal(self.downloadableItem\getId(), nil) or self.downloadableItem\getId()\length() < 1 or self.downloadableItem\getId()\length() > AbSqlData.MAXNUM
      stringBuffer\append('Id is invalid. Must be number < ')
      stringBuffer\appendint(java_int(AbSqlData.MAXNUM))
      stringBuffer\append(' and > 0 digits.<br/>')
    if (not rawequal(self.downloadableItem\getId(), nil)) and (not (StringValidationUtil.getInstance()\isNumber(self.downloadableItem\getId())))
      stringBuffer\append('Id is invalid. Must be > 0.<br/>')
    if rawequal(self.downloadableItem\getSystem(), nil) or self.downloadableItem\getSystem()\length() < 1 or self.downloadableItem\getSystem()\length() > AbSqlData.MAXSTRING
      stringBuffer\append('System value is invalid. Must be < ')
      stringBuffer\appendint(java_int(AbSqlData.MAXSTRING))
      stringBuffer\append(' and > 0 characters long.<br/>')
    if rawequal(self.downloadableItem\getPlatform(), nil) or self.downloadableItem\getPlatform()\length() < 1 or self.downloadableItem\getPlatform()\length() > AbSqlData.MAXSTRING
      stringBuffer\append('Platform value is invalid. Must be < ')
      stringBuffer\appendint(java_int(AbSqlData.MAXSTRING))
      stringBuffer\append(' and > 0 characters long.<br/>')
    if rawequal(self.downloadableItem\getSpecialName(), nil) or self.downloadableItem\getSpecialName()\length() < 0 or self.downloadableItem\getSpecialName()\length() > AbSqlData.MAXSTRING
      stringBuffer\append('Special Name value is invalid. Must be < ')
      stringBuffer\appendint(java_int(AbSqlData.MAXSTRING))
      stringBuffer\append(' and > 0 characters long.<br/>')
    if rawequal(self.downloadableItem\getVersion(), nil) or self.downloadableItem\getVersion()\length() < 1 or self.downloadableItem\getVersion()\length() > AbSqlData.MAXSTRING
      stringBuffer\append('Version value is invalid. Must be < ')
      stringBuffer\appendint(java_int(AbSqlData.MAXSTRING))
      stringBuffer\append(' and > 0 characters long.<br/>')
    if rawequal(self.downloadableItem\getChanges(), nil) or self.downloadableItem\getChanges()\length() < 0 or self.downloadableItem\getChanges()\length() > AbSqlData.MAXBLOB
      stringBuffer\append('Changes value is invalid. Must be < ')
      stringBuffer\appendint(java_int(AbSqlData.MAXBLOB))
      stringBuffer\append(' and >= 0 characters long.<br/>')
    if rawequal(self.downloadableItem\getSize(), nil)
      stringBuffer\append('File Size is null')
    else
      size = tostring(self.downloadableItem\getSize())
      if (#size) < 1 or (#size) > AbSqlData.MAXNUM
        stringBuffer\append('File Size is invalid. Must be number < ')
        stringBuffer\appendint(java_int(AbSqlData.MAXNUM))
        stringBuffer\append(' and > 0 digits.<br/>')
    if rawequal(self.downloadableItem\getValidTime(), nil)
      stringBuffer\append('Valid Time is null')
    else
      size = tostring(self.downloadableItem\getValidTime())
      if (#size) < 1 or (#size) > AbSqlData.MAXNUM
        stringBuffer\append('Valid Time is invalid. Must be number < ')
        stringBuffer\appendint(java_int(AbSqlData.MAXNUM))
        stringBuffer\append(' and > 0 digits.<br/>')
    if rawequal(self.downloadableItem\getRetries(), nil)
      stringBuffer\append('Retries is null')
    else
      size = tostring(self.downloadableItem\getRetries())
      if (#size) < 1 or (#size) > AbSqlData.MAXNUM
        stringBuffer\append('Retries is invalid. Must be number < ')
        stringBuffer\appendint(java_int(AbSqlData.MAXNUM))
        stringBuffer\append(' and > 0 digits.<br/>')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
    return 'Error Validating Form'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DownloadableItemValidation, 'validationInfo', 0)
DownloadableItemValidation.toValidationInfoDoc = =>
  return nil
java_overload(DownloadableItemValidation, 'toValidationInfoDoc', 0)
DownloadableItemValidation.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(DownloadableItemValidation, 'toValidationInfoNode', 1, jm_fn_5)
return DownloadableItemValidation

