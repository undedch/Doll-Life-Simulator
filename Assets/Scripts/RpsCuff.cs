using System.Collections.Generic;
using UnityEngine;

static class RpsCuff {
    public static Mesh Create(SkinnedMeshRenderer skin, Transform elbow, Transform wrist) {
        var source=skin.sharedMesh;
        if (!source || !source.isReadable || source.name!="DefaultBody") return null;
        int arm=System.Array.IndexOf(skin.bones,elbow), hand=System.Array.IndexOf(skin.bones,wrist);
        if(arm<0 || hand<0) return null;
        var bind=source.bindposes;
        Vector3 start=bind[arm].inverse.MultiplyPoint3x4(Vector3.zero);
        Vector3 axis=bind[hand].inverse.MultiplyPoint3x4(Vector3.zero)-start;
        if(axis.sqrMagnitude<.001f) return null;
        var points=source.vertices;
        var triangles=source.GetTriangles(0);
        var parent=new int[points.Length];
        var seams=new Dictionary<Vector3,int>();
        for(int i=0;i<points.Length;i++){
            if(!seams.TryGetValue(points[i],out int first)) seams[points[i]]=first=i;
            parent[i]=first;
        }
        int Root(int i){
            while(parent[i]!=i){parent[i]=parent[parent[i]];i=parent[i];}
            return i;
        }
        for(int i=0;i<triangles.Length;i+=3){
            int r=Root(triangles[i]);
            parent[Root(triangles[i+1])]=r;
            parent[Root(triangles[i+2])]=r;
        }

        int coat=Root(0);
        var delta=new Vector3[points.Length];
        for(int i=0;i<points.Length;i++){
            if(Root(i)!=coat) continue;
            Vector3 point=points[i];
            bool mirror=point.x*start.x<0;
            if(mirror)point.x=-point.x;
            float along=Vector3.Dot(point-start,axis)/axis.sqrMagnitude;
            if((point-start-axis*along).sqrMagnitude>.15f*.15f) continue;
            delta[i]=-axis.normalized*.043f*Mathf.SmoothStep(0,1,Mathf.InverseLerp(.15f,.92f,along));
            if(mirror)delta[i].x=-delta[i].x;
        }
        var mesh=Object.Instantiate(source);
        mesh.AddBlendShapeFrame("Raised hand cuff",100,delta,null,null);
        return mesh;
    }
}
