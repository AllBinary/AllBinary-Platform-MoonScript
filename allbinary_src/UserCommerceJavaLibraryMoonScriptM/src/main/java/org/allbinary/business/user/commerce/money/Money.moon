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
-- package org.allbinary.business.user.commerce.money
Money = {}
package.loaded['org.allbinary.business.user.commerce.money.Money'] = Money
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
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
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
Money.__index = Money
Money.className = 'Money'
Money.javaClassName = 'org.allbinary.business.user.commerce.money.Money'
Money._init_fields = =>
  if self.units == nil
    self.units = nil
  self.DEFAULT_CURRENCY = 'USD'
  return
Money._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return Money._new1(self, ...)
  elseif count == 0
    return Money._new0(self, ...)
  error('No constructor of Money takes ' .. count .. ' arguments')
  return
Money.new = (...) ->
  self = setmetatable({}, Money)
  Money._jinit(self, ...)
  return self
Money._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Money'))
    return Money._new1_1(self, ...)
  if true and (java_a1 == nil or type(java_a1) == 'string')
    return Money._new1_2(self, ...)
  return Money._new1_3(self, ...)
Money._new1_1 = (self, money) ->
  Money._init_fields(self)
  self.units = money\getUnits()
  return self
Money._new0 = (self) ->
  Money._init_fields(self)
  self.units = 0
  return self
Money._new1_2 = (self, usDollarStr) ->
  Money._init_fields(self)
  if (not rawequal(usDollarStr, nil)) and StringValidationUtil.getInstance()\isNumber(usDollarStr)
    self.units = self\convertUsdToUnits(usDollarStr)
  return self
Money._new1_3 = (self, units) ->
  Money._init_fields(self)
  self.units = units
  return self
Money.isValid = =>
  if (not rawequal(self.units, nil)) and require('allbinary_java').number_value(self.units, 'longValue') > 0 and require('allbinary_java').number_value(self.units, 'longValue') < require('java.lang.Long').MAX_VALUE
    return true
  else
    return false
  return
Money.add_j1_1 = (moreMoney) =>
  self\add(tostring(moreMoney))
  return
Money.add_j1_2 = (usDollarStr) =>
  self.units = require('allbinary_java').number_value(self.units, 'longValue') + self\convertUsdToUnits(usDollarStr)
  return
Money.add = (...) =>
  count = select('#', ...)
  if count == 1
    return self\add_j1(...)
  error('No method add takes ' .. count .. ' arguments')
  return
Money.add__jdispatcher = Money.add
Money.add_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Money'))
    return Money.add_j1_1(self, ...)
  return Money.add_j1_2(self, ...)
Money.subtract = (usDollarStr) =>
  self.units = require('allbinary_java').number_value(self.units, 'longValue') - self\convertUsdToUnits(usDollarStr)
  return
Money.multiply_j1_1 = (multiplier) =>
  self.units = require('allbinary_java').number_value(require('allbinary_java').number_value(self.units, 'longValue') * (multiplier + 0.0), 'longValue')
  return
Money.multiply_j1_2 = (multiplier) =>
  self.units = require('allbinary_java').number_value(self.units, 'longValue') * multiplier
  return
Money.multiply = (...) =>
  count = select('#', ...)
  if count == 1
    return self\multiply_j1(...)
  error('No method multiply takes ' .. count .. ' arguments')
  return
Money.multiply__jdispatcher = Money.multiply
Money.multiply_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or type(java_a1) == 'number')
    return Money.multiply_j1_1(self, ...)
  return Money.multiply_j1_2(self, ...)
Money.convertUnitsTo = (currency) =>
  stringBuffer = StringMaker.new()
  if rawequal(((currency < self.DEFAULT_CURRENCY and (-1)) or (currency > self.DEFAULT_CURRENCY and 1) or 0), 0)
    dollar = require('allbinary_java').number_value(self.units, 'longValue') / 100
    cents = require('allbinary_java').number_value(self.units, 'longValue') - (dollar * 100)
    stringBuffer\append(tostring(dollar))
    stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
    if cents < 10
      stringBuffer\append(CommonPhoneStrings.getInstance().ZERO)
    stringBuffer\append(tostring(cents))
  return tostring(stringBuffer)
Money.convertUsdToUnits = (usDollarStr) =>
  localUnit = 0
  index = ((string.find(usDollarStr, AbPathData.getInstance().EXTENSION_SEP, 1, true) or 0) - 1)
  stringUtil = StringUtil.getInstance()
  dollarStr = stringUtil.EMPTY_STRING
  centsStr = stringUtil.EMPTY_STRING
  if index < 1
    dollarStr = tostring(usDollarStr)
    centsStr = '00'
  else
    dollarStr = tostring(string.sub(usDollarStr, (0) + 1, index))
    centsStr = tostring(string.sub(usDollarStr, (index + 1) + 1))
  localUnit = require('allbinary_java').number_value(require('allbinary_java').number_value(dollarStr, 'longValue') * 100, 'longValue')
  localUnit = localUnit + (require('allbinary_java').number_value(centsStr, 'longValue'))
  return localUnit
Money.getUnits = =>
  return require('allbinary_java').number_value(self.units, 'longValue')
Money.getUnitsLong = =>
  return self.units
Money.toString = =>
  return tostring(self\convertUnitsTo(self.DEFAULT_CURRENCY))
Money.__tostring = (self) ->
  return self\toString()
return Money

