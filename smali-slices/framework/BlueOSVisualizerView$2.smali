.class Landroid/widget/BlueOSVisualizerView$2;
.super Ljava/lang/Object;
.source "BlueOSVisualizerView.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/BlueOSVisualizerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 353
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist doFrame(J)V
    .registers 3

    .line 356
    const/4 p1, 0x0

    invoke-static {p1}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$sfputsTickPosted(Z)V

    .line 357
    invoke-static {}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$sfgetsRunning()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f

    return-void

    .line 358
    :cond_f
    invoke-static {}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$sfgetsOddFrame()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$sfputsOddFrame(Z)V

    .line 359
    invoke-static {}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$sfgetsOddFrame()Z

    move-result p1

    if-eqz p1, :cond_3b

    .line 360
    new-instance p1, Ljava/util/ArrayList;

    invoke-static {}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$sfgetsRunning()Ljava/util/Set;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/BlueOSVisualizerView;

    invoke-virtual {p2}, Landroid/widget/BlueOSVisualizerView;->invalidate()V

    goto :goto_2b

    .line 362
    :cond_3b
    invoke-static {}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$smtick()V

    .line 363
    return-void
.end method
