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
AdvertisementImageInterface = java_lazy('org.allbinary.business.advertisement.image.AdvertisementImageInterface')
AdvertisementProductInterface = java_lazy('org.allbinary.business.advertisement.product.AdvertisementProductInterface')
AdvertisementThumbnailInterface = java_lazy('org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
DisplayInBrowserContraintsInterface = java_lazy('org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface')
AdvertisementInterface = require('org.allbinary.business.advertisement.AdvertisementInterface')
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
Advertisement.__index = Advertisement
Advertisement.className = 'Advertisement'
Advertisement.javaClassName = 'org.allbinary.business.advertisement.Advertisement'
Advertisement.java_implements = ' AdvertisementInterface '
Advertisement.java_interfaces = ->
  return {AdvertisementInterface}
Advertisement._init_fields = =>
  if self.artist_pAdvertisement == nil
    self.artist_pAdvertisement = nil
  if self.artistLink_pAdvertisement == nil
    self.artistLink_pAdvertisement = nil
  if self.title_pAdvertisement == nil
    self.title_pAdvertisement = nil
  if self.dateAdded_pAdvertisement == nil
    self.dateAdded_pAdvertisement = nil
  if self.directory_pAdvertisement == nil
    self.directory_pAdvertisement = nil
  if self.framedLink_pAdvertisement == nil
    self.framedLink_pAdvertisement = nil
  if self.rank_pAdvertisement == nil
    self.rank_pAdvertisement = 0
  if self.listPrice_pAdvertisement == nil
    self.listPrice_pAdvertisement = nil
  if self.ourPrice_pAdvertisement == nil
    self.ourPrice_pAdvertisement = nil
  if self.image_pAdvertisement == nil
    self.image_pAdvertisement = nil
  if self.product_pAdvertisement == nil
    self.product_pAdvertisement = nil
  if self.thumbnail_pAdvertisement == nil
    self.thumbnail_pAdvertisement = nil
  if self.displayInBrowserContraintsInterface_pAdvertisement == nil
    self.displayInBrowserContraintsInterface_pAdvertisement = nil
  return
Advertisement._jinit = (self) ->
  Advertisement._init_fields(self)
  self.displayInBrowserContraintsInterface_pAdvertisement = nil
  return self
Advertisement.new = (...) ->
  self = setmetatable({}, Advertisement)
  Advertisement._jinit(self, ...)
  return self
Advertisement.getArtist = =>
  return self.artist_pAdvertisement
Advertisement.setArtist = (artist) =>
  self.artist_pAdvertisement = artist
  return
Advertisement.getArtistLink = =>
  return self.artistLink_pAdvertisement
Advertisement.setArtistLink = (artistLink) =>
  self.artistLink_pAdvertisement = artistLink
  return
Advertisement.getTitle = =>
  return self.title_pAdvertisement
Advertisement.setTitle = (title) =>
  self.title_pAdvertisement = title
  return
Advertisement.getDateAdded = =>
  return self.dateAdded_pAdvertisement
Advertisement.setDateAdded = (dateAdded) =>
  self.dateAdded_pAdvertisement = dateAdded
  return
Advertisement.getDirectory = =>
  return self.directory_pAdvertisement
Advertisement.setDirectory = (directory) =>
  self.directory_pAdvertisement = directory
  return
Advertisement.getFramedLink = =>
  return self.framedLink_pAdvertisement
Advertisement.setFramedLink = (framedLink) =>
  self.framedLink_pAdvertisement = framedLink
  return
Advertisement.getListPrice = =>
  return self.listPrice_pAdvertisement
Advertisement.setListPrice = (listPrice) =>
  self.listPrice_pAdvertisement = listPrice
  return
Advertisement.getOurPrice = =>
  return self.ourPrice_pAdvertisement
Advertisement.setOurPrice = (ourPrice) =>
  self.ourPrice_pAdvertisement = ourPrice
  return
Advertisement.getRank = =>
  return self.rank_pAdvertisement
Advertisement.setRank = (rank) =>
  self.rank_pAdvertisement = rank
  return
Advertisement.getImage = =>
  return self.image_pAdvertisement
Advertisement.setImage = (image) =>
  self.image_pAdvertisement = image
  return
Advertisement.getProduct = =>
  return self.product_pAdvertisement
Advertisement.setProduct = (product) =>
  self.product_pAdvertisement = product
  return
Advertisement.getThumbnail = =>
  return self.thumbnail_pAdvertisement
Advertisement.setThumbnail = (thumbnail) =>
  self.thumbnail_pAdvertisement = thumbnail
  return
Advertisement.getDisplayInBrowserContraintsInterface = =>
  return self.displayInBrowserContraintsInterface_pAdvertisement
return Advertisement

