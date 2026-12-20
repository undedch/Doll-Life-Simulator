using UnityEngine;
public static class DollContourProfile {
 public static void Configure(Material material){if(!material)return;bool body=material.shader.name=="DollLife/Recovered Character Body",hair=material.shader.name=="DollLife/Recovered Character Hair";if(!body&&!hair)return;

 material.SetColor("_RecoveredOutlineColor",(body?new Color(.046f,.039f,.058f,1):new Color(.24f,.205f,.23f,1)).gamma);material.SetFloat("_RecoveredOutlineWidth",body?.9f:.5f);material.SetColor("_DollContourColor",new Color(.03f,.025f,.044f,1).gamma);material.SetFloat("_DollContourStrength",0);}
}

