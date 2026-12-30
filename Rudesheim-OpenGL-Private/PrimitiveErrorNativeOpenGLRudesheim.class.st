Class {
	#name : 'PrimitiveErrorNativeOpenGLRudesheim',
	#superclass : 'Error',
	#category : 'Rudesheim-OpenGL-Private-Errors',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Errors'
}

{ #category : 'asserting' }
PrimitiveErrorNativeOpenGLRudesheim class >> shouldSucceed [
	"raises the receiver when an OpenGL call since the last check has failed"
	|
		code
	|

	code := Rudesheim OpenGL Native Functions error.

	code = 0
		ifTrue:
		[
			^ self.
		].

	self
		signal:
			'OpenGL error 0x' ,
			(
				code
					printStringBase:	16
			).
]
