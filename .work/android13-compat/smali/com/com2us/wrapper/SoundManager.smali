.class public Lcom/com2us/wrapper/SoundManager;
.super Ljava/lang/Object;
.source "SoundManager.java"


# static fields
.field private static AUDIO_CLIP_INDEX:I = 0x0

.field public static final STATE_PAUSE:I = 0x2

.field public static final STATE_PLAY:I = 0x0

.field public static final STATE_STOP:I = 0x1

.field private static final TYPE_NONSTREAM:I = 0x2

.field private static final TYPE_STREAM:I = 0x1

.field private static activity:Landroid/app/Activity;

.field private static clipMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/com2us/wrapper/AudioClip;",
            ">;"
        }
    .end annotation
.end field

.field private static g_curBGM:I

.field private static g_curEFT:I

.field private static g_volBGM:I

.field private static g_volEFT:I

.field private static playingMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static soundManager:Lcom/com2us/wrapper/SoundManager;

.field private static soundPool:Landroid/media/SoundPool;

.field private static stateMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static streamTypeMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static volumeMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private wrapperData:Lcom/com2us/wrapper/WrapperData;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/16 v5, 0x64

    const/4 v4, -0x1

    .line 23
    new-instance v0, Landroid/media/SoundPool;

    const/16 v1, 0xc

    .line 24
    const/4 v2, 0x3

    const/4 v3, 0x0

    .line 23
    invoke-direct {v0, v1, v2, v3}, Landroid/media/SoundPool;-><init>(III)V

    sput-object v0, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/SoundManager;->stateMap:Ljava/util/HashMap;

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/SoundManager;->volumeMap:Ljava/util/HashMap;

    .line 33
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    .line 37
    const/16 v0, 0x3e8

    sput v0, Lcom/com2us/wrapper/SoundManager;->AUDIO_CLIP_INDEX:I

    .line 39
    sput v4, Lcom/com2us/wrapper/SoundManager;->g_curBGM:I

    .line 40
    sput v4, Lcom/com2us/wrapper/SoundManager;->g_curEFT:I

    .line 42
    sput v5, Lcom/com2us/wrapper/SoundManager;->g_volBGM:I

    .line 43
    sput v5, Lcom/com2us/wrapper/SoundManager;->g_volEFT:I

    .line 53
    new-instance v0, Lcom/com2us/wrapper/SoundManager;

    invoke-direct {v0}, Lcom/com2us/wrapper/SoundManager;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/SoundManager;->soundManager:Lcom/com2us/wrapper/SoundManager;

    .line 20
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-static {}, Lcom/com2us/wrapper/WrapperData;->getInstance()Lcom/com2us/wrapper/WrapperData;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/SoundManager;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    .line 20
    return-void
.end method

.method public static getInstance()Lcom/com2us/wrapper/SoundManager;
    .locals 1

    .prologue
    .line 56
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->soundManager:Lcom/com2us/wrapper/SoundManager;

    return-object v0
.end method


