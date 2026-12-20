using UnityEngine;
using System.Collections.Generic;

[DefaultExecutionOrder(240)]
public sealed class DollHems : MonoBehaviour
{
    public DollLife sim;
    sealed class Panel
    {
        public Transform joint;
        public Panel inner;
        public Quaternion rotation;
        public Vector3 radial, originalPosition, basePoint;
        public float clearance;
        public bool outer;
        public float weight;
    }
    readonly List<Panel> panels = new List<Panel>();
    public float PeakDressPush { get; private set; }
    public float PeakBlousePush { get; private set; }
    Transform hips;


    bool applied;
    Vector3 previous, swing, swingSpeed;
    float flare, flareSpeed;
    public float Flare => flare;

    public void Restore()
    {
        if (!applied) return;
        foreach (var p in panels)
            if (p.joint) { p.joint.localPosition = p.originalPosition; p.joint.localRotation = p.rotation; }
        applied = false;
    }
    void OnDisable() { Restore(); hips = null; }
    void Bind(DollMotion motion)
    {
        panels.Clear();
        hips = motion.hips;
        previous = hips.position;
        foreach (var t in motion.bones)
        {
            string n = t.name;
            bool outer = n.StartsWith("Bone_Out_Skirt_");
            if (!outer && !n.StartsWith("Bone_Skirt_")) continue;
            if (!n.EndsWith("_00") && !n.EndsWith("_01") && !n.EndsWith("_02")) continue;
            Vector3 dir = Vector3.ProjectOnPlane(t.position - hips.position, Vector3.up);
            panels.Add(new Panel { joint=t, outer=outer,
                radial=sim.doll.InverseTransformDirection(dir.normalized),
                weight=n.EndsWith("_00") ? 1 : n.EndsWith("_01") ? .72f : .28f });
        }
        panels.Sort((a,b) => b.weight.CompareTo(a.weight));
        foreach (var p in panels)
        {
            if (!p.outer) continue;
            string name = p.joint.name.Replace("Bone_Out_", "Bone_");
            p.inner = panels.Find(q => q.joint.name == name);
        }
    }

