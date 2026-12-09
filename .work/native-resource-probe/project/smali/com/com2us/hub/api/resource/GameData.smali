.class public Lcom/com2us/hub/api/resource/GameData;
.super Ljava/lang/Object;


# instance fields
.field public data:[B

.field public date:Ljava/lang/String;

.field public id:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/resource/GameData;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/com2us/hub/api/resource/GameData;->date:Ljava/lang/String;

    return-void
.end method