# virtual methods
.method public FindCurSound(Z)V
    .locals 5
    .param p1, "isStreaming"    # Z

    .prologue
    const/4 v4, -0x1

    .line 343
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v1

    .line 345
    .local v1, "keys":[Ljava/lang/Object;
    if-eqz p1, :cond_3

    .line 346
    sput v4, Lcom/com2us/wrapper/SoundManager;->g_curBGM:I

    .line 347
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v3, v1

    if-lt v0, v3, :cond_1

    .line 366
    :cond_0
    :goto_1
    return-void

    .line 348
    :cond_1
    aget-object v3, v1, v0

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 349
    .local v2, "soundID":I
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    .line 350
    invoke-virtual {p0, v2}, Lcom/com2us/wrapper/SoundManager;->GetCurrentState(I)I

    move-result v3

    if-nez v3, :cond_2

    .line 351
    sput v2, Lcom/com2us/wrapper/SoundManager;->g_curBGM:I

    goto :goto_1

    .line 347
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 356
    .end local v0    # "i":I
    .end local v2    # "soundID":I
    :cond_3
    sput v4, Lcom/com2us/wrapper/SoundManager;->g_curEFT:I

    .line 357
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_2
    array-length v3, v1

    if-ge v0, v3, :cond_0

    .line 358
    aget-object v3, v1, v0

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 359
    .restart local v2    # "soundID":I
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_4

    .line 360
    invoke-virtual {p0, v2}, Lcom/com2us/wrapper/SoundManager;->GetCurrentState(I)I

    move-result v3

    if-nez v3, :cond_4

    .line 361
    sput v2, Lcom/com2us/wrapper/SoundManager;->g_curEFT:I

    goto :goto_1

    .line 357
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method public GetCurrentPlaying(Z)I
    .locals 1
    .param p1, "isStreaming"    # Z

    .prologue
    .line 256
    if-eqz p1, :cond_0

    .line 257
    sget v0, Lcom/com2us/wrapper/SoundManager;->g_curBGM:I

    .line 259
    :goto_0
    return v0

    :cond_0
    sget v0, Lcom/com2us/wrapper/SoundManager;->g_curEFT:I

    goto :goto_0
.end method

.method public GetCurrentState(I)I
    .locals 2
    .param p1, "soundID"    # I

    .prologue
    .line 369
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->stateMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 370
    const/4 v0, -0x1

    .line 372
    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->stateMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0
.end method

.method public GetVolume(Z)I
    .locals 1
    .param p1, "isStreaming"    # Z

    .prologue
    .line 280
    if-eqz p1, :cond_0

    .line 281
    sget v0, Lcom/com2us/wrapper/SoundManager;->g_volBGM:I

    .line 283
    :goto_0
    return v0

    :cond_0
    sget v0, Lcom/com2us/wrapper/SoundManager;->g_volEFT:I

    goto :goto_0
.end method

.method public SetVolume(IZ)I
    .locals 10
    .param p1, "level"    # I
    .param p2, "isStreaming"    # Z

    .prologue
    .line 287
    if-eqz p2, :cond_0

    const/4 v4, 0x1

    .line 289
    .local v4, "stream":I
    :goto_0
    int-to-float v7, p1

    const/high16 v8, 0x42c80000    # 100.0f

    div-float v6, v7, v8

    .line 290
    .local v6, "volume":F
    sget-object v7, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v2

    .line 292
    .local v2, "keys":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    array-length v7, v2

    if-lt v1, v7, :cond_1

    .line 308
    if-eqz p2, :cond_4

    .line 309
    sput p1, Lcom/com2us/wrapper/SoundManager;->g_volBGM:I

    .line 313
    :goto_2
    const/4 v7, 0x0

    return v7

    .line 287
    .end local v1    # "i":I
    .end local v2    # "keys":[Ljava/lang/Object;
    .end local v4    # "stream":I
    .end local v6    # "volume":F
    :cond_0
    const/4 v4, 0x2

    goto :goto_0

    .line 293
    .restart local v1    # "i":I
    .restart local v2    # "keys":[Ljava/lang/Object;
    .restart local v4    # "stream":I
    .restart local v6    # "volume":F
    :cond_1
    aget-object v7, v2, v1

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 294
    .local v3, "soundID":I
    sget-object v7, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-ne v7, v4, :cond_2

    .line 295
    sget-object v7, Lcom/com2us/wrapper/SoundManager;->volumeMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    sget-object v7, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 297
    sget-object v7, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 298
    .local v5, "streamID":I
    if-eqz p2, :cond_3

    .line 299
    sget-object v7, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/AudioClip;

    .line 300
    .local v0, "clip":Lcom/com2us/wrapper/AudioClip;
    invoke-virtual {v0, v6}, Lcom/com2us/wrapper/AudioClip;->setVolume(F)V

    .line 292
    .end local v0    # "clip":Lcom/com2us/wrapper/AudioClip;
    .end local v5    # "streamID":I
    :cond_2
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 302
    .restart local v5    # "streamID":I
    :cond_3
    sget-object v7, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v7, v5, v6, v6}, Landroid/media/SoundPool;->setVolume(IFF)V

    goto :goto_3

    .line 311
    .end local v3    # "soundID":I
    .end local v5    # "streamID":I
    :cond_4
    sput p1, Lcom/com2us/wrapper/SoundManager;->g_volEFT:I

    goto :goto_2
