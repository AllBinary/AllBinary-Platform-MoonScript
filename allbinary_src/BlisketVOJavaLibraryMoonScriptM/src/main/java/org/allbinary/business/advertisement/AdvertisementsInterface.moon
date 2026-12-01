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
-- package org.allbinary.business.advertisement
AdvertisementsInterface = {}
package.loaded['org.allbinary.business.advertisement.AdvertisementsInterface'] = AdvertisementsInterface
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
AdvertisementInterface = java_lazy('org.allbinary.business.advertisement.AdvertisementInterface')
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
AdvertisementsInterface.__index = AdvertisementsInterface
AdvertisementsInterface.className = 'AdvertisementsInterface'
AdvertisementsInterface.javaClassName = 'org.allbinary.business.advertisement.AdvertisementsInterface'
AdvertisementsInterface.add = (advertisementInterface) =>
  error('abstract method add')
  return
AdvertisementsInterface.get = (index) =>
  error('abstract method get')
  return
AdvertisementsInterface.getCurrentPageNum = =>
  error('abstract method getCurrentPageNum')
  return
AdvertisementsInterface.getErrorDescription = =>
  error('abstract method getErrorDescription')
  return
AdvertisementsInterface.getErrorNum = =>
  error('abstract method getErrorNum')
  return
AdvertisementsInterface.getNumberOfPosters = =>
  error('abstract method getNumberOfPosters')
  return
AdvertisementsInterface.getNumberOfProductsInPage = =>
  error('abstract method getNumberOfProductsInPage')
  return
AdvertisementsInterface.getStatusCode = =>
  error('abstract method getStatusCode')
  return
AdvertisementsInterface.getTotalNumberOfProducts = =>
  error('abstract method getTotalNumberOfProducts')
  return
AdvertisementsInterface.isSearchValid = =>
  error('abstract method isSearchValid')
  return
AdvertisementsInterface.setCurrentPageNum = (currentPageNum) =>
  error('abstract method setCurrentPageNum')
  return
AdvertisementsInterface.setErrorDescription = (errorDescription) =>
  error('abstract method setErrorDescription')
  return
AdvertisementsInterface.setErrorNum = (errorNum) =>
  error('abstract method setErrorNum')
  return
AdvertisementsInterface.setNumberOfProductsInPage = (numberOfProductsInPage) =>
  error('abstract method setNumberOfProductsInPage')
  return
AdvertisementsInterface.setStatusCode = (statusCode) =>
  error('abstract method setStatusCode')
  return
AdvertisementsInterface.setTotalNumberOfProducts = (totalNumberOfProducts) =>
  error('abstract method setTotalNumberOfProducts')
  return
AdvertisementsInterface.toString = =>
  error('abstract method toString')
  return
AdvertisementsInterface.__tostring = (self) ->
  return self\toString()
return AdvertisementsInterface