    void LateUpdate()
    {
        if (!sim || !sim.motion || !sim.motion.hips) return;
        var m = sim.motion;
        if (hips != m.hips) Bind(m);

        if (sim.park && sim.park.Seated)
        {
            idleFit=0;
            previous = hips.position;
            swing = swingSpeed = Vector3.zero;
            flare = flareSpeed = 0;
            foreach (var p in panels) p.clearance = 0;

            return;
        }
        bool active = sim.handling && sim.handling.IsInMotion && m.HasLegBones;
        float dt = Mathf.Min(Time.deltaTime, .05f);
        Vector3 delta = hips.position - previous;
        previous = hips.position;
        Vector3 speed = Time.deltaTime > 0 && delta.sqrMagnitude < 1 ? delta / Time.deltaTime : Vector3.zero;

        float air = sim.handling && sim.handling.Falling ? Mathf.Clamp01((-speed.y - .15f)/4f) : 0;
        var trail = Vector3.ClampMagnitude(-Vector3.ProjectOnPlane(speed, Vector3.up)*.026f,.065f);
        int steps = Mathf.Max(1, Mathf.CeilToInt(dt*120));
        float h = dt/steps;
        for (int i=0; i<steps; i++)
        {
            swingSpeed += ((trail-swing)*175 - swingSpeed*14)*h;
            swing += swingSpeed*h;
            flareSpeed += ((air-flare)*250 - flareSpeed*20)*h;
            flare += flareSpeed*h;
        }
        foreach (var p in panels)
        {
            p.rotation = p.joint.localRotation;
            p.originalPosition = p.joint.localPosition;
            p.basePoint = p.joint.position;
        }

        for (int layer = 0; layer < 2; layer++)
        foreach (var p in panels)
        {
            if (p.outer != (layer == 1)) continue;
            Vector3 normal = sim.doll.TransformDirection(p.radial);
            if (p.weight == 1)
            {
                float angle = 0;
                if (active)
                {
                    Vector3 thigh = Vector3.Dot(normal,sim.doll.right) > 0 ?
                        m.rightCalf.position-m.rightThigh.position : m.leftCalf.position-m.leftThigh.position;
                    float flex = Mathf.Atan2(Vector3.Dot(thigh,normal),-thigh.y)*Mathf.Rad2Deg;
                    angle = Mathf.Max(0, flex - Mathf.Lerp(15, 6, Mathf.Clamp01(flare)));
                }
                angle = Mathf.Clamp(angle,0,42);
                p.clearance = Mathf.Max(angle-2,Mathf.Lerp(p.clearance,angle,1-Mathf.Exp(-16*dt)));
                p.joint.rotation = Quaternion.AngleAxis(p.clearance, Vector3.Cross(Vector3.down,normal))*p.joint.rotation;
                continue;
            }

            Vector3 sway = swing - normal * Mathf.Min(0,Vector3.Dot(swing,normal));
            float degrees = Mathf.Min(10, sway.magnitude * 165) * p.weight * (p.outer ? 1 : .68f);
            if (degrees > .001f)
                p.joint.rotation = Quaternion.AngleAxis(degrees, Vector3.Cross(Vector3.down,sway))*p.joint.rotation;
            float needed = 0;
            if (active && !p.outer)
            {
                float falling = Mathf.Clamp01(flare);
                needed = Mathf.Max(ThighPush(p.basePoint, normal, m.leftThigh, m.leftCalf, falling),
                                   ThighPush(p.basePoint, normal, m.rightThigh, m.rightCalf, falling));
            }
            else if (p.inner != null)
            {
                float gap = Mathf.Max(0, Vector3.Dot(p.basePoint - p.inner.basePoint, normal) - .009f);
                needed = Vector3.Dot(p.inner.joint.position - p.inner.basePoint, normal) - gap;
            }

            bool upper = p.weight > .5f;
            float contact = Mathf.Clamp(needed, 0, upper ? .095f : .175f);
            needed = contact;

            float rate = needed > p.clearance ? (p.outer ? 28 : 36) : 12;
            p.clearance = Mathf.Lerp(p.clearance, needed, 1 - Mathf.Exp(-rate * dt));

            p.clearance = Mathf.Max(p.clearance, contact - .006f);
            if (p.clearance < .0001f) p.clearance = 0;
            if (p.clearance == 0) continue;
            float inherited = Vector3.Dot(p.joint.position - p.basePoint, normal);
            p.joint.position += normal * Mathf.Max(0, p.clearance - inherited);
            if (p.outer) PeakBlousePush = Mathf.Max(PeakBlousePush, p.clearance);
            else PeakDressPush = Mathf.Max(PeakDressPush, p.clearance);
        }
        bool standing = sim.state.outfit==0 && !active && !sim.rps.Active && !sim.patting.IsActive;
        idleFit = Mathf.MoveTowards(idleFit, standing ? (1-m.WalkBlend)*(1-m.PettingBlend) : 0, dt*6);
        FitIdleBack(idleFit);
        applied = true;
    }

    float idleFit;
    internal float IdleFit => idleFit;
    internal void FitIdleBack(float amount)
    {
        if (amount<=0) return;
        foreach(var p in panels)
        {
            if(!p.outer || p.weight==1 || !p.joint.name.StartsWith("Bone_Out_Skirt_B"))continue;
            float inset=p.weight>.5f?.004f:.005f;
            p.joint.position+=sim.doll.forward*(inset*amount);
        }
    }

    static float ThighPush(Vector3 point, Vector3 normal, Transform hip, Transform knee, float falling)
    {
        Vector3 axis = knee.position - hip.position;
        float height = Mathf.Max(.08f, -axis.y);
        float u = Mathf.Clamp01((hip.position.y - point.y) / height);
        float slope = Mathf.Clamp(Vector3.Dot(axis, normal)/height, -1, 1);
        float radius = Mathf.Lerp(.093f, .078f, u);
        Vector3 offset = hip.position + axis*u - point;
        float along = Vector3.Dot(offset,normal);
        float envelope = along + radius * Mathf.Sqrt(1 + slope*slope) + .009f;


        float lateral = (offset - normal*along).magnitude;
        float overlap = Mathf.Sqrt(Mathf.Max(0, radius*radius - lateral*lateral));
        float local = Mathf.Max(0, along + overlap - .032f) * Mathf.SmoothStep(0,1,overlap/.035f);
        return Mathf.Lerp(local,envelope,falling);
    }
}