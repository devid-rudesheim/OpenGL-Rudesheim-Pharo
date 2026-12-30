Class {
	#name : 'TextureOpenGLRudesheim',
	#superclass : 'HandleNativeOpenGLRudesheim',
	#instVars : [
		'extent'
	],
	#category : 'Rudesheim-OpenGL-Private-Objects',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Objects'
}

{ #category : 'instance creation' }
TextureOpenGLRudesheim class >> context: aContextOpenGLRudesheim
extent: anExtentPoint [
	|
		texture
	|

	aContextOpenGLRudesheim activate.
	texture := self basicNew.

	texture
		setContext:	aContextOpenGLRudesheim
		name:
		(
			self
				generateName:
				[ :bytes |
					Rudesheim OpenGL Native Functions
						generateTextures:	1
						into:	bytes.
				]
		).

	texture
		setExtent:	anExtentPoint.

	texture
		replaceWith:
		(
			ByteArray
				new:	anExtentPoint x * anExtentPoint y * 4
		).

	texture
		parameter:	10241
		value:	9729.

	texture
		parameter:	10240
		value:	9729.

	^ texture.
]

{ #category : 'releasing' }
TextureOpenGLRudesheim class >> newDeletionOfName: aNameInteger [
	|
		bytes
	|

	bytes :=
		self
			bytesOfName:	aNameInteger.

	^
	[
		Rudesheim OpenGL Native Functions
			deleteTextures:	1
			names:	bytes.
	].
]

{ #category : 'writing' }
TextureOpenGLRudesheim >> clampToEdge [
	self
		parameter:	10242
		value:	33071.

	self
		parameter:	10243
		value:	33071.
]

{ #category : 'accessing' }
TextureOpenGLRudesheim >> extent [
	^ extent.
]

{ #category : 'writing' }
TextureOpenGLRudesheim >> mipmapped [
	"call again after replacing the pixels"
	self context activate.

	Rudesheim OpenGL Native Functions
		bindTexture:	3553
		name:	self name.

	Rudesheim OpenGL Native Functions
		generateMipmap:	3553.

	self
		parameter:	10241
		value:	9987.
]

{ #category : 'writing' }
TextureOpenGLRudesheim >> nearest [
	self
		parameter:	10241
		value:	9728.

	self
		parameter:	10240
		value:	9728.
]

{ #category : 'drawing' }
TextureOpenGLRudesheim >> openGLAttributeSourceRudesheim: aComponentCountInteger [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a buffer is needed'.
]

{ #category : 'converting' }
TextureOpenGLRudesheim >> openGLFlattenOn: aStream
components: aComponentCountInteger [
	Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a texture cannot be numbers'.
]

{ #category : 'converting' }
TextureOpenGLRudesheim >> openGLTextureRudesheim [
	^ self.
]

{ #category : 'writing' }
TextureOpenGLRudesheim >> parameter: aParameterInteger
value: aValueInteger [
	self context activate.

	Rudesheim OpenGL Native Functions
		bindTexture:	3553
		name:	self name.

	Rudesheim OpenGL Native Functions
		textureParameter:	3553
		name:	aParameterInteger
		value:	aValueInteger.
]

{ #category : 'writing' }
TextureOpenGLRudesheim >> replaceWith: aDataByteArray [
	"four bytes of red, green, blue and alpha for each pixel, the bottom row first"
	aDataByteArray size = ( self extent x * self extent y * 4 )
		ifFalse:
		[
			Rudesheim OpenGL Native Error TextureCreationFailed
				signal:	'the data does not fill the texture'.
		].

	self context activate.

	Rudesheim OpenGL Native Functions
		bindTexture:	3553
		name:	self name.

	Rudesheim OpenGL Native Functions
		textureImageWidth:	self extent x
		height:	self extent y
		data:	aDataByteArray.

	Rudesheim OpenGL Native Error TextureCreationFailed shouldSucceed.
]

{ #category : 'initialization' }
TextureOpenGLRudesheim >> setExtent: anExtentPoint [
	extent := anExtentPoint.
]
