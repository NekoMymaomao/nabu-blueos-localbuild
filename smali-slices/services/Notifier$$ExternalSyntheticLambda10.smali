.class public final synthetic Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/power/Notifier;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/power/Notifier;ZILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/power/Notifier;

    iput-boolean p2, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$1:Z

    iput p3, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$2:I

    iput-object p4, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/power/Notifier;

    iget-boolean v1, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$1:Z

    iget v2, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$2:I

    iget-object v3, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/power/Notifier$$ExternalSyntheticLambda10;->f$5:Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/android/server/power/Notifier;->$r8$lambda$jefCGyfuXW10SnOmOkQvxFCAz5w(Lcom/android/server/power/Notifier;ZILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
