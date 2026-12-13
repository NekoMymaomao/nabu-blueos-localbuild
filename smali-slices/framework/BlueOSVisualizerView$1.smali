.class Landroid/widget/BlueOSVisualizerView$1;
.super Ljava/lang/Object;
.source "BlueOSVisualizerView.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/BlueOSVisualizerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/widget/BlueOSVisualizerView;


# direct methods
.method constructor blacklist <init>(Landroid/widget/BlueOSVisualizerView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 106
    iput-object p1, p0, Landroid/widget/BlueOSVisualizerView$1;->this$0:Landroid/widget/BlueOSVisualizerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 3

    .line 109
    iget-object p1, p0, Landroid/widget/BlueOSVisualizerView$1;->this$0:Landroid/widget/BlueOSVisualizerView;

    invoke-static {p1, p2}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$fputmService(Landroid/widget/BlueOSVisualizerView;Landroid/os/IBinder;)V

    .line 110
    iget-object p1, p0, Landroid/widget/BlueOSVisualizerView$1;->this$0:Landroid/widget/BlueOSVisualizerView;

    invoke-static {p1}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$mattachToService(Landroid/widget/BlueOSVisualizerView;)V

    .line 111
    return-void
.end method

.method public whitelist onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    .line 115
    iget-object p1, p0, Landroid/widget/BlueOSVisualizerView$1;->this$0:Landroid/widget/BlueOSVisualizerView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$fputmService(Landroid/widget/BlueOSVisualizerView;Landroid/os/IBinder;)V

    .line 116
    iget-object p1, p0, Landroid/widget/BlueOSVisualizerView$1;->this$0:Landroid/widget/BlueOSVisualizerView;

    invoke-static {p1}, Landroid/widget/BlueOSVisualizerView;->-$$Nest$mreleaseBuffer(Landroid/widget/BlueOSVisualizerView;)V

    .line 117
    return-void
.end method
