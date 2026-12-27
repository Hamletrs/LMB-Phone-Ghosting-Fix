#define WIN32_LEAN_AND_MEAN
#include <windows.h>
// Process-local RR preset request. LMB reads it at upscaler setup.
BOOL WINAPI DllMain(HINSTANCE self,DWORD why,LPVOID){
 if(why!=DLL_PROCESS_ATTACH) return TRUE;
 WCHAR path[MAX_PATH]={};
 DWORD n=GetModuleFileNameW(self,path,MAX_PATH);
 if(!n || n>=MAX_PATH-10) return TRUE;
 lstrcpyW(path+n,L".enable");
 DWORD a=GetFileAttributesW(path);
 if(a==INVALID_FILE_ATTRIBUTES || (a&(FILE_ATTRIBUTE_DIRECTORY|FILE_ATTRIBUTE_REPARSE_POINT))) return TRUE;
 if(!GetModuleHandleW(L"larp.exe")) return TRUE;
 if(!SetEnvironmentVariableW(L"LARP_DLSS_RR_PRESET",L"f")) return TRUE;
 SetEnvironmentVariableW(L"LARP_RR_PRESET",L"f");
 return TRUE;
}
