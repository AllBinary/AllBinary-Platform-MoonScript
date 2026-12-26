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
-- package views.admin.inventory
InventoryUploadMediaUtil = {}
package.loaded['views.admin.inventory.InventoryUploadMediaUtil'] = InventoryUploadMediaUtil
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
UploadMediaSingleton = java_lazy('org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
MediaData = java_lazy('org.allbinary.logic.visual.media.MediaData')
MediaTypeData = java_lazy('org.allbinary.logic.visual.media.MediaTypeData')
MediaUtil = java_lazy('org.allbinary.logic.visual.media.MediaUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
InventoryUploadMediaUtil.__index = InventoryUploadMediaUtil
InventoryUploadMediaUtil.className = 'InventoryUploadMediaUtil'
InventoryUploadMediaUtil.javaClassName = 'views.admin.inventory.InventoryUploadMediaUtil'
InventoryUploadMediaUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.mediaUtil = MediaUtil.getInstance()
  self.LARGEWIDTH = 1024
  self.LARGEHEIGHT = 1024
  self.MEDIUMWIDTH = 256
  self.MEDIUMHEIGHT = 256
  self.SMALLWIDTH = 128
  self.SMALLHEIGHT = 128
  self.SMALL = 'Small'
  self.MEDIUM = 'Medium'
  self.LARGE = 'Large'
  if self.storeFrontInterface == nil
    self.storeFrontInterface = nil
  if self.itemInterface == nil
    self.itemInterface = nil
  return
InventoryUploadMediaUtil._jinit = (self, storeFrontInterface, itemInterface) ->
  InventoryUploadMediaUtil._init_fields(self)
  self.storeFrontInterface = storeFrontInterface
  self.itemInterface = itemInterface
  return self
InventoryUploadMediaUtil.new = (...) ->
  self = setmetatable({}, InventoryUploadMediaUtil)
  InventoryUploadMediaUtil._jinit(self, ...)
  return self
InventoryUploadMediaUtil.saveFiles = (byteArray, fileName, mediaData) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF('Start FileName: ' .. require('allbinary_java').to_string(fileName), self, 'saveFiles()')
  if StringValidationUtil.getInstance()\isEmpty(fileName)
    error(require('java.lang.Exception').new('Image File Name Was Null'), 0)
  fileUtil = FileUtil.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getWebappPath())
  stringBuffer\append(self.storeFrontInterface\getCurrentHostNamePath())
  stringBuffer\append(self.itemInterface\getCategory())
  fullPath = require('allbinary_java').to_string(stringBuffer)
  imageDirectoryFile = AbFile.createAbFile(fullPath)
  if not (imageDirectoryFile\isDirectory())
    error(require('java.lang.Exception').new('Unable to save file to non existant directory'), 0)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(fullPath)
  stringBuffer\append(fileName)
  stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
  stringBuffer\append(mediaData\getName())
  originalImageFile = AbFile.createAbFile(require('allbinary_java').to_string(stringBuffer))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF('Saving Original Image: ' .. require('allbinary_java').to_string(originalImageFile), self, 'saveFiles()')
  originalImageFile\createNewFile()
  fileUtil\write(ByteArrayInputStream.new(byteArray), originalImageFile)
  uploadMedia = UploadMediaSingleton.getInstance()
  isMediaSupported = uploadMedia\isWriterSupported(mediaData\getName()) or uploadMedia\isReaderSupported(mediaData\getName())
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append('Is Image Type: ')
    stringBuffer\append(mediaData\getName())
    stringBuffer\append(' supported: ')
    stringBuffer\appendboolean(isMediaSupported)
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'saveFiles()')
  defaultMediaData = MediaData.getDefault()
  self\setFileNames(fileName)
  if isMediaSupported
    isMediaResizable = uploadMedia\isWriterMedia(mediaData\getName(), MediaTypeData.getInstance().RESIZABLE_MEDIA)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append('Is ')
      stringBuffer\append(require('allbinary_java').to_string(mediaData))
      stringBuffer\append(' Image Resize Supported:')
      stringBuffer\appendboolean(uploadMedia\isSupported(mediaData\getName()))
      stringBuffer\append(' WriterMedia: ')
      stringBuffer\appendboolean(isMediaResizable)
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'saveFiles()')
    if isMediaResizable
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
        self.logUtil\putF('Saving Small Image: ' .. require('allbinary_java').to_string(self.itemInterface\getSmallImage()), self, 'saveFiles()')
      self.mediaUtil\saveImageFile(originalImageFile, self.itemInterface\getSmallImage(), fullPath, mediaData, self.SMALLWIDTH, self.SMALLHEIGHT)
      self.mediaUtil\saveImageFile(originalImageFile, self.itemInterface\getMediumImage(), fullPath, mediaData, self.MEDIUMWIDTH, self.MEDIUMHEIGHT)
      self.mediaUtil\saveImageFile(originalImageFile, self.itemInterface\getLargeImage(), fullPath, mediaData, self.LARGEWIDTH, self.LARGEHEIGHT)
    else
      isConvertable = mediaData\isConvertableTo(defaultMediaData)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append('Converting: ')
        stringBuffer\append(defaultMediaData\getName())
        stringBuffer\append(' into ')
        stringBuffer\append(mediaData\getName())
        stringBuffer\append(' if Convertable is it: ')
        stringBuffer\appendboolean(isConvertable)
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'saveFiles()')
      if isConvertable
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
          self.logUtil\putF('Saving Small Image: ' .. require('allbinary_java').to_string(self.itemInterface\getSmallImage()), self, 'saveFiles()')
        self.mediaUtil\saveImageFile(originalImageFile, self.itemInterface\getSmallImage(), fullPath, defaultMediaData, self.SMALLWIDTH, self.SMALLHEIGHT)
        self.mediaUtil\saveImageFile(originalImageFile, self.itemInterface\getMediumImage(), fullPath, defaultMediaData, self.MEDIUMWIDTH, self.MEDIUMHEIGHT)
        self.mediaUtil\saveImageFile(originalImageFile, self.itemInterface\getLargeImage(), fullPath, defaultMediaData, self.LARGEWIDTH, self.LARGEHEIGHT)
      else
        smallImageFile = AbFile.createAbFile(self.itemInterface\getSmallImage())
        smallImageFile\createNewFile()
        fileUtil\write(ByteArrayInputStream.new(byteArray), smallImageFile)
        mediumImageFile = AbFile.createAbFile(self.itemInterface\getMediumImage())
        smallImageFile\createNewFile()
        fileUtil\write(ByteArrayInputStream.new(byteArray), mediumImageFile)
        largeImageFile = AbFile.createAbFile(self.itemInterface\getSmallImage())
        largeImageFile\createNewFile()
        fileUtil\write(ByteArrayInputStream.new(byteArray), largeImageFile)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.END, self, 'saveFiles()')
  return self.itemInterface
InventoryUploadMediaUtil.setFileNames = (fileName) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.itemInterface\getId())
  stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
  stringBuffer\append(MediaData.getDefault()\getName())
  END = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(fileName)
  stringBuffer\append(self.SMALL)
  stringBuffer\append(END)
  newImageFileName = require('allbinary_java').to_string(stringBuffer)
  self.itemInterface\setSmallImage(newImageFileName)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(fileName)
  stringBuffer\append(self.MEDIUM)
  stringBuffer\append(END)
  newImageFileName = require('allbinary_java').to_string(stringBuffer)
  self.itemInterface\setMediumImage(newImageFileName)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(fileName)
  stringBuffer\append(self.LARGE)
  stringBuffer\append(END)
  newImageFileName = require('allbinary_java').to_string(stringBuffer)
  self.itemInterface\setLargeImage(newImageFileName)
  return
return InventoryUploadMediaUtil

