Class {
	#name : 'MacOSOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-MacOS-Private-Tests',
	#package : 'Rudesheim-OpenGL-MacOS-Private-Tests'
}

{ #category : 'tests' }
MacOSOpenGLRudesheimTest >> testCurrentHandle [
	self
		deny:	MacOSOpenGLRudesheim currentHandle isNull.
]

{ #category : 'tests' }
MacOSOpenGLRudesheimTest >> testPixelFormatFallsBackToTheNextAttributes [
	|
		pixelFormat
	|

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
	self
		should:
		[
			MacOSOpenGLRudesheim
				newPixelFormatFrom:	#( #(9999 0) ).
		]
		raise:	Rudesheim OpenGL Native Error ContextCreationFailed.
]
