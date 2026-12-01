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
    self.logUtil\putF(require('allbinary_java').to_string('Start FileName: ') .. require('allbinary_java').to_string(fileName), self, 'saveFiles()')
  if StringValidationUtil.getInstance()\isEmpty(fileName)
    error(require('java.lang.Exception').new('Image File Name Was Null'), 0)
  fileUtil = FileUtil.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getWebappPath())
  stringBuffer\append(self.storeFrontInterface\getCurrentHostNamePath())
  stringBuffer\append(self.itemInterface\getCategory())
  fullPath = tostring(stringBuffer)
  imageDirectoryFile = AbFile.createAbFile(fullPath)
  if not (imageDirectoryFile\isDirectory())
    error(require('java.lang.Exception').new('Unable to save file to non existant directory'), 0)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(fullPath)
  stringBuffer\append(fileName)
  stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
  stringBuffer\append(mediaData\getName())
  originalImageFile = AbFile.createAbFile(tostring(stringBuffer))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF(require('allbinary_java').to_string('Saving Original Image: ') .. require('allbinary_java').to_string(originalImageFile), self, 'saveFiles()')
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
    self.logUtil\putF(tostring(stringBuffer), self, 'saveFiles()')
  defaultMediaData = MediaData.getDefault()
  self\setFileNames(fileName)
  if isMediaSupported
    isMediaResizable = uploadMedia\isWriterMedia(mediaData\getName(), MediaTypeData.getInstance().RESIZABLE_MEDIA)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append('Is ')
      stringBuffer\append(tostring(mediaData))
      stringBuffer\append(' Image Resize Supported:')
      stringBuffer\appendboolean(uploadMedia\isSupported(mediaData\getName()))
      stringBuffer\append(' WriterMedia: ')
      stringBuffer\appendboolean(isMediaResizable)
      self.logUtil\putF(tostring(stringBuffer), self, 'saveFiles()')
    if isMediaResizable
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
        self.logUtil\putF(require('allbinary_java').to_string('Saving Small Image: ') .. require('allbinary_java').to_string(self.itemInterface\getSmallImage()), self, 'saveFiles()')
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
        self.logUtil\putF(tostring(stringBuffer), self, 'saveFiles()')
      if isConvertable
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
          self.logUtil\putF(require('allbinary_java').to_string('Saving Small Image: ') .. require('allbinary_java').to_string(self.itemInterface\getSmallImage()), self, 'saveFiles()')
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
  END = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(fileName)
  stringBuffer\append(self.SMALL)
  stringBuffer\append(END)
  newImageFileName = tostring(stringBuffer)
  self.itemInterface\setSmallImage(newImageFileName)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(fileName)
  stringBuffer\append(self.MEDIUM)
  stringBuffer\append(END)
  newImageFileName = tostring(stringBuffer)
  self.itemInterface\setMediumImage(newImageFileName)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(fileName)
  stringBuffer\append(self.LARGE)
  stringBuffer\append(END)
  newImageFileName = tostring(stringBuffer)
  self.itemInterface\setLargeImage(newImageFileName)
  return
return InventoryUploadMediaUtil

