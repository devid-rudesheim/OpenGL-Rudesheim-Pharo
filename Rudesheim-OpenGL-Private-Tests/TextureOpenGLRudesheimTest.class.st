Class {
	#name : 'TextureOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
TextureOpenGLRudesheimTest >> testParameters [
	|
		texture
	|

	texture :=
		self context
			newGLTextureExtent:	2 @ 2.

	texture nearest.
	texture clampToEdge.
	texture mipmapped.
	Rudesheim OpenGL Native Error TextureCreationFailed shouldSucceed.

	self
		assert:	texture extent
		equals:	2 @ 2.
]

{ #category : 'tests' }
TextureOpenGLRudesheimTest >> testReplaceSize [
	self
		should:
		[
			(
				self context
					newGLTextureExtent:	2 @ 2
			)
				replaceWith:	#[1 2 3 4].
		]
		raise:	Rudesheim OpenGL Native Error TextureCreationFailed.
]
