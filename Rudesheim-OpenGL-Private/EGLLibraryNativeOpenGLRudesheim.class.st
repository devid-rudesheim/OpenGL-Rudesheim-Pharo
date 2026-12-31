Class {
	#name : 'EGLLibraryNativeOpenGLRudesheim',
	#superclass : 'FFILibrary',
	#category : 'Rudesheim-OpenGL-Private-Native',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Native'
}

{ #category : 'accessing' }
EGLLibraryNativeOpenGLRudesheim >> unixLibraryName [
	^ 'libEGL.so.1'.
]
