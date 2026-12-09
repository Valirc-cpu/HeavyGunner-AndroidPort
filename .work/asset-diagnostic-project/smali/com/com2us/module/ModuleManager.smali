.class public Lcom/com2us/module/ModuleManager;
.super Ljava/lang/Object;
.source "ModuleManager.java"

# interfaces
.implements Lcom/com2us/module/ActivityStateListener;
.implements Lcom/com2us/module/CletStateListener;
.implements Lcom/com2us/module/Constants;


# static fields
.field private static manager:Lcom/com2us/module/ModuleManager;


# instance fields
.field private appIdForIdentity:Ljava/lang/String;

.field private appOriginalHeight:I

.field private appOriginalWidth:I

.field private config:I

.field private disableModules:I

.field private isDestryoed:Z

.field private logger:Lcom/com2us/module/util/Logger;

.field private moduleList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/module/Modulable;",
            ">;"
        }
    .end annotation
.end field

.field private testAppIds:[Ljava/lang/String;

.field private wrapperDevelopmentRevision:I

.field private wrapperRevision:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 30
    new-instance v0, Lcom/com2us/module/ModuleManager;

    invoke-direct {v0}, Lcom/com2us/module/ModuleManager;-><init>()V

    sput-object v0, Lcom/com2us/module/ModuleManager;->manager:Lcom/com2us/module/ModuleManager;

    .line 27
    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    .line 34
    iput-boolean v2, p0, Lcom/com2us/module/ModuleManager;->isDestryoed:Z

    .line 35
    iput v2, p0, Lcom/com2us/module/ModuleManager;->config:I

    .line 37
    iput v2, p0, Lcom/com2us/module/ModuleManager;->disableModules:I

    .line 38
    iput v2, p0, Lcom/com2us/module/ModuleManager;->appOriginalWidth:I

    .line 39
    iput v2, p0, Lcom/com2us/module/ModuleManager;->appOriginalHeight:I

    .line 42
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 43
    const-string v1, "com.com2us.module.activeuser.test"

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/com2us/module/ModuleManager;->testAppIds:[Ljava/lang/String;

    .line 56
    return-void
.end method

.method public static getInstance()Lcom/com2us/module/ModuleManager;
    .locals 1

    .prologue
    .line 52
    sget-object v0, Lcom/com2us/module/ModuleManager;->manager:Lcom/com2us/module/ModuleManager;

    return-object v0
.end method

.method private loadADManager(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 117
    :try_start_0
    const-string v4, "com.com2us.ad.mopub.ADManager"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 118
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    .line 119
    const-class v6, Landroid/app/Activity;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-class v6, Lcom/com2us/module/view/SurfaceViewWrapper;

    aput-object v6, v4, v5

    .line 118
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 121
    .local v1, "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v4, 0x2

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 122
    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    .line 124
    .local v3, "params":[Ljava/lang/Object;
    iget-object v5, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/com2us/module/Modulable;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 131
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "params":[Ljava/lang/Object;
    :goto_0
    return-void

    .line 125
    :catch_0
    move-exception v2

    .line 126
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadADManager]ClassNotFound"

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 128
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v2

    .line 129
    .local v2, "e":Ljava/lang/Exception;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadADManager]"

    invoke-virtual {v4, v5, v2}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method private loadActiveUser(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 253
    :try_start_0
    const-string v4, "com.com2us.module.activeuser.ActiveUser"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 254
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    .line 255
    const-class v6, Landroid/app/Activity;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-class v6, Lcom/com2us/module/view/SurfaceViewWrapper;

    aput-object v6, v4, v5

    .line 254
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 257
    .local v1, "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v4, 0x2

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 258
    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    .line 260
    .local v3, "params":[Ljava/lang/Object;
    iget-object v5, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/com2us/module/Modulable;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 268
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "params":[Ljava/lang/Object;
    :goto_0
    return-void

    .line 261
    :catch_0
    move-exception v2

    .line 262
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadActiveUser]ClassNotFound"

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 264
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v2

    .line 265
    .local v2, "e":Ljava/lang/Exception;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadActiveUser]"

    invoke-virtual {v4, v5, v2}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method private loadC2DM(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 9
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    const/4 v3, 0x1

    const/4 v6, 0x0

    .line 152
    :try_start_0
    const-string v7, "com.com2us.module.c2dm.C2DM"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 154
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    .line 155
    .local v1, "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v5, 0x0

    check-cast v5, [Ljava/lang/Object;

    .line 157
    .local v5, "params":[Ljava/lang/Object;
    iget v7, p0, Lcom/com2us/module/ModuleManager;->config:I

    and-int/lit8 v7, v7, 0x1

    if-eqz v7, :cond_0

    .line 159
    .local v3, "isTestServer":Z
    :goto_0
    iget v6, p0, Lcom/com2us/module/ModuleManager;->config:I

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_1

    .line 160
    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    .line 161
    const-class v8, Landroid/app/Activity;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    const/4 v7, 0x2

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    .line 160
    invoke-virtual {v0, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 163
    const/4 v6, 0x3

    new-array v5, v6, [Ljava/lang/Object;

    .line 164
    const/4 v6, 0x0

    aput-object p1, v5, v6

    .line 165
    const/4 v6, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v6

    .line 166
    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v6

    .line 178
    :goto_1
    invoke-virtual {v1, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/com2us/module/Modulable;

    .line 179
    .local v4, "modulable":Lcom/com2us/module/Modulable;
    iget-object v6, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v6}, Lcom/com2us/module/util/Logger;->isLogged()Z

    move-result v6

    invoke-interface {v4, v6}, Lcom/com2us/module/Modulable;->setLogged(Z)V

    .line 180
    iget-object v6, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "isTestServer":Z
    .end local v4    # "modulable":Lcom/com2us/module/Modulable;
    .end local v5    # "params":[Ljava/lang/Object;
    :goto_2
    return-void

    .restart local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .restart local v5    # "params":[Ljava/lang/Object;
    :cond_0
    move v3, v6

    .line 157
    goto :goto_0

    .line 169
    .restart local v3    # "isTestServer":Z
    :cond_1
    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    .line 170
    const-class v8, Landroid/app/Activity;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    const/4 v7, 0x2

    const-class v8, Lcom/com2us/module/view/SurfaceViewWrapper;

    aput-object v8, v6, v7

    .line 169
    invoke-virtual {v0, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 172
    const/4 v6, 0x3

    new-array v5, v6, [Ljava/lang/Object;

    .line 173
    const/4 v6, 0x0

    aput-object p1, v5, v6

    .line 174
    const/4 v6, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v6

    .line 175
    const/4 v6, 0x2

    aput-object p2, v5, v6
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    .line 182
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "isTestServer":Z
    .end local v5    # "params":[Ljava/lang/Object;
    :catch_0
    move-exception v2

    .line 183
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    iget-object v6, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v7, "[loadC2DM]ClassNotFound"

    invoke-virtual {v6, v7}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_2

    .line 185
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v2

    .line 186
    .local v2, "e":Ljava/lang/Exception;
    iget-object v6, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v7, "[loadC2DM]"

    invoke-virtual {v6, v7, v2}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_2
.end method

.method private loadChartBoostManager(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 290
    :try_start_0
    const-string v4, "com.com2us.cpi.chartboost.ChartBoostManager"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 291
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    .line 292
    const-class v6, Landroid/app/Activity;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-class v6, Lcom/com2us/module/view/SurfaceViewWrapper;

    aput-object v6, v4, v5

    .line 291
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 294
    .local v1, "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v4, 0x2

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 295
    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    .line 297
    .local v3, "params":[Ljava/lang/Object;
    iget-object v5, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/com2us/module/Modulable;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 304
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "params":[Ljava/lang/Object;
    :goto_0
    return-void

    .line 298
    :catch_0
    move-exception v2

    .line 299
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadChartBoostManager]ClassNotFound : ChartBoostManager"

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 301
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v2

    .line 302
    .local v2, "e":Ljava/lang/Exception;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadChartBoostManager]"

    invoke-virtual {v4, v5, v2}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method private loadInApp(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 234
    :try_start_0
    const-string v4, "com.com2us.module.inapp.InApp"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 235
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    .line 236
    const-class v6, Landroid/app/Activity;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-class v6, Lcom/com2us/module/view/SurfaceViewWrapper;

    aput-object v6, v4, v5

    .line 235
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 238
    .local v1, "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v4, 0x2

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 239
    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    .line 241
    .local v3, "params":[Ljava/lang/Object;
    iget-object v5, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/com2us/module/Modulable;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 248
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "params":[Ljava/lang/Object;
    :goto_0
    return-void

    .line 242
    :catch_0
    move-exception v2

    .line 243
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadInApp]ClassNotFound"

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 245
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v2

    .line 246
    .local v2, "e":Ljava/lang/Exception;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadInApp]"

    invoke-virtual {v4, v5, v2}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method private loadNewsBanner2(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 272
    :try_start_0
    const-string v4, "com.com2us.module.newsbanner2.NewsBanner"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 273
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    .line 274
    const-class v6, Landroid/app/Activity;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-class v6, Lcom/com2us/module/view/SurfaceViewWrapper;

    aput-object v6, v4, v5

    .line 273
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 276
    .local v1, "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v4, 0x2

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 277
    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    .line 279
    .local v3, "params":[Ljava/lang/Object;
    iget-object v5, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/com2us/module/Modulable;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 286
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "params":[Ljava/lang/Object;
    :goto_0
    return-void

    .line 280
    :catch_0
    move-exception v2

    .line 281
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadNewsBanner2]ClassNotFound"

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 283
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v2

    .line 284
    .local v2, "e":Ljava/lang/Exception;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadNewsBanner2]"

    invoke-virtual {v4, v5, v2}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method private loadPush(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 9
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    const/4 v3, 0x1

    const/4 v6, 0x0

    .line 193
    :try_start_0
    const-string v7, "com.com2us.module.push.Push"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 195
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    .line 196
    .local v1, "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v5, 0x0

    check-cast v5, [Ljava/lang/Object;

    .line 198
    .local v5, "params":[Ljava/lang/Object;
    iget v7, p0, Lcom/com2us/module/ModuleManager;->config:I

    and-int/lit8 v7, v7, 0x1

    if-eqz v7, :cond_0

    .line 200
    .local v3, "isTestServer":Z
    :goto_0
    iget v6, p0, Lcom/com2us/module/ModuleManager;->config:I

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_1

    .line 201
    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    .line 202
    const-class v8, Landroid/app/Activity;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    const/4 v7, 0x2

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    .line 201
    invoke-virtual {v0, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 204
    const/4 v6, 0x3

    new-array v5, v6, [Ljava/lang/Object;

    .line 205
    const/4 v6, 0x0

    aput-object p1, v5, v6

    .line 206
    const/4 v6, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v6

    .line 207
    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v6

    .line 219
    :goto_1
    invoke-virtual {v1, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/com2us/module/Modulable;

    .line 220
    .local v4, "modulable":Lcom/com2us/module/Modulable;
    iget-object v6, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v6}, Lcom/com2us/module/util/Logger;->isLogged()Z

    move-result v6

    invoke-interface {v4, v6}, Lcom/com2us/module/Modulable;->setLogged(Z)V

    .line 221
    iget-object v6, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 229
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "isTestServer":Z
    .end local v4    # "modulable":Lcom/com2us/module/Modulable;
    .end local v5    # "params":[Ljava/lang/Object;
    :goto_2
    return-void

    .restart local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .restart local v5    # "params":[Ljava/lang/Object;
    :cond_0
    move v3, v6

    .line 198
    goto :goto_0

    .line 210
    .restart local v3    # "isTestServer":Z
    :cond_1
    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    .line 211
    const-class v8, Landroid/app/Activity;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    const/4 v7, 0x2

    const-class v8, Lcom/com2us/module/view/SurfaceViewWrapper;

    aput-object v8, v6, v7

    .line 210
    invoke-virtual {v0, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 213
    const/4 v6, 0x3

    new-array v5, v6, [Ljava/lang/Object;

    .line 214
    const/4 v6, 0x0

    aput-object p1, v5, v6

    .line 215
    const/4 v6, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v6

    .line 216
    const/4 v6, 0x2

    aput-object p2, v5, v6
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    .line 223
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "isTestServer":Z
    .end local v5    # "params":[Ljava/lang/Object;
    :catch_0
    move-exception v2

    .line 224
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    iget-object v6, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v7, "[loadPush]ClassNotFound"

    invoke-virtual {v6, v7}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_2

    .line 226
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v2

    .line 227
    .local v2, "e":Ljava/lang/Exception;
    iget-object v6, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v7, "[loadPush]"

    invoke-virtual {v6, v7, v2}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_2
.end method

.method private loadSNSManager(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 134
    :try_start_0
    const-string v4, "com.com2us.sns.SnsManager"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 135
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    .line 136
    const-class v6, Landroid/app/Activity;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-class v6, Lcom/com2us/module/view/SurfaceViewWrapper;

    aput-object v6, v4, v5

    .line 135
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 138
    .local v1, "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v4, 0x2

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 139
    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    .line 141
    .local v3, "params":[Ljava/lang/Object;
    iget-object v5, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/com2us/module/Modulable;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 148
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "params":[Ljava/lang/Object;
    :goto_0
    return-void

    .line 142
    :catch_0
    move-exception v2

    .line 143
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadSNSManager]ClassNotFound"

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 145
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v2

    .line 146
    .local v2, "e":Ljava/lang/Exception;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadSNSManager]"

    invoke-virtual {v4, v5, v2}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method private loadTapjoyManager(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 98
    :try_start_0
    const-string v4, "com.com2us.tapjoy.TapjoyManager"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 99
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    .line 100
    const-class v6, Landroid/app/Activity;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-class v6, Lcom/com2us/module/view/SurfaceViewWrapper;

    aput-object v6, v4, v5

    .line 99
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 102
    .local v1, "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const/4 v4, 0x2

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 103
    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    .line 105
    .local v3, "params":[Ljava/lang/Object;
    iget-object v5, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/com2us/module/Modulable;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 113
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "con":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "params":[Ljava/lang/Object;
    :goto_0
    return-void

    .line 106
    :catch_0
    move-exception v2

    .line 107
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadTapJoyManager]ClassNotFound"

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 108
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v2

    .line 110
    .local v2, "e":Ljava/lang/Exception;
    iget-object v4, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[loadTapJoyManager]"

    invoke-virtual {v4, v5, v2}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method


# virtual methods
.method public destroy()V
    .locals 3

    .prologue
    .line 462
    iget-boolean v1, p0, Lcom/com2us/module/ModuleManager;->isDestryoed:Z

    if-nez v1, :cond_0

    .line 463
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/com2us/module/ModuleManager;->isDestryoed:Z

    .line 464
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 466
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 468
    :cond_0
    return-void

    .line 464
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 465
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->destroy()V

    goto :goto_0
.end method

.method public load(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Landroid/opengl/GLSurfaceView;

    .prologue
    .line 313
    new-instance v0, Lcom/com2us/module/ModuleManager$1;

    invoke-direct {v0, p0, p2}, Lcom/com2us/module/ModuleManager$1;-><init>(Lcom/com2us/module/ModuleManager;Landroid/view/SurfaceView;)V

    invoke-virtual {p0, p1, v0}, Lcom/com2us/module/ModuleManager;->load(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 324
    return-void
.end method

.method public load(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 19
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 328
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 329
    .local v11, "permissionList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 331
    .local v9, "notFoundPermission":Ljava/lang/StringBuilder;
    const-string v13, "ModuleManager"

    move-object/from16 v0, p1

    invoke-static {v13, v0}, Lcom/com2us/module/util/LoggerGroup;->createLogger(Ljava/lang/String;Landroid/app/Activity;)Lcom/com2us/module/util/Logger;

    move-result-object v13

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    .line 333
    invoke-static {}, Lcom/com2us/module/util/LoggerGroup;->isLocked()Z

    move-result v13

    if-nez v13, :cond_0

    .line 336
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v13

    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    invoke-virtual {v13, v14, v15}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 337
    .local v4, "info":Landroid/content/pm/PackageInfo;
    iget-object v13, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v2, v13, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 338
    .local v2, "flags":I
    and-int/lit8 v13, v2, 0x2

    if-eqz v13, :cond_e

    const/4 v5, 0x1

    .line 339
    .local v5, "isDebugMode":Z
    :goto_0
    if-nez v5, :cond_0

    .line 340
    const/4 v13, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/com2us/module/ModuleManager;->setLogged(Z)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 349
    .end local v2    # "flags":I
    .end local v4    # "info":Landroid/content/pm/PackageInfo;
    .end local v5    # "isDebugMode":Z
    :cond_0
    :goto_1
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->appIdForIdentity:Ljava/lang/String;

    if-eqz v13, :cond_1

    .line 350
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/module/ModuleManager;->testAppIds:[Ljava/lang/String;

    array-length v15, v14

    const/4 v13, 0x0

    :goto_2
    if-lt v13, v15, :cond_f

    .line 360
    :cond_1
    :goto_3
    move-object/from16 v0, p0

    iget v13, v0, Lcom/com2us/module/ModuleManager;->disableModules:I

    and-int/lit8 v13, v13, 0x1

    if-nez v13, :cond_2

    .line 361
    invoke-direct/range {p0 .. p2}, Lcom/com2us/module/ModuleManager;->loadTapjoyManager(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 363
    :cond_2
    move-object/from16 v0, p0

    iget v13, v0, Lcom/com2us/module/ModuleManager;->disableModules:I

    and-int/lit8 v13, v13, 0x4

    if-nez v13, :cond_3

    .line 364
    invoke-direct/range {p0 .. p2}, Lcom/com2us/module/ModuleManager;->loadADManager(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 366
    :cond_3
    move-object/from16 v0, p0

    iget v13, v0, Lcom/com2us/module/ModuleManager;->disableModules:I

    and-int/lit8 v13, v13, 0x8

    if-nez v13, :cond_4

    .line 367
    invoke-direct/range {p0 .. p2}, Lcom/com2us/module/ModuleManager;->loadSNSManager(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 372
    :cond_4
    move-object/from16 v0, p0

    iget v13, v0, Lcom/com2us/module/ModuleManager;->disableModules:I

    and-int/lit8 v13, v13, 0x10

    if-nez v13, :cond_5

    .line 373
    invoke-direct/range {p0 .. p2}, Lcom/com2us/module/ModuleManager;->loadPush(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 376
    :cond_5
    move-object/from16 v0, p0

    iget v13, v0, Lcom/com2us/module/ModuleManager;->disableModules:I

    and-int/lit8 v13, v13, 0x20

    if-nez v13, :cond_6

    .line 377
    invoke-direct/range {p0 .. p2}, Lcom/com2us/module/ModuleManager;->loadInApp(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 379
    :cond_6
    move-object/from16 v0, p0

    iget v13, v0, Lcom/com2us/module/ModuleManager;->disableModules:I

    and-int/lit16 v13, v13, 0x80

    if-nez v13, :cond_7

    .line 380
    invoke-direct/range {p0 .. p2}, Lcom/com2us/module/ModuleManager;->loadActiveUser(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 382
    :cond_7
    move-object/from16 v0, p0

    iget v13, v0, Lcom/com2us/module/ModuleManager;->disableModules:I

    and-int/lit8 v13, v13, 0x40

    if-nez v13, :cond_8

    .line 383
    invoke-direct/range {p0 .. p2}, Lcom/com2us/module/ModuleManager;->loadNewsBanner2(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 385
    :cond_8
    move-object/from16 v0, p0

    iget v13, v0, Lcom/com2us/module/ModuleManager;->disableModules:I

    and-int/lit8 v13, v13, 0x2

    if-nez v13, :cond_9

    .line 386
    invoke-direct/range {p0 .. p2}, Lcom/com2us/module/ModuleManager;->loadChartBoostManager(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V

    .line 391
    :cond_9
    :try_start_1
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->appIdForIdentity:Ljava/lang/String;

    if-eqz v13, :cond_a

    .line 392
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_11

    .line 396
    :cond_a
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v13}, Lcom/com2us/module/util/Logger;->isLogged()Z

    move-result v13

    if-eqz v13, :cond_c

    .line 397
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_b
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_12

    .line 410
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    if-eqz v13, :cond_c

    .line 411
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "Permission not found : \n"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/com2us/module/util/Logger;->e(Ljava/lang/String;)V

    .line 413
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/com2us/module/ModuleManager;->isDestryoed:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 428
    :cond_c
    :goto_5
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/com2us/module/ModuleManager;->isDestryoed:Z

    if-eqz v13, :cond_14

    .line 429
    invoke-virtual/range {p0 .. p0}, Lcom/com2us/module/ModuleManager;->destroy()V

    .line 430
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v13}, Lcom/com2us/module/util/Logger;->isLogged()Z

    move-result v13

    if-eqz v13, :cond_d

    .line 431
    const-string v8, "Failed To Load Modules"

    .line 432
    .local v8, "msg":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v13, v8}, Lcom/com2us/module/util/Logger;->i(Ljava/lang/String;)V

    .line 449
    .end local v8    # "msg":Ljava/lang/String;
    :cond_d
    :goto_6
    return-void

    .line 338
    .restart local v2    # "flags":I
    .restart local v4    # "info":Landroid/content/pm/PackageInfo;
    :cond_e
    const/4 v5, 0x0

    goto/16 :goto_0

    .line 342
    .end local v2    # "flags":I
    .end local v4    # "info":Landroid/content/pm/PackageInfo;
    :catch_0
    move-exception v1

    .line 344
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    goto/16 :goto_1

    .line 350
    .end local v1    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_f
    aget-object v3, v14, v13

    .line 351
    .local v3, "id":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/module/ModuleManager;->appIdForIdentity:Ljava/lang/String;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_10

    .line 352
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "TestAppId : "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x1

    move-object/from16 v0, p1

    invoke-static {v0, v13, v14}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v13

    invoke-virtual {v13}, Landroid/widget/Toast;->show()V

    goto/16 :goto_3

    .line 350
    :cond_10
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_2

    .line 392
    .end local v3    # "id":Ljava/lang/String;
    :cond_11
    :try_start_2
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/com2us/module/Modulable;

    .line 393
    .local v6, "mod":Lcom/com2us/module/Modulable;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/module/ModuleManager;->appIdForIdentity:Ljava/lang/String;

    invoke-interface {v6, v14}, Lcom/com2us/module/Modulable;->setAppIdForIdentity(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_4

    .line 420
    .end local v6    # "mod":Lcom/com2us/module/Modulable;
    :catch_1
    move-exception v1

    .line 422
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_5

    .line 397
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_12
    :try_start_3
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/com2us/module/Modulable;

    .line 398
    .restart local v6    # "mod":Lcom/com2us/module/Modulable;
    invoke-interface {v6}, Lcom/com2us/module/Modulable;->getPermission()[Ljava/lang/String;

    move-result-object v15

    array-length v0, v15

    move/from16 v16, v0

    const/4 v13, 0x0

    :goto_7
    move/from16 v0, v16

    if-ge v13, v0, :cond_b

    aget-object v10, v15, v13

    .line 399
    .local v10, "permission":Ljava/lang/String;
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_13

    .line 400
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 402
    move-object/from16 v0, p1

    invoke-virtual {v0, v10}, Landroid/app/Activity;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v17

    if-eqz v17, :cond_13

    .line 403
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    const-string v18, "\n"

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 398
    :cond_13
    add-int/lit8 v13, v13, 0x1

    goto :goto_7

    .line 437
    .end local v6    # "mod":Lcom/com2us/module/Modulable;
    .end local v10    # "permission":Ljava/lang/String;
    :cond_14
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v13}, Lcom/com2us/module/util/Logger;->isLogged()Z

    move-result v13

    if-eqz v13, :cond_d

    .line 438
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 439
    .local v12, "sb":Ljava/lang/StringBuilder;
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "=== VERSION : "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v14, Lcom/com2us/module/ModuleManager;->Version:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " ===\n"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 440
    const-string v13, "=== MODULE LIST ===\n"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 441
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_15

    .line 444
    const-string v13, "=================="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 445
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/com2us/module/util/Logger;->i(Ljava/lang/String;)V

    goto/16 :goto_6

    .line 441
    :cond_15
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/com2us/module/Modulable;

    .line 442
    .local v7, "module":Lcom/com2us/module/Modulable;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-interface {v7}, Lcom/com2us/module/Modulable;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v15, " : "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-interface {v7}, Lcom/com2us/module/Modulable;->getVersion()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "\n"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8
.end method

.method public onActivityCreated()V
    .locals 3

    .prologue
    .line 529
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 531
    return-void

    .line 529
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 530
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onActivityCreated()V

    goto :goto_0
.end method

.method public onActivityDestroyed()V
    .locals 3

    .prologue
    .line 522
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 524
    return-void

    .line 522
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 523
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onActivityDestroyed()V

    goto :goto_0
.end method

.method public onActivityPaused()V
    .locals 3

    .prologue
    .line 508
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 510
    return-void

    .line 508
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 509
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onActivityPaused()V

    goto :goto_0
.end method

.method public onActivityRestarted()V
    .locals 3

    .prologue
    .line 484
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 486
    return-void

    .line 484
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 485
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onActivityRestarted()V

    goto :goto_0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    .line 568
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 570
    return-void

    .line 568
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 569
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0, p1, p2, p3}, Lcom/com2us/module/Modulable;->onActivityResult(IILandroid/content/Intent;)V

    goto :goto_0
.end method

.method public onActivityResumed()V
    .locals 3

    .prologue
    .line 494
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 496
    return-void

    .line 494
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 495
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onActivityResumed()V

    goto :goto_0
.end method

.method public onActivityStarted()V
    .locals 3

    .prologue
    .line 477
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 479
    return-void

    .line 477
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 478
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onActivityStarted()V

    goto :goto_0
.end method

.method public onActivityStopped()V
    .locals 3

    .prologue
    .line 515
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 517
    return-void

    .line 515
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 516
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onActivityStopped()V

    goto :goto_0
.end method

.method public onCletDestroyed()V
    .locals 3

    .prologue
    .line 561
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 563
    return-void

    .line 561
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 562
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onCletDestroyed()V

    goto :goto_0
.end method

.method public onCletPaused()V
    .locals 3

    .prologue
    .line 555
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 557
    return-void

    .line 555
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 556
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onCletPaused()V

    goto :goto_0
.end method

.method public onCletResumed()V
    .locals 3

    .prologue
    .line 549
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 551
    return-void

    .line 549
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 550
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onCletResumed()V

    goto :goto_0
.end method

.method public onCletStarted()V
    .locals 3

    .prologue
    .line 543
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 545
    return-void

    .line 543
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 544
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0}, Lcom/com2us/module/Modulable;->onCletStarted()V

    goto :goto_0
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 501
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 503
    return-void

    .line 501
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 502
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0, p1}, Lcom/com2us/module/Modulable;->onNewIntent(Landroid/content/Intent;)V

    goto :goto_0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 3
    .param p1, "hasFocus"    # Z

    .prologue
    .line 536
    iget-object v1, p0, Lcom/com2us/module/ModuleManager;->moduleList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 538
    return-void

    .line 536
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/module/Modulable;

    .line 537
    .local v0, "module":Lcom/com2us/module/Modulable;
    invoke-interface {v0, p1}, Lcom/com2us/module/Modulable;->onWindowFocusChanged(Z)V

    goto :goto_0
.end method

.method public setAppIdForIdentity(Ljava/lang/String;)V
    .locals 0
    .param p1, "appid"    # Ljava/lang/String;

    .prologue
    .line 66
    iput-object p1, p0, Lcom/com2us/module/ModuleManager;->appIdForIdentity:Ljava/lang/String;

    .line 67
    return-void
.end method

.method public setAppOriginalResolution(II)V
    .locals 0
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 88
    iput p1, p0, Lcom/com2us/module/ModuleManager;->appOriginalWidth:I

    .line 89
    iput p2, p0, Lcom/com2us/module/ModuleManager;->appOriginalHeight:I

    .line 90
    return-void
.end method

.method public setConfig(I)V
    .locals 0
    .param p1, "config"    # I

    .prologue
    .line 75
    iput p1, p0, Lcom/com2us/module/ModuleManager;->config:I

    .line 76
    return-void
.end method

.method public setDisableModules(I)V
    .locals 0
    .param p1, "modules"    # I

    .prologue
    .line 80
    iput p1, p0, Lcom/com2us/module/ModuleManager;->disableModules:I

    .line 81
    return-void
.end method

.method public setExitAppIfCracked(Z)V
    .locals 1
    .param p1, "exit"    # Z

    .prologue
    .line 71
    if-eqz p1, :cond_0

    invoke-static {}, Lcom/com2us/module/util/WrapperUtility;->IsCracked()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/com2us/module/ModuleManager;->isDestryoed:Z

    .line 72
    return-void

    .line 71
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setLogged(Z)V
    .locals 1
    .param p1, "b"    # Z

    .prologue
    .line 455
    invoke-static {p1}, Lcom/com2us/module/util/LoggerGroup;->setLogged(Z)V

    .line 456
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/com2us/module/util/LoggerGroup;->setLocked(Z)V

    .line 458
    iget-object v0, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/module/ModuleManager;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v0, p1}, Lcom/com2us/module/util/Logger;->setLogged(Z)V

    .line 459
    :cond_0
    return-void
.end method

.method public setWrapperDevelopmentRevision(I)V
    .locals 0
    .param p1, "revision"    # I

    .prologue
    .line 93
    iput p1, p0, Lcom/com2us/module/ModuleManager;->wrapperDevelopmentRevision:I

    .line 94
    return-void
.end method
