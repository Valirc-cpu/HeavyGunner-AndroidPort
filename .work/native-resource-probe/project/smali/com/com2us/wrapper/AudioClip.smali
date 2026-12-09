.class public Lcom/com2us/wrapper/AudioClip;
.super Ljava/lang/Object;
.source "AudioClip.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/wrapper/AudioClip$SavedEvent;,
        Lcom/com2us/wrapper/AudioClip$onPreparedListener;
    }
.end annotation


# instance fields
.field private final METHOD_CONSTANT_LOOP:I

.field private final METHOD_CONSTANT_PAUSE:I

.field private final METHOD_CONSTANT_PLAY:I

.field private final METHOD_CONSTANT_PLAY_WITH_VOL:I

.field private final METHOD_CONSTANT_RELEASE:I

.field private final METHOD_CONSTANT_RESUME:I

.field private final METHOD_CONSTANT_SET_VOLUME:I

.field private final METHOD_CONSTANT_STOP:I

.field private mLoop:Z

.field private mPlayer:Landroid/media/MediaPlayer;

.field private mPlaying:Z

.field private mPrepared:Z

.field private name:Ljava/lang/String;

.field private savedEvent:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/com2us/wrapper/AudioClip$SavedEvent;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "resID"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 22
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 23
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    .line 33
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    .line 35
    iput v1, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PLAY:I

    .line 36
    iput v2, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PLAY_WITH_VOL:I

    .line 37
    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PAUSE:I

    .line 38
    const/4 v0, 0x3

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_RESUME:I

    .line 39
    const/4 v0, 0x4

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_STOP:I

    .line 40
    const/4 v0, 0x5

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_LOOP:I

    .line 41
    const/4 v0, 0x6

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_RELEASE:I

    .line 42
    const/4 v0, 0x7

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_SET_VOLUME:I

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->name:Ljava/lang/String;

    .line 69
    invoke-static {p1, p2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    .line 70
    iput-boolean v2, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 71
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    iget-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 72
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/res/AssetFileDescriptor;)V
    .locals 8
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "afd"    # Landroid/content/res/AssetFileDescriptor;

    .prologue
    const/4 v7, 0x1

    const/4 v1, 0x0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 22
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 23
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    .line 33
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    .line 35
    iput v1, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PLAY:I

    .line 36
    iput v7, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PLAY_WITH_VOL:I

    .line 37
    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PAUSE:I

    .line 38
    const/4 v0, 0x3

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_RESUME:I

    .line 39
    const/4 v0, 0x4

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_STOP:I

    .line 40
    const/4 v0, 0x5

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_LOOP:I

    .line 41
    const/4 v0, 0x6

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_RELEASE:I

    .line 42
    const/4 v0, 0x7

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_SET_VOLUME:I

    .line 82
    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->name:Ljava/lang/String;

    .line 83
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    .line 85
    :try_start_0
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 86
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/com2us/wrapper/AudioClip$onPreparedListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/com2us/wrapper/AudioClip$onPreparedListener;-><init>(Lcom/com2us/wrapper/AudioClip;Lcom/com2us/wrapper/AudioClip$onPreparedListener;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 87
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 95
    :goto_0
    iput-boolean v7, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 96
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    iget-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 97
    return-void

    .line 88
    :catch_0
    move-exception v6

    .line 89
    .local v6, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v6}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    .line 90
    .end local v6    # "e":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v6

    .line 91
    .local v6, "e":Ljava/lang/IllegalStateException;
    invoke-virtual {v6}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    .line 92
    .end local v6    # "e":Ljava/lang/IllegalStateException;
    :catch_2
    move-exception v6

    .line 93
    .local v6, "e":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 22
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 23
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    .line 33
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    .line 35
    iput v1, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PLAY:I

    .line 36
    iput v2, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PLAY_WITH_VOL:I

    .line 37
    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PAUSE:I

    .line 38
    const/4 v0, 0x3

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_RESUME:I

    .line 39
    const/4 v0, 0x4

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_STOP:I

    .line 40
    const/4 v0, 0x5

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_LOOP:I

    .line 41
    const/4 v0, 0x6

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_RELEASE:I

    .line 42
    const/4 v0, 0x7

    iput v0, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_SET_VOLUME:I

    .line 75
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->name:Ljava/lang/String;

    .line 76
    invoke-static {p1, p2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    .line 77
    iput-boolean v2, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 78
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    iget-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 79
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/io/FileDescriptor;)V
    .locals 5
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fd"    # Ljava/io/FileDescriptor;

    .prologue
    const/4 v4, 0x1

    const/4 v2, 0x0

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-boolean v2, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 22
    iput-boolean v2, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 23
    iput-boolean v2, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    .line 33
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    .line 35
    iput v2, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PLAY:I

    .line 36
    iput v4, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PLAY_WITH_VOL:I

    .line 37
    const/4 v1, 0x2

    iput v1, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_PAUSE:I

    .line 38
    const/4 v1, 0x3

    iput v1, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_RESUME:I

    .line 39
    const/4 v1, 0x4

    iput v1, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_STOP:I

    .line 40
    const/4 v1, 0x5

    iput v1, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_LOOP:I

    .line 41
    const/4 v1, 0x6

    iput v1, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_RELEASE:I

    .line 42
    const/4 v1, 0x7

    iput v1, p0, Lcom/com2us/wrapper/AudioClip;->METHOD_CONSTANT_SET_VOLUME:I

    .line 100
    invoke-virtual {p2}, Ljava/io/FileDescriptor;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/wrapper/AudioClip;->name:Ljava/lang/String;

    .line 101
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    .line 103
    :try_start_0
    iget-object v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    .line 104
    iget-object v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    new-instance v2, Lcom/com2us/wrapper/AudioClip$onPreparedListener;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/com2us/wrapper/AudioClip$onPreparedListener;-><init>(Lcom/com2us/wrapper/AudioClip;Lcom/com2us/wrapper/AudioClip$onPreparedListener;)V

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 105
    iget-object v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 113
    :goto_0
    iput-boolean v4, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 114
    iget-object v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    iget-boolean v2, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 115
    return-void

    .line 106
    :catch_0
    move-exception v0

    .line 107
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    .line 108
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v0

    .line 109
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    .line 110
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :catch_2
    move-exception v0

    .line 111
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/AudioClip;Z)V
    .locals 0

    .prologue
    .line 23
    iput-boolean p1, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    return-void
