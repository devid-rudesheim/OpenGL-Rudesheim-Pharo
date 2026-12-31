Trait {
	#name : 'TShaderTypeOpenGLRudesheim',
	#category : 'Rudesheim-OpenGL-Private-ShaderType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ShaderType'
}

{ #category : 'accessing' }
TShaderTypeOpenGLRudesheim classSide >> glslName [
	^ self subclassResponsibility.
]

{ #category : 'declaring' }
TShaderTypeOpenGLRudesheim classSide >> named: aNameString [
	^ self
		named:	aNameString
		count:	1.
]

{ #category : 'declaring' }
TShaderTypeOpenGLRudesheim classSide >> named: aNameString
count: aCountInteger [
	^ Rudesheim OpenGL Parameter
		elementType:	self
		name:	aNameString
		count:	aCountInteger.
]

{ #category : 'accessing' }
TShaderTypeOpenGLRudesheim classSide >> shaderComponentCount [
	^ self subclassResponsibility.
]

{ #category : 'applying' }
TShaderTypeOpenGLRudesheim classSide >> uniform: aLocationInteger
value: aValueObject
count: aCountInteger
units: aTextureOrderedCollection [
	|
		components
		bytes
	|

	components :=
		Array
			streamContents:
			[ :stream |
				aValueObject
					openGLFlattenOn:	stream
					components:	self shaderComponentCount.
			].

	components size = ( self shaderComponentCount * aCountInteger )
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	self glslName , ' needs ' , ( self shaderComponentCount * aCountInteger ) printString , ' numbers'.
		].

	bytes :=
		ByteArray
			new:	components size * 4.

	components
		withIndexDo:
		[ :each :index |
			self
				writeComponent:	each
				into:	bytes
				at:	( index - 1 ) * 4.
		].

	aLocationInteger < 0
		ifTrue:
		[
			^ self.
		].

	Rudesheim OpenGL Native Functions
		perform:	self uniformSelector
		with:	aLocationInteger
		with:	aCountInteger
		with:	bytes.
]

{ #category : 'accessing' }
TShaderTypeOpenGLRudesheim classSide >> uniformSelector [
	^ self subclassResponsibility.
]

{ #category : 'writing' }
TShaderTypeOpenGLRudesheim classSide >> writeComponent: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		float32AtOffset:	anOffsetInteger
		put:	aNumber asFloat.
]
