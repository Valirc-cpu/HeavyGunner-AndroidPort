.class public Lcom/com2us/wrapper/WrapperProtection;
.super Ljava/lang/Object;
.source "WrapperProtection.java"


# static fields
.field private static final MemoryHackCheckType_Process:I = 0x1

.field private static final MemoryHackCheckType_Service:I = 0x4

.field private static final MemoryHackCheckType_Task:I = 0x2


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mHackAppList:[Ljava/lang/String;

.field private mResultDialog:Landroid/app/AlertDialog;

.field private mType:[I


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v0, 0x0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mActivity:Landroid/app/Activity;

    .line 35
    iput-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mResultDialog:Landroid/app/AlertDialog;

    .line 36
    iput-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    .line 38
    const/4 v0, 0x1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mType:[I

    .line 41
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperProtection;->mActivity:Landroid/app/Activity;

    .line 42
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/com2us/wrapper/WrapperProtection;->mType:[I

    invoke-direct {p0, v0, v1, v2}, Lcom/com2us/wrapper/WrapperProtection;->nativeHackAppDataInitialize(J[I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    .line 43
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperProtection;[Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 36
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    return-void
.end method

.method static synthetic access$1(Lcom/com2us/wrapper/WrapperProtection;)[Ljava/lang/String;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2(Lcom/com2us/wrapper/WrapperProtection;[Ljava/lang/String;J)V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/wrapper/WrapperProtection;->nativeSetHackAppData([Ljava/lang/String;J)V

    return-void
.end method

.method static synthetic access$3(Lcom/com2us/wrapper/WrapperProtection;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$4(Lcom/com2us/wrapper/WrapperProtection;Landroid/app/AlertDialog;)V
    .locals 0

    .prologue
    .line 35
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperProtection;->mResultDialog:Landroid/app/AlertDialog;

    return-void
.end method

.method static synthetic access$5(Lcom/com2us/wrapper/WrapperProtection;)Landroid/app/AlertDialog;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mResultDialog:Landroid/app/AlertDialog;

    return-object v0
.end method

.method private checkRunningProcess(Landroid/app/ActivityManager;)Z
    .locals 7
    .param p1, "activityManager"    # Landroid/app/ActivityManager;

    .prologue
    const/4 v4, 0x0

    .line 118
    iget-object v3, p0, Lcom/com2us/wrapper/WrapperProtection;->mType:[I

    aget v3, v3, v4

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_0

    .line 120
    invoke-virtual {p1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v2

    .line 121
    .local v2, "runningProcess":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_1

    .end local v0    # "i":I
    .end local v2    # "runningProcess":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    :cond_0
    move v3, v4

    .line 133
    :goto_1
    return v3

    .line 123
    .restart local v0    # "i":I
    .restart local v2    # "runningProcess":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    :cond_1
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_2
    iget-object v3, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    array-length v3, v3

    if-lt v1, v3, :cond_2

    .line 121
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 125
    :cond_2
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    iget-object v3, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    aget-object v5, v5, v1

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    aget-object v6, v6, v1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 127
    const/4 v3, 0x1

    goto :goto_1

    .line 123
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private checkRunningService(Landroid/app/ActivityManager;I)Z
    .locals 8
    .param p1, "activityManager"    # Landroid/app/ActivityManager;
    .param p2, "getTaskCount"    # I

    .prologue
    const/4 v5, 0x0

    .line 143
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperProtection;->mType:[I

    aget v4, v4, v5

    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_0

    .line 145
    invoke-virtual {p1, p2}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object v2

    .line 147
    .local v2, "rs":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningServiceInfo;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-lt v0, v4, :cond_1

    .end local v0    # "i":I
    .end local v2    # "rs":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningServiceInfo;>;"
    :cond_0
    move v4, v5

    .line 158
    :goto_1
    return v4

    .line 148
    .restart local v0    # "i":I
    .restart local v2    # "rs":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningServiceInfo;>;"
    :cond_1
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningServiceInfo;

    .line 149
    .local v3, "rsi":Landroid/app/ActivityManager$RunningServiceInfo;
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_2
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    array-length v4, v4

    if-lt v1, v4, :cond_2

    .line 147
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 151
    :cond_2
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager$RunningServiceInfo;

    iget-object v4, v4, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    aget-object v6, v6, v1

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    aget-object v7, v7, v1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v5, v7}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 153
    const/4 v4, 0x1

    goto :goto_1

    .line 149
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private checkTask(Landroid/app/ActivityManager;I)Z
    .locals 7
    .param p1, "activityManager"    # Landroid/app/ActivityManager;
    .param p2, "getTaskCount"    # I

    .prologue
    const/4 v4, 0x0

    .line 166
    iget-object v3, p0, Lcom/com2us/wrapper/WrapperProtection;->mType:[I

    aget v3, v3, v4

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_0

    .line 168
    invoke-virtual {p1, p2}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v2

    .line 169
    .local v2, "runningTask":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_1

    .end local v0    # "i":I
    .end local v2    # "runningTask":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;"
    :cond_0
    move v3, v4

    .line 181
    :goto_1
    return v3

    .line 171
    .restart local v0    # "i":I
    .restart local v2    # "runningTask":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;"
    :cond_1
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_2
    iget-object v3, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    array-length v3, v3

    if-lt v1, v3, :cond_2

    .line 169
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 173
    :cond_2
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v3, v3, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    aget-object v5, v5, v1

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperProtection;->mHackAppList:[Ljava/lang/String;

    aget-object v6, v6, v1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 175
    const/4 v3, 0x1

    goto :goto_1

    .line 171
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private native nativeHackAppDataInitialize(J[I)[Ljava/lang/Object;
.end method

.method private native nativeSetHackAppData([Ljava/lang/String;J)V
.end method


# virtual methods
.method public excute()Z
    .locals 4

    .prologue
    const/16 v3, 0x32

    .line 50
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperProtection;->mActivity:Landroid/app/Activity;

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 52
    .local v0, "activityManager":Landroid/app/ActivityManager;
    invoke-direct {p0, v0}, Lcom/com2us/wrapper/WrapperProtection;->checkRunningProcess(Landroid/app/ActivityManager;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0, v0, v3}, Lcom/com2us/wrapper/WrapperProtection;->checkTask(Landroid/app/ActivityManager;I)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0, v0, v3}, Lcom/com2us/wrapper/WrapperProtection;->checkRunningService(Landroid/app/ActivityManager;I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 54
    :cond_0
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperProtection;->showDialogAndExit()V

    .line 55
    const/4 v1, 0x1

    .line 58
    :goto_0
    return v1

    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getDataFromWeb()V
    .locals 2

    .prologue
    .line 70
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/wrapper/WrapperProtection$1;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/WrapperProtection$1;-><init>(Lcom/com2us/wrapper/WrapperProtection;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 110
    .local v0, "httpPostThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 111
    return-void
.end method

.method public showDialogAndExit()V
    .locals 2

    .prologue
    .line 190
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mResultDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 192
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperProtection;->mActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/wrapper/WrapperProtection$2;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/WrapperProtection$2;-><init>(Lcom/com2us/wrapper/WrapperProtection;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 231
    :cond_0
    return-void
.end method
