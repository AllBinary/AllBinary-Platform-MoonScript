-- Generated Code Do Not Modify
-- package org.allbinary.game.input
AndroidNumberKeyToJ2MECanvasNumberKey = {}
package.loaded['org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey'] = AndroidNumberKeyToJ2MECanvasNumberKey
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
KeyEvent = java_lazy('android.view.KeyEvent')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
AndroidNumberKeyToJ2MECanvasNumberKey.__index = AndroidNumberKeyToJ2MECanvasNumberKey
AndroidNumberKeyToJ2MECanvasNumberKey.className = 'AndroidNumberKeyToJ2MECanvasNumberKey'
AndroidNumberKeyToJ2MECanvasNumberKey.javaClassName = 'org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey'
AndroidNumberKeyToJ2MECanvasNumberKey.init = ->
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_0 + 1] = Canvas.KEY_NUM0
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_1 + 1] = Canvas.KEY_NUM1
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_2 + 1] = Canvas.KEY_NUM2
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_3 + 1] = Canvas.KEY_NUM3
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_4 + 1] = Canvas.KEY_NUM4
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_5 + 1] = Canvas.KEY_NUM5
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_6 + 1] = Canvas.KEY_NUM6
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_7 + 1] = Canvas.KEY_NUM7
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_8 + 1] = Canvas.KEY_NUM8
  AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_9 + 1] = Canvas.KEY_NUM9
  return
AndroidNumberKeyToJ2MECanvasNumberKey._jinit = (self) ->
  return self
AndroidNumberKeyToJ2MECanvasNumberKey.new = (...) ->
  self = setmetatable({}, AndroidNumberKeyToJ2MECanvasNumberKey)
  AndroidNumberKeyToJ2MECanvasNumberKey._jinit(self, ...)
  return self
AndroidNumberKeyToJ2MECanvasNumberKey.getKey = (key) ->
  if key < (AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap.n or (#AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap))
    value = AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[key + 1]
    if not rawequal(value, 0)
      return value
  return key
AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap = java_typed_array('I', java_new_array(0, 17))
return AndroidNumberKeyToJ2MECanvasNumberKey

