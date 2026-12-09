.class public Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;
.super Ljava/lang/Object;
.source "AppVersionCheck.java"

# interfaces
.implements Lcom/com2us/module/activeuser/ActiveUserModule;


# static fields
.field private static final AVC_RECEIVE_DATA:I = 0x0

.field private static final HOUR:J = 0x36ee80L


# instance fields
.field private activity:Landroid/app/Activity;

.field volatile cancelStr:Ljava/lang/String;

.field private dialog:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;

.field private glView:Landroid/opengl/GLSurfaceView;

.field private isShownDialog:Z

.field private jniResponsePointer:I

.field private listener:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;

.field private final logger:Lcom/com2us/module/util/Logger;

.field volatile okStr:Ljava/lang/String;

.field volatile period:I

.field private requestedTime:J

.field private sdf:Ljava/text/SimpleDateFormat;

.field volatile text:Ljava/lang/String;

.field volatile url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;Lcom/com2us/module/util/Logger;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Landroid/opengl/GLSurfaceView;
    .param p3, "logger"    # Lcom/com2us/module/util/Logger;

    .prologue
    .line 72
    invoke-direct {p0, p1, p3}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;-><init>(Landroid/app/Activity;Lcom/com2us/module/util/Logger;)V

    .line 73
    iput-object p2, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->glView:Landroid/opengl/GLSurfaceView;

    .line 75
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/module/util/Logger;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "logger"    # Lcom/com2us/module/util/Logger;

    .prologue
    const/4 v0, 0x0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-boolean v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->isShownDialog:Z

    .line 41
    iput v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->jniResponsePointer:I

    .line 44
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->glView:Landroid/opengl/GLSurfaceView;

    .line 46
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy/MM/dd_HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->sdf:Ljava/text/SimpleDateFormat;

    .line 56
    iput-object p1, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->activity:Landroid/app/Activity;

    .line 57
    iput-object p2, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    .line 59
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;)Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->dialog:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$2(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;)V
    .locals 0

    .prologue
    .line 37
    iput-object p1, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->dialog:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;

    return-void
.end method

