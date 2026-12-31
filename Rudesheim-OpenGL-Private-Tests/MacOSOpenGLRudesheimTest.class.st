Class {
	#name : 'MacOSOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
MacOSOpenGLRudesheimTest >> testCurrentHandle [
	OSPlatform current isMacOS
		ifFalse:
		[
			^ self skip.
		].

	self
		deny:	MacOSOpenGLRudesheim currentHandle isNull.
]

{ #category : 'tests' }
MacOSOpenGLRudesheimTest >> testPixelFormatFallsBackToTheNextAttributes [
	|
		pixelFormat
	|

	OSPlatform current isMacOS
		ifFalse:
		[
			^ self skip.
		].

	pixelFormat :=
		MacOSOpenGLRudesheim
			newPixelFormatFrom:	#( #(9999 0) #(8 32 0) ).

	self
		deny:	pixelFormat isNull.

	Rudesheim OpenGL Native Functions
		destroyPixelFormat:	pixelFormat.
]

{ #category : 'tests' }
MacOSOpenGLRudesheimTest >> testPixelFormatWithoutAvailableAttributes [
	OSPlatform current isMacOS
		ifFalse:
		[
			^ self skip.
		].

	self
		should:
		[
			MacOSOpenGLRudesheim
				newPixelFormatFrom:	#( #(9999 0) ).
		]
		raise:	Rudesheim OpenGL Native Error ContextCreationFailed.
]
