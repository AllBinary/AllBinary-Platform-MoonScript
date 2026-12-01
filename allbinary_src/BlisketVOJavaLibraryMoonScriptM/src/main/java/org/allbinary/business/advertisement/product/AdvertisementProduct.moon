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
-- package org.allbinary.business.advertisement.product
AdvertisementProduct = {}
package.loaded['org.allbinary.business.advertisement.product.AdvertisementProduct'] = AdvertisementProduct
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
TwoDimensionalConstraintInterface = java_lazy('org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface')
AdvertisementProductInterface = require('org.allbinary.business.advertisement.product.AdvertisementProductInterface')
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
AdvertisementProduct.__index = AdvertisementProduct
AdvertisementProduct.className = 'AdvertisementProduct'
AdvertisementProduct.javaClassName = 'org.allbinary.business.advertisement.product.AdvertisementProduct'
AdvertisementProduct.java_implements = ' AdvertisementProductInterface '
AdvertisementProduct.java_interfaces = ->
  return {AdvertisementProductInterface}
AdvertisementProduct._init_fields = =>
  if self.type == nil
    self.type = nil
  if self.link == nil
    self.link = nil
  if self.number == nil
    self.number = 0
  if self.constraint == nil
    self.constraint = nil
  return
AdvertisementProduct._jinit = (self) ->
  AdvertisementProduct._init_fields(self)
  return self
AdvertisementProduct.new = (...) ->
  self = setmetatable({}, AdvertisementProduct)
  AdvertisementProduct._jinit(self, ...)
  return self
AdvertisementProduct.getType = =>
  return self.type
AdvertisementProduct.getLink = =>
  return self.link
AdvertisementProduct.getNumber = =>
  return self.number
AdvertisementProduct.getTwoDimensionalConstraint = =>
  return self.constraint
return AdvertisementProduct

