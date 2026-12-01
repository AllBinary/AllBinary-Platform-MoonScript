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
AdvertisementInterface = {}
package.loaded['org.allbinary.business.advertisement.AdvertisementInterface'] = AdvertisementInterface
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
AdvertisementImageInterface = java_lazy('org.allbinary.business.advertisement.image.AdvertisementImageInterface')
AdvertisementProductInterface = java_lazy('org.allbinary.business.advertisement.product.AdvertisementProductInterface')
AdvertisementThumbnailInterface = java_lazy('org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
DisplayInBrowserContraintsInterface = java_lazy('org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface')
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
AdvertisementInterface.__index = AdvertisementInterface
AdvertisementInterface.className = 'AdvertisementInterface'
AdvertisementInterface.javaClassName = 'org.allbinary.business.advertisement.AdvertisementInterface'
AdvertisementInterface.getArtist = =>
  error('abstract method getArtist')
  return
AdvertisementInterface.getArtistLink = =>
  error('abstract method getArtistLink')
  return
AdvertisementInterface.getTitle = =>
  error('abstract method getTitle')
  return
AdvertisementInterface.getDateAdded = =>
  error('abstract method getDateAdded')
  return
AdvertisementInterface.getDirectory = =>
  error('abstract method getDirectory')
  return
AdvertisementInterface.getFramedLink = =>
  error('abstract method getFramedLink')
  return
AdvertisementInterface.getListPrice = =>
  error('abstract method getListPrice')
  return
AdvertisementInterface.getOurPrice = =>
  error('abstract method getOurPrice')
  return
AdvertisementInterface.getRank = =>
  error('abstract method getRank')
  return
AdvertisementInterface.getImage = =>
  error('abstract method getImage')
  return
AdvertisementInterface.getProduct = =>
  error('abstract method getProduct')
  return
AdvertisementInterface.getThumbnail = =>
  error('abstract method getThumbnail')
  return
AdvertisementInterface.getDisplayInBrowserContraintsInterface = =>
  error('abstract method getDisplayInBrowserContraintsInterface')
  return
AdvertisementInterface.setArtist = (artist) =>
  error('abstract method setArtist')
  return
AdvertisementInterface.setArtistLink = (artistLink) =>
  error('abstract method setArtistLink')
  return
AdvertisementInterface.setTitle = (title) =>
  error('abstract method setTitle')
  return
AdvertisementInterface.setDateAdded = (dateAdded) =>
  error('abstract method setDateAdded')
  return
AdvertisementInterface.setDirectory = (directory) =>
  error('abstract method setDirectory')
  return
AdvertisementInterface.setFramedLink = (framedLink) =>
  error('abstract method setFramedLink')
  return
AdvertisementInterface.setRank = (rank) =>
  error('abstract method setRank')
  return
AdvertisementInterface.setImage = (AdvertisementImageInterface) =>
  error('abstract method setImage')
  return
AdvertisementInterface.setProduct = (AdvertisementProductInterface) =>
  error('abstract method setProduct')
  return
AdvertisementInterface.setThumbnail = (AdvertisementThumbnailInterface) =>
  error('abstract method setThumbnail')
  return
return AdvertisementInterface

