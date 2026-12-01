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
Advertisement = {}
package.loaded['org.allbinary.business.advertisement.Advertisement'] = Advertisement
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
AdvertisementInterface = require('org.allbinary.business.advertisement.AdvertisementInterface')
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
Advertisement.__index = Advertisement
Advertisement.className = 'Advertisement'
Advertisement.javaClassName = 'org.allbinary.business.advertisement.Advertisement'
Advertisement.java_implements = ' AdvertisementInterface '
Advertisement.java_interfaces = ->
  return {AdvertisementInterface}
Advertisement._init_fields = =>
  if self.artist == nil
    self.artist = nil
  if self.artistLink == nil
    self.artistLink = nil
  if self.title == nil
    self.title = nil
  if self.dateAdded == nil
    self.dateAdded = nil
  if self.directory == nil
    self.directory = nil
  if self.framedLink == nil
    self.framedLink = nil
  if self.rank == nil
    self.rank = 0
  if self.listPrice == nil
    self.listPrice = nil
  if self.ourPrice == nil
    self.ourPrice = nil
  if self.image == nil
    self.image = nil
  if self.product == nil
    self.product = nil
  if self.thumbnail == nil
    self.thumbnail = nil
  if self.displayInBrowserContraintsInterface == nil
    self.displayInBrowserContraintsInterface = nil
  return
Advertisement._jinit = (self) ->
  Advertisement._init_fields(self)
  self.displayInBrowserContraintsInterface = nil
  return self
Advertisement.new = (...) ->
  self = setmetatable({}, Advertisement)
  Advertisement._jinit(self, ...)
  return self
Advertisement.getArtist = =>
  return self.artist
Advertisement.setArtist = (artist) =>
  self.artist = artist
  return
Advertisement.getArtistLink = =>
  return self.artistLink
Advertisement.setArtistLink = (artistLink) =>
  self.artistLink = artistLink
  return
Advertisement.getTitle = =>
  return self.title
Advertisement.setTitle = (title) =>
  self.title = title
  return
Advertisement.getDateAdded = =>
  return self.dateAdded
Advertisement.setDateAdded = (dateAdded) =>
  self.dateAdded = dateAdded
  return
Advertisement.getDirectory = =>
  return self.directory
Advertisement.setDirectory = (directory) =>
  self.directory = directory
  return
Advertisement.getFramedLink = =>
  return self.framedLink
Advertisement.setFramedLink = (framedLink) =>
  self.framedLink = framedLink
  return
Advertisement.getListPrice = =>
  return self.listPrice
Advertisement.setListPrice = (listPrice) =>
  self.listPrice = listPrice
  return
Advertisement.getOurPrice = =>
  return self.ourPrice
Advertisement.setOurPrice = (ourPrice) =>
  self.ourPrice = ourPrice
  return
Advertisement.getRank = =>
  return self.rank
Advertisement.setRank = (rank) =>
  self.rank = rank
  return
Advertisement.getImage = =>
  return self.image
Advertisement.setImage = (image) =>
  self.image = image
  return
Advertisement.getProduct = =>
  return self.product
Advertisement.setProduct = (product) =>
  self.product = product
  return
Advertisement.getThumbnail = =>
  return self.thumbnail
Advertisement.setThumbnail = (thumbnail) =>
  self.thumbnail = thumbnail
  return
Advertisement.getDisplayInBrowserContraintsInterface = =>
  return self.displayInBrowserContraintsInterface
return Advertisement

