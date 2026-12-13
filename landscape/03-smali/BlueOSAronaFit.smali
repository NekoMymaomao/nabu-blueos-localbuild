.class public final Lorg/blueos/arona/BlueOSAronaFit;
.super Ljava/lang/Object;
.source "BlueOSAronaFit.smali"


# 横屏/平板适配开关，Secure 键：
#   blueos_arona_fit = 0  自动（默认）：平板居中；平板竖持 lobby 再缩 2/3
#                    = 1  关闭：完全保持竖屏手机原值（回归用）
#                    = 2  只居中
#                    = 3  居中 + lobby 缩 2/3（竖屏手机也能强制验证）
.field private static final KEY:Ljava/lang/String; = "blueos_arona_fit"

.field private static final MODE_AUTO:I = 0x0

.field private static final MODE_OFF:I = 0x1

.field private static final MODE_CENTER:I = 0x2

.field private static final MODE_CENTER_SCALE:I = 0x3

.field private static final LOBBY_SCALE:F = 0.6666667f

.field private static final TABLET_SWDP:I = 0x258


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static center(Landroid/view/View;)Z
    .locals 2

    invoke-static {p0}, Lorg/blueos/arona/BlueOSAronaFit;->mode(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    invoke-static {p0}, Lorg/blueos/arona/BlueOSAronaFit;->tablet(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method private static tablet(Landroid/view/View;)Z
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v1, 0x258

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static mode(Landroid/view/View;)I
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "blueos_arona_fit"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static scale(Landroid/view/View;)F
    .locals 2

    invoke-static {p0}, Lorg/blueos/arona/BlueOSAronaFit;->mode(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    :cond_0
    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    const v0, 0x3f2aaaab    # 0.6666667f

    return v0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    :cond_2
    invoke-static {p0}, Lorg/blueos/arona/BlueOSAronaFit;->tabletPortrait(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, 0x3f2aaaab    # 0.6666667f

    return v0

    :cond_3
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method private static tabletPortrait(Landroid/view/View;)Z
    .locals 3

    invoke-static {p0}, Lorg/blueos/arona/BlueOSAronaFit;->tablet(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