.end method

.method public SoundCreate(Ljava/lang/String;Z)I
    .locals 13
    .param p1, "soundName"    # Ljava/lang/String;
    .param p2, "isStreaming"    # Z

    .prologue
    const/4 v9, 0x1

    .line 64
    const/4 v7, 0x0

    .line 65
    .local v7, "soundID":I
    const/4 v0, 0x0

    .line 68
    .local v0, "assFD":Landroid/content/res/AssetFileDescriptor;
    :try_start_0
    iget-object v10, p0, Lcom/com2us/wrapper/SoundManager;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v10}, Lcom/com2us/wrapper/WrapperData;->getAssetManager()Landroid/content/res/AssetManager;

    move-result-object v10

    .line 69
    new-instance v11, Ljava/lang/StringBuilder;

    sget-object v12, Lcom/com2us/wrapper/WrapperData;->GAME_ASSETS_PATH:Ljava/lang/String;

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v12, "/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 70
    sget-object v12, Lcom/com2us/wrapper/WrapperData;->RES_NAME_APPEND:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 69
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 68
    invoke-virtual {v10, v11}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .line 71
    if-eqz p2, :cond_1

    .line 72
    const/4 v1, 0x0

    .line 73
    .local v1, "clip":Lcom/com2us/wrapper/AudioClip;
    new-instance v1, Lcom/com2us/wrapper/AudioClip;

    .end local v1    # "clip":Lcom/com2us/wrapper/AudioClip;
    sget-object v10, Lcom/com2us/wrapper/SoundManager;->activity:Landroid/app/Activity;

    invoke-direct {v1, v10, v0}, Lcom/com2us/wrapper/AudioClip;-><init>(Landroid/content/Context;Landroid/content/res/AssetFileDescriptor;)V

    .line 74
    .restart local v1    # "clip":Lcom/com2us/wrapper/AudioClip;
    sget v8, Lcom/com2us/wrapper/SoundManager;->AUDIO_CLIP_INDEX:I

    add-int/lit8 v10, v8, 0x1

    sput v10, Lcom/com2us/wrapper/SoundManager;->AUDIO_CLIP_INDEX:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    .end local v7    # "soundID":I
    .local v8, "soundID":I
    :try_start_1
    sget-object v10, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_7
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v7, v8

    .line 100
    .end local v1    # "clip":Lcom/com2us/wrapper/AudioClip;
    .end local v8    # "soundID":I
    .restart local v7    # "soundID":I
    :goto_0
    if-eqz v0, :cond_0

    .line 102
    :try_start_2
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_5

    .line 106
    :goto_1
    const/4 v0, 0x0

    .line 110
    :cond_0
    :goto_2
    sget-object v10, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    if-eqz p2, :cond_5

    :goto_3
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v11, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v9, Lcom/com2us/wrapper/SoundManager;->stateMap:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    sget-object v10, Lcom/com2us/wrapper/SoundManager;->volumeMap:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    if-eqz p2, :cond_6

    sget v9, Lcom/com2us/wrapper/SoundManager;->g_volBGM:I

    :goto_4
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v11, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v9, v7

    .line 114
    :goto_5
    return v9

    .line 77
    :cond_1
    :try_start_3
    sget-object v10, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    const/4 v11, 0x1

    invoke-virtual {v10, v0, v11}, Landroid/media/SoundPool;->load(Landroid/content/res/AssetFileDescriptor;I)I
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-result v7

    goto :goto_0

    .line 79
    :catch_0
    move-exception v2

    move v8, v7

    .line 80
    .end local v7    # "soundID":I
    .local v2, "e":Ljava/io/IOException;
    .restart local v8    # "soundID":I
    :goto_6
    :try_start_4
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "/sdcard/Android/data/"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 81
    iget-object v11, p0, Lcom/com2us/wrapper/SoundManager;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v11}, Lcom/com2us/wrapper/WrapperData;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/files/SND/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 80
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 83
    .local v6, "res_path_outter":Ljava/lang/String;
    if-eqz p2, :cond_3

    .line 84
    new-instance v4, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v4, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 86
    .local v4, "file":Ljava/io/File;
    :try_start_5
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 87
    .local v5, "fis":Ljava/io/FileInputStream;
    const/4 v1, 0x0

    .line 88
    .restart local v1    # "clip":Lcom/com2us/wrapper/AudioClip;
    new-instance v1, Lcom/com2us/wrapper/AudioClip;

    .end local v1    # "clip":Lcom/com2us/wrapper/AudioClip;
    sget-object v10, Lcom/com2us/wrapper/SoundManager;->activity:Landroid/app/Activity;

    invoke-virtual {v5}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v11

    invoke-direct {v1, v10, v11}, Lcom/com2us/wrapper/AudioClip;-><init>(Landroid/content/Context;Ljava/io/FileDescriptor;)V

    .line 89
    .restart local v1    # "clip":Lcom/com2us/wrapper/AudioClip;
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 90
    sget v7, Lcom/com2us/wrapper/SoundManager;->AUDIO_CLIP_INDEX:I

    add-int/lit8 v10, v7, 0x1

    sput v10, Lcom/com2us/wrapper/SoundManager;->AUDIO_CLIP_INDEX:I
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 91
    .end local v8    # "soundID":I
    .restart local v7    # "soundID":I
    :try_start_6
    sget-object v10, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 100
    .end local v1    # "clip":Lcom/com2us/wrapper/AudioClip;
    .end local v4    # "file":Ljava/io/File;
    .end local v5    # "fis":Ljava/io/FileInputStream;
    :goto_7
    if-eqz v0, :cond_0

    .line 102
    :try_start_7
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    .line 106
    :goto_8
    const/4 v0, 0x0

    goto/16 :goto_2

    .line 92
    .end local v7    # "soundID":I
    .restart local v4    # "file":Ljava/io/File;
    .restart local v8    # "soundID":I
    :catch_1
    move-exception v3

    move v7, v8

    .line 93
    .end local v8    # "soundID":I
    .local v3, "e1":Ljava/io/IOException;
    .restart local v7    # "soundID":I
    :goto_9
    :try_start_8
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 100
    if-eqz v0, :cond_2

    .line 102
    :try_start_9
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_2

    .line 106
    :goto_a
    const/4 v0, 0x0

    .line 94
    :cond_2
    const/4 v9, -0x1

    goto :goto_5

    .line 103
    :catch_2
    move-exception v2

    .line 104
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_a

    .line 97
    .end local v3    # "e1":Ljava/io/IOException;
    .end local v4    # "file":Ljava/io/File;
    .end local v7    # "soundID":I
    .restart local v8    # "soundID":I
    :cond_3
    :try_start_a
    sget-object v10, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    invoke-virtual {v10, v11, v12}, Landroid/media/SoundPool;->load(Ljava/lang/String;I)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    move-result v7

    .end local v8    # "soundID":I
    .restart local v7    # "soundID":I
    goto :goto_7

    .line 103
    :catch_3
    move-exception v2

    .line 104
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_8

    .line 99
    .end local v2    # "e":Ljava/io/IOException;
    .end local v6    # "res_path_outter":Ljava/lang/String;
    :catchall_0
    move-exception v9

    .line 100
    :goto_b
    if-eqz v0, :cond_4

    .line 102
    :try_start_b
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_4

    .line 106
    :goto_c
    const/4 v0, 0x0

    .line 108
    :cond_4
    throw v9

    .line 103
    :catch_4
    move-exception v2

    .line 104
    .restart local v2    # "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_c

    .line 103
    .end local v2    # "e":Ljava/io/IOException;
    :catch_5
    move-exception v2

    .line 104
    .restart local v2    # "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 110
    .end local v2    # "e":Ljava/io/IOException;
    :cond_5
    const/4 v9, 0x2

    goto/16 :goto_3

    .line 112
    :cond_6
    sget v9, Lcom/com2us/wrapper/SoundManager;->g_volEFT:I

    goto/16 :goto_4

    .line 99
    .end local v7    # "soundID":I
    .restart local v8    # "soundID":I
    :catchall_1
    move-exception v9

    move v7, v8

    .end local v8    # "soundID":I
    .restart local v7    # "soundID":I
    goto :goto_b

    .line 92
    .restart local v1    # "clip":Lcom/com2us/wrapper/AudioClip;
    .restart local v2    # "e":Ljava/io/IOException;
    .restart local v4    # "file":Ljava/io/File;
    .restart local v5    # "fis":Ljava/io/FileInputStream;
    .restart local v6    # "res_path_outter":Ljava/lang/String;
    :catch_6
    move-exception v3

    goto :goto_9

    .line 79
    .end local v2    # "e":Ljava/io/IOException;
    .end local v4    # "file":Ljava/io/File;
    .end local v5    # "fis":Ljava/io/FileInputStream;
    .end local v6    # "res_path_outter":Ljava/lang/String;
    .end local v7    # "soundID":I
    .restart local v8    # "soundID":I
    :catch_7
    move-exception v2

    goto/16 :goto_6
