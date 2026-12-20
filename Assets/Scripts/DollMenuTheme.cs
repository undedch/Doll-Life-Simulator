using UnityEngine;
public static class DollMenuTheme {
 public static readonly Color Cyan=new Color(.58f,.93f,.97f,1);
 public static readonly Color Panel=new Color(.015f,.045f,.065f,.28f);
 public static readonly Color Button=new Color(.015f,.045f,.065f,.18f);
 public static Color Ink(float alpha){var c=Cyan;c.a=alpha;return c;}
}
