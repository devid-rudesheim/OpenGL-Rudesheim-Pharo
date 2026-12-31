Class {
	#name : 'EGLLibraryNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Unix-Private-Tests',
	#package : 'Rudesheim-OpenGL-Unix-Private-Tests'
}

{ #category : 'tests' }
EGLLibraryNativeOpenGLRudesheimTest >> testUnixLibraryName [
	self
		assert:	Rudesheim OpenGL Native EGLLibrary uniqueInstance unixLibraryName
		equals:	'libEGL.so.1'.
]
