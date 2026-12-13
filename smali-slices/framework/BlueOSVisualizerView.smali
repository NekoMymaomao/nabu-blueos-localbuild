.class public Landroid/widget/BlueOSVisualizerView;
.super Landroid/view/View;
.source "BlueOSVisualizerView.java"


# annotations
.annotation runtime Landroid/widget/RemoteViews$RemoteView;
.end annotation


# static fields
.field public static final blacklist ACTION_VISUALIZER_SERVICE:Ljava/lang/String; = "org.blueos.action.VISUALIZER"

.field public static final blacklist BANDS:I = 0x20

.field public static final blacklist FLAG_UNAVAILABLE:I = 0x1

.field public static final blacklist OFFSET_BANDS:I = 0x8

.field public static final blacklist OFFSET_FLAGS:I = 0x4

.field public static final blacklist SERVICE_PACKAGE:Ljava/lang/String; = "com.android.systemui"

.field public static final blacklist SHARED_SIZE:I = 0x88

.field private static final blacklist SILENCE_FALLBACK_MILLIS:J = 0x5dcL

.field public static final blacklist STYLE_BARS:I = 0x0

.field public static final blacklist STYLE_MIRROR:I = 0x3

.field public static final blacklist STYLE_RING:I = 0x1

.field public static final blacklist STYLE_WAVE:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String; = "BlueOSVisualizer"

.field public static final blacklist TRANSACTION_ATTACH:I = 0x1

.field public static final blacklist TRANSACTION_DETACH:I = 0x2

.field private static blacklist sOddFrame:Z

.field private static final blacklist sRunning:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/widget/BlueOSVisualizerView;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sTick:Landroid/view/Choreographer$FrameCallback;

.field private static blacklist sTickPosted:Z


# instance fields
.field private blacklist mArt:Landroid/graphics/Bitmap;

.field private final blacklist mArtMatrix:Landroid/graphics/Matrix;

.field private final blacklist mArtPaint:Landroid/graphics/Paint;

.field private blacklist mBindContext:Landroid/content/Context;

.field private blacklist mBuffer:Ljava/nio/ByteBuffer;

.field private blacklist mColor:Landroid/content/res/ColorStateList;

.field private final blacklist mConnection:Landroid/content/ServiceConnection;

.field private final blacklist mDensity:F

.field private blacklist mLastFrame:J

.field private final blacklist mPaint:Landroid/graphics/Paint;

.field private final blacklist mPath:Landroid/graphics/Path;

.field private blacklist mPlaying:Z

.field private blacklist mService:Landroid/os/IBinder;

.field private blacklist mShared:Landroid/os/SharedMemory;

