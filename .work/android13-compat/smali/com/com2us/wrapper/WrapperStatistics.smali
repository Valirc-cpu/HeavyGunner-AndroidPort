.class public Lcom/com2us/wrapper/WrapperStatistics;
.super Ljava/lang/Object;
.source "WrapperStatistics.java"


# static fields
.field public static mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 16
    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/wrapper/WrapperStatistics;->mContext:Landroid/content/Context;

    .line 14
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static FlurryEnd()V
    .locals 1

    .prologue
    .line 96
    sget-object v0, Lcom/com2us/wrapper/WrapperStatistics;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 102
    :goto_0
    return-void

    .line 101
    :cond_0
    sget-object v0, Lcom/com2us/wrapper/WrapperStatistics;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->onEndSession(Landroid/content/Context;)V

    goto :goto_0
.end method

.method public static FlurrySend(Ljava/lang/String;I[Ljava/lang/String;)V
    .locals 5
    .param p0, "strEventID"    # Ljava/lang/String;
    .param p1, "i32DataNum"    # I
    .param p2, "strData"    # [Ljava/lang/String;

    .prologue
    .line 42
    sget-object v3, Lcom/com2us/wrapper/WrapperStatistics;->mContext:Landroid/content/Context;

    if-nez v3, :cond_1

    .line 62
    :cond_0
    :goto_0
    return-void

    .line 47
    :cond_1
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 49
    .local v2, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz p1, :cond_0

    .line 54
    const/4 v1, 0x0

    .line 55
    .local v1, "j":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-lt v0, p1, :cond_2

    .line 61
    invoke-static {p0, v2}, Lcom/flurry/android/FlurryAgent;->onEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_0

    .line 57
    :cond_2
    mul-int/lit8 v1, v0, 0x2

    .line 58
    add-int/lit8 v3, v1, 0x1

    aget-object v3, p2, v3

    aget-object v4, p2, v1

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public static FlurrySetAge(I)V
    .locals 1
    .param p0, "age"    # I

    .prologue
    .line 66
    sget-object v0, Lcom/com2us/wrapper/WrapperStatistics;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 72
    :goto_0
    return-void

    .line 71
    :cond_0
    invoke-static {p0}, Lcom/flurry/android/FlurryAgent;->setAge(I)V

    goto :goto_0
.end method

.method public static FlurrySetGender(B)V
    .locals 1
    .param p0, "gender"    # B

    .prologue
    .line 76
    sget-object v0, Lcom/com2us/wrapper/WrapperStatistics;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 92
    :goto_0
    return-void

    .line 81
    :cond_0
    packed-switch p0, :pswitch_data_0

    .line 91
    :goto_1
    invoke-static {p0}, Lcom/flurry/android/FlurryAgent;->setGender(B)V

    goto :goto_0

    .line 84
    :pswitch_0
    const/4 p0, 0x0

    .line 85
    goto :goto_1

    .line 87
    :pswitch_1
    const/4 p0, 0x1

    goto :goto_1

    .line 81
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static FlurryStart(Ljava/lang/String;Z)V
    .locals 1
    .param p0, "strAppID"    # Ljava/lang/String;
    .param p1, "isRocation"    # Z

    .prologue
    .line 25
    sget-object v0, Lcom/com2us/wrapper/WrapperStatistics;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 38
    :goto_0
    return-void

    .line 30
    :cond_0
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->setUseHttps(Z)V

    .line 32
    if-eqz p1, :cond_1

    .line 34
    invoke-static {p1}, Lcom/flurry/android/FlurryAgent;->setReportLocation(Z)V

    .line 37
    :cond_1
    sget-object v0, Lcom/com2us/wrapper/WrapperStatistics;->mContext:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/flurry/android/FlurryAgent;->onStartSession(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 0
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 20
    sput-object p0, Lcom/com2us/wrapper/WrapperStatistics;->mContext:Landroid/content/Context;

    .line 21
    return-void
.end method
