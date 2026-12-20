using System.IO;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

[InitializeOnLoad]
internal static class ParkWorkspace
{
    const string Park = "Assets/Scenes/DollPark.unity";
    const string Marker = "Library/DollParkOpened";

    static ParkWorkspace()
    {
        if (!Application.isBatchMode && !File.Exists(Marker))
            EditorApplication.delayCall += FirstOpen;
    }

    static void FirstOpen()
    {
        if (EditorApplication.isPlayingOrWillChangePlaymode || SceneManager.sceneCount != 1) return;
        var scene = SceneManager.GetActiveScene();
        if (!scene.IsValid() || !scene.isLoaded || scene.isDirty) return;
        if (scene.path == Park || (scene.path.Length == 0 && scene.rootCount <= 2))
            OpenPark();
        File.WriteAllText(Marker, Park);
    }

    [MenuItem("Doll Life/Open Shiba Park")]
    static void OpenPark()
    {
        if (EditorApplication.isPlayingOrWillChangePlaymode) return;
        if (SceneManager.GetActiveScene().path != Park)
        {
            if (!EditorSceneManager.SaveCurrentModifiedScenesIfUserWantsTo()) return;
            EditorSceneManager.OpenScene(Park);
        }
        EditorApplication.delayCall += FrameDoll;
    }

    [MenuItem("Doll Life/Frame Doll")]
    static void FrameDoll()
    {
        var life = Object.FindFirstObjectByType<DollLife>();
        if (!life || !life.doll) return;
        var sceneView = SceneView.lastActiveSceneView ?? EditorWindow.GetWindow<SceneView>();
        var center = life.doll.position + Vector3.up * 0.85f;
        var rotation = Quaternion.LookRotation(-life.doll.forward - Vector3.up * 0.12f, Vector3.up);
        sceneView.LookAt(center, rotation, 1.7f, false, true);
        sceneView.Repaint();
    }
}
