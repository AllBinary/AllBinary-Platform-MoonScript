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
-- package org.allbinary.business.advertisement.search
AdvertisementSearchInterface = {}
package.loaded['org.allbinary.business.advertisement.search.AdvertisementSearchInterface'] = AdvertisementSearchInterface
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
HashMap = java_lazy('java.util.HashMap')
AdvertisementCategoryInterface = java_lazy('org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface')
AdvertisementWebsiteInterface = java_lazy('org.allbinary.business.advertisement.search.website.AdvertisementWebsiteInterface')
PriceConstraintInterface = java_lazy('org.allbinary.logic.control.contraints.price.PriceConstraintInterface')
TwoDimensionalConstraintInterface = java_lazy('org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface')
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
AdvertisementSearchInterface.__index = AdvertisementSearchInterface
AdvertisementSearchInterface.className = 'AdvertisementSearchInterface'
AdvertisementSearchInterface.javaClassName = 'org.allbinary.business.advertisement.search.AdvertisementSearchInterface'
AdvertisementSearchInterface.getWebSite = =>
  error('abstract method getWebSite')
  return
AdvertisementSearchInterface.getCategory = =>
  error('abstract method getCategory')
  return
AdvertisementSearchInterface.getSizeConstraints = =>
  error('abstract method getSizeConstraints')
  return
AdvertisementSearchInterface.getPricingConstraints = =>
  error('abstract method getPricingConstraints')
  return
AdvertisementSearchInterface.getPageNumber = =>
  error('abstract method getPageNumber')
  return
AdvertisementSearchInterface.getProductsPerPage = =>
  error('abstract method getProductsPerPage')
  return
AdvertisementSearchInterface.getSearchParams = =>
  error('abstract method getSearchParams')
  return
AdvertisementSearchInterface.setCategory = (advertisementCategoryInterface) =>
  error('abstract method setCategory')
  return
AdvertisementSearchInterface.setSizeConstraints = (twoDimensionConstraintsInterface) =>
  error('abstract method setSizeConstraints')
  return
AdvertisementSearchInterface.setPricingConstraints = (priceConstraintInterface) =>
  error('abstract method setPricingConstraints')
  return
AdvertisementSearchInterface.setPageNumber = (pageNumber) =>
  error('abstract method setPageNumber')
  return
AdvertisementSearchInterface.setProductsPerPage = (productsPerPage) =>
  error('abstract method setProductsPerPage')
  return
AdvertisementSearchInterface.setSearchParams = (columnAndKeywordHashMap) =>
  error('abstract method setSearchParams')
  return
return AdvertisementSearchInterface

