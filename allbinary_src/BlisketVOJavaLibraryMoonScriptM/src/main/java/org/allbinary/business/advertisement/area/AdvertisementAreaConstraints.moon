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
-- package org.allbinary.business.advertisement.area
AdvertisementAreaConstraints = {}
package.loaded['org.allbinary.business.advertisement.area.AdvertisementAreaConstraints'] = AdvertisementAreaConstraints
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
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DisplayInBrowserContraints = java_lazy('org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints')
DisplayInBrowserContraintsInterface = java_lazy('org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface')
TwoDimensionalConstraint = java_lazy('org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint')
TwoDimensionalConstraintInterface = java_lazy('org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
AdvertisementAreaConstraintsInterface = require('org.allbinary.business.advertisement.area.AdvertisementAreaConstraintsInterface')
AdvertisementAreaData = java_lazy('org.allbinary.business.advertisement.area.AdvertisementAreaData')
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
AdvertisementAreaConstraints.__index = AdvertisementAreaConstraints
AdvertisementAreaConstraints.className = 'AdvertisementAreaConstraints'
AdvertisementAreaConstraints.javaClassName = 'org.allbinary.business.advertisement.area.AdvertisementAreaConstraints'
AdvertisementAreaConstraints.java_implements = ' AdvertisementAreaConstraintsInterface '
AdvertisementAreaConstraints.java_interfaces = ->
  return {AdvertisementAreaConstraintsInterface}
AdvertisementAreaConstraints._init_fields = =>
  if self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints == nil
    self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints = nil
  if self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints == nil
    self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints = nil
  return
AdvertisementAreaConstraints._jinit = (self, document) ->
  AdvertisementAreaConstraints._init_fields(self)
  node = DomSearchHelper.getNode(AdvertisementAreaData.getInstance().NAME, document\getChildNodes())
  self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints = DisplayInBrowserContraints.new(node)
  self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints = TwoDimensionalConstraint.new(node)
  return self
AdvertisementAreaConstraints.new = (...) ->
  self = setmetatable({}, AdvertisementAreaConstraints)
  AdvertisementAreaConstraints._jinit(self, ...)
  return self
AdvertisementAreaConstraints.setDisplayInBrowserContraints = (displayInBrowserContraintsInterface) =>
  self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints = displayInBrowserContraintsInterface
  return
AdvertisementAreaConstraints.getTwoDimensionContraints_j1 = (twoDimensionConstraintsInterface) =>
  self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints = twoDimensionConstraintsInterface
  return
AdvertisementAreaConstraints.getDisplayInBrowserContraints = =>
  return self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints
AdvertisementAreaConstraints.getTwoDimensionContraints_j0 = =>
  return self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints
AdvertisementAreaConstraints.getTwoDimensionContraints = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getTwoDimensionContraints_j1(...)
  if count == 0
    return self\getTwoDimensionContraints_j0(...)
  error('No method getTwoDimensionContraints takes ' .. count .. ' arguments')
  return
AdvertisementAreaConstraints.getTwoDimensionContraints__jdispatcher = AdvertisementAreaConstraints.getTwoDimensionContraints
return AdvertisementAreaConstraints

