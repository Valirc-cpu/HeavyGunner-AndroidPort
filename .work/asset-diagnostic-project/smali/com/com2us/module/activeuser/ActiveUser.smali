.class public Lcom/com2us/module/activeuser/ActiveUser;
.super Lcom/com2us/module/AppStateAdapter;
.source "ActiveUser.java"

# interfaces
.implements Lcom/com2us/module/Modulable;
.implements Lcom/com2us/module/activeuser/Constants;


# static fields
.field public static final TERMS_GAME_SERVICE:I = 0x0

.field public static final TERMS_PRIVACY:I = 0x1

.field public static final TERMS_SMS:I = 0x2


# instance fields
.field private activity:Landroid/app/Activity;

.field private appVersionCheck:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;

.field private auModuleList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/module/activeuser/ActiveUserModule;",
            ">;"
        }
    .end annotation
.end field

.field private downloadCheck:Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;

.field private isDestroyed:Z

.field private isOpenedUserAgreeUI:Z

.field private jniUserAgreeNotifierPointer:I

.field private final logger:Lcom/com2us/module/util/Logger;

.field private userAgreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

.field private userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

.field private viewEx:Lcom/com2us/module/view/SurfaceViewWrapper;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v1, 0x0

    .line 49
    invoke-direct {p0}, Lcom/com2us/module/AppStateAdapter;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->auModuleList:Ljava/util/ArrayList;

    .line 44
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->isDestroyed:Z

    .line 46
    iput v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->jniUserAgreeNotifierPointer:I

    .line 47
    iput-boolean v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->isOpenedUserAgreeUI:Z

    .line 51
    iput-object p1, p0, Lcom/com2us/module/activeuser/ActiveUser;->activity:Landroid/app/Activity;

    .line 52
    const-string v0, "ActiveUser"

    invoke-static {v0, p1}, Lcom/com2us/module/util/LoggerGroup;->createLogger(Ljava/lang/String;Landroid/app/Activity;)Lcom/com2us/module/util/Logger;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->logger:Lcom/com2us/module/util/Logger;

    .line 54
    iput-boolean v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->isDestroyed:Z

    .line 56
    invoke-static {p1}, Lcom/com2us/module/activeuser/ActiveUserData;->create(Landroid/app/Activity;)V

    .line 58
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->auModuleList:Ljava/util/ArrayList;

    invoke-static {}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->getInstance()Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    new-instance v1, Lcom/com2us/module/activeuser/ActiveUser$1;

    invoke-direct {v1, p0, p1}, Lcom/com2us/module/activeuser/ActiveUser$1;-><init>(Lcom/com2us/module/activeuser/ActiveUser;Landroid/app/Activity;)V

    .line 95
    iget-object v2, p0, Lcom/com2us/module/activeuser/ActiveUser;->logger:Lcom/com2us/module/util/Logger;

    .line 60
    invoke-virtual {v0, p1, v1, v2}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->setParameter(Landroid/app/Activity;Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;Lcom/com2us/module/util/Logger;)V

    .line 97
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->auModuleList:Ljava/util/ArrayList;

    new-instance v1, Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;

    iget-object v2, p0, Lcom/com2us/module/activeuser/ActiveUser;->logger:Lcom/com2us/module/util/Logger;

    invoke-direct {v1, v2}, Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;-><init>(Lcom/com2us/module/util/Logger;)V

    iput-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->downloadCheck:Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->auModuleList:Ljava/util/ArrayList;

    new-instance v1, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;

    iget-object v2, p0, Lcom/com2us/module/activeuser/ActiveUser;->logger:Lcom/com2us/module/util/Logger;

    invoke-direct {v1, p1, v2}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;-><init>(Landroid/app/Activity;Lcom/com2us/module/util/Logger;)V

    iput-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->appVersionCheck:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    invoke-static {p1}, Lcom/com2us/module/activeuser/ActiveUserProperties;->loadProperties(Landroid/content/Context;)V

    .line 102
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "viewEx"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 105
    invoke-direct {p0, p1}, Lcom/com2us/module/activeuser/ActiveUser;-><init>(Landroid/app/Activity;)V

    .line 106
    iput-object p2, p0, Lcom/com2us/module/activeuser/ActiveUser;->viewEx:Lcom/com2us/module/view/SurfaceViewWrapper;

    .line 107
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    iget-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->appVersionCheck:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;

    invoke-direct {p0, v0, v1}, Lcom/com2us/module/activeuser/ActiveUser;->jniInitialize(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;)V

    .line 108
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/module/activeuser/ActiveUser;)Lcom/com2us/module/util/Logger;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->logger:Lcom/com2us/module/util/Logger;

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/module/activeuser/ActiveUser;)V
    .locals 0

    .prologue
    .line 243
    invoke-direct {p0}, Lcom/com2us/module/activeuser/ActiveUser;->executeModules()V

    return-void
