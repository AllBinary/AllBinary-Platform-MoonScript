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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
BasicItemValidation.__index = BasicItemValidation
BasicItemValidation.className = 'BasicItemValidation'
BasicItemValidation.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.BasicItemValidation'
setmetatable(BasicItemValidation, {__index: Validation})
BasicItemValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.MAXWEIGHT_pBasicItemValidation = 14
  self.MAXPRICE_pBasicItemValidation = 14
  if self.itemInterface_pBasicItemValidation == nil
    self.itemInterface_pBasicItemValidation = nil
  return
BasicItemValidation._jinit = (self, itemInterface) ->
  java_super_init(Validation, self)
  BasicItemValidation._init_fields(self)
  self.itemInterface_pBasicItemValidation = itemInterface
  return self
BasicItemValidation.new = (...) ->
  self = setmetatable({}, BasicItemValidation)
  BasicItemValidation._jinit(self, ...)
  return self
BasicItemValidation.isValid = =>
  jm_fn_3 = ->
    if rawequal(self.itemInterface_pBasicItemValidation\getId(), nil) or (#self.itemInterface_pBasicItemValidation\getId()) < 1 or (#self.itemInterface_pBasicItemValidation\getId()) > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    stringValidationUtil = StringValidationUtil.getInstance()
    if (not rawequal(self.itemInterface_pBasicItemValidation\getId(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface_pBasicItemValidation\getId())))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getNumber(), nil) or (#self.itemInterface_pBasicItemValidation\getNumber()) < 1 or (#self.itemInterface_pBasicItemValidation\getNumber()) > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if (not rawequal(self.itemInterface_pBasicItemValidation\getNumber(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface_pBasicItemValidation\getNumber())))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getInBaskets(), nil) or (#self.itemInterface_pBasicItemValidation\getInBaskets()) < 1 or (#self.itemInterface_pBasicItemValidation\getInBaskets()) > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if (not rawequal(self.itemInterface_pBasicItemValidation\getInBaskets(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface_pBasicItemValidation\getInBaskets())))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getWeight(), nil) or (#self.itemInterface_pBasicItemValidation\getWeight()) < 1 or (#self.itemInterface_pBasicItemValidation\getWeight()) > self.MAXWEIGHT_pBasicItemValidation
      do
        return '__jreturn', false
    if (not rawequal(self.itemInterface_pBasicItemValidation\getWeight(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface_pBasicItemValidation\getWeight())))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getEnabled(), nil) or (#self.itemInterface_pBasicItemValidation\getEnabled()) < 1 or (#self.itemInterface_pBasicItemValidation\getEnabled()) > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getNewOrUsed(), nil) or (#self.itemInterface_pBasicItemValidation\getNewOrUsed()) < 1 or (#self.itemInterface_pBasicItemValidation\getNewOrUsed()) > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getSummary(), nil) or (#self.itemInterface_pBasicItemValidation\getSummary()) < 1 or (#self.itemInterface_pBasicItemValidation\getSummary()) > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getDescription(), nil) or (#self.itemInterface_pBasicItemValidation\getDescription()) < 1 or (#self.itemInterface_pBasicItemValidation\getDescription()) > AbSqlData.MAXBLOB
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getKeywords(), nil) or (#self.itemInterface_pBasicItemValidation\getKeywords()) < 1 or (#self.itemInterface_pBasicItemValidation\getKeywords()) > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getCategory(), nil) or (#self.itemInterface_pBasicItemValidation\getCategory()) < 1 or (#self.itemInterface_pBasicItemValidation\getCategory()) > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getType(), nil) or (#self.itemInterface_pBasicItemValidation\getType()) < 1 or (#self.itemInterface_pBasicItemValidation\getType()) > AbSqlData.MAXSTRING
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getPrice(), nil) or (not (self.itemInterface_pBasicItemValidation\getPrice()\isValid()))
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getCustoms(), nil) or (#self.itemInterface_pBasicItemValidation\getCustoms()) < 1 or (#self.itemInterface_pBasicItemValidation\getCustoms()) > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getDownloads(), nil) or (#self.itemInterface_pBasicItemValidation\getDownloads()) < 1 or (#self.itemInterface_pBasicItemValidation\getDownloads()) > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getGroups(), nil) or (#self.itemInterface_pBasicItemValidation\getGroups()) < 1 or (#self.itemInterface_pBasicItemValidation\getGroups()) > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getOptions(), nil) or (#self.itemInterface_pBasicItemValidation\getOptions()) < 1 or (#self.itemInterface_pBasicItemValidation\getOptions()) > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getPermissions(), nil) or (#self.itemInterface_pBasicItemValidation\getPermissions()) < 1 or (#self.itemInterface_pBasicItemValidation\getPermissions()) > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    if rawequal(self.itemInterface_pBasicItemValidation\getSpecials(), nil) or (#self.itemInterface_pBasicItemValidation\getSpecials()) < 1 or (#self.itemInterface_pBasicItemValidation\getSpecials()) > AbSqlData.MAXNUM
      do
        return '__jreturn', false
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put('Failed to validate form', self, self.commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasicItemValidation, 'isValid', 0, nil, '')
BasicItemValidation.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    if rawequal(self.itemInterface_pBasicItemValidation\getId(), nil) or (#self.itemInterface_pBasicItemValidation\getId()) < 1 or (#self.itemInterface_pBasicItemValidation\getId()) > AbSqlData.MAXNUM
      stringBuffer\append('Id is invalid. Must be number < ' .. require('allbinary_java').to_string(AbSqlData.MAXNUM) .. ' and > 0 digits.<br />')
    stringValidationUtil = StringValidationUtil.getInstance()
    if (not rawequal(self.itemInterface_pBasicItemValidation\getId(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface_pBasicItemValidation\getId())))
      stringBuffer\append('Id is invalid. Must be > 0.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getNumber(), nil) or (#self.itemInterface_pBasicItemValidation\getNumber()) < 1 or (#self.itemInterface_pBasicItemValidation\getNumber()) > AbSqlData.MAXNUM
      stringBuffer\append('Number of items is invalid. Must be number < ' .. require('allbinary_java').to_string(AbSqlData.MAXNUM) .. ' and > 0 digits.<br />')
    if (not rawequal(self.itemInterface_pBasicItemValidation\getNumber(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface_pBasicItemValidation\getNumber())))
      stringBuffer\append('Number of items value is not a valid number.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getInBaskets(), nil) or (#self.itemInterface_pBasicItemValidation\getInBaskets()) < 1 or (#self.itemInterface_pBasicItemValidation\getInBaskets()) > AbSqlData.MAXNUM
      stringBuffer\append('Number in baskets is invalid. Must be < ' .. require('allbinary_java').to_string(AbSqlData.MAXNUM) .. ' and > 0 digits.<br />')
    if (not rawequal(self.itemInterface_pBasicItemValidation\getInBaskets(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface_pBasicItemValidation\getInBaskets())))
      stringBuffer\append('In Baskets value is not a valid number.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getWeight(), nil) or (#self.itemInterface_pBasicItemValidation\getWeight()) < 1 or (#self.itemInterface_pBasicItemValidation\getWeight()) > self.MAXWEIGHT_pBasicItemValidation
      stringBuffer\append('Weight value is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXWEIGHT_pBasicItemValidation) .. ' and > 0 digits.<br />')
    if (not rawequal(self.itemInterface_pBasicItemValidation\getWeight(), nil)) and (not (stringValidationUtil\isNumber(self.itemInterface_pBasicItemValidation\getWeight())))
      stringBuffer\append('Weight value is not a valid number.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getEnabled(), nil) or (#self.itemInterface_pBasicItemValidation\getEnabled()) < 1 or (#self.itemInterface_pBasicItemValidation\getEnabled()) > AbSqlData.MAXSTRING
      stringBuffer\append('For Sale value is invalid. Must be < ' .. require('allbinary_java').to_string(AbSqlData.MAXSTRING) .. ' and > 0 characters long.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getNewOrUsed(), nil) or (#self.itemInterface_pBasicItemValidation\getNewOrUsed()) < 1 or (#self.itemInterface_pBasicItemValidation\getNewOrUsed()) > AbSqlData.MAXSTRING
      stringBuffer\append('New Or Used value is invalid. Must be < ' .. require('allbinary_java').to_string(AbSqlData.MAXSTRING) .. ' and > 0 characters long.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getSummary(), nil) or (#self.itemInterface_pBasicItemValidation\getSummary()) < 1 or (#self.itemInterface_pBasicItemValidation\getSummary()) > AbSqlData.MAXSTRING
      stringBuffer\append('Summary value is invalid. Must be < ' .. require('allbinary_java').to_string(AbSqlData.MAXSTRING) .. ' and > 0 characters long.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getDescription(), nil) or (#self.itemInterface_pBasicItemValidation\getDescription()) < 1 or (#self.itemInterface_pBasicItemValidation\getDescription()) > AbSqlData.MAXBLOB
      stringBuffer\append('Description value is invalid. Must be < ' .. require('allbinary_java').to_string(AbSqlData.MAXBLOB) .. ' and > 0 characters long.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getKeywords(), nil) or (#self.itemInterface_pBasicItemValidation\getKeywords()) < 1 or (#self.itemInterface_pBasicItemValidation\getKeywords()) > AbSqlData.MAXSTRING
      stringBuffer\append('Keywords value is invalid. Must be < ' .. require('allbinary_java').to_string(AbSqlData.MAXSTRING) .. ' and > 0 characters long.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getCategory(), nil) or (#self.itemInterface_pBasicItemValidation\getCategory()) < 1 or (#self.itemInterface_pBasicItemValidation\getCategory()) > AbSqlData.MAXSTRING
      stringBuffer\append('Category value is invalid. Must be < ' .. require('allbinary_java').to_string(AbSqlData.MAXSTRING) .. ' and > 0 characters long.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getType(), nil) or (#self.itemInterface_pBasicItemValidation\getType()) < 1 or (#self.itemInterface_pBasicItemValidation\getType()) > AbSqlData.MAXSTRING
      stringBuffer\append('Type value is invalid. Must be < ' .. require('allbinary_java').to_string(AbSqlData.MAXSTRING) .. ' and > 0 characters long.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getPrice(), nil) or (not (self.itemInterface_pBasicItemValidation\getPrice()\isValid()))
      stringBuffer\append('Price value is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXPRICE_pBasicItemValidation) .. ' and > 0 in length.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getCustoms(), nil) or (#self.itemInterface_pBasicItemValidation\getCustoms()) < 1 or (#self.itemInterface_pBasicItemValidation\getCustoms()) > AbSqlData.MAXNUM
      stringBuffer\append('Custom items value is invalid. Must be number < ' .. require('allbinary_java').to_string(AbSqlData.MAXNUM) .. ' and > 0 digits.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getDownloads(), nil) or (#self.itemInterface_pBasicItemValidation\getDownloads()) < 1 or (#self.itemInterface_pBasicItemValidation\getDownloads()) > AbSqlData.MAXNUM
      stringBuffer\append('Downloadable item value is invalid. Must be number < ' .. require('allbinary_java').to_string(AbSqlData.MAXNUM) .. ' and > 0 digits.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getGroups(), nil) or (#self.itemInterface_pBasicItemValidation\getGroups()) < 1 or (#self.itemInterface_pBasicItemValidation\getGroups()) > AbSqlData.MAXNUM
      stringBuffer\append('Group item value is invalid. Must be number < ' .. require('allbinary_java').to_string(AbSqlData.MAXNUM) .. ' and > 0 digits.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getOptions(), nil) or (#self.itemInterface_pBasicItemValidation\getOptions()) < 1 or (#self.itemInterface_pBasicItemValidation\getOptions()) > AbSqlData.MAXNUM
      stringBuffer\append('Option item value is invalid. Must be number < ' .. require('allbinary_java').to_string(AbSqlData.MAXNUM) .. ' and > 0 digits.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getPermissions(), nil) or (#self.itemInterface_pBasicItemValidation\getPermissions()) < 1 or (#self.itemInterface_pBasicItemValidation\getPermissions()) > AbSqlData.MAXNUM
      stringBuffer\append('Permission item value is invalid. Must be number < ' .. require('allbinary_java').to_string(AbSqlData.MAXNUM) .. ' and > 0 digits.<br />')
    if rawequal(self.itemInterface_pBasicItemValidation\getSpecials(), nil) or (#self.itemInterface_pBasicItemValidation\getSpecials()) < 1 or (#self.itemInterface_pBasicItemValidation\getSpecials()) > AbSqlData.MAXNUM
      stringBuffer\append('Special item value is invalid. Must be number < ' .. require('allbinary_java').to_string(AbSqlData.MAXNUM) .. ' and > 0 digits.<br />')
    do
      return '__jreturn', require('allbinary_java').to_string(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
      return 'Error Validating Form'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasicItemValidation, 'validationInfo', 0, nil, '')
BasicItemValidation.toValidationInfoDoc = =>
  return nil
java_overload(BasicItemValidation, 'toValidationInfoDoc', 0, nil, '')
BasicItemValidation.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(BasicItemValidation, 'toValidationInfoNode', 1, jm_fn_5, 'ClassOrInterfaceType:Document')
return BasicItemValidation