.field private final blacklist mShown:[F

.field private blacklist mSilentSince:J

.field private blacklist mStyle:I

.field private final blacklist mTarget:[F

.field private final blacklist mToken:Landroid/os/IBinder;

.field private blacklist mVisible:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fputmService(Landroid/widget/BlueOSVisualizerView;Landroid/os/IBinder;)V
    .registers 2

    iput-object p1, p0, Landroid/widget/BlueOSVisualizerView;->mService:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mattachToService(Landroid/widget/BlueOSVisualizerView;)V
    .registers 1

    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->attachToService()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mreleaseBuffer(Landroid/widget/BlueOSVisualizerView;)V
    .registers 1

    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->releaseBuffer()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsOddFrame()Z
    .registers 1

    sget-boolean v0, Landroid/widget/BlueOSVisualizerView;->sOddFrame:Z

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsRunning()Ljava/util/Set;
    .registers 1

    sget-object v0, Landroid/widget/BlueOSVisualizerView;->sRunning:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputsOddFrame(Z)V
    .registers 1

    sput-boolean p0, Landroid/widget/BlueOSVisualizerView;->sOddFrame:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfputsTickPosted(Z)V
    .registers 1

    sput-boolean p0, Landroid/widget/BlueOSVisualizerView;->sTickPosted:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smtick()V
    .registers 0

    invoke-static {}, Landroid/widget/BlueOSVisualizerView;->tick()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 350
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    sput-object v0, Landroid/widget/BlueOSVisualizerView;->sRunning:Ljava/util/Set;

    .line 353
    new-instance v0, Landroid/widget/BlueOSVisualizerView$2;

    invoke-direct {v0}, Landroid/widget/BlueOSVisualizerView$2;-><init>()V

    sput-object v0, Landroid/widget/BlueOSVisualizerView;->sTick:Landroid/view/Choreographer$FrameCallback;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3

    .line 121
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/BlueOSVisualizerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 122
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 125
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/BlueOSVisualizerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 126
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 129
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 84
    new-instance p2, Landroid/graphics/Paint;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    .line 85
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Landroid/widget/BlueOSVisualizerView;->mArtPaint:Landroid/graphics/Paint;

    .line 86
    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    iput-object p2, p0, Landroid/widget/BlueOSVisualizerView;->mPath:Landroid/graphics/Path;

    .line 87
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Landroid/widget/BlueOSVisualizerView;->mArtMatrix:Landroid/graphics/Matrix;

    .line 88
    const/16 p2, 0x20

    new-array p3, p2, [F

    iput-object p3, p0, Landroid/widget/BlueOSVisualizerView;->mTarget:[F

    .line 89
    new-array p2, p2, [F

    iput-object p2, p0, Landroid/widget/BlueOSVisualizerView;->mShown:[F

    .line 92
    const/4 p2, 0x0

    iput p2, p0, Landroid/widget/BlueOSVisualizerView;->mStyle:I

    .line 105
    new-instance p2, Landroid/os/Binder;

    invoke-direct {p2}, Landroid/os/Binder;-><init>()V

    iput-object p2, p0, Landroid/widget/BlueOSVisualizerView;->mToken:Landroid/os/IBinder;

    .line 106
    new-instance p2, Landroid/widget/BlueOSVisualizerView$1;

    invoke-direct {p2, p0}, Landroid/widget/BlueOSVisualizerView$1;-><init>(Landroid/widget/BlueOSVisualizerView;)V

    iput-object p2, p0, Landroid/widget/BlueOSVisualizerView;->mConnection:Landroid/content/ServiceConnection;

    .line 130
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Landroid/widget/BlueOSVisualizerView;->mDensity:F

    .line 131
    iget-object p1, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 132
    return-void
.end method

.method private blacklist attachToService()V
    .registers 6

    .line 217
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mService:Landroid/os/IBinder;

    .line 218
    if-nez v0, :cond_5

    return-void

    .line 219
    :cond_5
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 220
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 222
    :try_start_d
    iget-object v3, p0, Landroid/widget/BlueOSVisualizerView;->mToken:Landroid/os/IBinder;

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 223
    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v0, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 224
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_32

    .line 225
    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->releaseBuffer()V

    .line 226
    sget-object v0, Landroid/os/SharedMemory;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, v2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/SharedMemory;

    iput-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mShared:Landroid/os/SharedMemory;

    .line 227
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mShared:Landroid/os/SharedMemory;

    invoke-virtual {v0}, Landroid/os/SharedMemory;->mapReadOnly()Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mBuffer:Ljava/nio/ByteBuffer;
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_32} :catch_3b
    .catch Landroid/system/ErrnoException; {:try_start_d .. :try_end_32} :catch_3b
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_32} :catch_3b
    .catchall {:try_start_d .. :try_end_32} :catchall_39

    .line 233
    :cond_32
    :goto_32
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 234
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 235
    goto :goto_47

    .line 233
    :catchall_39
    move-exception v0

    goto :goto_48

    .line 229
    :catch_3b
    move-exception v0

    .line 230
    :try_start_3c
    const-string v3, "BlueOSVisualizer"

    const-string v4, "Can\'t attach to the visualizer service"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 231
    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->releaseBuffer()V
    :try_end_46
    .catchall {:try_start_3c .. :try_end_46} :catchall_39

    goto :goto_32

    .line 236
    :goto_47
    return-void

    .line 233
    :goto_48
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 234
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 235
    throw v0
.end method

.method private blacklist connect()V
    .registers 5

    .line 200
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mBindContext:Landroid/content/Context;

    if-eqz v0, :cond_5

    return-void

    .line 202
    :cond_5
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    .line 203
    if-nez v0, :cond_c

    return-void

    .line 204
    :cond_c
    new-instance v1, Landroid/content/Intent;

    const-string v2, "org.blueos.action.VISUALIZER"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.android.systemui"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 206
    :try_start_19
    iget-object v2, p0, Landroid/widget/BlueOSVisualizerView;->mConnection:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/Application;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 207
    iput-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mBindContext:Landroid/content/Context;

    goto :goto_2a

    .line 209
    :cond_25
    iget-object v1, p0, Landroid/widget/BlueOSVisualizerView;->mConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/app/Application;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_2a} :catch_2b

    .line 213
    :goto_2a
    goto :goto_33

    .line 211
    :catch_2b
    move-exception v0

    .line 212
    const-string v1, "BlueOSVisualizer"

    const-string v2, "Can\'t bind the visualizer service"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 214
    :goto_33
    return-void
.end method

.method private blacklist currentColor()I
    .registers 4

    .line 373
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mColor:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_15

    .line 374
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mColor:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getDrawableState()[I

    move-result-object v1

    iget-object v2, p0, Landroid/widget/BlueOSVisualizerView;->mColor:Landroid/content/res/ColorStateList;

    invoke-virtual {v2}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    return v0

    .line 376
    :cond_15
    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_27

    const/4 v0, 0x1

    goto :goto_28

    :cond_27
    const/4 v0, 0x0

    .line 378
    :goto_28
    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v0, :cond_32

    const v0, 0x106008b

    goto :goto_35

    .line 379
    :cond_32
    const v0, 0x1060060

    .line 378
    :goto_35
    invoke-virtual {v1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    return v0
.end method

.method private blacklist disconnect()V
    .registers 6

    .line 239
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mService:Landroid/os/IBinder;

    .line 240
    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    .line 241
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 243
    :try_start_9
    iget-object v3, p0, Landroid/widget/BlueOSVisualizerView;->mToken:Landroid/os/IBinder;

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 244
    const/4 v3, 0x2

    const/4 v4, 0x1

    invoke-interface {v0, v3, v2, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_13} :catch_19
    .catchall {:try_start_9 .. :try_end_13} :catchall_14

    goto :goto_1a

    .line 248
    :catchall_14
    move-exception v0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 249
    throw v0

    .line 245
    :catch_19
    move-exception v0

    .line 248
    :goto_1a
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 249
    nop

    .line 251
    :cond_1e
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mBindContext:Landroid/content/Context;

    if-eqz v0, :cond_2d

    .line 253
    :try_start_22
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mBindContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/widget/BlueOSVisualizerView;->mConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_29} :catch_2a

    .line 256
    goto :goto_2b

    .line 254
    :catch_2a
    move-exception v0

    .line 257
    :goto_2b
    iput-object v1, p0, Landroid/widget/BlueOSVisualizerView;->mBindContext:Landroid/content/Context;

    .line 259
    :cond_2d
    iput-object v1, p0, Landroid/widget/BlueOSVisualizerView;->mService:Landroid/os/IBinder;

    .line 260
    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->releaseBuffer()V

    .line 261
    return-void
.end method

.method private blacklist drawBars(Landroid/graphics/Canvas;Z)V
    .registers 20

    .line 391
    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 392
    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    .line 393
    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_c6

    cmpg-float v4, v2, v3

    if-gtz v4, :cond_2b

    goto/16 :goto_c6

    .line 394
    :cond_2b
    const/high16 v4, 0x40400000    # 3.0f

    iget v5, v0, Landroid/widget/BlueOSVisualizerView;->mDensity:F

    mul-float/2addr v5, v4

    const/high16 v4, 0x41000000    # 8.0f

    iget v6, v0, Landroid/widget/BlueOSVisualizerView;->mDensity:F

    mul-float/2addr v6, v4

    const/high16 v4, 0x41200000    # 10.0f

    div-float v4, v2, v4

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 395
    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v5, v4

    .line 396
    add-float v6, v1, v5

    add-float v7, v4, v5

    div-float/2addr v6, v7

    float-to-int v6, v6

    const/4 v8, 0x4

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 397
    int-to-float v8, v6

    mul-float/2addr v8, v4

    add-int/lit8 v9, v6, -0x1

    int-to-float v9, v9

    mul-float/2addr v5, v9

    add-float/2addr v8, v5

    .line 398
    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingLeft()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v1, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v1, v8

    add-float/2addr v5, v1

    div-float v1, v4, v8

    add-float/2addr v5, v1

    .line 399
    iget-object v10, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 400
    iget-object v10, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 402
    const/4 v10, 0x0

    move v12, v5

    :goto_72
    if-ge v10, v6, :cond_c5

    .line 403
    const/4 v5, 0x1

    if-ne v6, v5, :cond_79

    move v5, v3

    goto :goto_7b

    :cond_79
    int-to-float v5, v10

    div-float/2addr v5, v9

    .line 405
    :goto_7b
    if-eqz p2, :cond_85

    const/high16 v11, 0x3f000000    # 0.5f

    sub-float/2addr v5, v11

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    mul-float/2addr v5, v8

    .line 406
    :cond_85
    invoke-direct {v0, v5}, Landroid/widget/BlueOSVisualizerView;->level(F)F

    move-result v5

    sub-float v11, v2, v4

    mul-float/2addr v5, v11

    const v11, 0x3a83126f    # 0.001f

    invoke-static {v11, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 407
    if-eqz p2, :cond_ad

    .line 408
    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingTop()I

    move-result v11

    int-to-float v11, v11

    div-float v13, v2, v8

    add-float/2addr v11, v13

    .line 409
    div-float/2addr v5, v8

    sub-float v13, v11, v5

    add-float v15, v11, v5

    iget-object v5, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    move v14, v12

    move-object/from16 v11, p1

    move-object/from16 v16, v5

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 410
    goto :goto_c1

    .line 411
    :cond_ad
    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingTop()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v2

    sub-float v13, v11, v1

    .line 412
    sub-float v15, v13, v5

    iget-object v5, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    move v14, v12

    move-object/from16 v11, p1

    move-object/from16 v16, v5

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 414
    :goto_c1
    add-float/2addr v12, v7

    .line 402
    add-int/lit8 v10, v10, 0x1

    goto :goto_72

    .line 416
    :cond_c5
    return-void

    .line 393
    :cond_c6
    :goto_c6
    return-void
.end method

.method private blacklist drawRing(Landroid/graphics/Canvas;)V
    .registers 16

    .line 419
    move-object v0, p1

    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 420
    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    .line 421
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 422
    const/4 v4, 0x0

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_29

    return-void

    .line 423
    :cond_29
    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getPaddingLeft()I

    move-result v4

    int-to-float v4, v4

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v1, v6

    add-float v7, v4, v1

    .line 424
    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v6

    add-float v8, v1, v2

    .line 425
    div-float/2addr v3, v6

    .line 426
    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v3

    .line 427
    const/high16 v2, 0x40800000    # 4.0f

    iget v4, p0, Landroid/widget/BlueOSVisualizerView;->mDensity:F

    mul-float/2addr v4, v2

    sub-float v2, v1, v4

    .line 430
    iget-object v4, p0, Landroid/widget/BlueOSVisualizerView;->mArt:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_90

    .line 431
    mul-float v4, v2, v6

    iget-object v5, p0, Landroid/widget/BlueOSVisualizerView;->mArt:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v9, p0, Landroid/widget/BlueOSVisualizerView;->mArt:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 432
    iget-object v5, p0, Landroid/widget/BlueOSVisualizerView;->mArtMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v4, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 433
    iget-object v5, p0, Landroid/widget/BlueOSVisualizerView;->mArtMatrix:Landroid/graphics/Matrix;

    iget-object v9, p0, Landroid/widget/BlueOSVisualizerView;->mArt:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v4

    div-float/2addr v9, v6

    sub-float v9, v7, v9

    iget-object v10, p0, Landroid/widget/BlueOSVisualizerView;->mArt:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v4

    div-float/2addr v10, v6

    sub-float v4, v8, v10

    invoke-virtual {v5, v9, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 434
    iget-object v4, p0, Landroid/widget/BlueOSVisualizerView;->mArtPaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v4

    iget-object v5, p0, Landroid/widget/BlueOSVisualizerView;->mArtMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v5}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 435
    iget-object v4, p0, Landroid/widget/BlueOSVisualizerView;->mArtPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v8, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 436
    goto :goto_ae

    .line 437
    :cond_90
    iget-object v4, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 438
    iget-object v4, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getColor()I

    move-result v4

    .line 439
    iget-object v5, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    const/16 v9, 0x3c

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 440
    iget-object v5, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v8, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 441
    iget-object v2, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 445
    :goto_ae
    const/high16 v2, 0x40200000    # 2.5f

    iget v4, p0, Landroid/widget/BlueOSVisualizerView;->mDensity:F

    mul-float/2addr v4, v2

    const-wide v9, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v11, v1

    mul-double/2addr v11, v9

    const-wide/high16 v9, 0x4044000000000000L    # 40.0

    div-double/2addr v11, v9

    double-to-float v2, v11

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v5

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 446
    iget-object v4, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 447
    iget-object v4, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 448
    add-float v11, v1, v2

    .line 449
    div-float/2addr v2, v6

    sub-float/2addr v3, v2

    sub-float v12, v3, v11

    .line 450
    const/4 v1, 0x0

    move v13, v1

    :goto_da
    const/16 v1, 0x28

    if-ge v13, v1, :cond_12d

    .line 451
    mul-int/lit8 v1, v13, 0x2

    int-to-double v1, v1

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    div-double/2addr v1, v9

    const-wide v3, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double/2addr v1, v3

    .line 453
    int-to-float v3, v13

    const/high16 v4, 0x41a00000    # 20.0f

    add-float/2addr v3, v4

    const/high16 v4, 0x42200000    # 40.0f

    rem-float/2addr v3, v4

    div-float/2addr v3, v4

    mul-float/2addr v3, v6

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 454
    sub-float/2addr v4, v3

    invoke-direct {p0, v4}, Landroid/widget/BlueOSVisualizerView;->level(F)F

    move-result v3

    mul-float/2addr v3, v12

    const v4, 0x3a83126f    # 0.001f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 455
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 456
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 457
    mul-float v2, v4, v11

    add-float/2addr v2, v7

    mul-float v5, v1, v11

    add-float/2addr v5, v8

    add-float/2addr v3, v11

    mul-float/2addr v4, v3

    add-float/2addr v4, v7

    mul-float/2addr v1, v3

    add-float/2addr v1, v8

    move v3, v4

    move v4, v1

    move v1, v2

    move v2, v5

    iget-object v5, p0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 450
    add-int/lit8 v13, v13, 0x1

    move-object v0, p1

    goto :goto_da

    .line 460
    :cond_12d
    return-void
.end method

.method private blacklist drawWave(Landroid/graphics/Canvas;J)V
    .registers 21

    .line 463
    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 464
    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    .line 465
    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_107

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_2b

    goto/16 :goto_107

    .line 466
    :cond_2b
    move-wide/from16 v3, p2

    long-to-float v3, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    .line 467
    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingTop()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v2, v5

    add-float/2addr v4, v2

    .line 468
    iget v6, v0, Landroid/widget/BlueOSVisualizerView;->mDensity:F

    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v6, v7

    sub-float/2addr v2, v6

    .line 469
    iget-object v6, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 470
    iget-object v6, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getColor()I

    move-result v6

    .line 471
    const/4 v9, 0x0

    :goto_4e
    const/4 v10, 0x2

    if-ge v9, v10, :cond_101

    .line 472
    iget-object v10, v0, Landroid/widget/BlueOSVisualizerView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v10}, Landroid/graphics/Path;->reset()V

    .line 473
    const/high16 v10, 0x40800000    # 4.0f

    iget v11, v0, Landroid/widget/BlueOSVisualizerView;->mDensity:F

    mul-float/2addr v11, v10

    div-float v10, v1, v11

    float-to-int v10, v10

    const/16 v11, 0x18

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 474
    const/4 v11, 0x0

    :goto_65
    if-gt v11, v10, :cond_c9

    .line 475
    int-to-float v12, v11

    int-to-float v13, v10

    div-float/2addr v12, v13

    .line 476
    const-wide v13, 0x400921fb54442d18L    # Math.PI

    float-to-double v7, v12

    mul-double/2addr v7, v13

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    .line 477
    const/high16 v8, 0x3f800000    # 1.0f

    if-nez v9, :cond_7f

    invoke-direct {v0, v12}, Landroid/widget/BlueOSVisualizerView;->level(F)F

    move-result v13

    goto :goto_85

    :cond_7f
    sub-float v13, v8, v12

    invoke-direct {v0, v13}, Landroid/widget/BlueOSVisualizerView;->level(F)F

    move-result v13

    .line 478
    :goto_85
    nop

    .line 479
    iget v14, v0, Landroid/widget/BlueOSVisualizerView;->mDensity:F

    .line 478
    if-nez v9, :cond_97

    mul-float v15, v12, v1

    const/high16 v16, 0x41600000    # 14.0f

    mul-float v14, v14, v16

    div-float/2addr v15, v14

    const/high16 v14, 0x40e00000    # 7.0f

    mul-float/2addr v14, v3

    add-float/2addr v15, v14

    float-to-double v14, v15

    goto :goto_a3

    .line 479
    :cond_97
    mul-float v15, v12, v1

    const/high16 v16, 0x41a00000    # 20.0f

    mul-float v14, v14, v16

    div-float/2addr v15, v14

    const/high16 v14, 0x40a00000    # 5.0f

    mul-float/2addr v14, v3

    sub-float/2addr v15, v14

    float-to-double v14, v15

    .line 480
    :goto_a3
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    mul-float/2addr v14, v7

    mul-float/2addr v14, v13

    mul-float/2addr v14, v2

    .line 481
    if-nez v9, :cond_ae

    goto :goto_b0

    :cond_ae
    const/high16 v8, 0x3f400000    # 0.75f

    :goto_b0
    mul-float/2addr v14, v8

    add-float/2addr v14, v4

    .line 482
    invoke-virtual {v0}, Landroid/widget/BlueOSVisualizerView;->getPaddingLeft()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v12, v1

    add-float/2addr v7, v12

    .line 483
    iget-object v8, v0, Landroid/widget/BlueOSVisualizerView;->mPath:Landroid/graphics/Path;

    if-nez v11, :cond_c1

    invoke-virtual {v8, v7, v14}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_c4

    :cond_c1
    invoke-virtual {v8, v7, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 474
    :goto_c4
    add-int/lit8 v11, v11, 0x1

    const/high16 v7, 0x40400000    # 3.0f

    goto :goto_65

    .line 485
    :cond_c9
    iget-object v7, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    if-nez v9, :cond_d0

    const/high16 v8, 0x40400000    # 3.0f

    goto :goto_d1

    :cond_d0
    move v8, v5

    :goto_d1
    iget v10, v0, Landroid/widget/BlueOSVisualizerView;->mDensity:F

    mul-float/2addr v8, v10

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 486
    iget-object v7, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    if-nez v9, :cond_dd

    move v8, v6

    goto :goto_ef

    .line 487
    :cond_dd
    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    move-result v8

    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v10

    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v11

    const/16 v12, 0x6e

    invoke-static {v12, v8, v10, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    .line 486
    :goto_ef
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 488
    iget-object v7, v0, Landroid/widget/BlueOSVisualizerView;->mPath:Landroid/graphics/Path;

    iget-object v8, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v10, p1

    invoke-virtual {v10, v7, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 471
    add-int/lit8 v9, v9, 0x1

    const/high16 v7, 0x40400000    # 3.0f

    goto/16 :goto_4e

    .line 490
    :cond_101
    iget-object v0, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 491
    return-void

    .line 465
    :cond_107
    :goto_107
    return-void
.end method

.method private blacklist fakeSpectrum(J)V
    .registers 13

    .line 295
    long-to-float p1, p1

    const/high16 p2, 0x447a0000    # 1000.0f

    div-float/2addr p1, p2

    .line 296
    const/high16 p2, 0x3f000000    # 0.5f

    rem-float v0, p1, p2

    const v1, 0x3de147ae    # 0.11f

    div-float/2addr v0, v1

    neg-float v0, v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 297
    const/high16 v1, 0x3e800000    # 0.25f

    add-float/2addr v1, p1

    rem-float/2addr v1, p2

    const v2, 0x3d4ccccd    # 0.05f

    div-float/2addr v1, v2

    neg-float v1, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 298
    const/4 v2, 0x0

    :goto_23
    const/16 v3, 0x20

    if-ge v2, v3, :cond_78

    .line 299
    int-to-float v3, v2

    const/high16 v4, 0x41f80000    # 31.0f

    div-float/2addr v3, v4

    .line 300
    float-to-double v4, p1

    const-wide v6, 0x4008cccccccccccdL    # 3.1

    mul-double/2addr v6, v4

    const/high16 v8, 0x41100000    # 9.0f

    mul-float/2addr v8, v3

    float-to-double v8, v8

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const-wide v8, 0x3ffb333333333333L    # 1.7

    mul-double/2addr v4, v8

    const/high16 v8, 0x40800000    # 4.0f

    mul-float/2addr v8, v3

    float-to-double v8, v8

    add-double/2addr v4, v8

    .line 301
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double/2addr v6, v4

    double-to-float v4, v6

    mul-float/2addr v4, p2

    add-float/2addr v4, p2

    .line 302
    iget-object v5, p0, Landroid/widget/BlueOSVisualizerView;->mTarget:[F

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v7, v6, v3

    mul-float/2addr v7, v0

    const v8, 0x3f333333    # 0.7f

    mul-float/2addr v7, v8

    const v8, 0x3dcccccd    # 0.1f

    add-float/2addr v7, v8

    mul-float v8, v1, v3

    const v9, 0x3ecccccd    # 0.4f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    const v8, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v8

    const v8, 0x3f19999a    # 0.6f

    mul-float/2addr v3, v8

    add-float/2addr v3, v9

    mul-float/2addr v4, v3

    add-float/2addr v7, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v3

    aput v3, v5, v2

    .line 298
    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    .line 305
    :cond_78
    return-void
.end method

.method private blacklist level(F)F
    .registers 6

    .line 384
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v0, 0x41f80000    # 31.0f

    mul-float/2addr p1, v0

    .line 385
    float-to-int v0, p1

    .line 386
    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x1f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 387
    iget-object v2, p0, Landroid/widget/BlueOSVisualizerView;->mShown:[F

    aget v2, v2, v0

    iget-object v3, p0, Landroid/widget/BlueOSVisualizerView;->mShown:[F

    aget v1, v3, v1

    iget-object v3, p0, Landroid/widget/BlueOSVisualizerView;->mShown:[F

    aget v3, v3, v0

    sub-float/2addr v1, v3

    int-to-float v0, v0

    sub-float/2addr p1, v0

    mul-float/2addr v1, p1

    add-float/2addr v2, v1

    return v2
.end method

.method private blacklist readSpectrum(J)Z
    .registers 12

    .line 276
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mBuffer:Ljava/nio/ByteBuffer;

    .line 277
    const/4 v1, 0x0

    if-eqz v0, :cond_47

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-eqz v2, :cond_f

    goto :goto_47

    .line 278
    :cond_f
    nop

    .line 279
    move v2, v1

    move v4, v3

    :goto_12
    const/16 v5, 0x20

    if-ge v2, v5, :cond_2d

    .line 280
    mul-int/lit8 v5, v2, 0x4

    add-int/lit8 v5, v5, 0x8

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v5

    .line 281
    iget-object v6, p0, Landroid/widget/BlueOSVisualizerView;->mTarget:[F

    aput v5, v6, v2

    .line 282
    const v6, 0x3ca3d70a    # 0.02f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_2a

    move v4, v1

    .line 279
    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 284
    :cond_2d
    const-wide/16 v5, 0x0

    if-nez v4, :cond_34

    .line 285
    iput-wide v5, p0, Landroid/widget/BlueOSVisualizerView;->mSilentSince:J

    .line 286
    return v3

    .line 288
    :cond_34
    iget-wide v7, p0, Landroid/widget/BlueOSVisualizerView;->mSilentSince:J

    cmp-long v0, v7, v5

    if-nez v0, :cond_3c

    iput-wide p1, p0, Landroid/widget/BlueOSVisualizerView;->mSilentSince:J

    .line 290
    :cond_3c
    iget-wide v4, p0, Landroid/widget/BlueOSVisualizerView;->mSilentSince:J

    sub-long/2addr p1, v4

    const-wide/16 v4, 0x5dc

    cmp-long p1, p1, v4

    if-gez p1, :cond_46

    move v1, v3

    :cond_46
    return v1

    .line 277
    :cond_47
    :goto_47
    return v1
.end method

.method private blacklist releaseBuffer()V
    .registers 3

    .line 264
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mBuffer:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 265
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V

    .line 266
    iput-object v1, p0, Landroid/widget/BlueOSVisualizerView;->mBuffer:Ljava/nio/ByteBuffer;

    .line 268
    :cond_c
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mShared:Landroid/os/SharedMemory;

    if-eqz v0, :cond_17

    .line 269
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mShared:Landroid/os/SharedMemory;

    invoke-virtual {v0}, Landroid/os/SharedMemory;->close()V

    .line 270
    iput-object v1, p0, Landroid/widget/BlueOSVisualizerView;->mShared:Landroid/os/SharedMemory;

    .line 272
    :cond_17
    return-void
.end method

.method private static blacklist tick()V
    .registers 2

    .line 367
    sget-boolean v0, Landroid/widget/BlueOSVisualizerView;->sTickPosted:Z

    if-nez v0, :cond_1a

    sget-object v0, Landroid/widget/BlueOSVisualizerView;->sRunning:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1a

    .line 368
    :cond_d
    const/4 v0, 0x1

    sput-boolean v0, Landroid/widget/BlueOSVisualizerView;->sTickPosted:Z

    .line 369
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    sget-object v1, Landroid/widget/BlueOSVisualizerView;->sTick:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 370
    return-void

    .line 367
    :cond_1a
    :goto_1a
    return-void
.end method

.method private blacklist updateRunning()V
    .registers 3

    .line 188
    iget-boolean v0, p0, Landroid/widget/BlueOSVisualizerView;->mPlaying:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Landroid/widget/BlueOSVisualizerView;->mVisible:Z

    if-eqz v0, :cond_c

    .line 189
    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->connect()V

    goto :goto_f

    .line 191
    :cond_c
    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->disconnect()V

    .line 193
    :goto_f
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/widget/BlueOSVisualizerView;->mLastFrame:J

    .line 194
    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->postInvalidateOnAnimation()V

    .line 195
    return-void
.end method


# virtual methods
.method protected whitelist onDetachedFromWindow()V
    .registers 2

    .line 181
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 182
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/widget/BlueOSVisualizerView;->mVisible:Z

    .line 183
    sget-object v0, Landroid/widget/BlueOSVisualizerView;->sRunning:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 184
    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->updateRunning()V

    .line 185
    return-void
.end method

.method protected whitelist onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    .line 311
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 312
    iget-wide v4, v0, Landroid/widget/BlueOSVisualizerView;->mLastFrame:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    const/high16 v5, 0x3f800000    # 1.0f

    if-nez v4, :cond_14

    move v4, v5

    goto :goto_23

    :cond_14
    iget-wide v6, v0, Landroid/widget/BlueOSVisualizerView;->mLastFrame:J

    sub-long v6, v2, v6

    long-to-float v4, v6

    const v6, 0x41855c29    # 16.67f

    div-float/2addr v4, v6

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 313
    :goto_23
    iput-wide v2, v0, Landroid/widget/BlueOSVisualizerView;->mLastFrame:J

    .line 315
    iget-boolean v6, v0, Landroid/widget/BlueOSVisualizerView;->mPlaying:Z

    const/4 v7, 0x1

    if-eqz v6, :cond_30

    iget-boolean v6, v0, Landroid/widget/BlueOSVisualizerView;->mVisible:Z

    if-eqz v6, :cond_30

    move v6, v7

    goto :goto_31

    :cond_30
    const/4 v6, 0x0

    .line 316
    :goto_31
    if-nez v6, :cond_3a

    .line 317
    iget-object v9, v0, Landroid/widget/BlueOSVisualizerView;->mTarget:[F

    const/4 v10, 0x0

    invoke-static {v9, v10}, Ljava/util/Arrays;->fill([FF)V

    goto :goto_43

    .line 318
    :cond_3a
    invoke-direct {v0, v2, v3}, Landroid/widget/BlueOSVisualizerView;->readSpectrum(J)Z

    move-result v9

    if-nez v9, :cond_43

    .line 319
    invoke-direct {v0, v2, v3}, Landroid/widget/BlueOSVisualizerView;->fakeSpectrum(J)V

    .line 323
    :cond_43
    :goto_43
    nop

    .line 324
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_46
    const/16 v11, 0x20

    if-ge v9, v11, :cond_98

    .line 325
    iget-object v11, v0, Landroid/widget/BlueOSVisualizerView;->mTarget:[F

    aget v11, v11, v9

    .line 326
    iget-object v12, v0, Landroid/widget/BlueOSVisualizerView;->mShown:[F

    aget v12, v12, v9

    cmpl-float v12, v11, v12

    if-lez v12, :cond_5a

    const v12, 0x3f0ccccd    # 0.55f

    goto :goto_5d

    :cond_5a
    const v12, 0x3e0f5c29    # 0.14f

    .line 327
    :goto_5d
    iget-object v13, v0, Landroid/widget/BlueOSVisualizerView;->mShown:[F

    aget v14, v13, v9

    iget-object v15, v0, Landroid/widget/BlueOSVisualizerView;->mShown:[F

    aget v15, v15, v9

    sub-float v15, v11, v15

    sub-float v12, v5, v12

    move/from16 v16, v5

    move/from16 v17, v6

    float-to-double v5, v12

    move/from16 v18, v9

    float-to-double v8, v4

    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    sub-float v5, v16, v5

    mul-float/2addr v15, v5

    add-float/2addr v14, v15

    aput v14, v13, v18

    .line 328
    iget-object v5, v0, Landroid/widget/BlueOSVisualizerView;->mShown:[F

    aget v5, v5, v18

    sub-float/2addr v5, v11

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x3b03126f    # 0.002f

    cmpl-float v5, v5, v6

    if-gtz v5, :cond_90

    cmpl-float v5, v11, v6

    if-lez v5, :cond_91

    :cond_90
    move v10, v7

    .line 324
    :cond_91
    add-int/lit8 v9, v18, 0x1

    move/from16 v5, v16

    move/from16 v6, v17

    goto :goto_46

    .line 331
    :cond_98
    move/from16 v17, v6

    iget-object v4, v0, Landroid/widget/BlueOSVisualizerView;->mPaint:Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/widget/BlueOSVisualizerView;->currentColor()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 332
    iget v4, v0, Landroid/widget/BlueOSVisualizerView;->mStyle:I

    packed-switch v4, :pswitch_data_cc

    .line 336
    const/4 v12, 0x0

    invoke-direct {v0, v1, v12}, Landroid/widget/BlueOSVisualizerView;->drawBars(Landroid/graphics/Canvas;Z)V

    goto :goto_b8

    .line 335
    :pswitch_ad
    invoke-direct {v0, v1, v7}, Landroid/widget/BlueOSVisualizerView;->drawBars(Landroid/graphics/Canvas;Z)V

    goto :goto_b8

    .line 334
    :pswitch_b1
    invoke-direct {v0, v1, v2, v3}, Landroid/widget/BlueOSVisualizerView;->drawWave(Landroid/graphics/Canvas;J)V

    goto :goto_b8

    .line 333
    :pswitch_b5
    invoke-direct/range {p0 .. p1}, Landroid/widget/BlueOSVisualizerView;->drawRing(Landroid/graphics/Canvas;)V

    .line 339
    :goto_b8
    if-nez v17, :cond_c3

    if-eqz v10, :cond_bd

    goto :goto_c3

    .line 343
    :cond_bd
    sget-object v1, Landroid/widget/BlueOSVisualizerView;->sRunning:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_cb

    .line 340
    :cond_c3
    :goto_c3
    sget-object v1, Landroid/widget/BlueOSVisualizerView;->sRunning:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 341
    invoke-static {}, Landroid/widget/BlueOSVisualizerView;->tick()V

    .line 345
    :goto_cb
    return-void

    :pswitch_data_cc
    .packed-switch 0x1
        :pswitch_b5
        :pswitch_b1
        :pswitch_ad
    .end packed-switch
.end method

.method public whitelist onVisibilityAggregated(Z)V
    .registers 2

    .line 173
    invoke-super {p0, p1}, Landroid/view/View;->onVisibilityAggregated(Z)V

    .line 174
    iput-boolean p1, p0, Landroid/widget/BlueOSVisualizerView;->mVisible:Z

    .line 175
    if-nez p1, :cond_c

    sget-object p1, Landroid/widget/BlueOSVisualizerView;->sRunning:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 176
    :cond_c
    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->updateRunning()V

    .line 177
    return-void
.end method

.method public blacklist setArtwork(Landroid/graphics/Bitmap;)V
    .registers 6
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 165
    iput-object p1, p0, Landroid/widget/BlueOSVisualizerView;->mArt:Landroid/graphics/Bitmap;

    .line 166
    iget-object v0, p0, Landroid/widget/BlueOSVisualizerView;->mArtPaint:Landroid/graphics/Paint;

    if-nez p1, :cond_8

    const/4 p1, 0x0

    goto :goto_12

    .line 167
    :cond_8
    new-instance v1, Landroid/graphics/BitmapShader;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, p1, v2, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    move-object p1, v1

    .line 166
    :goto_12
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 168
    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->invalidate()V

    .line 169
    return-void
.end method

.method public blacklist setBarColor(Landroid/content/res/ColorStateList;)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 153
    iput-object p1, p0, Landroid/widget/BlueOSVisualizerView;->mColor:Landroid/content/res/ColorStateList;

    .line 154
    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->invalidate()V

    .line 155
    return-void
.end method

.method public blacklist setBarColorInt(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 159
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/BlueOSVisualizerView;->setBarColor(Landroid/content/res/ColorStateList;)V

    .line 160
    return-void
.end method

.method public blacklist setPlaying(Z)V
    .registers 4
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 144
    iget-boolean v0, p0, Landroid/widget/BlueOSVisualizerView;->mPlaying:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 145
    :cond_5
    iput-boolean p1, p0, Landroid/widget/BlueOSVisualizerView;->mPlaying:Z

    .line 146
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/widget/BlueOSVisualizerView;->mSilentSince:J

    .line 147
    invoke-direct {p0}, Landroid/widget/BlueOSVisualizerView;->updateRunning()V

    .line 148
    return-void
.end method

.method public blacklist setStyle(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 137
    iput p1, p0, Landroid/widget/BlueOSVisualizerView;->mStyle:I

    .line 138
    invoke-virtual {p0}, Landroid/widget/BlueOSVisualizerView;->invalidate()V

    .line 139
    return-void
.end method
