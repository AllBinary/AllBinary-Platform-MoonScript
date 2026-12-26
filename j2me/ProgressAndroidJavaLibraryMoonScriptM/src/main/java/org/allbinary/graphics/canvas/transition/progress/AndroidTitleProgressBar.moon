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
-- package org.allbinary.graphics.canvas.transition.progress
AndroidTitleProgressBar = {}
package.loaded['org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar'] = AndroidTitleProgressBar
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
NullProgressActivity = java_lazy('org.allbinary.android.activity.NullProgressActivity')
ProgressActivityInterface = java_lazy('org.allbinary.android.activity.ProgressActivityInterface')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ProgressCanvas = require('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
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
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
AndroidTitleProgressBar.__index = AndroidTitleProgressBar
AndroidTitleProgressBar.className = 'AndroidTitleProgressBar'
AndroidTitleProgressBar.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar'
setmetatable(AndroidTitleProgressBar, {__index: ProgressCanvas})
TitleProgressBarSetProgressRunnable = {}
TitleProgressBarSetProgressRunnable.__index = TitleProgressBarSetProgressRunnable
TitleProgressBarSetProgressRunnable.className = 'TitleProgressBarSetProgressRunnable'
TitleProgressBarSetProgressRunnable.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarSetProgressRunnable'
TitleProgressBarSetProgressRunnable.java_implements = ' Runnable '
TitleProgressBarSetProgressRunnable.java_interfaces = ->
  return {Runnable}
AndroidTitleProgressBar.TitleProgressBarSetProgressRunnable = TitleProgressBarSetProgressRunnable
TitleProgressBarSetProgressRunnable._init_fields = =>
  if self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable == nil
    self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable = nil
  return
TitleProgressBarSetProgressRunnable._jinit = (self, androidTitleProgressBar) ->
  TitleProgressBarSetProgressRunnable._init_fields(self)
  self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable = androidTitleProgressBar
  return self
TitleProgressBarSetProgressRunnable.new = (...) ->
  self = setmetatable({}, TitleProgressBarSetProgressRunnable)
  TitleProgressBarSetProgressRunnable._jinit(self, ...)
  return self
TitleProgressBarSetProgressRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, TitleProgressBarSetProgressRunnable)
  TitleProgressBarSetProgressRunnable._jinit(self, ...)
  return self
TitleProgressBarSetProgressRunnable.run = =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    value = java_int(self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable\getValue())
    self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable.progressActivity_pAndroidTitleProgressBar\onTitleProgressBarSetProgress(value)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
TitleProgressBarPortionSetProgressRunnable = {}
TitleProgressBarPortionSetProgressRunnable.__index = TitleProgressBarPortionSetProgressRunnable
TitleProgressBarPortionSetProgressRunnable.className = 'TitleProgressBarPortionSetProgressRunnable'
TitleProgressBarPortionSetProgressRunnable.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarPortionSetProgressRunnable'
TitleProgressBarPortionSetProgressRunnable.java_implements = ' Runnable '
TitleProgressBarPortionSetProgressRunnable.java_interfaces = ->
  return {Runnable}
AndroidTitleProgressBar.TitleProgressBarPortionSetProgressRunnable = TitleProgressBarPortionSetProgressRunnable
TitleProgressBarPortionSetProgressRunnable._init_fields = =>
  if self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable == nil
    self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable = nil
  return
TitleProgressBarPortionSetProgressRunnable._jinit = (self, androidTitleProgressBar) ->
  TitleProgressBarPortionSetProgressRunnable._init_fields(self)
  self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable = androidTitleProgressBar
  return self
TitleProgressBarPortionSetProgressRunnable.new = (...) ->
  self = setmetatable({}, TitleProgressBarPortionSetProgressRunnable)
  TitleProgressBarPortionSetProgressRunnable._jinit(self, ...)
  return self
TitleProgressBarPortionSetProgressRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, TitleProgressBarPortionSetProgressRunnable)
  TitleProgressBarPortionSetProgressRunnable._jinit(self, ...)
  return self
