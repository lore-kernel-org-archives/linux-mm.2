Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDCFB606A687
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 02:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jmLzJcds
Received: by kanga.kvack.org (Postfix)
	id 432F06B05B2; Fri,  1 Jan 2027 21:25:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E32B6B05B3; Fri,  1 Jan 2027 21:25:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2AB006B05B4; Fri,  1 Jan 2027 21:25:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 020A46B05B2
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 21:25:02 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 69B6B40794
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:25:02 +0000 (UTC)
X-FDA: 85609943244.04.AF880A1
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	by imf18.hostedemail.com (Postfix) with ESMTP id CEB781C000D
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:24:57 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=jmLzJcds;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf18.hostedemail.com: domain of xialonglong2025@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=xialonglong2025@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798856700;
	b=Vi8qLu9HeZJUWxSpvyEmrAOr2+sP433gLzl2ToC6OJLL/w7PC7u1Oflywxx/xUhaimCYCU
	ZANaUOVMIMB8UwSm+uNQuevn+p4nIqH/lmphw1LCU/489KqL3X06ORo4szlbzVvc6X40CH
	m2BTvq/DhlZuc+7Jl7CJ6cEsMnthDGE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798856700;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2B0TS9TTlEpUfawgMcz/iFn1ybWwGspAZ66KY9eWIOY=;
	b=Kf7CFTzkT0N8b2zPSHkAu/s+QcL4NnAKRjZF3bCj3wqTBtfA9IL8Ru5GGTtIyqiReBVGN6
	9Swh5u8NbKkGUjC2I3iB5FTd7iKDxMnmmzRbiKTZ5hW/S63vsq3Dg3gQN+zXGEzIPAH2Gc
	3cylpJxAHByyWskRCavpoeR52kzAu3k=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=jmLzJcds;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf18.hostedemail.com: domain of xialonglong2025@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=xialonglong2025@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2B
	0TS9TTlEpUfawgMcz/iFn1ybWwGspAZ66KY9eWIOY=; b=jmLzJcdsoFJNb4LmBK
	7qLONjVGQsEn0gEo4Iy1231hpa4VIM9xZpHtpxczLvTVooLFX20kP5cgzfvv5Tap
	l6wgc6Am+MPZErjadcnMVkDJ3ur/yOUic2F0oCXPx4PAd3cHS3wDZ5oAYqp6yrT2
	hEa1hnPf8ROmT4kgT4PXrzlbA=
Received: from XLL-9950X.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBXXZbSXzhrda_TRw--.50354S3;
	Sat, 02 Jan 2027 10:24:19 +0800 (CST)
From: Longlong Xia <xialonglong2025@163.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org
Subject: [PATCH 1/2] zram: filter small recompression candidates
Date: Sat,  2 Jan 2027 10:24:13 +0800
Message-ID: <20270102022414.1936603-2-xialonglong2025@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102022414.1936603-1-xialonglong2025@163.com>
References: <20270102022414.1936603-1-xialonglong2025@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBXXZbSXzhrda_TRw--.50354S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArWDKFWfJF4xAF4DJw1DKFg_yoW8Zw43pF
	WUG34Ykr1ktF40ga1SqanYgry3Cw4xJrWjgrZFv345uryrAFykZFs8trW8ta47Jr93Aasa
	qa98ZrZ5J3WjqFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UMWl9UUUUU=
