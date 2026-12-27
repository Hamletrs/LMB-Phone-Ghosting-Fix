#include <initializer_list>
#include <windows.h>
#include <stdio.h>
int main(int argc,char** argv){
 if(argc!=2)return 10;
 SetEnvironmentVariableW(L"LARP_RR_PRESET",L"e");
 SetEnvironmentVariableW(L"LARP_DLSS_RR_PRESET",L"e");
 if(!LoadLibraryW(L".\\LMBPhoneRR.dll"))return 11;
 for(auto key:{L"LARP_DLSS_RR_PRESET",L"LARP_RR_PRESET"}){
  wchar_t buf[8]={};
  if(GetEnvironmentVariableW(key,buf,8)!=1 || buf[0]!=argv[1][0])return 12;
 }
 puts("PASS"); return 0;
}