TitleProgressBarPortionSetProgressRunnable.run = =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  jm_fn_4 = ->
    value = java_int((self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable\getValue() + self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable\getMaxValue() / (self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable.portion_pAndroidTitleProgressBar + 0.0)))
    self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable.progressActivity_pAndroidTitleProgressBar\onTitleProgressBarSetProgress(value)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
ShowTitleProgressBarRunnable = {}
ShowTitleProgressBarRunnable.__index = ShowTitleProgressBarRunnable
ShowTitleProgressBarRunnable.className = 'ShowTitleProgressBarRunnable'
ShowTitleProgressBarRunnable.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$ShowTitleProgressBarRunnable'
ShowTitleProgressBarRunnable.java_implements = ' Runnable '
ShowTitleProgressBarRunnable.java_interfaces = ->
  return {Runnable}
AndroidTitleProgressBar.ShowTitleProgressBarRunnable = ShowTitleProgressBarRunnable
ShowTitleProgressBarRunnable._init_fields = =>
  if self.androidTitleProgressBar_pShowTitleProgressBarRunnable == nil
    self.androidTitleProgressBar_pShowTitleProgressBarRunnable = nil
  return
ShowTitleProgressBarRunnable._jinit = (self, androidTitleProgressBar) ->
  ShowTitleProgressBarRunnable._init_fields(self)
  self.androidTitleProgressBar_pShowTitleProgressBarRunnable = androidTitleProgressBar
  return self
ShowTitleProgressBarRunnable.new = (...) ->
  self = setmetatable({}, ShowTitleProgressBarRunnable)
  ShowTitleProgressBarRunnable._jinit(self, ...)
  return self
ShowTitleProgressBarRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, ShowTitleProgressBarRunnable)
  ShowTitleProgressBarRunnable._jinit(self, ...)
  return self
ShowTitleProgressBarRunnable.run = =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  jm_fn_5 = ->
    maxValue = java_int(self.androidTitleProgressBar_pShowTitleProgressBarRunnable\getMaxValue())
    self.androidTitleProgressBar_pShowTitleProgressBarRunnable.progressActivity_pAndroidTitleProgressBar\onShowTitleProgressBar(maxValue, false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
DismissTitleProgressBarRunnable = {}
DismissTitleProgressBarRunnable.__index = DismissTitleProgressBarRunnable
DismissTitleProgressBarRunnable.className = 'DismissTitleProgressBarRunnable'
DismissTitleProgressBarRunnable.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$DismissTitleProgressBarRunnable'
DismissTitleProgressBarRunnable.java_implements = ' Runnable '
DismissTitleProgressBarRunnable.java_interfaces = ->
  return {Runnable}
AndroidTitleProgressBar.DismissTitleProgressBarRunnable = DismissTitleProgressBarRunnable
DismissTitleProgressBarRunnable._init_fields = =>
  if self.androidTitleProgressBar_pDismissTitleProgressBarRunnable == nil
    self.androidTitleProgressBar_pDismissTitleProgressBarRunnable = nil
  return
DismissTitleProgressBarRunnable._jinit = (self, androidTitleProgressBar) ->
  DismissTitleProgressBarRunnable._init_fields(self)
  self.androidTitleProgressBar_pDismissTitleProgressBarRunnable = androidTitleProgressBar
  return self
DismissTitleProgressBarRunnable.new = (...) ->
  self = setmetatable({}, DismissTitleProgressBarRunnable)
  DismissTitleProgressBarRunnable._jinit(self, ...)
  return self
DismissTitleProgressBarRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, DismissTitleProgressBarRunnable)
  DismissTitleProgressBarRunnable._jinit(self, ...)
  return self
DismissTitleProgressBarRunnable.run = =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  jm_fn_6 = ->
    self.androidTitleProgressBar_pDismissTitleProgressBarRunnable.progressActivity_pAndroidTitleProgressBar\onDismissTitleProgressBar()
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
AndroidTitleProgressBar._init_fields = =>
  self.showTitleProgressBarRunnable_pAndroidTitleProgressBar = ShowTitleProgressBarRunnable.newEnclosed(self, self)
  self.dismissTitleProgressBarRunnable_pAndroidTitleProgressBar = DismissTitleProgressBarRunnable.newEnclosed(self, self)
  self.progressDialogPortionSetProgressRunnable_pAndroidTitleProgressBar = TitleProgressBarPortionSetProgressRunnable.newEnclosed(self, self)
  self.progressDialogSetProgressRunnable_pAndroidTitleProgressBar = TitleProgressBarSetProgressRunnable.newEnclosed(self, self)
  self.progressActivity_pAndroidTitleProgressBar = NullProgressActivity.NULL_PROGRESS_ACTIVITY
  self.portion_pAndroidTitleProgressBar = 0
  return
