Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC674606A684
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 02:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jXSJhE+R
Received: by kanga.kvack.org (Postfix)
	id C48816B00EF; Fri,  1 Jan 2027 21:24:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF8CF6B05B1; Fri,  1 Jan 2027 21:24:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE8306B05B2; Fri,  1 Jan 2027 21:24:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 887E96B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 21:24:46 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E2F0912051F
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:24:45 +0000 (UTC)
X-FDA: 85609942530.17.A3885A1
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	by imf25.hostedemail.com (Postfix) with ESMTP id DFF76A0007
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:24:42 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=jXSJhE+R;
	spf=pass (imf25.hostedemail.com: domain of xialonglong2025@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=xialonglong2025@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798856684;
	b=h35nr/q4RFWoQUGoOslssM6iaXFAye0jd7J7kNdYDl1LKs+TJTi71po6W3Qk7qmebY2EIm
	QxJ+qpH4ggVWc9SSbBMr71rJRe5GbZFGi+v7uEa2TnjXKCSg27EDBtuu7uVUU9AYOfrcWO
	dsB62gwtuv5vOkYywG83mwD92VbLHoM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798856684;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/nt23iFG7K5tFz7xRc4nn2d0lXSZQYy0stYPT0qOatk=;
	b=QwERmKDcdXUg5OqPNKeD5ByOFzYm23ifNN0YVytafIY0RxzjH2KOsdWr6YzOmtdErH+M5/
	1S2qqIkzd6iOS/oBZ5ioyRwH3dPzOaoQA/KzNIXdkQ38DlNKR2EOxccuwSfESeFsVYKXdz
	GBuioYwC8P0fP3IEr+WolHuFq7MD7ys=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=jXSJhE+R;
	spf=pass (imf25.hostedemail.com: domain of xialonglong2025@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=xialonglong2025@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/n
	t23iFG7K5tFz7xRc4nn2d0lXSZQYy0stYPT0qOatk=; b=jXSJhE+Rsiex/6SBpx
	Zqnwlr//H4YM64sEGJs42LI3pDvBr5KB8LbEBW/jqXidAvaQg3HS0kKkIJRAOnNM
	830NXTDhA9TlcE6J+4jTakWTQNvbs5n3s+caY9cIA5bl9Hgqrdsn69jDEGC98OgL
	GLiHBNcPA21XaZ2T+6YbUaWss=
Received: from XLL-9950X.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBXXZbSXzhrda_TRw--.50354S4;
	Sat, 02 Jan 2027 10:24:20 +0800 (CST)
From: Longlong Xia <xialonglong2025@163.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org
Subject: [PATCH 2/2] zram: scan post-processing buckets once
Date: Sat,  2 Jan 2027 10:24:14 +0800
Message-ID: <20270102022414.1936603-3-xialonglong2025@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102022414.1936603-1-xialonglong2025@163.com>
References: <20270102022414.1936603-1-xialonglong2025@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBXXZbSXzhrda_TRw--.50354S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur1ktw18WF43JF45Jr1rtFb_yoW8trW8pF
	WUJ34Yyr4kKa10grn8Jr4Fkr9xuw18JrWDGrW3Cw1YgFZ5tryUZas5t34Yk343Wr95Gw4a
	gFWY9r15Ja10gFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2oGQUUUUU=
X-CM-SenderInfo: x0ldz0pqjo00rjsqjki6rwjhhfrp/xtbC3BT17ms4X9RiTwAA3m
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DFF76A0007
X-Rspam-User:
X-Stat-Signature: 5iu49p7a6isiyzjfa93gunyzccm8eioy
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798856682-850328
X-HE-Meta: U2FsdGVkX1+teG8wlZ0V2b2F1yzTg4Exhghy6iU33C/Er+ed5b+7fJQKuu+edXc/DVbjmh4GyoAHjoI/SycK3saJla2kxBKPV68GBmKcBllCxgTnSNiZAeOZai0b9hW2U2lQ0x8y70SFwKjzsdkQ5mmwWwmc/M6iOa2UNN5p5xo+y9u6QO2i/UKYJBmOrxUiphliCKQc+iZCnjcAoyiLNjt6shl/vYuKSpBEvzQkxzoQAkm29eIMKI0WSkEQ7nd0wXAlDdPCHC6xYzJywQDyRHdmIMpnIIU1EXcm4Qa3o64flF0wbtGV+aizpYqiSrpILz5SwUz8hUFNIfZZoKhgGI0pW2rAKTtifxLVezZrDrLiD3K9nJ7FIQ9qwPw9tAzaAKpDvpWsrA5nkkWNJpB2JmHTwZZT1CTpE5uaC+d3N3KtukauV4v+nP3IlHsoQs+47duOjgxDP9YMYjMMb+AsPgW/UHC2+wuHPrAeZ+ujt5VKJCAe4e0D8YaNIjVvEKb/DLfQOZysruCbgT47m1En5PEswvqSIcZJGzuyGHyNMTl2qiOsvDmYob5d5Km6O/X+7DFq+C0pwBLU0+57kXKRlmq1d6JGU/KUTOTGM88+oHAmY5ejse9qTHuD/0xjSDEVn1erYrUCf3d1Fka+tUtjNXsm2wxibxeH1a6ojkbora0M35Uy6a5AiH9b57p7DsCE5NyZBTrpqSRjQCQk1I2AzTgz+MlrspIOYQ8oTPuhMD43aZWbpqQhr1cTRs1Cy+kGIvn1mmql16IdXHKYxn/GSv+aj478l8MmgQFQYlo9qFBKSjOqHJf8b0zZIoeQIhlh99BRaBzL7N5iHm9/8EGz0TGhXRSqlmk0s7i6neGzyWgvVGxEZCs46sRNdwRr/OhyGI2gYv7PEgGi+Nui3jzHoxxwar2iBOAMUIs+5IKr+PIVK8Rnn49+/enr9sHb8QbgDXl37nzKOjiDZmasM8Q
 cvNtAMSp
 kTFFG4GCeVgZnjDrAZ857l3y5SU85D9w6orF7Ubrj4kEbR2Odu8UOmtGjIQ++jpYEuHyiejWHDwgE+NCasDP/ZsrEKRI6kOjheFunipjcX06dtCzrCZS+EUANjDipgu4PhUo0E6IPoahFaJSSTkIPA6GZ7oOIhDWEXIuPp74sYuhNCmVo6yD3bWojoA866s94xznHUaKjGgi9xwuFlKS0gLF2L+I0d2TMH7UkFrH651TJ19CezXFOCLQzhFf+LzPm2LPEt8JIzN3dzj/hsGquydHhJM8GQVP2HPA1u4IfIXi48liG7GpWB7HM4hRrGgyZclBKajoq1n/w6Al+of2CM4BjwTS7dDLmRT82H49OQHLeONcH96lmtH+Aqb6rMAfQ75TSDuPrnRqkI5RWLQA/Sd8RaKLEnQqbul5CIMeOwxlDdTuQGrTU+vlG3GNSnmnwAEKTZ2JfCflzBx9XRomOMps6OaNU79QteagrbWj3BObwiMizBj26V2gkofmurEdcTMd0U67rwFpUaik=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Longlong Xia <xialonglong@kylinos.cn>

select_pp_slot() starts at the highest post-processing bucket for every
candidate.  On large-page systems this repeats many empty-list checks
when candidates are concentrated in small size classes.

Candidates are fully queued before selection starts in both writeback
and recompression.  Keep a cursor in the per-operation control object
and move it down after each empty bucket.  Empty buckets are therefore
scanned at most once per operation while the size-priority order stays
unchanged.

Signed-off-by: Longlong Xia <xialonglong@kylinos.cn>
---
 drivers/block/zram/zram_drv.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 73c5ee506d4c..720df6978f1e 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -262,6 +262,8 @@ struct zram_pp_slot {
 
 struct zram_pp_ctl {
 	struct list_head	pp_buckets[NUM_PP_BUCKETS];
+	/* Bucket cursor used while selecting post-processing slots. */
+	s32			bucket_cursor;
 };
 
 static struct zram_pp_ctl *init_pp_ctl(void)
@@ -275,6 +277,7 @@ static struct zram_pp_ctl *init_pp_ctl(void)
 
 	for (idx = 0; idx < NUM_PP_BUCKETS; idx++)
 		INIT_LIST_HEAD(&ctl->pp_buckets[idx]);
+	ctl->bucket_cursor = NUM_PP_BUCKETS - 1;
 	return ctl;
 }
 
@@ -332,20 +335,19 @@ static bool place_pp_slot(struct zram *zram, struct zram_pp_ctl *ctl,
 
 static struct zram_pp_slot *select_pp_slot(struct zram_pp_ctl *ctl)
 {
-	struct zram_pp_slot *pps = NULL;
-	s32 idx = NUM_PP_BUCKETS - 1;
+	struct zram_pp_slot *pps;
 
-	/* The higher the bucket id the more optimal slot post-processing is */
-	while (idx >= 0) {
-		pps = list_first_entry_or_null(&ctl->pp_buckets[idx],
-					       struct zram_pp_slot,
-					       entry);
+	/* Candidates are queued before selection, so empty buckets stay empty. */
+	while (ctl->bucket_cursor >= 0) {
+		pps = list_first_entry_or_null(&ctl->pp_buckets[ctl->bucket_cursor],
+					       struct zram_pp_slot, entry);
 		if (pps)
-			break;
+			return pps;
 
-		idx--;
+		ctl->bucket_cursor--;
 	}
-	return pps;
+
+	return NULL;
 }
 #endif
 
-- 
2.43.0


