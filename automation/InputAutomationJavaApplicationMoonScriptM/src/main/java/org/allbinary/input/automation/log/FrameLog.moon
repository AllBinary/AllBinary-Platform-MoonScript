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
-- package org.allbinary.input.automation.log
FrameLog = {}
package.loaded['org.allbinary.input.automation.log.FrameLog'] = FrameLog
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
File = java_lazy('java.io.File')
FileOutputStream = java_lazy('java.io.FileOutputStream')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ImageOutputData = java_lazy('org.allbinary.input.automation.ImageOutputData')
LongUtil = java_lazy('org.allbinary.logic.java.number.LongUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
FrameLog.__index = FrameLog
FrameLog.className = 'FrameLog'
FrameLog.javaClassName = 'org.allbinary.input.automation.log.FrameLog'
FrameLog._init_fields = =>
  if self.frame == nil
    self.frame = nil
  self.infoStringBuffer = StringMaker.new()
  self.actionsStringBuffer = StringMaker.new()
  return
FrameLog._jinit = (self, frame) ->
  FrameLog._init_fields(self)
  self.frame = frame
  return self
FrameLog.new = (...) ->
  self = setmetatable({}, FrameLog)
  FrameLog._jinit(self, ...)
  return self
FrameLog.addInfo = (infoString) =>
  self.infoStringBuffer\append(infoString)
  return
FrameLog.addActions = (vectorOfStrings) =>
  size = vectorOfStrings\size()
  for index = 0, size - 1
    self\addAction(vectorOfStrings\get(index))
  return
FrameLog.addAction = (action) =>
  self.actionsStringBuffer\append(action)
  self.actionsStringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  return
FrameLog.write = =>
  filePathStringBuffer = StringMaker.new()
  filePathStringBuffer\append(ImageOutputData.SAVE_PATH)
  filePathStringBuffer\append(LongUtil.fillIn(tostring(self.frame)))
  filePathStringBuffer\append('.txt')
  filePath = tostring(filePathStringBuffer)
  fileOutputStream = FileOutputStream.new(File.new(filePath))
  fileOutputStream\write(FrameLog.frameBytes)
  fileOutputStream\write({string.byte(tostring(self\getFrame()), 1, -1)})
  fileOutputStream\write('\n')
  fileOutputStream\write(FrameLog.info)
  fileOutputStream\write({string.byte(tostring(self.infoStringBuffer), 1, -1)})
  fileOutputStream\write('\n')
  fileOutputStream\write(FrameLog.actions)
  fileOutputStream\write({string.byte(tostring(self.actionsStringBuffer), 1, -1)})
  fileOutputStream\close()
  return
FrameLog.getFrame = =>
  return self.frame
FrameLog.frameBytes = tostring('Frame: ')\getBytes()
FrameLog.info = tostring('Info: \n')\getBytes()
FrameLog.actions = tostring('Actions: \n')\getBytes()
return FrameLog

