Class {
	#name : 'EGLLibraryNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
EGLLibraryNativeOpenGLRudesheimTest >> testUnixLibraryName [
	self
		assert:	Rudesheim OpenGL Native EGLLibrary uniqueInstance unixLibraryName
		equals:	'libEGL.so.1'.
]
