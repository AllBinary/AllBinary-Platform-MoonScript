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
-- package org.allbinary.business.user.commerce.inventory.item
BasicItemValidation = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.BasicItemValidation'] = BasicItemValidation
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
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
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
BasicItemValidation.__index = BasicItemValidation
BasicItemValidation.className = 'BasicItemValidation'
BasicItemValidation.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.BasicItemValidation'
setmetatable(BasicItemValidation, {__index: Validation})
BasicItemValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.MAXWEIGHT = 14
  self.MAXPRICE = 14
  if self.itemInterface == nil
    self.itemInterface = nil
  return
BasicItemValidation._jinit = (self, itemInterface) ->
  java_super_init(Validation, self)
  BasicItemValidation._init_fields(self)
  self.itemInterface = itemInterface
  return self
BasicItemValidation.new = (...) ->
  self = setmetatable({}, BasicItemValidation)
  BasicItemValidation._jinit(self, ...)
  return self
BasicItemValidation.isValid = =>
  jm_fn_3 = ->
    if rawequal(self.itemInterface\getId(), nil) or self.itemInterface\getId()\length() < 1 or self.itemInterface\getId()\length() > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    stringValidationUtil = StringValidationUtil.getInstance()
    if (not rawequal(self.itemInterface\getId(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface\getId())))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getNumber(), nil) or self.itemInterface\getNumber()\length() < 1 or self.itemInterface\getNumber()\length() > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if (not rawequal(self.itemInterface\getNumber(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface\getNumber())))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getInBaskets(), nil) or self.itemInterface\getInBaskets()\length() < 1 or self.itemInterface\getInBaskets()\length() > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if (not rawequal(self.itemInterface\getInBaskets(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface\getInBaskets())))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getWeight(), nil) or self.itemInterface\getWeight()\length() < 1 or self.itemInterface\getWeight()\length() > self.MAXWEIGHT
      do
        return '__jreturn', false
    if (not rawequal(self.itemInterface\getWeight(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface\getWeight())))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getEnabled(), nil) or self.itemInterface\getEnabled()\length() < 1 or self.itemInterface\getEnabled()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getNewOrUsed(), nil) or self.itemInterface\getNewOrUsed()\length() < 1 or self.itemInterface\getNewOrUsed()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getSummary(), nil) or self.itemInterface\getSummary()\length() < 1 or self.itemInterface\getSummary()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getDescription(), nil) or self.itemInterface\getDescription()\length() < 1 or self.itemInterface\getDescription()\length() > AbSqlData.MAXBLOB
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getKeywords(), nil) or self.itemInterface\getKeywords()\length() < 1 or self.itemInterface\getKeywords()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getCategory(), nil) or self.itemInterface\getCategory()\length() < 1 or self.itemInterface\getCategory()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getType(), nil) or self.itemInterface\getType()\length() < 1 or self.itemInterface\getType()\length() > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getPrice(), nil) or (not (self.itemInterface\getPrice()\isValid()))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getCustoms(), nil) or self.itemInterface\getCustoms()\length() < 1 or self.itemInterface\getCustoms()\length() > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getDownloads(), nil) or self.itemInterface\getDownloads()\length() < 1 or self.itemInterface\getDownloads()\length() > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getGroups(), nil) or self.itemInterface\getGroups()\length() < 1 or self.itemInterface\getGroups()\length() > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getOptions(), nil) or self.itemInterface\getOptions()\length() < 1 or self.itemInterface\getOptions()\length() > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getPermissions(), nil) or self.itemInterface\getPermissions()\length() < 1 or self.itemInterface\getPermissions()\length() > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface\getSpecials(), nil) or self.itemInterface\getSpecials()\length() < 1 or self.itemInterface\getSpecials()\length() > AbSqlData.MAXNUM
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
java_overload(BasicItemValidation, 'isValid', 0)
BasicItemValidation.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    if rawequal(self.itemInterface\getId(), nil) or self.itemInterface\getId()\length() < 1 or self.itemInterface\getId()\length() > AbSqlData.MAXNUM
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Id is invalid. Must be number < ') .. require('allbinary_java').to_string(AbSqlData.MAXNUM)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
    stringValidationUtil = StringValidationUtil.getInstance()
    if (not rawequal(self.itemInterface\getId(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface\getId())))
      stringBuffer\append('Id is invalid. Must be > 0.<br />')
    if rawequal(self.itemInterface\getNumber(), nil) or self.itemInterface\getNumber()\length() < 1 or self.itemInterface\getNumber()\length() > AbSqlData.MAXNUM
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Number of items is invalid. Must be number < ') .. require('allbinary_java').to_string(AbSqlData.MAXNUM)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
    if (not rawequal(self.itemInterface\getNumber(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface\getNumber())))
      stringBuffer\append('Number of items value is not a valid number.<br />')
    if rawequal(self.itemInterface\getInBaskets(), nil) or self.itemInterface\getInBaskets()\length() < 1 or self.itemInterface\getInBaskets()\length() > AbSqlData.MAXNUM
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Number in baskets is invalid. Must be < ') .. require('allbinary_java').to_string(AbSqlData.MAXNUM)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
    if (not rawequal(self.itemInterface\getInBaskets(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface\getInBaskets())))
      stringBuffer\append('In Baskets value is not a valid number.<br />')
    if rawequal(self.itemInterface\getWeight(), nil) or self.itemInterface\getWeight()\length() < 1 or self.itemInterface\getWeight()\length() > self.MAXWEIGHT
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Weight value is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXWEIGHT)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
    if (not rawequal(self.itemInterface\getWeight(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface\getWeight())))
      stringBuffer\append('Weight value is not a valid number.<br />')
    if rawequal(self.itemInterface\getEnabled(), nil) or self.itemInterface\getEnabled()\length() < 1 or self.itemInterface\getEnabled()\length() > AbSqlData.MAXSTRING
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('For Sale value is invalid. Must be < ') .. require('allbinary_java').to_string(AbSqlData.MAXSTRING)) .. require('allbinary_java').to_string(' and > 0 characters long.<br />'))
    if rawequal(self.itemInterface\getNewOrUsed(), nil) or self.itemInterface\getNewOrUsed()\length() < 1 or self.itemInterface\getNewOrUsed()\length() > AbSqlData.MAXSTRING
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('New Or Used value is invalid. Must be < ') .. require('allbinary_java').to_string(AbSqlData.MAXSTRING)) .. require('allbinary_java').to_string(' and > 0 characters long.<br />'))
    if rawequal(self.itemInterface\getSummary(), nil) or self.itemInterface\getSummary()\length() < 1 or self.itemInterface\getSummary()\length() > AbSqlData.MAXSTRING
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Summary value is invalid. Must be < ') .. require('allbinary_java').to_string(AbSqlData.MAXSTRING)) .. require('allbinary_java').to_string(' and > 0 characters long.<br />'))
    if rawequal(self.itemInterface\getDescription(), nil) or self.itemInterface\getDescription()\length() < 1 or self.itemInterface\getDescription()\length() > AbSqlData.MAXBLOB
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Description value is invalid. Must be < ') .. require('allbinary_java').to_string(AbSqlData.MAXBLOB)) .. require('allbinary_java').to_string(' and > 0 characters long.<br />'))
    if rawequal(self.itemInterface\getKeywords(), nil) or self.itemInterface\getKeywords()\length() < 1 or self.itemInterface\getKeywords()\length() > AbSqlData.MAXSTRING
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Keywords value is invalid. Must be < ') .. require('allbinary_java').to_string(AbSqlData.MAXSTRING)) .. require('allbinary_java').to_string(' and > 0 characters long.<br />'))
    if rawequal(self.itemInterface\getCategory(), nil) or self.itemInterface\getCategory()\length() < 1 or self.itemInterface\getCategory()\length() > AbSqlData.MAXSTRING
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Category value is invalid. Must be < ') .. require('allbinary_java').to_string(AbSqlData.MAXSTRING)) .. require('allbinary_java').to_string(' and > 0 characters long.<br />'))
    if rawequal(self.itemInterface\getType(), nil) or self.itemInterface\getType()\length() < 1 or self.itemInterface\getType()\length() > AbSqlData.MAXSTRING
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Type value is invalid. Must be < ') .. require('allbinary_java').to_string(AbSqlData.MAXSTRING)) .. require('allbinary_java').to_string(' and > 0 characters long.<br />'))
    if rawequal(self.itemInterface\getPrice(), nil) or (not (self.itemInterface\getPrice()\isValid()))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Price value is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXPRICE)) .. require('allbinary_java').to_string(' and > 0 in length.<br />'))
    if rawequal(self.itemInterface\getCustoms(), nil) or self.itemInterface\getCustoms()\length() < 1 or self.itemInterface\getCustoms()\length() > AbSqlData.MAXNUM
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Custom items value is invalid. Must be number < ') .. require('allbinary_java').to_string(AbSqlData.MAXNUM)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
    if rawequal(self.itemInterface\getDownloads(), nil) or self.itemInterface\getDownloads()\length() < 1 or self.itemInterface\getDownloads()\length() > AbSqlData.MAXNUM
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Downloadable item value is invalid. Must be number < ') .. require('allbinary_java').to_string(AbSqlData.MAXNUM)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
    if rawequal(self.itemInterface\getGroups(), nil) or self.itemInterface\getGroups()\length() < 1 or self.itemInterface\getGroups()\length() > AbSqlData.MAXNUM
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Group item value is invalid. Must be number < ') .. require('allbinary_java').to_string(AbSqlData.MAXNUM)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
    if rawequal(self.itemInterface\getOptions(), nil) or self.itemInterface\getOptions()\length() < 1 or self.itemInterface\getOptions()\length() > AbSqlData.MAXNUM
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Option item value is invalid. Must be number < ') .. require('allbinary_java').to_string(AbSqlData.MAXNUM)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
    if rawequal(self.itemInterface\getPermissions(), nil) or self.itemInterface\getPermissions()\length() < 1 or self.itemInterface\getPermissions()\length() > AbSqlData.MAXNUM
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Permission item value is invalid. Must be number < ') .. require('allbinary_java').to_string(AbSqlData.MAXNUM)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
    if rawequal(self.itemInterface\getSpecials(), nil) or self.itemInterface\getSpecials()\length() < 1 or self.itemInterface\getSpecials()\length() > AbSqlData.MAXNUM
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Special item value is invalid. Must be number < ') .. require('allbinary_java').to_string(AbSqlData.MAXNUM)) .. require('allbinary_java').to_string(' and > 0 digits.<br />'))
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
java_overload(BasicItemValidation, 'validationInfo', 0)
BasicItemValidation.toValidationInfoDoc = =>
  return nil
java_overload(BasicItemValidation, 'toValidationInfoDoc', 0)
BasicItemValidation.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(BasicItemValidation, 'toValidationInfoNode', 1, jm_fn_5)
return BasicItemValidation

