.class public Lcom/com2us/module/activeuser/Constants$Network;
.super Ljava/lang/Object;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/activeuser/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Network"
.end annotation


# static fields
.field static final LIVE_SERVER:Ljava/lang/String; = "https://s.com2us.net/au/au.c2s"

.field static TARGET_SERVER:Ljava/lang/String; = null

.field static final TEST_SERVER:Ljava/lang/String; = "http://sdev.com2us.net/au/_dev/au.c2s"

.field static final TIMEOUT:I = 0x2710


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 40
    const-string v0, "https://s.com2us.net/au/au.c2s"

    sput-object v0, Lcom/com2us/module/activeuser/Constants$Network;->TARGET_SERVER:Ljava/lang/String;

    .line 35
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
