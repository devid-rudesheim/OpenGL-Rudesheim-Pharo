Class {
	#name : 'MacOSOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-MacOS-Private-Tests',
	#package : 'Rudesheim-OpenGL-MacOS-Private-Tests'
}

{ #category : 'tests' }
MacOSOpenGLRudesheimTest >> testCurrentHandle [
	self
		deny:	Rudesheim OpenGL OS Mac currentHandle isNull.
]

{ #category : 'tests' }
MacOSOpenGLRudesheimTest >> testPixelFormatFallsBackToTheNextAttributes [
	|
		pixelFormat
	|

	pixelFormat :=
		Rudesheim OpenGL OS Mac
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
			Rudesheim OpenGL OS Mac
				newPixelFormatFrom:	#( #(9999 0) ).
		]
		raise:	Rudesheim OpenGL Native Error ContextCreationFailed.
]
