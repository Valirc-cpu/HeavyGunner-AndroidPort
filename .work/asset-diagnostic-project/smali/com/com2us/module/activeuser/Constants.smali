.class public interface abstract Lcom/com2us/module/activeuser/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/module/activeuser/Constants$Network;
    }
.end annotation


# static fields
.field public static final PERMISSION:[Ljava/lang/String;

.field public static final REVISION:I = 0x0

.field public static final STATUS:Ljava/lang/String;

.field public static final TAG:Ljava/lang/String; = "ActiveUser"

.field public static final VERSION_BUILD:I = 0x1

.field public static final VERSION_MAJOR:I = 0x1

.field public static final VERSION_MINOR:I = 0x3

.field public static final Version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v2, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x1

    .line 16
    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/module/activeuser/Constants;->STATUS:Ljava/lang/String;

    .line 19
    new-instance v0, Lcom/com2us/module/util/VersionEx;

    .line 20
    sget-object v4, Lcom/com2us/module/activeuser/Constants;->STATUS:Ljava/lang/String;

    move v3, v1

    .line 19
    invoke-direct/range {v0 .. v5}, Lcom/com2us/module/util/VersionEx;-><init>(IIILjava/lang/String;I)V

    .line 20
    invoke-virtual {v0}, Lcom/com2us/module/util/VersionEx;->toString()Ljava/lang/String;

    move-result-object v0

    .line 19
    sput-object v0, Lcom/com2us/module/activeuser/Constants;->Version:Ljava/lang/String;

    .line 25
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "android.permission.INTERNET"

    aput-object v3, v0, v5

    .line 26
    const-string v3, "android.permission.ACCESS_NETWORK_STATE"

    aput-object v3, v0, v1

    const/4 v1, 0x2

    .line 27
    const-string v3, "android.permission.ACCESS_WIFI_STATE"

    aput-object v3, v0, v1

    .line 28
    const-string v1, "android.permission.CHANGE_WIFI_STATE"

    aput-object v1, v0, v2

    .line 25
    sput-object v0, Lcom/com2us/module/activeuser/Constants;->PERMISSION:[Ljava/lang/String;

    .line 8
    return-void
.end method