.end method

.method static synthetic access$2(Lcom/com2us/module/activeuser/ActiveUser;)Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;
    .locals 1

    .prologue
    .line 45
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

    return-object v0
.end method

.method static synthetic access$3(Lcom/com2us/module/activeuser/ActiveUser;)I
    .locals 1

    .prologue
    .line 46
    iget v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->jniUserAgreeNotifierPointer:I

    return v0
.end method

.method static synthetic access$4(Lcom/com2us/module/activeuser/ActiveUser;Z)V
    .locals 0

    .prologue
    .line 47
    iput-boolean p1, p0, Lcom/com2us/module/activeuser/ActiveUser;->isOpenedUserAgreeUI:Z

    return-void
.end method

.method static synthetic access$5(Lcom/com2us/module/activeuser/ActiveUser;II)V
    .locals 0

    .prologue
    .line 30
    invoke-direct {p0, p1, p2}, Lcom/com2us/module/activeuser/ActiveUser;->jniUserAgreeNotifier(II)V

    return-void
.end method

.method static synthetic access$6(Lcom/com2us/module/activeuser/ActiveUser;)Ljava/util/ArrayList;
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->auModuleList:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$7(Lcom/com2us/module/activeuser/ActiveUser;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method private executeModules()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 244
    iget-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->logger:Lcom/com2us/module/util/Logger;

    const-string v2, "[executeModules]"

    invoke-virtual {v1, v2}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 245
    const-string v1, "userinfo_agree_privacy"

    invoke-static {v1}, Lcom/com2us/module/activeuser/ActiveUserProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 246
    .local v0, "value":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 247
    const-string v1, "COMPLETED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 250
    const-string v1, "EMPTY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 253
    const-string v1, "NO_SMS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 254
    const/4 v1, 0x0

    invoke-static {v3, v1}, Lcom/com2us/module/activeuser/ActiveUserNetwork;->setEnableUserAgree(ZZ)V

    .line 260
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->downloadCheck:Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;

    invoke-virtual {v1}, Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;->isExecutable()Z

    move-result v1

    invoke-static {v1}, Lcom/com2us/module/activeuser/ActiveUserNetwork;->setEnabledDownload(Z)V

    .line 261
    iget-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->appVersionCheck:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;

    invoke-virtual {v1}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->isExecutable()Z

    move-result v1

    invoke-static {v1}, Lcom/com2us/module/activeuser/ActiveUserNetwork;->setEnableVersionCheck(Z)V

    .line 263
    invoke-direct {p0}, Lcom/com2us/module/activeuser/ActiveUser;->requestNetwork()V

    .line 264
    return-void

    .line 256
    :cond_1
    const-string v1, "SMS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 257
    invoke-static {v3, v3}, Lcom/com2us/module/activeuser/ActiveUserNetwork;->setEnableUserAgree(ZZ)V

    goto :goto_0
.end method

.method private native jniInitialize(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;)V
.end method

.method private native jniUninitialize()V
.end method

.method private native jniUserAgreeNotifier(II)V
.end method

.method private requestNetwork()V
    .locals 2

    .prologue
    .line 195
    invoke-static {}, Lcom/com2us/module/activeuser/ActiveUserNetwork;->makeSendData()Ljava/lang/String;

    move-result-object v0

    .line 196
    .local v0, "sendData":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 197
    new-instance v1, Lcom/com2us/module/activeuser/ActiveUser$3;

    invoke-direct {v1, p0, v0}, Lcom/com2us/module/activeuser/ActiveUser$3;-><init>(Lcom/com2us/module/activeuser/ActiveUser;Ljava/lang/String;)V

    .line 239
    invoke-virtual {v1}, Lcom/com2us/module/activeuser/ActiveUser$3;->start()V

    .line 241
    :cond_0
    return-void
.end method

.method private setJNIUserAgreeNotifier(I)V
    .locals 0
    .param p1, "callbackPointer"    # I

    .prologue
    .line 159
    iput p1, p0, Lcom/com2us/module/activeuser/ActiveUser;->jniUserAgreeNotifierPointer:I

    .line 160
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 270
    iget-boolean v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->isDestroyed:Z

    if-nez v1, :cond_1

    .line 271
    iget-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->viewEx:Lcom/com2us/module/view/SurfaceViewWrapper;

    if-eqz v1, :cond_0

    .line 272
    invoke-direct {p0}, Lcom/com2us/module/activeuser/ActiveUser;->jniUninitialize()V

    .line 273
    :cond_0
    iput-object v2, p0, Lcom/com2us/module/activeuser/ActiveUser;->activity:Landroid/app/Activity;

    .line 274
    iput-object v2, p0, Lcom/com2us/module/activeuser/ActiveUser;->viewEx:Lcom/com2us/module/view/SurfaceViewWrapper;

    .line 276
    iget-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->auModuleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 278
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->isDestroyed:Z

    .line 280
    :cond_1
    return-void

    .line 276
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/activeuser/ActiveUserModule;

    .line 277
    .local v0, "module":Lcom/com2us/module/activeuser/ActiveUserModule;
    invoke-interface {v0}, Lcom/com2us/module/activeuser/ActiveUserModule;->destroy()V

    goto :goto_0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 286
    const-string v0, "ActiveUser"

    return-object v0
.end method

.method public getPermission()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 307
    sget-object v0, Lcom/com2us/module/activeuser/ActiveUser;->PERMISSION:[Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 292
    sget-object v0, Lcom/com2us/module/activeuser/ActiveUser;->Version:Ljava/lang/String;

    return-object v0
.end method

.method public onCletResumed()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 114
    iget-boolean v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->isOpenedUserAgreeUI:Z

    if-eqz v0, :cond_0

    .line 115
    iput-boolean v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->isOpenedUserAgreeUI:Z

    .line 116
    iget v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->jniUserAgreeNotifierPointer:I

    invoke-direct {p0, v0, v1}, Lcom/com2us/module/activeuser/ActiveUser;->jniUserAgreeNotifier(II)V

    .line 118
    :cond_0
    return-void
.end method

.method public setAppIdForIdentity(Ljava/lang/String;)V
    .locals 0
    .param p1, "appid"    # Ljava/lang/String;

    .prologue
    .line 313
    invoke-static {p1}, Lcom/com2us/module/activeuser/ActiveUserData;->setAppid(Ljava/lang/String;)V

    .line 315
    return-void
.end method

.method public setAppVersionCheckListener(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;

    .prologue
    .line 168
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->appVersionCheck:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;

    invoke-virtual {v0, p1}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->setReponseListener(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckListener;)V

    .line 169
    return-void
.end method

.method public setEnableUserAgreeUI()V
    .locals 1

    .prologue
    .line 177
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->setEnable()V

    .line 178
    return-void
.end method

.method public setLogged(Z)V
    .locals 3
    .param p1, "b"    # Z

    .prologue
    .line 299
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v0, p1}, Lcom/com2us/module/util/Logger;->setLogged(Z)V

    .line 300
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "ActiveUser"

    const-string v2, "Enable Logging"

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/util/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    return-void
.end method

.method public setUserAgreeNotifier(Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;)V
    .locals 0
    .param p1, "notifier"    # Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

    .prologue
    .line 163
    iput-object p1, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

    .line 164
    return-void
.end method

.method public showAppVersionCheckDialog()V
    .locals 1

    .prologue
    .line 172
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->appVersionCheck:Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheck;->showDialog()V

    .line 173
    return-void
.end method

.method public showUserAgreeTerms()V
    .locals 2

    .prologue
    .line 318
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    iget-object v1, p0, Lcom/com2us/module/activeuser/ActiveUser;->activity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->showUserAgreeTerms(Landroid/content/Context;)V

    .line 319
    return-void
.end method

.method public start()V
    .locals 2

    .prologue
    .line 123
    iget-boolean v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->isDestroyed:Z

    if-nez v0, :cond_0

    .line 124
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->isExecutable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 138
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeManager:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->execute()V

    .line 156
    :cond_0
    :goto_0
    return-void

    .line 141
    :cond_1
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

    if-eqz v0, :cond_2

    .line 142
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->userAgreeNotifier:Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/com2us/module/activeuser/useragree/UserAgreeNotifier;->onUserAgreeResult(I)V

    .line 143
    :cond_2
    iget v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->jniUserAgreeNotifierPointer:I

    if-eqz v0, :cond_3

    .line 144
    iget-object v0, p0, Lcom/com2us/module/activeuser/ActiveUser;->viewEx:Lcom/com2us/module/view/SurfaceViewWrapper;

    new-instance v1, Lcom/com2us/module/activeuser/ActiveUser$2;

    invoke-direct {v1, p0}, Lcom/com2us/module/activeuser/ActiveUser$2;-><init>(Lcom/com2us/module/activeuser/ActiveUser;)V

    invoke-virtual {v0, v1}, Lcom/com2us/module/view/SurfaceViewWrapper;->queueEvent(Ljava/lang/Runnable;)V

    .line 154
    :cond_3
    invoke-direct {p0}, Lcom/com2us/module/activeuser/ActiveUser;->executeModules()V

    goto :goto_0
.end method
