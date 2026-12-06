param(
  [Parameter(Mandatory=$true)][string]$SourceSvg,
  [Parameter(Mandatory=$true)][string]$OutputPng,
  [Parameter(Mandatory=$true)][int]$Width,
  [Parameter(Mandatory=$true)][int]$Height,
  [string]$Background = 'transparent'
)

Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase
Add-Type -AssemblyName System.Xaml

Add-Type -TypeDefinition @'
using System;
using System.Globalization;
using System.IO;
using System.Text.RegularExpressions;
using System.Windows;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Xml;

public static class WesleySvgRasterizer {
  static Brush BrushOf(string value) {
    if (String.IsNullOrWhiteSpace(value) || value == "none") return null;
    return new SolidColorBrush((Color)ColorConverter.ConvertFromString(value));
  }
  static double Num(XmlElement e, string key, double fallback=0) {
    double n; return Double.TryParse(e.GetAttribute(key), NumberStyles.Float, CultureInfo.InvariantCulture, out n) ? n : fallback;
  }
  static string Attr(XmlElement e, string key, string fallback="") { return e.HasAttribute(key) ? e.GetAttribute(key) : fallback; }
  static Transform GroupTransform(string value) {
    if (String.IsNullOrWhiteSpace(value)) return Transform.Identity;
    double tx=0, ty=0, sx=1, sy=1;
    var t = Regex.Match(value, @"translate\(\s*([-+0-9.eE]+)(?:[ ,]+([-+0-9.eE]+))?\s*\)");
    if (t.Success) { tx=Double.Parse(t.Groups[1].Value, CultureInfo.InvariantCulture); if(t.Groups[2].Success) ty=Double.Parse(t.Groups[2].Value, CultureInfo.InvariantCulture); }
    var s = Regex.Match(value, @"scale\(\s*([-+0-9.eE]+)(?:[ ,]+([-+0-9.eE]+))?\s*\)");
    if (s.Success) { sx=Double.Parse(s.Groups[1].Value, CultureInfo.InvariantCulture); sy=s.Groups[2].Success ? Double.Parse(s.Groups[2].Value, CultureInfo.InvariantCulture) : sx; }
    return new MatrixTransform(new Matrix(sx,0,0,sy,tx,ty));
  }
  static void Draw(XmlElement e, DrawingContext dc) {
    string name=e.LocalName;
    if (name == "g") {
      dc.PushTransform(GroupTransform(Attr(e,"transform")));
      foreach(XmlNode n in e.ChildNodes) { XmlElement child=n as XmlElement; if(child!=null) Draw(child,dc); }
      dc.Pop(); return;
    }
    Brush fill=BrushOf(Attr(e,"fill","black"));
    Brush stroke=BrushOf(Attr(e,"stroke"));
    Pen pen=null;
    if(stroke!=null) {
      pen=new Pen(stroke,Num(e,"stroke-width",1));
      if(Attr(e,"stroke-linecap")=="round") { pen.StartLineCap=PenLineCap.Round; pen.EndLineCap=PenLineCap.Round; }
      if(Attr(e,"stroke-linejoin")=="round") pen.LineJoin=PenLineJoin.Round;
      pen.Freeze();
    }
    if(name=="path") {
      var geo=Geometry.Parse(Attr(e,"d"));
      PathGeometry pg=geo as PathGeometry; if(Attr(e,"fill-rule")=="evenodd" && pg!=null) pg.FillRule=FillRule.EvenOdd;
      dc.DrawGeometry(fill,pen,geo); return;
    }
    if(name=="rect") {
      var r=new Rect(Num(e,"x"),Num(e,"y"),Num(e,"width"),Num(e,"height"));
      double rx=Num(e,"rx"), ry=Num(e,"ry",rx);
      dc.DrawRoundedRectangle(fill,pen,r,rx,ry); return;
    }
    if(name=="line") { dc.DrawLine(pen,new Point(Num(e,"x1"),Num(e,"y1")),new Point(Num(e,"x2"),Num(e,"y2"))); return; }
    if(name=="text") {
      string family=Attr(e,"font-family","Segoe UI").Split(',')[0].Trim().Trim('"','\'');
      string weight=Attr(e,"font-weight","400");
      FontWeight fw=(weight=="600"||weight=="semibold")?FontWeights.SemiBold:(weight=="700"||weight=="bold")?FontWeights.Bold:FontWeights.Normal;
      var typeface=new Typeface(new FontFamily(family),FontStyles.Normal,fw,FontStretches.Normal);
      string content=e.InnerText;
      var ft=new FormattedText(content,CultureInfo.GetCultureInfo("en-US"),FlowDirection.LeftToRight,typeface,Num(e,"font-size",12),fill,1.0);
      double x=Num(e,"x"), y=Num(e,"y");
      if(Attr(e,"text-anchor")=="middle") x-=ft.Width/2;
      dc.DrawText(ft,new Point(x,y-ft.Baseline)); return;
    }
    foreach(XmlNode n in e.ChildNodes) { XmlElement child=n as XmlElement; if(child!=null) Draw(child,dc); }
  }
  public static void Render(string input,string output,int width,int height,string background) {
    var xml=new XmlDocument(); xml.Load(input); var root=xml.DocumentElement;
    var vb=Attr(root,"viewBox").Split(new[]{' ',','},StringSplitOptions.RemoveEmptyEntries);
    double vx=Double.Parse(vb[0],CultureInfo.InvariantCulture), vy=Double.Parse(vb[1],CultureInfo.InvariantCulture);
    double vw=Double.Parse(vb[2],CultureInfo.InvariantCulture), vh=Double.Parse(vb[3],CultureInfo.InvariantCulture);
    double scale=Math.Min(width/vw,height/vh), ox=(width-vw*scale)/2-vx*scale, oy=(height-vh*scale)/2-vy*scale;
    var visual=new DrawingVisual();
    using(var dc=visual.RenderOpen()) {
      if(!String.IsNullOrWhiteSpace(background) && background!="transparent") dc.DrawRectangle(BrushOf(background),null,new Rect(0,0,width,height));
      dc.PushTransform(new MatrixTransform(new Matrix(scale,0,0,scale,ox,oy)));
      foreach(XmlNode n in root.ChildNodes) { XmlElement child=n as XmlElement; if(child!=null) Draw(child,dc); }
      dc.Pop();
    }
    var bmp=new RenderTargetBitmap(width,height,96,96,PixelFormats.Pbgra32); bmp.Render(visual);
    var encoder=new PngBitmapEncoder(); encoder.Frames.Add(BitmapFrame.Create(bmp));
    using(var stream=File.Create(output)) encoder.Save(stream);
  }
}
'@ -ReferencedAssemblies @('PresentationCore','PresentationFramework','WindowsBase','System.Xaml','System.Xml')

$ErrorActionPreference='Stop'
$src=(Resolve-Path -LiteralPath $SourceSvg).Path
$dest=[System.IO.Path]::GetFullPath($OutputPng)
New-Item -ItemType Directory -Path (Split-Path -Parent $dest) -Force | Out-Null
[WesleySvgRasterizer]::Render($src,$dest,$Width,$Height,$Background)