.end method

.method public SoundDestroy(I)I
    .locals 6
    .param p1, "soundID"    # I

    .prologue
    .line 118
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 119
    const/4 v3, -0x1

    .line 149
    :goto_0
    return v3

    .line 121
    :cond_0
    const/4 v1, 0x0

    .line 124
    .local v1, "isCurBGM":Z
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_4

    .line 125
    const/4 v2, 0x1

    .line 126
    .local v2, "isStreaming":Z
    sget v3, Lcom/com2us/wrapper/SoundManager;->g_curBGM:I

    if-ne v3, p1, :cond_1

    .line 127
    const/4 v1, 0x1

    .line 129
    :cond_1
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/AudioClip;

    .line 130
    .local v0, "clip":Lcom/com2us/wrapper/AudioClip;
    invoke-virtual {v0}, Lcom/com2us/wrapper/AudioClip;->release()V

    .line 131
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    .end local v0    # "clip":Lcom/com2us/wrapper/AudioClip;
    :goto_1
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->volumeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 141
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    :cond_2
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->stateMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    if-eqz v1, :cond_3

    .line 147
    invoke-virtual {p0, v2}, Lcom/com2us/wrapper/SoundManager;->FindCurSound(Z)V

    .line 149
    :cond_3
    const/4 v3, 0x0

    goto :goto_0

    .line 133
    .end local v2    # "isStreaming":Z
    :cond_4
    const/4 v2, 0x0

    .line 134
    .restart local v2    # "isStreaming":Z
    sget v3, Lcom/com2us/wrapper/SoundManager;->g_curEFT:I

    if-ne v3, p1, :cond_5

    .line 135
    const/4 v1, 0x1

    .line 137
    :cond_5
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v3, p1}, Landroid/media/SoundPool;->unload(I)Z

    goto :goto_1
