Extension { #name : 'Object' }

{ #category : '*Rudesheim-OpenGL-Private' }
Object >> openGLSentValuesRudesheim [
	"nothing to remember: this value is sent on every draw"
	^ {}.
]

{ #category : '*Rudesheim-OpenGL-Private' }
Object >> openGLUniformBytesRudesheim: aTypeObject
count: aCountInteger [
	|
		components
		bytes
	|

	components :=
		Array
			streamContents:
			[ :stream |
				self
					openGLFlattenOn:	stream
					components:	aTypeObject shaderComponentCount.
			].

	components size = ( aTypeObject shaderComponentCount * aCountInteger )
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	aTypeObject glslName , ' needs ' , ( aTypeObject shaderComponentCount * aCountInteger ) printString , ' numbers'.
		].

	bytes :=
		ByteArray
			new:	components size * 4.

	components
		withIndexDo:
		[ :each :index |
			aTypeObject
				writeComponent:	each
				into:	bytes
				at:	( index - 1 ) * 4.
		].

	^ bytes.
]