X-CM-SenderInfo: x0ldz0pqjo00rjsqjki6rwjhhfrp/xtbC2xT17ms4X9RYFQAA3B
X-Rspamd-Queue-Id: CEB781C000D
X-Stat-Signature: b98g6w6m9qgpfa9mis8wkwo37e17jqms
X-Rspam-User:
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798856697-856045
X-HE-Meta: U2FsdGVkX190JckO3kgQdyJ7pd9PCIBdF91TCvFiia16W5dIz6ShfhQHsv5/gQvtuIdZ7h1UlfU5mkjJUW8PPyGyN/BsYw6k4rTFnxd447+e/H9Om5VqSy9AFa6L90vRIG40DNwF2zkmtMRzUWXxWusnZv8kMGnsgGvuzZNWGwRzDR+RNIqHSeaVoXMLggPQ1syeBhYgdzSYP+BYVxbNO/1r2+2aLuho9O3ev9ABVcPiwlBW+cWr9t4YOD4hc2cPV7HeNQkjsj1zgpyD0pR75FjqsfZUgi+xt2yZcb7KuqOX7E73N8f0FY8ahVHbaHZbvJ42bRzGUWq4FcdDbVrBx9qHvGKh6Bid8VMqxsoSj2ksAi3Xjy2IkroI20ZPFRFksrCJnwZAwbs9R9wDJmKaz7noX2Zzt42ieWUf3cuRaqblmXLIFl0Qo15lKo6B7o4yF/kwM8vAdiKOFTy8sFxM+C1Yh1pwl+EAFtLZFIqjElseDExA8CokFBABsjbey43g6cTJMGKP3xTPtKhJlHDTNPnZLf7f9FFN7+ty1eV2iwPlrACeCviep5odLiXxd5Sv8VxxeIAUUVC8XxLhrtVb4oVa08n8E6PqWJ2aYuCxnAxPjzH2Vdfon5IvtVQ7+ecd4QwBpSfCFOU9YDUswbJLxU0OUozRI14k7TNMP668zVzGbcdLxCQiTEi0HvJ+H3VlhNh1Pf3Gg/OMxDrG80LTHuIqQSkKE6Fb1GxqyBEhTezBEnNAwBW2TxWt92ATwkDbKkuuFtty6Sd6KXuVDvvVa80e5MDWJvT1YNWeItdKH+BD15A7pO9mn8WjsZnEcpl63EBisZD0QUW1IbO6a/TE+8PRhTaF/RwKA8XF2q6QRwVftysZ4uHih5yk3IN9t9ko71WdYQuHKFcYGxNE5oioSfyfRu7msrm835jQIce2YvSJvr3LwdNyHRKssT2sHXkrng3dAHMg4C68BbbCno3
 wjvV9iaY
 Rwd/ZQ7iUmXi0ybP21Y75XsjdGxWxGlHJfKW3pv8oUsE6i1HYSK9o91uksGsUfh+JGxZfW5+dVC21Ss1bRK+LFm4WKm6q6YRienjS7qmJmlDS9FOiZHfaqztvJRylCzh05/lCM/z1R9GX76J1MAbH909+UkzsnBe4gN3GQJy2hICCEDroo88v79bLDeyWoiBG/sCpjyzWdGYM/UyLjCONjxRpATH37SFuLRQMoerDyPhqaEpLlO+qM9bn6I/n0UNE6b3csrMr9mmS2yuTOYr/Hj+Pq6x6naqDjPl/rpc6I6qbWtHK+DYgSY7r1+tzYLt2/b8DimMEFWBenlts5HjtVSJHMOFRgHmh2uhsGSmSUteAhxusV5DwxdOt4Bfq6/kIHL0OVaak+DwN3nb298WVHVge8PJbKumLEaGX6GUCF0VCl/xxYQJ71Rzw/3yVh2Uc1msCWjls8jRUvXcJ6Azp2cKt8eG1pYhKhm89SKqQbgQ/YOubj4G06K8v3crIZwVvB2rvTLLfP6Hvz+w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Longlong Xia <xialonglong@kylinos.cn>

recompress_slot() applies the recompression threshold after the
candidate has been allocated and inserted into a post-processing
bucket.  Objects below the threshold therefore pay candidate allocation
and list operations only to be skipped.

Filter these objects in scan_slots_for_recompress() while the slot
lock is already held.  This keeps them out of the candidate list and
leaves the threshold check in recompress_slot() as a safeguard.

The slot size cannot change while ZRAM_PP_SLOT is set.  Filtering does
not change the max_pages accounting because recompress_slot() returns
before decrementing it for a below-threshold object.

Signed-off-by: Longlong Xia <xialonglong@kylinos.cn>
---
 drivers/block/zram/zram_drv.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 0d585f01e7c2..73c5ee506d4c 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2448,7 +2448,7 @@ static bool highest_priority_algorithm(struct zram *zram, u32 prio)
 }
 
 static void scan_slots_for_recompress(struct zram *zram, u32 mode, u32 prio,
-				      struct zram_pp_ctl *ctl)
+				      u32 threshold, struct zram_pp_ctl *ctl)
 {
 	unsigned long nr_pages = zram->disksize >> PAGE_SHIFT;
 	unsigned long index;
@@ -2460,6 +2460,10 @@ static void scan_slots_for_recompress(struct zram *zram, u32 mode, u32 prio,
 		if (!slot_allocated(zram, index))
 			goto next;
 
+		/* Do not queue objects that are already small enough */
+		if (get_slot_size(zram, index) < threshold)
+			goto next;
+
 		if (mode & RECOMPRESS_IDLE &&
 		    !test_slot_flag(zram, index, ZRAM_IDLE))
 			goto next;
@@ -2706,7 +2710,7 @@ static ssize_t recompress_store(struct device *dev,
 		return -ENOMEM;
 	}
 
-	scan_slots_for_recompress(zram, mode, prio, ctl);
+	scan_slots_for_recompress(zram, mode, prio, threshold, ctl);
 
 	ret = len;
 	while ((pps = select_pp_slot(ctl))) {
-- 
2.43.0


