.class final enum Lcom/com2us/wrapper/WrapperHttp$RequestMethod;
.super Ljava/lang/Enum;
.source "WrapperHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/WrapperHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "RequestMethod"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/wrapper/WrapperHttp$RequestMethod;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

.field public static final enum GET:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

.field public static final enum HEAD:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

.field public static final enum POST:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 371
    new-instance v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    const-string v1, "GET"

    invoke-direct {v0, v1, v2}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->GET:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    .line 372
    new-instance v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    const-string v1, "HEAD"

    invoke-direct {v0, v1, v3}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->HEAD:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    .line 373
    new-instance v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    const-string v1, "POST"

    invoke-direct {v0, v1, v4}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->POST:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    .line 370
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    sget-object v1, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->GET:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    aput-object v1, v0, v2

    sget-object v1, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->HEAD:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    aput-object v1, v0, v3

    sget-object v1, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->POST:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    aput-object v1, v0, v4

    sput-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->ENUM$VALUES:[Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 370
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/wrapper/WrapperHttp$RequestMethod;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    return-object v0
.end method

.method public static values()[Lcom/com2us/wrapper/WrapperHttp$RequestMethod;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->ENUM$VALUES:[Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
