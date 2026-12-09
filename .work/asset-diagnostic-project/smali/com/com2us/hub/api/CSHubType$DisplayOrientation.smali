.class public final enum Lcom/com2us/hub/api/CSHubType$DisplayOrientation;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/CSHubType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DisplayOrientation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/api/CSHubType$DisplayOrientation;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DisplayOrientation_CCW_180:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

.field public static final enum DisplayOrientation_CCW_270:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

.field public static final enum DisplayOrientation_CCW_90:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

.field public static final enum DisplayOrientation_None:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

.field public static final enum DisplayOrientation_SENSOR:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

.field private static final synthetic a:[Lcom/com2us/hub/api/CSHubType$DisplayOrientation;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    const-string v1, "DisplayOrientation_None"

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_None:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    const-string v1, "DisplayOrientation_CCW_90"

    invoke-direct {v0, v1, v3}, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_CCW_90:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    const-string v1, "DisplayOrientation_CCW_180"

    invoke-direct {v0, v1, v4}, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_CCW_180:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    const-string v1, "DisplayOrientation_CCW_270"

    invoke-direct {v0, v1, v5}, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_CCW_270:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    const-string v1, "DisplayOrientation_SENSOR"

    invoke-direct {v0, v1, v6}, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_SENSOR:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_None:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    aput-object v1, v0, v2

    sget-object v1, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_CCW_90:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    aput-object v1, v0, v3

    sget-object v1, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_CCW_180:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_CCW_270:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    aput-object v1, v0, v5

    sget-object v1, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->DisplayOrientation_SENSOR:Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    aput-object v1, v0, v6

    sput-object v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->a:[Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$DisplayOrientation;
    .locals 1

    const-class v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/api/CSHubType$DisplayOrientation;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$DisplayOrientation;->a:[Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/api/CSHubType$DisplayOrientation;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
