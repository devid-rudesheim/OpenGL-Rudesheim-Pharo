Class {
	#name : 'Sampler2DElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TShaderTypeOpenGLRudesheim',
	#classTraits : 'TShaderTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ShaderType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ShaderType'
}

{ #category : 'accessing' }
Sampler2DElementTypeOpenGLRudesheim class >> glslName [
	^ 'sampler2D'.
]

{ #category : 'accessing' }
Sampler2DElementTypeOpenGLRudesheim class >> shaderComponentCount [
	^ 1.
]

{ #category : 'applying' }
Sampler2DElementTypeOpenGLRudesheim class >> uniform: aLocationInteger
value: aValueObject
count: aCountInteger
units: aTextureOrderedCollection [
	|
		texture
		bytes
	|

	aCountInteger = 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error NotSupported
				signal:	'arrays of samplers'.
		].

	texture := aValueObject openGLTextureRudesheim.

	Rudesheim OpenGL Native Functions
		activeTexture:	33984 + aTextureOrderedCollection size.

	Rudesheim OpenGL Native Functions
		bindTexture:	3553
		name:	texture name.

	bytes :=
		ByteArray
			new:	4.

	bytes
		int32AtOffset:	0
		put:	aTextureOrderedCollection size.

	aTextureOrderedCollection
		add:	texture.

	aLocationInteger < 0
		ifTrue:
		[
			^ self.
		].

	Rudesheim OpenGL Native Functions
		uniformIntegers:	aLocationInteger
		count:	1
		values:	bytes.
]

{ #category : 'accessing' }
Sampler2DElementTypeOpenGLRudesheim class >> uniformSelector [
	^ #uniformIntegers:count:values:.
]