.end method

.method public SoundGetVolume(I)I
    .locals 2
    .param p1, "soundID"    # I

    .prologue
    .line 317
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 318
    const/4 v0, -0x1

    .line 319
    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->volumeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0
.end method

.method public SoundPause(I)I
    .locals 5
    .param p1, "soundID"    # I

    .prologue
    const/4 v2, -0x1

    .line 186
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 200
    :cond_0
    :goto_0
    return v2

    .line 188
    :cond_1
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 191
    sget-object v2, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    .line 192
    sget-object v2, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/AudioClip;

    .line 193
    .local v0, "clip":Lcom/com2us/wrapper/AudioClip;
    invoke-virtual {v0}, Lcom/com2us/wrapper/AudioClip;->pause()V

    .line 199
    .end local v0    # "clip":Lcom/com2us/wrapper/AudioClip;
    :goto_1
    sget-object v2, Lcom/com2us/wrapper/SoundManager;->stateMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    const/4 v2, 0x0

    goto :goto_0

    .line 195
    :cond_2
    sget-object v2, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 196
    .local v1, "streamID":I
    sget-object v2, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v2, v1}, Landroid/media/SoundPool;->pause(I)V

    goto :goto_1
.end method

.method public SoundPlay(IZ)I
    .locals 11
    .param p1, "soundID"    # I
    .param p2, "repeat"    # Z

    .prologue
    const/4 v4, 0x1

    const/4 v5, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    .line 153
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 182
    :goto_0
    return v5

    .line 157
    :cond_0
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->volumeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float v2, v0, v1

    .line 159
    .local v2, "volume":F
    iget-object v0, p0, Lcom/com2us/wrapper/SoundManager;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperData;->isAppRunning()Z

    move-result v0

    if-nez v0, :cond_1

    .line 160
    const/4 v2, 0x0

    .line 161
    :cond_1
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 163
    .local v8, "isStream":I
    if-ne v8, v4, :cond_4

    .line 164
    move v9, p1

    .line 165
    .local v9, "streamID":I
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/com2us/wrapper/AudioClip;

    .line 166
    .local v7, "clip":Lcom/com2us/wrapper/AudioClip;
    iget-object v0, p0, Lcom/com2us/wrapper/SoundManager;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperData;->isAppRunning()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 167
    if-eqz p2, :cond_3

    .line 168
    invoke-virtual {v7, v2}, Lcom/com2us/wrapper/AudioClip;->loop(F)V

    .line 172
    :cond_2
    :goto_1
    sput p1, Lcom/com2us/wrapper/SoundManager;->g_curBGM:I

    .line 180
    .end local v7    # "clip":Lcom/com2us/wrapper/AudioClip;
    :goto_2
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->stateMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v5, v10

    .line 182
    goto :goto_0

    .line 170
    .restart local v7    # "clip":Lcom/com2us/wrapper/AudioClip;
    :cond_3
    invoke-virtual {v7, v2}, Lcom/com2us/wrapper/AudioClip;->play(F)V

    goto :goto_1

    .line 174
    .end local v7    # "clip":Lcom/com2us/wrapper/AudioClip;
    .end local v9    # "streamID":I
    :cond_4
    if-eqz p2, :cond_5

    .line 175
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    move v1, p1

    move v3, v2

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    move-result v9

    .line 178
    .restart local v9    # "streamID":I
    :goto_3
    sput p1, Lcom/com2us/wrapper/SoundManager;->g_curEFT:I

    goto :goto_2

    .line 177
    .end local v9    # "streamID":I
    :cond_5
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    move v1, p1

    move v3, v2

    move v4, v10

    move v5, v10

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    move-result v9

    .restart local v9    # "streamID":I
    goto :goto_3
