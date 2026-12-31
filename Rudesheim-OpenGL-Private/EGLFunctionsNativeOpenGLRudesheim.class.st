Class {
	#name : 'EGLFunctionsNativeOpenGLRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-OpenGL-Private-Native',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Native'
}

{ #category : 'invoking' }
EGLFunctionsNativeOpenGLRudesheim class >> bindAPI: anApiInteger [
	^ self
		ffiCall:	#( uint eglBindAPI #(uint anApiInteger) ).
]

{ #category : 'invoking' }
EGLFunctionsNativeOpenGLRudesheim class >> chooseConfig: aDisplayExternalAddress
attributes: anAttributeByteArray
config: aConfigByteArray
size: aSizeInteger
count: aCountByteArray [
	^ self
		ffiCall:	#( uint eglChooseConfig #(void #* aDisplayExternalAddress #, void #* anAttributeByteArray #, void #* aConfigByteArray #, int aSizeInteger #, void #* aCountByteArray) ).
]

{ #category : 'invoking' }
EGLFunctionsNativeOpenGLRudesheim class >> createContext: aDisplayExternalAddress
config: aConfigExternalAddress
share: aShareExternalAddress
attributes: anAttributeExternalAddress [
	^ self
		ffiCall:	#( void #* eglCreateContext #(void #* aDisplayExternalAddress #, void #* aConfigExternalAddress #, void #* aShareExternalAddress #, void #* anAttributeExternalAddress) ).
]

{ #category : 'invoking' }
EGLFunctionsNativeOpenGLRudesheim class >> currentContext [
	^ self
		ffiCall:	#( void #* eglGetCurrentContext #() ).
]

{ #category : 'invoking' }
EGLFunctionsNativeOpenGLRudesheim class >> destroyContext: aDisplayExternalAddress
context: aHandleExternalAddress [
	^ self
		ffiCall:	#( uint eglDestroyContext #(void #* aDisplayExternalAddress #, void #* aHandleExternalAddress) ).
]

{ #category : 'invoking' }
EGLFunctionsNativeOpenGLRudesheim class >> error [
	^ self
		ffiCall:	#( int eglGetError #() ).
]

{ #category : 'accessing' }
EGLFunctionsNativeOpenGLRudesheim class >> ffiLibrary [
	^ Rudesheim OpenGL Native EGLLibrary.
]

{ #category : 'invoking' }
EGLFunctionsNativeOpenGLRudesheim class >> initialize: aDisplayExternalAddress
major: aMajorExternalAddress
minor: aMinorExternalAddress [
	^ self
		ffiCall:	#( uint eglInitialize #(void #* aDisplayExternalAddress #, void #* aMajorExternalAddress #, void #* aMinorExternalAddress) ).
]

{ #category : 'invoking' }
EGLFunctionsNativeOpenGLRudesheim class >> makeCurrent: aDisplayExternalAddress
draw: aDrawExternalAddress
read: aReadExternalAddress
context: aHandleExternalAddress [
	^ self
		ffiCall:	#( uint eglMakeCurrent #(void #* aDisplayExternalAddress #, void #* aDrawExternalAddress #, void #* aReadExternalAddress #, void #* aHandleExternalAddress) ).
]

{ #category : 'invoking' }
EGLFunctionsNativeOpenGLRudesheim class >> platformDisplay: aPlatformInteger
native: aNativeExternalAddress
attributes: anAttributeExternalAddress [
	^ self
		ffiCall:	#( void #* eglGetPlatformDisplay #(uint aPlatformInteger #, void #* aNativeExternalAddress #, void #* anAttributeExternalAddress) ).
]
