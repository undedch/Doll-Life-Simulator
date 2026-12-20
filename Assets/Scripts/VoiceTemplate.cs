using System;
using UnityEngine;

internal static class VoiceTemplate {
 const int Bands=20, Hop=320, N=512;
 static readonly float[] window=new float[N],cos=new float[N],sin=new float[N];
 static readonly float[] mel=new float[N/2];
 static VoiceTemplate(){
  for(int i=0;i<N;i++){
   float a=2*Mathf.PI*i/N;
   window[i]=.5f-.5f*Mathf.Cos(a);cos[i]=Mathf.Cos(a);sin[i]=-Mathf.Sin(a);
   if(i<N/2)mel[i]=(Bands+1)*Mathf.Log((700+i*16000f/N)/780)/Mathf.Log(7200f/780);
  }
 }
 internal static float[][] Encode(float[] pcm){
  int frames=pcm.Length/Hop;
  if(frames<10)return null;
  var energy=new float[frames];float peak=0;
  for(int i=0;i<frames;i++){
   for(int j=i*Hop;j<(i+1)*Hop;j++)energy[i]+=pcm[j]*pcm[j];
   peak=Math.Max(peak,energy[i]);
  }
  if(peak<.00032f)return null;
  int start=Array.FindIndex(energy,x=>x>peak*.008f),end=Array.FindLastIndex(energy,x=>x>peak*.008f);
  if(end-start<9)return null;
  var output=new float[end-start+1][];
  var re=new float[N];var im=new float[N];
  for(int t=start;t<=end;t++){
   var f=output[t-start]=new float[Bands+1];
   f[Bands]=Mathf.Clamp(Mathf.Log(energy[t]/peak+.001f),-6,0)*.08f;
   if(energy[t]<peak*.001f)continue;
   for(int i=0,k=0;i<N;i++){
    int j=t*Hop+i-96;
    re[k]=j>0&&j<pcm.Length?(pcm[j]-.96f*pcm[j-1])*window[i]:0;im[k]=0;
    int bit=N/2;while(bit>0&&(k&bit)!=0){k^=bit;bit>>=1;}k^=bit;
   }
   for(int span=1;span<N;span*=2)
    for(int i=0;i<N;i+=span*2)
     for(int j=0;j<span;j++){
      int a=i+j,b=a+span,q=j*N/(2*span);
      float r=re[b]*cos[q]-im[b]*sin[q],s=im[b]*cos[q]+re[b]*sin[q];
      re[b]=re[a]-r;im[b]=im[a]-s;re[a]+=r;im[a]+=s;
     }
   for(int j=3;j<N/2&&mel[j]<Bands+1;j++){
    int k=(int)mel[j];float u=mel[j]-k,p=re[j]*re[j]+im[j]*im[j];
    if(k>0)f[k-1]+=p*(1-u);
    if(k<Bands)f[k]+=p*u;
   }
   float mean=0,norm=0;
   for(int j=0;j<Bands;j++){f[j]=Mathf.Log(f[j]+peak*.0001f);mean+=f[j]/Bands;}
   for(int j=0;j<Bands;j++){f[j]-=mean;norm+=f[j]*f[j];}
   norm=Mathf.Sqrt(norm+.0001f);
   for(int j=0;j<Bands;j++)f[j]/=norm;
  }
  return output;
 }

 internal static float Distance(float[][] a,float[][] b){
  if(a==null||b==null||a.Length>b.Length*1.65f||b.Length>a.Length*1.65f)return 1;
  int n=a.Length,m=b.Length,band=4+m/5;
  var prev=new float[m+1];var next=new float[m+1];
  Array.Fill(prev,float.PositiveInfinity);prev[0]=0;
  for(int i=1;i<=n;i++){
   Array.Fill(next,float.PositiveInfinity);
   for(int j=Math.Max(1,i*m/n-band);j<=Math.Min(m,i*m/n+band);j++){
    float cost=0;
    for(int k=0;k<=Bands;k++){float d=a[i-1][k]-b[j-1][k];cost+=d*d;}
    next[j]=Math.Min(prev[j-1]+cost,Math.Min(prev[j],next[j-1])+.05f+cost*.5f);
   }
   (prev,next)=(next,prev);
  }
  return prev[m]/(n+m);
 }
}
