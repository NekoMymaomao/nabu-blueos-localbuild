.class public final Lcom/android/systemui/blueos/lockscreen/AronaHost;
.super Landroid/widget/FrameLayout;
.source "go/retraceme 547b0b6575746d22b763752cc4d7c03ae12b588fa833045639a74d6bd68670f7"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# instance fields
.field public anim:Landroid/animation/ValueAnimator;

.field public arona:Lorg/blueos/arona/AronaView;

.field public awake:Z

.field public battery:Lcom/android/systemui/blueos/lockscreen/AronaHost$battery$1;

.field public batteryFirst:Z

.field public chipLayer:Landroid/widget/FrameLayout;

.field public clock:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

.field public cr:Landroid/content/ContentResolver;

.field public dozeAnim:Landroid/animation/ValueAnimator;

.field public dozeShown:Ljava/lang/Boolean;

.field public dozing:Z

.field public dp:F

.field public fingerprint:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

.field public front:Z

.field public frontGesture:Z

.field public full:Z

.field public handler:Landroid/os/Handler;

.field public lastGreeting:J

.field public level:I

.field public lobby:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

.field public lowSaid:Z

.field public motion:Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;

.field public notifs:Landroid/view/View;

.field public notifsHidden:Z

.field public pending:Lorg/blueos/arona/AronaReplies$Kind;

.field public pendingAt:J

.field public plugged:Z

.field public preDraw:Lcom/android/systemui/blueos/lockscreen/AronaHost$preDraw$1;

.field public protection:Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;

.field public quick:Lkotlin/collections/ArrayDeque;

.field public shadeLocked:Z

.field public showing:Z

.field public shown:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

.field public shrink:Lcom/android/systemui/blueos/lockscreen/AronaHost$onFall$1;

.field public topBlockAt:J

.field public touch:Lorg/blueos/arona/AronaTouch;

.field public touches:I

.field public unGaze:Lorg/blueos/arona/AronaGaze$$ExternalSyntheticLambda0;

.field public unobserve:Lorg/blueos/arona/BlueOSSettings$$ExternalSyntheticLambda0;