.end method

.method static synthetic access$1(Lcom/com2us/wrapper/AudioClip;)Ljava/util/Vector;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 222
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->name:Ljava/lang/String;

    return-object v0
.end method

.method public declared-synchronized loop(F)V
    .locals 3
    .param p1, "vol"    # F

    .prologue
    .line 198
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    if-nez v0, :cond_1

    .line 199
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    new-instance v1, Lcom/com2us/wrapper/AudioClip$SavedEvent;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v2, p1}, Lcom/com2us/wrapper/AudioClip$SavedEvent;-><init>(Lcom/com2us/wrapper/AudioClip;IF)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 202
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 203
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 204
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 205
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 206
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 207
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 198
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized pause()V
    .locals 4

    .prologue
    .line 154
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    if-nez v0, :cond_1

    .line 155
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    new-instance v1, Lcom/com2us/wrapper/AudioClip$SavedEvent;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/com2us/wrapper/AudioClip$SavedEvent;-><init>(Lcom/com2us/wrapper/AudioClip;IF)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 158
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    if-eqz v0, :cond_0

    .line 159
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 160
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 154
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized play()V
    .locals 4

    .prologue
    .line 118
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    if-nez v0, :cond_1

    .line 119
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    new-instance v1, Lcom/com2us/wrapper/AudioClip$SavedEvent;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/com2us/wrapper/AudioClip$SavedEvent;-><init>(Lcom/com2us/wrapper/AudioClip;IF)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 122
    :cond_1
    const/4 v0, 0x0

    :try_start_1
    iput-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 123
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    iget-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 124
    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    if-eqz v0, :cond_2

    .line 125
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 118
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 128
    :cond_2
    :try_start_2
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 129
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 130
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 131
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public declared-synchronized play(F)V
    .locals 3
    .param p1, "vol"    # F

    .prologue
    .line 136
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    if-nez v0, :cond_1

    .line 137
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    new-instance v1, Lcom/com2us/wrapper/AudioClip$SavedEvent;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2, p1}, Lcom/com2us/wrapper/AudioClip$SavedEvent;-><init>(Lcom/com2us/wrapper/AudioClip;IF)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 140
    :cond_1
    const/4 v0, 0x0

    :try_start_1
    iput-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 141
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 142
    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    if-eqz v0, :cond_2

    .line 143
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 145
    :cond_2
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 146
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 147
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 148
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 136
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public release()V
    .locals 4

    .prologue
    .line 211
    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    if-nez v0, :cond_1

    .line 212
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    new-instance v1, Lcom/com2us/wrapper/AudioClip$SavedEvent;

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/com2us/wrapper/AudioClip$SavedEvent;-><init>(Lcom/com2us/wrapper/AudioClip;IF)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 219
    :cond_0
    :goto_0
    return-void

    .line 215
    :cond_1
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 217
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    goto :goto_0
.end method

.method public declared-synchronized resume()V
    .locals 4

    .prologue
    .line 166
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    if-nez v0, :cond_1

    .line 167
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    new-instance v1, Lcom/com2us/wrapper/AudioClip$SavedEvent;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/com2us/wrapper/AudioClip$SavedEvent;-><init>(Lcom/com2us/wrapper/AudioClip;IF)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 176
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 170
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    if-nez v0, :cond_0

    .line 171
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 172
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    iget-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 173
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 166
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setVolume(F)V
    .locals 3
    .param p1, "vol"    # F

    .prologue
    .line 226
    iget-boolean v0, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    if-nez v0, :cond_1

    .line 227
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    new-instance v1, Lcom/com2us/wrapper/AudioClip$SavedEvent;

    const/4 v2, 0x7

    invoke-direct {v1, p0, v2, p1}, Lcom/com2us/wrapper/AudioClip$SavedEvent;-><init>(Lcom/com2us/wrapper/AudioClip;IF)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 232
    :cond_0
    :goto_0
    return-void

    .line 230
    :cond_1
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 231
    iget-object v0, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    goto :goto_0
.end method

.method public declared-synchronized stop()V
    .locals 5

    .prologue
    .line 179
    monitor-enter p0

    :try_start_0
    iget-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mPrepared:Z

    if-nez v1, :cond_1

    .line 180
    iget-object v1, p0, Lcom/com2us/wrapper/AudioClip;->savedEvent:Ljava/util/Vector;

    new-instance v2, Lcom/com2us/wrapper/AudioClip$SavedEvent;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-direct {v2, p0, v3, v4}, Lcom/com2us/wrapper/AudioClip$SavedEvent;-><init>(Lcom/com2us/wrapper/AudioClip;IF)V

    invoke-virtual {v1, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 184
    :cond_1
    const/4 v1, 0x0

    :try_start_1
    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mLoop:Z

    .line 185
    iget-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    if-eqz v1, :cond_0

    .line 186
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlaying:Z

    .line 187
    iget-object v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 188
    iget-object v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 189
    iget-object v1, p0, Lcom/com2us/wrapper/AudioClip;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->pause()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 192
    :catch_0
    move-exception v0

    .line 193
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 179
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method