AndroidTitleProgressBar._jinit = (self, title, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(ProgressCanvas, self, title, backgroundBasicColor, foregroundBasicColor)
  AndroidTitleProgressBar._init_fields(self)
  return self
AndroidTitleProgressBar.new = (...) ->
  self = setmetatable({}, AndroidTitleProgressBar)
  AndroidTitleProgressBar._jinit(self, ...)
  return self
AndroidTitleProgressBar.init = (activity) =>
  self.progressActivity_pAndroidTitleProgressBar = activity
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ProgressActivityInterface'))
  java_overload(AndroidTitleProgressBar, 'init', 1, jm_fn_7, 'ClassOrInterfaceType:ProgressActivityInterface')
AndroidTitleProgressBar.isInitialized = =>
  if not rawequal(self.progressActivity_pAndroidTitleProgressBar, NullProgressActivity.NULL_PROGRESS_ACTIVITY)
    return true
  else
    return false
  return
java_overload(AndroidTitleProgressBar, 'isInitialized', 0, nil, '')
AndroidTitleProgressBar.start = =>
  jm_fn_8 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.START_METHOD_NAME)
    java_super(ProgressCanvas, 'start', 0)(self)
    self.progressActivity_pAndroidTitleProgressBar\runOnUiThread(self.showTitleProgressBarRunnable_pAndroidTitleProgressBar)
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AndroidTitleProgressBar, 'start', 0, nil, '')
AndroidTitleProgressBar.end_ = =>
  jm_fn_9 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
    self.progressActivity_pAndroidTitleProgressBar\runOnUiThread(self.dismissTitleProgressBarRunnable_pAndroidTitleProgressBar)
    java_super(ProgressCanvas, 'end_', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AndroidTitleProgressBar, 'end_', 0, nil, '')
AndroidTitleProgressBar.addPortion = (value, text, index) =>
  jm_fn_10 = ->
    java_super(ProgressCanvas, 'addPortion', 3)(self, value, text, index)
    self.portion_pAndroidTitleProgressBar = value
    self.progressActivity_pAndroidTitleProgressBar\runOnUiThread(self.progressDialogPortionSetProgressRunnable_pAndroidTitleProgressBar)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_11 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(AndroidTitleProgressBar, 'addPortion', 3, jm_fn_11, 'INT:,ClassOrInterfaceType:String,INT:')
AndroidTitleProgressBar.addNormalPortion = (value, text) =>
  jm_fn_12 = ->
    java_super(ProgressCanvas, 'addNormalPortion', 2)(self, value, text)
    self.portion_pAndroidTitleProgressBar = value
    self.progressActivity_pAndroidTitleProgressBar\runOnUiThread(self.progressDialogPortionSetProgressRunnable_pAndroidTitleProgressBar)
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(AndroidTitleProgressBar, 'addNormalPortion', 2, jm_fn_13, 'INT:,ClassOrInterfaceType:String')
AndroidTitleProgressBar.setValue = (value) =>
  jm_fn_14 = ->
    java_super(ProgressCanvas, 'setValue', 1)(self, value)
    self.progressActivity_pAndroidTitleProgressBar\runOnUiThread(self.progressDialogSetProgressRunnable_pAndroidTitleProgressBar)
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setValue', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AndroidTitleProgressBar, 'setValue', 1, jm_fn_15, 'INT:')
AndroidTitleProgressBar.waitUntilDisplayed = =>
  return
java_overload(AndroidTitleProgressBar, 'waitUntilDisplayed', 0, nil, '')
AndroidTitleProgressBar.paint = (graphics) =>
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AndroidTitleProgressBar, 'paint', 1, jm_fn_16, 'ClassOrInterfaceType:Graphics')
return AndroidTitleProgressBar

