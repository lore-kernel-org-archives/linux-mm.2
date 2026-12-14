Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B5C3606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CbAfKqNl
Received: by kanga.kvack.org (Postfix)
	id 6CEDE6B05C5; Mon, 14 Dec 2026 03:17:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67F4C6B05C7; Mon, 14 Dec 2026 03:17:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56C3A6B05C8; Mon, 14 Dec 2026 03:17:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 238516B05C5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:17:04 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7533C1402AB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:17:03 +0000 (UTC)
X-FDA: 85541883126.19.69AA3C5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5023B2000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:59 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=CbAfKqNl;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf03.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236221;
	b=24p9zUh/qlXAlbE6As7670oC0JOJSS5/Ia9a5GzAgAJmiqPiYQrQaIWkRrykfw0x8GB+10
	Vv/O2Jlot1zieDLBi0d96xqzn0Gmg1OmPamiXQ+ffQRagYbrJzXho7FsucicdQwSeIlNCa
	hoH0JXoZmeGJ+ItPIS52uDiNBZgp7fY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236221;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yECK86ZWmL/mZcB/+Nzc6sQj1B5wOvIcIX0NBEUm59w=;
	b=O4qk4MMcRQ7InbYA1doNG9orfafMPqaSBkXBCgYY2lmTURUvVfd+fpxIUM+zPZAb8NRZMA
	sMuDUy2t9Z5qhg3EpPgdUAD1qVr+lZQ02LuoIKn36QLB4oToX+BTyjdRrk9SUn90+4AJxr
	Zv+yCmqUMWgeZx1x7aAmc1FdW/Mf//Q=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=CbAfKqNl;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf03.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yE
	CK86ZWmL/mZcB/+Nzc6sQj1B5wOvIcIX0NBEUm59w=; b=CbAfKqNlkEL5pKQcp0
	r9/sepHKSixL+1LjK9KSGaZG2fgnLZITJltMatH7h1dmcahJoETopKqtYa79gBDS
	1QUOUYl4FTquWTMoLmKAiKkdHJmFJbdPeaZZqWj4a1luY1m0RJteOW3oVuNESjT+
	GibMEJWzGTUfFJatoXAYQBw5w=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S5;
	Mon, 14 Dec 2026 16:16:45 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 3/5] mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
Date: Mon, 14 Dec 2026 16:16:41 +0800
Message-Id: <20261214081643.3788770-4-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214081643.3788770-1-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7KryrZF43uw1kZry8Xw4kXrb_yoW8Jw1Dpa
	n3tw1j9FsFqFyDZa10ya47XFn0k39xGr43ua9YkryUAFsIgw1YgFyxZa4jkrnFyryxGay3
	ur97KFyDGFyqvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jJWrXUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6A1HWmsfpe2ZCwAA3W
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: cpo51orytxj81tz34exaazbwhf7r5h4u
X-Rspamd-Queue-Id: 5023B2000C
X-HE-Tag: 1797236219-781001
X-HE-Meta: U2FsdGVkX1/2vMpvbZMMVuuBw3NDvLC9xok2awJ2qZps60KzUsWQotNlNIkVsbfjaxdEWx9qL2SHnd4YoUbMd701K3lqyWKZoRaAqc32NiA5+uVLwQu4QXp4UYSNiIDCmMAwZlD2rdRe6jh8ZI9GpUK/fw8lODug5xkyYq71GcLa2RY94yodga/UR58mHA2gHKI5oXsAk7pa2LwvO+gdnY12XyIVbC88IvAyO/3y+Qwl8W7wRzgvgM9oI+Ko0PFxKpTBKsXCR5Qu0AqetAPZXpdMDcUDPR5VHC9Ujb1NQlWKA8c07aCi0dwQB3IpRNl6a+Zggav8pIQcEy8SJ/TkCO3k+vlwhYZHPr9r2XE7LZaBWxsy1XlLM76Vtgqj2FN1mwioCuFe+rDsaBSJjsDxF+3s10fBe28Qeiv5S/MnjZeNZU9T48igh1dehHjpWyQtT2ftbHdteJ+hoB5vAgI3CBeQYAgwK236KbaHms2b0I6aByeRoeP5cxneN/XtNfGsb1BHtBgpAnezkCzCYT1sQ40QJnwvBx/2U3XG10QYNkur4PQbeymZVM7TJPXwo4Dqai4E8HZYEkxyQQwlcmBNlmUHnKmWRznqSF+C7cmz/2ModLsgpYymhp8Jm0m1D4AROe+FNXKvqcNWPr3MVovmSOH16soYGeZeAOb5JIKG3eiZWz9+x53IUs2fG/tMcwpya4WP6DP4sSuu3GgL7eVLppBH2BBS722bZgiLDiwI9lJjSoiekm0KQTSFQqp7AL9NiIC1SccE0SUfRV1ASynml2enWEbqafg6tAwzUzQen3Hyb1oB6uKvzUqV/jr99y7yDk0Fj1Qu+IAE+mg0d282/mIlZS81vZVA5jB0L55FAnbcu6bXk7T72DjEJo1AS62ezbOLinX4icaDn6iIkPu3pX/BTb+yQ1GIFJGJMcRNN4OW/4qKZC8ooF3KTLOHAYCfaSrQngkgyIVAKbCZXr6
 nTDrOkAu
 ZGoq+UJp8I1qXmeD9OGCWnYxqSdhGcq5SGlV767cubASGwDbzKA5weLzfx5ulUEQjxdbF563HCyjfsH+fI267vi42wN71L9lMs0rGv9HtfIAnJdFUl3TQrYzBqv8AAmxGIOe1PTSzfCFmc4UW+HkEyXw/k8frcVZWB30NzsN87ArAYHHUg/aUB0rBZfoWC2LThnWMJQIUTanh6X9iMPeSx/gLcjYmASoIaFcItqMa0fN6wim1idLVxAmOb88FXhEtExqHKY/7AcGPYTRrKMRAGRKaCPxv3RSff0/3BaERL05zstbfYVXfL+PUoKtnfBGBD0T9KW6Hgd3ITuS2bHnv/bGvOByVrjUvmkqkEzkNplncXPxCiccjnejjCWDoyh4S5JdGPj9y14/btqyR4Mv4GJCvaW42Kk+Ww7kFvsUP0csNgV+vyLP4tspELKfv8L3ZB2nzz61xZ0NmJzdWoWiUB3KwEO/5hBZvthRn6lE8nrpezGzcon6OEZRqP/XlzxJFzrFJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() merges two adjacent regions and computes the
size-weighted average of their nr_accesses.  The multiplication is done
in unsigned long, which is 32 bits on 32-bit architectures, so the
product overflows once a region is larger than about 215 MB with the
default 20 samples per aggregation interval.

The wrapped sum gives the merged region a wrong access frequency, which
DAMOS schemes then use to decide which regions to target.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 68f54cd6e623..70d90ec7664a 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3716,8 +3716,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 	int i;
 	struct damon_probe *p;
 
-	l->nr_accesses = (l->nr_accesses * sz_l + r->nr_accesses * sz_r) /
-			(sz_l + sz_r);
+	l->nr_accesses = div64_u64((u64)l->nr_accesses * sz_l +
+			(u64)r->nr_accesses * sz_r, sz_l + sz_r);
 	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
 	l->ar.end = r->ar.end;
 
-- 
2.25.1