.method private native jniReceivedResponse(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 99
    invoke-virtual {p0, v0}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->setReponseListener(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;)V

    .line 100
    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->dialog:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;

    .line 102
    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->activity:Landroid/app/Activity;

    .line 104
    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->glView:Landroid/opengl/GLSurfaceView;

    .line 105
    return-void
.end method

.method public isExecutable()Z
    .locals 12

    .prologue
    .line 136
    const-string v6, "appversioncheck_period"

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUserProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 137
    .local v5, "str":Ljava/lang/String;
    if-eqz v5, :cond_0

    .line 139
    :try_start_0
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->period:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 145
    :cond_0
    :goto_0
    const-string v6, "appversioncheck_request_time"

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUserProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 146
    if-eqz v5, :cond_1

    .line 148
    :try_start_1
    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->requestedTime:J
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 155
    :cond_1
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 156
    .local v0, "currentTime":J
    const/4 v3, 0x0

    .line 157
    .local v3, "isExecutable":Z
    iget-wide v6, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->requestedTime:J

    sub-long v6, v0, v6

    const-wide/32 v8, 0x36ee80

    iget v10, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->period:I

    int-to-long v10, v10

    mul-long/2addr v8, v10

    cmp-long v6, v6, v8

    if-lez v6, :cond_2

    .line 158
    iput-wide v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->requestedTime:J

    .line 159
    const/4 v3, 0x1

    .line 161
    :cond_2
    iget-object v6, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v6}, Lcom/com2us/module/util/Logger;->isLogged()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 162
    new-instance v4, Ljava/text/SimpleDateFormat;

    invoke-direct {v4}, Ljava/text/SimpleDateFormat;-><init>()V

    .line 164
    .local v4, "sdf":Ljava/text/SimpleDateFormat;
    iget-object v6, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "[AppVersionCheck][isExecutable]"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " : period="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->period:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 165
    const-string v8, ", requestedTime="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 166
    new-instance v8, Ljava/util/Date;

    iget-wide v9, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->requestedTime:J

    invoke-direct {v8, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 164
    invoke-virtual {v6, v7}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 168
    .end local v4    # "sdf":Ljava/text/SimpleDateFormat;
    :cond_3
    return v3

    .line 140
    .end local v0    # "currentTime":J
    .end local v3    # "isExecutable":Z
    :catch_0
    move-exception v2

    .line 141
    .local v2, "e":Ljava/lang/NumberFormatException;
    iget-object v6, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    const-string v7, "[AppVersionCheck][isExecutable] parseInt : period \n"

    invoke-virtual {v6, v7, v2}, Lcom/com2us/module/util/Logger;->w(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 142
    const/4 v6, 0x0

    iput v6, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->period:I

    goto :goto_0

    .line 149
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :catch_1
    move-exception v2

    .line 150
    .restart local v2    # "e":Ljava/lang/NumberFormatException;
    iget-object v6, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    const-string v7, "[AppVersionCheck][isExecutable] parseInt : requestTime\n"

    invoke-virtual {v6, v7, v2}, Lcom/com2us/module/util/Logger;->w(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 151
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->requestedTime:J

    goto :goto_1
.end method

.method public responseNetwork(Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;)V
    .locals 6
    .param p1, "data"    # Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;

    .prologue
    .line 174
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[AppVersionCheck][responseNetwork]"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 175
    iget-boolean v0, p1, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedVerCheck:Z

    if-eqz v0, :cond_5

    .line 176
    const-string v0, "appversioncheck_period"

    iget v1, p1, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckPeriod:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/module/activeuser/ActiveUserProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    const-string v0, "appversioncheck_request_time"

    iget-wide v1, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->requestedTime:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/module/activeuser/ActiveUserProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    iget-object v0, p1, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckMsg:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->text:Ljava/lang/String;

    .line 180
    iget-object v0, p1, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckOk:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->okStr:Ljava/lang/String;

    .line 182
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->okStr:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->okStr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 183
    :cond_0
    const-string v0, "OK"

    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->okStr:Ljava/lang/String;

    .line 185
    :cond_1
    iget-object v0, p1, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckCancel:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->cancelStr:Ljava/lang/String;

    .line 187
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->cancelStr:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->cancelStr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3

    .line 188
    :cond_2
    const-string v0, "Cancel"

    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->cancelStr:Ljava/lang/String;

    .line 190
    :cond_3
    iget-object v0, p1, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckUrl:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->url:Ljava/lang/String;

    .line 196
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->listener:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->listener:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;

    iget-object v1, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->text:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->okStr:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->cancelStr:Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->url:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;->receivedResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    :cond_4
    iget v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->jniResponsePointer:I

    if-eqz v0, :cond_5

    .line 199
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[AppVersionCheck][responseNetwork]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 200
    const-string v2, "text="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 201
    const-string v2, ", url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 202
    const-string v2, ",period="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->period:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 199
    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 203
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[AppVersionCheck][responseNetwork]jniResponsePointer="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->jniResponsePointer:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 204
    iget v1, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->jniResponsePointer:I

    iget-object v2, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->text:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->url:Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->okStr:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->cancelStr:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->jniReceivedResponse(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[AppVersionCheck][responseNetwork] jniReceivedResponse has been called"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 209
    :cond_5
    return-void
.end method

.method public setJNIReponseListener(I)V
    .locals 3
    .param p1, "callbackPointer"    # I

    .prologue
    .line 91
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[AppVersionCheck][setNativeReponseListener]pointer : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 92
    iput p1, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->jniResponsePointer:I

    .line 93
    return-void
.end method

.method public setReponseListener(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;

    .prologue
    .line 81
    iput-object p1, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->listener:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;

    .line 82
    return-void
.end method

.method public showDialog()V
    .locals 3

    .prologue
    .line 109
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[AppVersionCheck][showDialog]text="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 110
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->text:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 113
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->dialog:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->dialog:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->dialog:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck$1;

    invoke-direct {v1, p0}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck$1;-><init>(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 131
    :cond_1
    return-void
.end method