.end method

.method public SoundPrepare(I)I
    .locals 2
    .param p1, "soundID"    # I

    .prologue
    .line 250
    sget-object v0, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 251
    const/4 v0, -0x1

    .line 252
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public SoundResume(I)I
    .locals 7
    .param p1, "soundID"    # I

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    .line 204
    sget-object v5, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 221
    :cond_0
    :goto_0
    return v3

    .line 206
    :cond_1
    sget-object v5, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 209
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->volumeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, 0x42c80000    # 100.0f

    div-float v2, v3, v5

    .line 211
    .local v2, "volume":F
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_2

    .line 212
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/AudioClip;

    .line 213
    .local v0, "clip":Lcom/com2us/wrapper/AudioClip;
    invoke-virtual {v0, v2}, Lcom/com2us/wrapper/AudioClip;->setVolume(F)V

    .line 214
    invoke-virtual {v0}, Lcom/com2us/wrapper/AudioClip;->resume()V

    .line 220
    .end local v0    # "clip":Lcom/com2us/wrapper/AudioClip;
    :goto_1
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->stateMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v3, v4

    .line 221
    goto :goto_0

    .line 216
    :cond_2
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 217
    .local v1, "streamID":I
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v3, v1}, Landroid/media/SoundPool;->resume(I)V

    goto :goto_1
.end method

.method public SoundSetVolume(II)I
    .locals 6
    .param p1, "soundID"    # I
    .param p2, "level"    # I

    .prologue
    .line 324
    int-to-float v3, p2

    const/high16 v4, 0x42c80000    # 100.0f

    div-float v2, v3, v4

    .line 326
    .local v2, "volume":F
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 327
    const/4 v3, -0x1

    .line 338
    :goto_0
    return v3

    .line 328
    :cond_0
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->volumeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 330
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 331
    .local v1, "streamID":I
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    .line 332
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/AudioClip;

    .line 333
    .local v0, "clip":Lcom/com2us/wrapper/AudioClip;
    invoke-virtual {v0, v2}, Lcom/com2us/wrapper/AudioClip;->setVolume(F)V

    .line 338
    .end local v0    # "clip":Lcom/com2us/wrapper/AudioClip;
    .end local v1    # "streamID":I
    :cond_1
    :goto_1
    const/4 v3, 0x0

    goto :goto_0

    .line 335
    .restart local v1    # "streamID":I
    :cond_2
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v3, v1, v2, v2}, Landroid/media/SoundPool;->setVolume(IFF)V

    goto :goto_1
