.class public Lcom/com2us/wrapper/GyroManager;
.super Ljava/lang/Object;
.source "GyroManager.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field private g_curTime:J

.field private g_preTime:J

.field private gyro:[F

.field private mOrientation:I

.field private mRotation:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 28
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/com2us/wrapper/GyroManager;-><init>(I)V

    .line 29
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "_orientation"    # I

    .prologue
    .line 37
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/com2us/wrapper/GyroManager;-><init>(II)V

    .line 38
    return-void
.end method

.method public constructor <init>(II)V
    .locals 4
    .param p1, "_orientation"    # I
    .param p2, "_rotation"    # I

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_preTime:J

    .line 17
    iput-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    .line 18
    const/4 v0, 0x3

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    .line 19
    iput v1, p0, Lcom/com2us/wrapper/GyroManager;->mRotation:I

    .line 20
    iput v1, p0, Lcom/com2us/wrapper/GyroManager;->mOrientation:I

    .line 46
    iput p1, p0, Lcom/com2us/wrapper/GyroManager;->mOrientation:I

    .line 47
    iput p2, p0, Lcom/com2us/wrapper/GyroManager;->mRotation:I

    .line 48
    return-void
.end method

.method private LandscapeSenser(Landroid/hardware/SensorEvent;)V
    .locals 10
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    .line 129
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 132
    .local v1, "value":[F
    iget-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    .line 134
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    .line 137
    :cond_0
    iget-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    iput-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_preTime:J

    .line 138
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    .line 139
    iget-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    iget-wide v4, p0, Lcom/com2us/wrapper/GyroManager;->g_preTime:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const v3, 0x3be56042    # 0.007f

    mul-float/2addr v2, v3

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 141
    .local v0, "ratio":F
    iget-object v2, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    iget-object v3, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    aget v3, v3, v7

    sub-float v4, v6, v0

    mul-float/2addr v3, v4

    aget v4, v1, v8

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    aput v3, v2, v7

    .line 142
    iget-object v2, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    iget-object v3, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    aget v3, v3, v8

    sub-float v4, v6, v0

    mul-float/2addr v3, v4

    aget v4, v1, v7

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    aput v3, v2, v8

    .line 143
    iget-object v2, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    iget-object v3, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    aget v3, v3, v9

    sub-float v4, v6, v0

    mul-float/2addr v3, v4

    aget v4, v1, v9

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    aput v3, v2, v9

    .line 144
    return-void
.end method

.method private PortraitSenser(Landroid/hardware/SensorEvent;)V
    .locals 10
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    .line 110
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 113
    .local v1, "value":[F
    iget-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    .line 115
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    .line 118
    :cond_0
    iget-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    iput-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_preTime:J

    .line 119
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    .line 120
    iget-wide v2, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    iget-wide v4, p0, Lcom/com2us/wrapper/GyroManager;->g_preTime:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const v3, 0x3be56042    # 0.007f

    mul-float/2addr v2, v3

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 122
    .local v0, "ratio":F
    iget-object v2, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    iget-object v3, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    aget v3, v3, v7

    sub-float v4, v6, v0

    mul-float/2addr v3, v4

    aget v4, v1, v7

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    aput v3, v2, v7

    .line 123
    iget-object v2, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    iget-object v3, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    aget v3, v3, v8

    sub-float v4, v6, v0

    mul-float/2addr v3, v4

    aget v4, v1, v8

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    aput v3, v2, v8

    .line 124
    iget-object v2, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    iget-object v3, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    aget v3, v3, v9

    sub-float v4, v6, v0

    mul-float/2addr v3, v4

    aget v4, v1, v9

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    aput v3, v2, v9

    .line 125
    return-void
.end method


# virtual methods
.method public getGyro()[F
    .locals 1

    .prologue
    .line 67
    iget-object v0, p0, Lcom/com2us/wrapper/GyroManager;->gyro:[F

    return-object v0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .prologue
    .line 71
    return-void
.end method

.method public onResume()V
    .locals 2

    .prologue
    .line 52
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/com2us/wrapper/GyroManager;->g_curTime:J

    .line 53
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 2
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .prologue
    .line 74
    iget v0, p0, Lcom/com2us/wrapper/GyroManager;->mOrientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 76
    iget v0, p0, Lcom/com2us/wrapper/GyroManager;->mRotation:I

    packed-switch v0, :pswitch_data_0

    .line 106
    :cond_0
    :goto_0
    return-void

    .line 81
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/GyroManager;->PortraitSenser(Landroid/hardware/SensorEvent;)V

    goto :goto_0

    .line 86
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/GyroManager;->LandscapeSenser(Landroid/hardware/SensorEvent;)V

    goto :goto_0

    .line 90
    :cond_1
    iget v0, p0, Lcom/com2us/wrapper/GyroManager;->mOrientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 92
    iget v0, p0, Lcom/com2us/wrapper/GyroManager;->mRotation:I

    packed-switch v0, :pswitch_data_1

    goto :goto_0

    .line 97
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/GyroManager;->LandscapeSenser(Landroid/hardware/SensorEvent;)V

    goto :goto_0

    .line 102
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/GyroManager;->PortraitSenser(Landroid/hardware/SensorEvent;)V

    goto :goto_0

    .line 76
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch

    .line 92
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_3
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