# direct methods
.method public static final access$react(Lcom/android/systemui/blueos/lockscreen/AronaHost;Lorg/blueos/arona/AronaReplies$Kind;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    invoke-static {v0, p2}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v0, "blueos_arona_show"

    invoke-static {p2, v0}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->canTalk()Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->pending:Lorg/blueos/arona/AronaReplies$Kind;

    iget-object p2, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemui/blueos/lockscreen/AronaHost$react$1;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/blueos/lockscreen/AronaHost$react$1;-><init>(I)V

    iput-object p0, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost$react$1;->this$0:Lcom/android/systemui/blueos/lockscreen/AronaHost;

    iput-object p1, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost$react$1;->$kind:Ljava/lang/Object;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    const-wide/16 p0, 0x258

    invoke-virtual {p2, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    iput-object p1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->pending:Lorg/blueos/arona/AronaReplies$Kind;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->pendingAt:J

    :cond_2
    :goto_0
    return-void
.end method

.method public static final avoidRects$add([I[ILjava/util/List;Landroid/view/View;FF)V
    .locals 2

    invoke-virtual {p3, p0}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v0, 0x0

    aget v1, p0, v0

    aget v0, p1, v0

    sub-int/2addr v1, v0

    int-to-float v0, v1

    const/4 v1, 0x1

    aget p0, p0, v1

    aget p1, p1, v1

    sub-int/2addr p0, p1

    int-to-float p0, p0

    new-instance p1, Landroid/graphics/RectF;

    sub-float p5, p0, p5

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result p3

    int-to-float p3, p3

    add-float/2addr p3, v0

    add-float/2addr p0, p4

    invoke-direct {p1, v0, p5, p3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {p2, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final applyFront()V
    .locals 4

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_3

    :cond_1
    iget-boolean v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->front:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getRootView()Landroid/view/View;

    move-result-object v1

    const v3, 0x7f0a0467

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    move v2, v3

    :cond_2
    iget-boolean v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->front:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    if-nez v2, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const v2, 0x3f7d70a4    # 0.99f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_3
    move v1, v3

    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getTranslationZ()F

    move-result v2

    cmpg-float v2, v2, v1

    if-nez v2, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationZ(F)V

    :goto_2
    cmpl-float v0, v1, v3

    if-lez v0, :cond_5

    const/high16 v3, 0x40000000    # 2.0f

    :cond_5
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->chipLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getTranslationZ()F

    move-result v0

    cmpg-float v0, v0, v3

    if-nez v0, :cond_6

    :goto_3
    return-void

    :cond_6
    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->chipLayer:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v3}, Landroid/widget/FrameLayout;->setTranslationZ(F)V

    return-void
.end method

.method public final canTalk()Z
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->showing:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->awake:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->night()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final doFrame(J)V
    .locals 4

    iget-object p1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->motion:Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string p2, "blueos_inertia"

    invoke-static {p1, p2}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result p1

    iget-object p2, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    const/4 v0, 0x0

    const v1, 0x3f19999a    # 0.6f

    if-eqz p1, :cond_1

    sget v2, Lorg/blueos/arona/BlueOSMotion;->jigX:F

    mul-float/2addr v2, v1

    iget v3, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dp:F

    mul-float/2addr v2, v3

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    invoke-virtual {p2, v2}, Landroid/view/View;->setTranslationX(F)V

    iget-object p2, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    if-eqz p1, :cond_2

    sget p1, Lorg/blueos/arona/BlueOSMotion;->jigY:F

    mul-float/2addr p1, v1

    iget v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dp:F

    mul-float/2addr v0, p1

    :cond_2
    invoke-virtual {p2, v0}, Landroid/view/View;->setTranslationY(F)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method public final layoutArona(Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;)V
    .locals 4

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    iget-object v0, v0, Lorg/blueos/arona/AronaView;->viewport:Lorg/blueos/arona/AronaView$Viewport;

    iget v1, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->h:F

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v2, v1

    iget v3, v0, Lorg/blueos/arona/AronaView$Viewport;->w:F

    mul-float/2addr v2, v3

    iget v0, v0, Lorg/blueos/arona/AronaView$Viewport;->h:F

    div-float/2addr v2, v0

    float-to-int v0, v2

    iget-object v2, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget v1, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->cx:F

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    sub-float/2addr v1, v0

    float-to-int v0, v1

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget p1, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->top:F

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final lobbyNotifs()I
    .locals 2

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->showing:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->shadeLocked:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v1, "blueos_arona_show"

    invoke-static {v0, v1}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/android/systemui/blueos/lockscreen/BlueOSLockState;->lobby:Lkotlinx/coroutines/flow/StateFlowImpl;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/StateFlowImpl;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v1, "blueos_arona_mode"

    invoke-static {v0, v1}, Lorg/blueos/arona/BlueOSSettings;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v0, "blueos_arona_lobby_notifs"

    invoke-static {p0, v0}, Lorg/blueos/arona/BlueOSSettings;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final moveTo(Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;)V
    .locals 7

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->shown:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->shown:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    iput-object p1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->shown:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    iget-object v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->anim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-wide/16 v2, 0x384

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v2, Landroid/view/animation/PathInterpolator;

    const v3, 0x3f933333    # 1.15f

    const v4, 0x3ecccccd    # 0.4f

    const v5, 0x3e99999a    # 0.3f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v4, v6}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v2, Lcom/android/systemui/blueos/lockscreen/AronaHost$moveTo$1$1;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object p0, v2, Lcom/android/systemui/blueos/lockscreen/AronaHost$moveTo$1$1;->this$0:Lcom/android/systemui/blueos/lockscreen/AronaHost;

    iput-object v0, v2, Lcom/android/systemui/blueos/lockscreen/AronaHost$moveTo$1$1;->$from:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    iput-object p1, v2, Lcom/android/systemui/blueos/lockscreen/AronaHost$moveTo$1$1;->$p:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    iput-object v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->anim:Landroid/animation/ValueAnimator;

    return-void

    :cond_3
    :goto_0
    invoke-virtual {p0, p1}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->layoutArona(Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final night()Z
    .locals 2

    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v0, "blueos_arona_sleep"

    invoke-static {p0, v0}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p0

    const/16 v1, 0xb

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    const/16 v1, 0x17

    if-ge p0, v1, :cond_2

    const/4 v1, 0x7

    if-ge p0, v1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final onAttachedToWindow()V
    .locals 3

    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->preDraw:Lcom/android/systemui/blueos/lockscreen/AronaHost$preDraw$1;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->batteryFirst:Z

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->battery:Lcom/android/systemui/blueos/lockscreen/AronaHost$battery$1;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-virtual {v0, p0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->preDraw:Lcom/android/systemui/blueos/lockscreen/AronaHost$preDraw$1;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :try_start_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->battery:Lcom/android/systemui/blueos/lockscreen/AronaHost$battery$1;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->motion:Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;->invoke()Ljava/lang/Object;

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->motion:Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    new-instance p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$onFall$1;

    const/4 p2, 0x2

    invoke-direct {p1, p2}, Lcom/android/systemui/blueos/lockscreen/AronaHost$onFall$1;-><init>(I)V

    iput-object p0, p1, Lcom/android/systemui/blueos/lockscreen/AronaHost$onFall$1;->this$0:Lcom/android/systemui/blueos/lockscreen/AronaHost;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    iget-boolean v1, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    move/from16 v16, v2

    goto/16 :goto_13

    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_3

    iget-object v1, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v4, "blueos_halo_live"

    invoke-static {v1, v4}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v4, "blueos_halo_touch"

    invoke-static {v1, v4}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3ed55555

    mul-float/2addr v4, v5

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3d92c5f9

    mul-float/2addr v5, v6

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const v7, 0x3f1a12f7

    mul-float/2addr v6, v7

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v7

    int-to-float v7, v7

    const v8, 0x3de4b17e

    mul-float/2addr v7, v8

    invoke-direct {v1, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v4, -0x3e400000    # -24.0f

    iget v5, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dp:F

    mul-float/2addr v4, v5

    invoke-virtual {v1, v4, v4}, Landroid/graphics/RectF;->inset(FF)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {v1, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v0, Lcom/android/systemui/shared/clocks/view/BlueOSHaloLive;->INSTANCE:Lcom/android/systemui/shared/clocks/view/BlueOSHaloLive;

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    const/4 v0, -0x1

    goto :goto_1

    :cond_2
    move v0, v3

    :goto_1
    sget v1, Lcom/android/systemui/shared/clocks/view/BlueOSHaloLive;->swingV:F

    const/high16 v2, 0x435c0000    # 220.0f

    int-to-float v0, v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    sput v0, Lcom/android/systemui/shared/clocks/view/BlueOSHaloLive;->swingV:F

    return v3

    :cond_3
    iget-boolean v1, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->frontGesture:Z

    const/4 v4, 0x3

    if-eqz v1, :cond_7

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-ne v1, v3, :cond_4

    invoke-virtual {v0, v2}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->setFront(Z)V

    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eq v1, v3, :cond_6

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-ne v1, v4, :cond_5

    goto :goto_2

    :cond_5
    return v3

    :cond_6
    :goto_2
    iput-boolean v2, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->frontGesture:Z

    return v3

    :cond_7
    iget-object v1, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_8

    goto/16 :goto_0

    :cond_8
    invoke-static/range {p1 .. p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    iget-object v5, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v5

    int-to-float v5, v5

    neg-float v5, v5

    iget-object v6, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v6}, Landroid/view/View;->getTranslationX()F

    move-result v6

    sub-float/2addr v5, v6

    iget-object v6, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v6

    int-to-float v6, v6

    neg-float v6, v6

    iget-object v7, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v7}, Landroid/view/View;->getTranslationY()F

    move-result v7

    sub-float/2addr v6, v7

    invoke-virtual {v1, v5, v6}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    iget-object v5, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->touch:Lorg/blueos/arona/AronaTouch;

    iget-object v6, v5, Lorg/blueos/arona/AronaTouch;->touched:Lkotlin/jvm/functions/Function0;

    iget-object v7, v5, Lorg/blueos/arona/AronaTouch;->handler:Landroid/os/Handler;

    iget-object v8, v5, Lorg/blueos/arona/AronaTouch;->grab:Lcom/android/systemui/blueos/lockscreen/AronaHost$$ExternalSyntheticLambda1;

    iget v9, v5, Lorg/blueos/arona/AronaTouch;->dp:F

    iget-object v10, v5, Lorg/blueos/arona/AronaTouch;->arona:Lorg/blueos/arona/AronaView;

    iget-object v11, v5, Lorg/blueos/arona/AronaTouch;->ctx:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v12

    const/4 v13, 0x2

    if-eqz v12, :cond_16

    if-eq v12, v3, :cond_9

    if-eq v12, v13, :cond_a

    if-eq v12, v4, :cond_9

    iget-boolean v4, v5, Lorg/blueos/arona/AronaTouch;->active:Z

    goto/16 :goto_d

    :cond_9
    const-wide/16 v16, 0x12c

    goto/16 :goto_5

    :cond_a
    iget-boolean v4, v5, Lorg/blueos/arona/AronaTouch;->active:Z

    if-nez v4, :cond_b

    :goto_3
    move v4, v2

    goto/16 :goto_d

    :cond_b
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iget v6, v5, Lorg/blueos/arona/AronaTouch;->downX:F

    sub-float/2addr v4, v6

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    iget v7, v5, Lorg/blueos/arona/AronaTouch;->downY:F

    sub-float/2addr v6, v7

    iget v7, v5, Lorg/blueos/arona/AronaTouch;->moved:F

    float-to-double v11, v4

    const-wide/16 v16, 0x12c

    float-to-double v14, v6

    invoke-static {v11, v12, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    double-to-float v11, v11

    invoke-static {v7, v11}, Ljava/lang/Math;->max(FF)F

    move-result v7

    iput v7, v5, Lorg/blueos/arona/AronaTouch;->moved:F

    iget v11, v5, Lorg/blueos/arona/AronaTouch;->kind:I

    if-ne v11, v13, :cond_c

    iget-boolean v11, v5, Lorg/blueos/arona/AronaTouch;->grabbed:Z

    if-nez v11, :cond_c

    const/high16 v11, 0x40400000    # 3.0f

    mul-float/2addr v11, v9

    cmpl-float v7, v7, v11

    if-lez v7, :cond_c

    iput-boolean v3, v5, Lorg/blueos/arona/AronaTouch;->grabbed:Z

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v8, v7}, Lcom/android/systemui/blueos/lockscreen/AronaHost$$ExternalSyntheticLambda1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    iget-boolean v7, v5, Lorg/blueos/arona/AronaTouch;->grabbed:Z

    if-eqz v7, :cond_d

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    iget-wide v14, v5, Lorg/blueos/arona/AronaTouch;->downTime:J

    sub-long/2addr v11, v14

    cmp-long v7, v11, v16

    if-gez v7, :cond_d

    const/high16 v7, -0x3dc00000    # -48.0f

    mul-float/2addr v7, v9

    cmpg-float v7, v6, v7

    if-gez v7, :cond_d

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    mul-float/2addr v4, v7

    cmpl-float v4, v6, v4

    if-lez v4, :cond_d

    iput-boolean v2, v5, Lorg/blueos/arona/AronaTouch;->grabbed:Z

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v8, v4}, Lcom/android/systemui/blueos/lockscreen/AronaHost$$ExternalSyntheticLambda1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v10}, Lorg/blueos/arona/AronaView;->end()V

    iput v2, v5, Lorg/blueos/arona/AronaTouch;->kind:I

    iput-boolean v2, v5, Lorg/blueos/arona/AronaTouch;->active:Z

    goto :goto_3

    :cond_d
    iget v4, v5, Lorg/blueos/arona/AronaTouch;->kind:I

    if-eqz v4, :cond_e

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {v10, v4, v5}, Lorg/blueos/arona/AronaView;->toWorld(FF)[F

    move-result-object v4

    aget v5, v4, v2

    aget v4, v4, v3

    iput v5, v10, Lorg/blueos/arona/AronaView;->targetX:F

    iput v4, v10, Lorg/blueos/arona/AronaView;->targetY:F

    :cond_e
    :goto_4
    move v4, v3

    goto/16 :goto_d

    :goto_5
    iget-boolean v11, v5, Lorg/blueos/arona/AronaTouch;->active:Z

    if-nez v11, :cond_f

    goto/16 :goto_3

    :cond_f
    iput-boolean v2, v5, Lorg/blueos/arona/AronaTouch;->active:Z

    iget-boolean v11, v5, Lorg/blueos/arona/AronaTouch;->grabbed:Z

    if-eqz v11, :cond_10

    iput-boolean v2, v5, Lorg/blueos/arona/AronaTouch;->grabbed:Z

    sget-object v11, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v8, v11}, Lcom/android/systemui/blueos/lockscreen/AronaHost$$ExternalSyntheticLambda1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    invoke-virtual {v10}, Lorg/blueos/arona/AronaView;->end()V

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v8

    if-ne v8, v4, :cond_11

    goto :goto_4

    :cond_11
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    iget-wide v14, v5, Lorg/blueos/arona/AronaTouch;->downTime:J

    sub-long/2addr v11, v14

    cmp-long v4, v11, v16

    if-gez v4, :cond_12

    iget v4, v5, Lorg/blueos/arona/AronaTouch;->moved:F

    const/high16 v8, 0x41400000    # 12.0f

    mul-float/2addr v8, v9

    cmpg-float v4, v4, v8

    if-gez v4, :cond_12

    move v4, v3

    goto :goto_6

    :cond_12
    move v4, v2

    :goto_6
    iget v8, v5, Lorg/blueos/arona/AronaTouch;->kind:I

    if-ne v8, v13, :cond_14

    if-nez v4, :cond_14

    iget-boolean v4, v10, Lorg/blueos/arona/AronaView;->sleeping:Z

    if-eqz v4, :cond_13

    sget-object v4, Lorg/blueos/arona/AronaReplies$Kind;->SLEEP_WAKE:Lorg/blueos/arona/AronaReplies$Kind;

    invoke-static {v5, v4}, Lorg/blueos/arona/AronaTouch;->say$default(Lorg/blueos/arona/AronaTouch;Lorg/blueos/arona/AronaReplies$Kind;)V

    invoke-virtual {v10, v2}, Lorg/blueos/arona/AronaView;->setSleeping(Z)V

    new-instance v4, Lorg/blueos/arona/AronaTouch$gazeEnd$1;

    invoke-direct {v4, v3}, Lorg/blueos/arona/AronaTouch$gazeEnd$1;-><init>(I)V

    iput-object v5, v4, Lorg/blueos/arona/AronaTouch$gazeEnd$1;->this$0:Lorg/blueos/arona/AronaTouch;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    const-wide/16 v8, 0x1770

    invoke-virtual {v7, v4, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_7

    :cond_13
    sget-object v4, Lorg/blueos/arona/AronaReplies$Kind;->PAT:Lorg/blueos/arona/AronaReplies$Kind;

    invoke-static {v5, v4}, Lorg/blueos/arona/AronaTouch;->say$default(Lorg/blueos/arona/AronaTouch;Lorg/blueos/arona/AronaReplies$Kind;)V

    :goto_7
    check-cast v6, Lcom/android/systemui/blueos/lockscreen/AronaHost$touch$4;

    invoke-virtual {v6}, Lcom/android/systemui/blueos/lockscreen/AronaHost$touch$4;->invoke()Ljava/lang/Object;

    goto :goto_4

    :cond_14
    if-eqz v4, :cond_e

    iget-boolean v4, v10, Lorg/blueos/arona/AronaView;->sleeping:Z

    if-eqz v4, :cond_15

    sget-object v4, Lorg/blueos/arona/AronaReplies$Kind;->SLEEP:Lorg/blueos/arona/AronaReplies$Kind;

    goto :goto_8

    :cond_15
    sget-object v4, Lorg/blueos/arona/AronaReplies$Kind;->TAP:Lorg/blueos/arona/AronaReplies$Kind;

    :goto_8
    invoke-static {v5, v4}, Lorg/blueos/arona/AronaTouch;->say$default(Lorg/blueos/arona/AronaTouch;Lorg/blueos/arona/AronaReplies$Kind;)V

    check-cast v6, Lcom/android/systemui/blueos/lockscreen/AronaHost$touch$4;

    invoke-virtual {v6}, Lcom/android/systemui/blueos/lockscreen/AronaHost$touch$4;->invoke()Ljava/lang/Object;

    goto :goto_4

    :cond_16
    iget-object v4, v10, Lorg/blueos/arona/AronaView;->drawable:Lcom/esotericsoftware/spine/android/AndroidSkeletonDrawable;

    if-eqz v4, :cond_1e

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    iget-object v8, v10, Lorg/blueos/arona/AronaView;->drawable:Lcom/esotericsoftware/spine/android/AndroidSkeletonDrawable;

    if-eqz v8, :cond_1e

    iget-object v8, v8, Lcom/esotericsoftware/spine/android/AndroidSkeletonDrawable;->skeleton:Lcom/esotericsoftware/spine/Skeleton;

    if-nez v8, :cond_17

    goto/16 :goto_c

    :cond_17
    invoke-virtual {v10, v4, v6}, Lorg/blueos/arona/AronaView;->toWorld(FF)[F

    move-result-object v4

    iget-object v6, v10, Lorg/blueos/arona/AronaView;->character:Lorg/blueos/arona/Character;

    invoke-virtual {v6}, Lorg/blueos/arona/Character;->getHead()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Lcom/esotericsoftware/spine/Skeleton;->findBone(Ljava/lang/String;)Lcom/esotericsoftware/spine/Bone;

    move-result-object v6

    if-nez v6, :cond_18

    goto/16 :goto_c

    :cond_18
    aget v9, v4, v2

    iget v12, v6, Lcom/esotericsoftware/spine/Bone;->worldX:F

    sub-float/2addr v9, v12

    float-to-double v14, v9

    aget v9, v4, v3

    iget v12, v6, Lcom/esotericsoftware/spine/Bone;->worldY:F

    const/high16 v16, 0x428c0000    # 70.0f

    add-float v12, v12, v16

    sub-float/2addr v9, v12

    move/from16 v16, v2

    move v12, v3

    float-to-double v2, v9

    invoke-static {v14, v15, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x43960000    # 300.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_19

    goto :goto_9

    :cond_19
    aget v2, v4, v16

    iget v3, v8, Lcom/esotericsoftware/spine/Skeleton;->x:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x43660000    # 230.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1e

    aget v2, v4, v12

    iget-object v3, v10, Lorg/blueos/arona/AronaView;->character:Lorg/blueos/arona/Character;

    invoke-virtual {v3}, Lorg/blueos/arona/Character;->getFullBody()Lorg/blueos/arona/AronaView$Viewport;

    move-result-object v3

    iget v3, v3, Lorg/blueos/arona/AronaView$Viewport;->y:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1e

    aget v2, v4, v12

    iget v3, v6, Lcom/esotericsoftware/spine/Bone;->worldY:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1e

    :goto_9
    iput-boolean v12, v5, Lorg/blueos/arona/AronaTouch;->active:Z

    move/from16 v2, v16

    iput-boolean v2, v5, Lorg/blueos/arona/AronaTouch;->gazing:Z

    iput-boolean v2, v5, Lorg/blueos/arona/AronaTouch;->grabbed:Z

    iget-object v2, v5, Lorg/blueos/arona/AronaTouch;->gazeEnd:Lorg/blueos/arona/AronaTouch$gazeEnd$1;

    invoke-virtual {v7, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, v5, Lorg/blueos/arona/AronaTouch;->downX:F

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, v5, Lorg/blueos/arona/AronaTouch;->downY:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, v5, Lorg/blueos/arona/AronaTouch;->downTime:J

    const/4 v2, 0x0

    iput v2, v5, Lorg/blueos/arona/AronaTouch;->moved:F

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v10, v2, v3}, Lorg/blueos/arona/AronaView;->toWorld(FF)[F

    move-result-object v2

    const/16 v16, 0x0

    aget v3, v2, v16

    const/4 v12, 0x1

    aget v4, v2, v12

    iget-object v6, v10, Lorg/blueos/arona/AronaView;->drawable:Lcom/esotericsoftware/spine/android/AndroidSkeletonDrawable;

    if-eqz v6, :cond_1b

    iget-object v6, v6, Lcom/esotericsoftware/spine/android/AndroidSkeletonDrawable;->skeleton:Lcom/esotericsoftware/spine/Skeleton;

    if-eqz v6, :cond_1b

    const-string v7, "Touch_Point"

    invoke-virtual {v6, v7}, Lcom/esotericsoftware/spine/Skeleton;->findBone(Ljava/lang/String;)Lcom/esotericsoftware/spine/Bone;

    move-result-object v6

    if-nez v6, :cond_1a

    goto :goto_a

    :cond_1a
    iget v7, v6, Lcom/esotericsoftware/spine/Bone;->worldX:F

    sub-float/2addr v3, v7

    float-to-double v7, v3

    iget v3, v6, Lcom/esotericsoftware/spine/Bone;->worldY:F

    sub-float/2addr v4, v3

    float-to-double v3, v4

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    double-to-float v3, v3

    const/high16 v4, 0x43820000    # 260.0f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1b

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "blueos_arona_pat"

    invoke-static {v11, v3}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1b

    move v3, v13

    goto :goto_b

    :cond_1b
    :goto_a
    iget-boolean v3, v10, Lorg/blueos/arona/AronaView;->sleeping:Z

    if-nez v3, :cond_1c

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "blueos_arona_look"

    invoke-static {v11, v3}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1c

    const/4 v3, 0x1

    goto :goto_b

    :cond_1c
    const/4 v3, 0x0

    :goto_b
    iput v3, v5, Lorg/blueos/arona/AronaTouch;->kind:I

    if-eqz v3, :cond_1d

    const/16 v16, 0x0

    aget v4, v2, v16

    const/4 v12, 0x1

    aget v2, v2, v12

    invoke-virtual {v10, v3, v4, v2}, Lorg/blueos/arona/AronaView;->begin(IFF)V

    :cond_1d
    const/4 v4, 0x1

    goto :goto_d

    :cond_1e
    :goto_c
    const/4 v4, 0x0

    :goto_d
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    if-nez v4, :cond_24

    iget-boolean v1, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->front:Z

    if-eqz v1, :cond_24

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getRootView()Landroid/view/View;

    move-result-object v3

    const v5, 0x7f0a0632

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    if-nez v3, :cond_1f

    goto :goto_12

    :cond_1f
    new-array v5, v13, [I

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->getLocationInWindow([I)V

    new-array v6, v13, [I

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    const/4 v8, 0x0

    :goto_e
    if-ge v8, v7, :cond_24

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    instance-of v10, v9, Lcom/android/systemui/statusbar/notification/row/ExpandableView;

    if-eqz v10, :cond_20

    check-cast v9, Lcom/android/systemui/statusbar/notification/row/ExpandableView;

    goto :goto_f

    :cond_20
    const/4 v9, 0x0

    :goto_f
    if-nez v9, :cond_22

    :cond_21
    :goto_10
    const/4 v12, 0x1

    goto :goto_11

    :cond_22
    invoke-virtual {v9}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v10

    if-nez v10, :cond_21

    iget v10, v9, Lcom/android/systemui/statusbar/notification/row/ExpandableView;->mActualHeight:I

    if-lez v10, :cond_21

    invoke-virtual {v9}, Landroid/widget/FrameLayout;->getAlpha()F

    move-result v10

    const v11, 0x3d4ccccd    # 0.05f

    cmpg-float v10, v10, v11

    if-gez v10, :cond_23

    goto :goto_10

    :cond_23
    invoke-virtual {v9, v6}, Landroid/widget/FrameLayout;->getLocationInWindow([I)V

    const/16 v16, 0x0

    aget v10, v6, v16

    aget v11, v5, v16

    sub-int/2addr v10, v11

    int-to-float v10, v10

    const/4 v12, 0x1

    aget v11, v6, v12

    aget v13, v5, v12

    sub-int/2addr v11, v13

    int-to-float v11, v11

    cmpl-float v13, v1, v10

    if-ltz v13, :cond_21

    invoke-virtual {v9}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v13

    int-to-float v13, v13

    add-float/2addr v10, v13

    cmpg-float v10, v1, v10

    if-gez v10, :cond_21

    cmpl-float v10, v2, v11

    if-ltz v10, :cond_21

    iget v9, v9, Lcom/android/systemui/statusbar/notification/row/ExpandableView;->mActualHeight:I

    int-to-float v9, v9

    add-float/2addr v11, v9

    cmpg-float v9, v2, v11

    if-gez v9, :cond_21

    const/4 v12, 0x1

    iput-boolean v12, v0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->frontGesture:Z

    return v12

    :goto_11
    add-int/lit8 v8, v8, 0x1

    goto :goto_e

    :cond_24
    :goto_12
    return v4

    :goto_13
    return v16
.end method

.method public final setFront(Z)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->lobbyNotifs()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->front:Z

    if-ne v0, p1, :cond_1

    :goto_0
    return-void

    :cond_1
    iput-boolean p1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->front:Z

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->applyFront()V

    return-void
.end method

.method public final setLevel(I)V
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->touches:I

    :cond_0
    iput p1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->level:I

    iget-object p1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v0, "blueos_arona_mode"

    invoke-static {p1, v0}, Lorg/blueos/arona/BlueOSSettings;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->target()Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->moveTo(Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;)V

    :cond_1
    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->updateLobby()V

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->updateNotifs()V

    return-void
.end method

.method public final target()Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;
    .locals 5

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v1, "blueos_arona_mode"

    invoke-static {v0, v1}, Lorg/blueos/arona/BlueOSSettings;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    if-eq v0, v1, :cond_7

    const/4 v2, 0x2

    if-eq v0, v2, :cond_6

    const/4 v3, 0x4

    if-eq v0, v3, :cond_0

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->clock:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    iget-object v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->fingerprint:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    iget-object v2, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->lobby:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    filled-new-array {v0, v1, v2}, [Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->level:I

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    return-object p0

    :cond_0
    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v0, "blueos_arona_custom"

    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    const-string p0, ""

    :cond_1
    new-array v0, v1, [C

    const/16 v3, 0x3b

    const/4 v4, 0x0

    aput-char v3, v0, v4

    const/4 v3, 0x6

    invoke-static {p0, v0, v3}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lkotlin/text/StringsKt__StringNumberConversionsJVMKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v3, 0x3

    if-ne p0, v3, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    new-instance p0, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    if-eqz v0, :cond_5

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-direct {p0, v3, v1, v0}, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;-><init>(FFF)V

    return-object p0

    :cond_5
    const v0, 0x3f051eb8    # 0.52f

    const v1, 0x3eeb851f    # 0.46f

    invoke-direct {p0, v0, v1, v1}, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;-><init>(FFF)V

    return-object p0

    :cond_6
    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->lobby:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    return-object p0

    :cond_7
    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->fingerprint:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    return-object p0

    :cond_8
    iget-object p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->clock:Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    return-object p0
.end method

.method public final update()V
    .locals 10

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->showing:Z

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->chipLayer:Landroid/widget/FrameLayout;

    iget-boolean v3, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->showing:Z

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-nez v3, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v3, "blueos_arona_show"

    invoke-static {v0, v3}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->showing:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v4, "blueos_arona_aod"

    invoke-static {v0, v4}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    move v0, v3

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    iget-object v4, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    if-eqz v0, :cond_4

    move v1, v2

    :cond_4
    invoke-virtual {v4, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    iget-boolean v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    iput-boolean v1, v0, Lorg/blueos/arona/AronaView;->frozen:Z

    invoke-virtual {v0, v2}, Lorg/blueos/arona/AronaView;->updateRunning(Z)V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lorg/blueos/arona/BlueOSColorRoles;->aodBrightness(Landroid/content/Context;)F

    move-result v4

    const/4 v5, -0x1

    invoke-static {v5}, Landroid/graphics/Color;->red(I)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    float-to-int v6, v6

    invoke-static {v5}, Landroid/graphics/Color;->green(I)I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v4

    float-to-int v7, v7

    invoke-static {v5}, Landroid/graphics/Color;->blue(I)I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    float-to-int v4, v5

    invoke-static {v6, v7, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const v5, 0xffffff

    and-int/2addr v4, v5

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v5, "blueos_color_aod_arona"

    invoke-static {v1, v5}, Lorg/blueos/arona/BlueOSSettings;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1

    if-ne v1, v3, :cond_5

    const/high16 v1, 0x30000000

    goto :goto_3

    :cond_5
    const/high16 v1, -0x30000000

    :goto_3
    or-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/blueos/arona/AronaView;->setSilhouette(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v5}, Lorg/blueos/arona/BlueOSColorRoles;->role(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_6

    move v1, v3

    goto :goto_4

    :cond_6
    move v1, v2

    :goto_4
    iput-boolean v1, v0, Lorg/blueos/arona/AronaView;->outline:Z

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_7
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozeShown:Ljava/lang/Boolean;

    iget-boolean v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v0, :cond_8

    goto/16 :goto_9

    :cond_8
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozeShown:Ljava/lang/Boolean;

    if-nez v0, :cond_9

    move v0, v3

    goto :goto_5

    :cond_9
    move v0, v2

    :goto_5
    iget-boolean v7, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iput-object v7, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozeShown:Ljava/lang/Boolean;

    iget-object v7, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozeAnim:Landroid/animation/ValueAnimator;

    if-eqz v7, :cond_a

    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_a
    iget-boolean v7, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-eqz v7, :cond_b

    move v7, v4

    goto :goto_6

    :cond_b
    move v7, v6

    :goto_6
    if-nez v0, :cond_e

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_8

    :cond_c
    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    iget v0, v0, Lorg/blueos/arona/AronaView;->silhouetteMix:F

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_d

    move v0, v6

    goto :goto_7

    :cond_d
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    iget v0, v0, Lorg/blueos/arona/AronaView;->silhouetteMix:F

    :goto_7
    new-array v8, v1, [F

    aput v0, v8, v2

    aput v7, v8, v3

    invoke-static {v8}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v7, 0x1f4

    invoke-virtual {v0, v7, v8}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v7, Landroid/view/animation/PathInterpolator;

    const v8, 0x3ecccccd    # 0.4f

    const v9, 0x3e4ccccd    # 0.2f

    invoke-direct {v7, v8, v6, v9, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v0, v7}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v7, Lcom/android/systemui/blueos/lockscreen/AronaHost$animateDoze$1$1;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iput-object p0, v7, Lcom/android/systemui/blueos/lockscreen/AronaHost$animateDoze$1$1;->this$0:Lcom/android/systemui/blueos/lockscreen/AronaHost;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v0, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v7, Lcom/android/systemui/blueos/lockscreen/AronaHost$animateDoze$1$2;

    invoke-direct {v7, p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost$animateDoze$1$2;-><init>(Lcom/android/systemui/blueos/lockscreen/AronaHost;)V

    invoke-virtual {v0, v7}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    iput-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozeAnim:Landroid/animation/ValueAnimator;

    goto :goto_9

    :cond_e
    :goto_8
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v7, v6, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v7

    iput v7, v0, Lorg/blueos/arona/AronaView;->silhouetteMix:F

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v0, v5}, Lorg/blueos/arona/AronaView;->setSilhouette(Ljava/lang/Integer;)V

    :cond_f
    :goto_9
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->protection:Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;

    iget-boolean v7, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->showing:Z

    if-eqz v7, :cond_10

    iget-boolean v7, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->awake:Z

    if-eqz v7, :cond_10

    iget-boolean v7, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-nez v7, :cond_10

    move v7, v3

    goto :goto_a

    :cond_10
    move v7, v2

    :goto_a
    iget-boolean v8, v0, Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;->active:Z

    if-ne v8, v7, :cond_11

    goto :goto_c

    :cond_11
    iput-boolean v7, v0, Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;->active:Z

    invoke-virtual {v0}, Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;->updateListening()V

    if-eqz v7, :cond_12

    goto :goto_b

    :cond_12
    move v4, v6

    :goto_b
    iget-object v7, v0, Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;->fadeAnim:Landroid/animation/ValueAnimator;

    if-eqz v7, :cond_13

    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_13
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v7

    if-nez v7, :cond_14

    iput v4, v0, Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;->fade:F

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    goto :goto_c

    :cond_14
    iget v7, v0, Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;->fade:F

    new-array v1, v1, [F

    aput v7, v1, v2

    aput v4, v1, v3

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-wide/16 v7, 0x190

    invoke-virtual {v1, v7, v8}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection$fadeTo$1$1;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v0, v4, Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection$fadeTo$1$1;->this$0:Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    iput-object v1, v0, Lcom/android/systemui/blueos/lockscreen/BlueOSLockProtection;->fadeAnim:Landroid/animation/ValueAnimator;

    :goto_c
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->night()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/blueos/arona/AronaView;->setSleeping(Z)V

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->target()Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->moveTo(Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;)V

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->updateLobby()V

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->showing:Z

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->awake:Z

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-nez v0, :cond_15

    move v2, v3

    :cond_15
    if-eqz v2, :cond_16

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->motion:Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;

    if-nez v0, :cond_16

    sget-object v0, Lorg/blueos/arona/BlueOSMotion;->INSTANCE:Lorg/blueos/arona/BlueOSMotion;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Lorg/blueos/arona/BlueOSMotion;->acquire(Landroid/content/Context;Lcom/android/systemui/blueos/lockscreen/AronaHost;)Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->motion:Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    goto :goto_d

    :cond_16
    if-nez v2, :cond_17

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->motion:Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;->invoke()Ljava/lang/Object;

    iput-object v5, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->motion:Lorg/blueos/arona/BlueOSMotion$$ExternalSyntheticLambda0;

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setTranslationX(F)V

    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->arona:Lorg/blueos/arona/AronaView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setTranslationY(F)V

    :cond_17
    :goto_d
    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->updateNotifs()V

    return-void
.end method

.method public final updateLobby()V
    .locals 3

    sget-object v0, Lcom/android/systemui/blueos/lockscreen/BlueOSLockState;->lobby:Lkotlinx/coroutines/flow/StateFlowImpl;

    iget-object v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->cr:Landroid/content/ContentResolver;

    const-string v2, "blueos_arona_show"

    invoke-static {v1, v2}, Lorg/blueos/arona/BlueOSSettings;->isOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->target()Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;

    move-result-object p0

    iget p0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost$Place;->h:F

    const/high16 v1, 0x3f400000    # 0.75f

    cmpl-float p0, p0, v1

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/android/systemui/authentication/data/repository/AuthenticationRepositoryImpl$reportAuthenticationAttempt$2$$ExternalSyntheticOutline0;->m(ZLkotlinx/coroutines/flow/StateFlowImpl;Ljava/lang/Object;)V

    return-void
.end method

.method public final updateNotifs()V
    .locals 6

    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->lobbyNotifs()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    iget-boolean v3, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->awake:Z

    if-eqz v3, :cond_0

    iget-boolean v3, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->dozing:Z

    if-eqz v3, :cond_1

    :cond_0
    iput-boolean v1, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->front:Z

    :cond_1
    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    goto :goto_0

    :cond_2
    move v3, v1

    :goto_0
    iget-object v0, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->notifs:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-boolean v4, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->notifsHidden:Z

    if-eq v3, v4, :cond_4

    iput-boolean v3, p0, Lcom/android/systemui/blueos/lockscreen/AronaHost;->notifsHidden:Z

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const-wide/16 v4, 0xdc

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v3, Lcom/android/systemui/blueos/lockscreen/AronaHost$react$1;

    invoke-direct {v3, v2}, Lcom/android/systemui/blueos/lockscreen/AronaHost$react$1;-><init>(I)V

    iput-object p0, v3, Lcom/android/systemui/blueos/lockscreen/AronaHost$react$1;->this$0:Lcom/android/systemui/blueos/lockscreen/AronaHost;

    iput-object v0, v3, Lcom/android/systemui/blueos/lockscreen/AronaHost$react$1;->$kind:Ljava/lang/Object;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    :cond_3
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/android/systemui/blueos/lockscreen/AronaHost;->applyFront()V

    return-void
.end method