.end method

.method public SoundStop(I)I
    .locals 7
    .param p1, "soundID"    # I

    .prologue
    const/4 v6, 0x1

    const/4 v3, -0x1

    .line 225
    sget-object v4, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 246
    :cond_0
    :goto_0
    return v3

    .line 227
    :cond_1
    sget-object v4, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 231
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->streamTypeMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v6, :cond_2

    .line 232
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->clipMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/AudioClip;

    .line 233
    .local v0, "clip":Lcom/com2us/wrapper/AudioClip;
    invoke-virtual {v0}, Lcom/com2us/wrapper/AudioClip;->stop()V

    .line 234
    const/4 v1, 0x1

    .line 243
    .end local v0    # "clip":Lcom/com2us/wrapper/AudioClip;
    .local v1, "isStreaming":Z
    :goto_1
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->stateMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    invoke-virtual {p0, v1}, Lcom/com2us/wrapper/SoundManager;->FindCurSound(Z)V

    .line 246
    const/4 v3, 0x0

    goto :goto_0

    .line 237
    .end local v1    # "isStreaming":Z
    :cond_2
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 238
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->playingMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 239
    .local v2, "streamID":I
    sget-object v3, Lcom/com2us/wrapper/SoundManager;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v3, v2}, Landroid/media/SoundPool;->stop(I)V

    .line 241
    .end local v2    # "streamID":I
    :cond_3
    const/4 v1, 0x0

    .restart local v1    # "isStreaming":Z
    goto :goto_1
.end method

.method public StopAll(Z)V
    .locals 2
    .param p1, "isStreaming"    # Z

    .prologue
    const/4 v1, -0x1

    .line 270
    if-eqz p1, :cond_2

    .line 271
    :goto_0
    sget v0, Lcom/com2us/wrapper/SoundManager;->g_curBGM:I

    if-ne v0, v1, :cond_0

    .line 277
    :goto_1
    return-void

    .line 272
    :cond_0
    invoke-virtual {p0, p1}, Lcom/com2us/wrapper/SoundManager;->StopCurrent(Z)V

    goto :goto_0

    .line 275
    :cond_1
    invoke-virtual {p0, p1}, Lcom/com2us/wrapper/SoundManager;->StopCurrent(Z)V

    .line 274
    :cond_2
    sget v0, Lcom/com2us/wrapper/SoundManager;->g_curEFT:I

    if-ne v0, v1, :cond_1

    goto :goto_1
.end method

.method public StopCurrent(Z)V
    .locals 1
    .param p1, "isStreaming"    # Z

    .prologue
    .line 263
    if-eqz p1, :cond_0

    sget v0, Lcom/com2us/wrapper/SoundManager;->g_curBGM:I

    .line 264
    .local v0, "soundID":I
    :goto_0
    if-gez v0, :cond_1

    .line 267
    :goto_1
    return-void

    .line 263
    .end local v0    # "soundID":I
    :cond_0
    sget v0, Lcom/com2us/wrapper/SoundManager;->g_curEFT:I

    goto :goto_0

    .line 266
    .restart local v0    # "soundID":I
    :cond_1
    invoke-virtual {p0, v0}, Lcom/com2us/wrapper/SoundManager;->SoundStop(I)I

    goto :goto_1
.end method

.method public setActivity(Landroid/app/Activity;)V
    .locals 0
    .param p1, "_activity"    # Landroid/app/Activity;

    .prologue
    .line 60
    sput-object p1, Lcom/com2us/wrapper/SoundManager;->activity:Landroid/app/Activity;

    .line 61
    return-void
.end method
