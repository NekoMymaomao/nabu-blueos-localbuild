.class public Lcom/android/server/audio/SoundEffectsHelper$SfxHandler$1;
.super Ljava/lang/Object;
.source "SoundEffectsHelper.java"

# interfaces
.implements Lcom/android/server/audio/SoundEffectsHelper$OnEffectsLoadCompleteHandler;


# instance fields
.field public final synthetic this$1:Lcom/android/server/audio/SoundEffectsHelper$SfxHandler;

.field public final synthetic val$effect:I

.field public final synthetic val$volume:I


# direct methods
.method public constructor <init>(Lcom/android/server/audio/SoundEffectsHelper$SfxHandler;II)V
    .registers 4

    .line 500
    iput-object p1, p0, Lcom/android/server/audio/SoundEffectsHelper$SfxHandler$1;->this$1:Lcom/android/server/audio/SoundEffectsHelper$SfxHandler;

    iput p2, p0, Lcom/android/server/audio/SoundEffectsHelper$SfxHandler$1;->val$effect:I

    iput p3, p0, Lcom/android/server/audio/SoundEffectsHelper$SfxHandler$1;->val$volume:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Z)V
    .registers 3

    if-eqz p1, :cond_d

    .line 504
    iget-object p1, p0, Lcom/android/server/audio/SoundEffectsHelper$SfxHandler$1;->this$1:Lcom/android/server/audio/SoundEffectsHelper$SfxHandler;

    iget-object p1, p1, Lcom/android/server/audio/SoundEffectsHelper$SfxHandler;->this$0:Lcom/android/server/audio/SoundEffectsHelper;

    iget v0, p0, Lcom/android/server/audio/SoundEffectsHelper$SfxHandler$1;->val$effect:I

    iget p0, p0, Lcom/android/server/audio/SoundEffectsHelper$SfxHandler$1;->val$volume:I

    invoke-virtual {p1, v0, p0}, Lcom/android/server/audio/SoundEffectsHelper;->onPlaySoundEffect(II)V

    :cond_d
    return-void
.end method
