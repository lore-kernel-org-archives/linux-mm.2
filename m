Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 634AB606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuNJQrdx
Received: by kanga.kvack.org (Postfix)
	id 6EFC66B05D1; Mon, 21 Dec 2026 21:52:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A03A6B05D2; Mon, 21 Dec 2026 21:52:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58F786B05D3; Mon, 21 Dec 2026 21:52:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 23DC26B05D1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:52:41 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7DEA7801AE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:40 +0000 (UTC)
X-FDA: 85570096080.10.EF3FE8B
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	by imf02.hostedemail.com (Postfix) with ESMTP id BD24880005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:38 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EuNJQrdx;
	spf=pass (imf02.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907958;
	b=0GMjqSHXhMwAmeqgzvvj2ylGxUFiAQTUCS3DbIrRTRlM7jbYBS4y+d3UkWscLKR0saIX8m
	jTyaWVA2FKZ/ZdWIVxp5b0LEKwTJPY+9oV0lAvMN8fUrWQ+rKz1IshINA7GDiPSXAw9Kjq
	HZ7RSRpimjisWyMUCSuPk7KC4FfBCEA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vcjd1VGhrzEj7wxdvU6txwsCJPXEyIB6JZ4GqorAaO4=;
	b=tteHs2/KrGBpxd9Ohu6OlMu1BZnooKdZ4iCmf7vpfZPmyYVR4YL4/Y6v1vrrW8kuejcaBG
	yctpQLFTAOn7oKh+736GlpFaOMvVMs113iEFl+IO+Z6+cmYUTFvSPwnXUaZcP5YvUJhq6J
	Oh6u6fe8wVeEiUG4hxf7XsDuGDkyZt0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EuNJQrdx;
	spf=pass (imf02.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so158064b3a.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907957; x=1798512757; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vcjd1VGhrzEj7wxdvU6txwsCJPXEyIB6JZ4GqorAaO4=;
        b=EuNJQrdxGKyeJgw24xEtDXBXiEZ10ubZR7LL5rnFEnpTzFfAvUA4GIOdWf/2HlfJiq
         60j42lBLkrpkgQd29KcWLtnC5E6Zwm+xHcGhEYw9S0diDyA5dx570CBNe4SxIbVYPuP3
         2/SZYc1knMvFDiudNmdiVFMOu9ysCoL0Xz61Lz5mZCnXLaKO3trCTqBliyugzSHzDHSu
         smr1lTUfkn/Ncpn+89Wm7rQo4A8b6KGceLwvdbyUtjcZOvIFW7w4EnEDZmfq+5POW2Dm
         BaB/wtui930SgUBf/0LhU3M1E32hmXJRf7xMCfLIveyX1Kmp9tzH9g+G+0Zt3p59tGPC
         jE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907957; x=1798512757;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vcjd1VGhrzEj7wxdvU6txwsCJPXEyIB6JZ4GqorAaO4=;
        b=NwgFa93hZVz9L2fZ69kryhhlyTOwXtuCStNvTyGE/Vhh4vNCDecyLvSQCaDK1YLklB
         Cxlzlal6VY4cRlUPcsRRzcfMxfnOacUjmX6miEk5wBKZNwJoEEqde0P4VdGuMaD3mdJ1
         bXK4UdA57R85CuRm9s2bYX0sqiN1MgQwu0w/aF8LQFNR5k6qaotb0R9Bw/Appm70mXW8
         LRnznCVR/jDkvVteg0iz2/FToBm3h4JCKo/Ii+iqdluvW03raPMlYrN9nyaxygb6VgQD
         2n7mrqWCvp/S723PQYI80XGAJuLapYz8pDWMJv4ASbf2A4ANggsYGeQR+EiJnQlbqskS
         oneA==
X-Gm-Message-State: AB4q+uFZLjlZ9Q01po974XWwjsT3DguXlSODY3zdxYK30pCnilrNV1yS
	aauhuCHTwZ7LK/PrxUX8Fl1qaHwPX1ZHl4DY1AefAZroy2Xx/UOFFDIY4l9MvHC3OyQ=
X-Gm-Gg: AZFdTZds8R4ZdHVNZD36t/4QD4xQHngjl5Rqel1n4+liTa/Nz1TvkO0KIwWd5/PMOSV
	ncx2SaLWEZi+PPFojNOfxyumABCLNryzc+/YJyyObrBXjjBn/ZYq8t6XcRW0sGYWJygPmQTUqyD
	X1P7IVQvkRvQHfikj+shfViUwLD4wRmmd6TmLJkKRaROGGeozrLWTWbDM7nfR54vA0YlFIGqLDf
	EOYB1/VOSs3BF4aD3c9ZKSkUCxPQL6fD51BOEp1McG2PGq113agak6ufxO1U6WcTYaoM6LFgOmd
	zdLxpuKLYfYdbr3XYnofMmTb2QxipTRYz8AnpXiFRbIi4j+0LMiSLH/3F581u1Bfl6B6xFz+btZ
	hvuOtpfS5rCORj3waUkz8xwp9wC9ozMgAmB9vSZ++OI4R5bDiLySNChmoK7mas0gkxKjQQQEVC8
	MzcMCJ/fUYMWksKPr+Gy9BtK2WwKcRI2WJ5R3Y1YktdFp3pp21OT3czFqWIyh1/gdFHUPaWYXoc
	b0qN5laX+Qdi/A7soproya7nTYqDku2wDZF56692AwNSUmzSieZWteLnaG0ANuCCF4NpyUwCSkW
	WIxV3RTU+MPyv9+10wqpi61IyyMjHLZi9jzaX2uOmw6zxGvuJ32Gsyhod41Sh1UUFflmfEzoMcF
	WNfd3VE4=
X-Received: by 2002:a05:6a00:a8d:b0:8e1:899b:ebf8 with SMTP id d2e1a72fcca58-8f274c09de1mr607282b3a.5.1797907957533;
        Mon, 21 Dec 2026 18:52:37 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:37 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 15/15] mm/swap: bound synchronous discard to one cluster per swap type
Date: Tue, 22 Dec 2026 10:50:55 +0800
Message-ID: <20261222102026.16f384397572-16-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3jgi388fxbutpu7drocoa7a564w5jgg7
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BD24880005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797907958-564778
X-HE-Meta: U2FsdGVkX18BdHT9qPFLjeZeJwZ7341y+J6MHnwsE4CvRaWHVqq3YYn6KhNy2jrMKbEEWJnrOb7AezBssSmJAa/u6W2b3sV1hvClAdd/ZEs4AeLPnEef+bHXUZQ/AjD4t2HtbEuzw5K00wQ5b7zg1w7Uq9/BuLyz301ZiMTAHGNR0PXQ1MDxVj0ZDeLthlP6Q7UwcCZdD/XFR0WbyaJjuGS+c3WnnVVk4keyT1JaYBV7mqKkWyduzapuajCaNWsSCuAlc0ExJmxRtWUJ43nY2RsZ8mCQNkPHIIgbq/qbN+Q2rBRpmkl15SliNgk/nuMKI9MQKPZCtIprIxNHFspSnWZvYZCvhEeegVjQUMhXCiCV1ebKCm98GeGXkFInGqNpewbNSHZibRPPRDraCyVJbSDYB6yyTyI85PHi6xYlSIZHIfpbUQ2KOYLEOEmKiOMECnZUFGKWBj5DDFhvf3ShF21p1yP5h1uQuaEB6aloBIl/LMWKIZiAF65e6gIs1h20V++/HLtKfv/ywbT/6KDDdwvAdOqN6b8qawcTMhxteacFNJ2ZT6gEJafIXq8OVLj6dR2f9eKkCuOF4GVqt7AQroTcJg/eLjlpr6Lny5R/UW9KfUI2+RsFVJRHdOxTNK588G4SkmF5LW6IvZriyDxT3vJwzRoLmOtmgtExnVa1Ko0vmh4fmd+k+I8+8GI8ch4269wbhS3/jO0qbaKXzcC6xkXzt/Ifwd2pZc8a9P1A5yoHgSUui38oLqdtnoCSrrewAzd+75kUCi1B07Ru+DaOJb/+vBE0Ga/2w1uyISMyxzSijytgJhLWGaYQcPNq4VEY8Xh81mW9bpiNECek1kzyQkF3UrzXeVqfG4+BZKtimA8RGJsFCGK2x8LLUsJeSzTZuatOJCIQluY9dEfCBaFBi2qOOqrJc5TzWD6x7/RYaqcL62CX6a98sRzvCvqti8SmnjVjg074FheY0c34xDG
 7MrvhMwc
 eIswdjQm7DUB31gvmQS2KLNq3x1B8Rm0TJE94S/dtwNSHeGmGPhSq3ye8LMF6R8axmTq3CPa2U561dD9sHxGVs8gXlaP5uVmcBgZ/zt/6fnNq64XcDlFaAQCzs3HOn4itdVv8lIZ7hES5JKG9CSeinzFON2/gM/Ssnjy5O3m5gpM8j3R6kQKWWsSU5Q0a67RZqGyWP/kE+JbOEX2T70NoxWK8Ug/4B+djsgUdbQ4SCf524d5l3gRGHkvvza8PwWY3v6xvKCenZzez/P3+8Xh1Mnd4CHZYpRKHvvNke//lOVrClaDt93FrTlLiZmTUEcLZy5Z5RnoMYoIh0KKS5e9/pCd1VSf2nHIOtpEFs/trJm3DhNITFp+uAZW/JP7STGZehpumgUefmI5VhoyxSGng9uQWKP2DqEnhCFt6089BIIxwufj4FJ2hoK1hTd9EimwXtSgAjpGbeIP+CBrOSChdplD5DOgyboRn8n6exE3x/AYQ4ae1H33GB2R+wSJgzoZ86w/xYlAgghyhtHt0ZiKg3erD/lEwWOUIrQ/VWx/K7toWGS3a2vqV+PPBZPTWq0bE1SxU2OqTuIrEHtsjXhBZn1LzR+Z/YBPf5T3xOnBoq5BlACCjDmF+oYz+Vs1k+l2s0BLrMU41OS0L2I1P4Es3+Sv2HUd7qzswCbC+qFaLG5CUb/dF4A7xFHZweGxcrPfkJRpdYk9FozEGBjhYDO6c211HrZKdiAtXoq/PTUjBD8l8fgcc2MaTISDg3LepfeQ+NQBy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed order-0 allocation can drain a discard list while other
tasks keep adding work. Process one cluster, then give the allocator
a chance to use it. Let the worker drain the rest.

Walk the priority-ordered array including full devices. Pin one
candidate before dropping swapon_rwsem and recheck its list under
the device lock. An empty list costs no discard budget. A returned
cluster consumes that type's budget for this folio even if a peer
takes the cluster first. Track types because queue indices may
change while I/O runs.

Adapt the foreground bound from Kairui Song and Lian Wang's v5
series to the flat swap queue.

Link: https://lore.kernel.org/all/ed722bf572f44133ee44f5b2c3d90f53b99f38e2.1795439990.git.lianux.mm@gmail.com/
Co-developed-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 80 ++++++++++++++++++++++++++++++++-------------------
 1 file changed, 50 insertions(+), 30 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 9ab45e3050e7..f27ef5649bbf 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -905,22 +905,14 @@ static bool swap_device_discard_one_cluster(struct swap_info_struct *si)
 	return true;
 }
 
-static bool swap_do_scheduled_discard(struct swap_info_struct *si)
-{
-	bool done = false;
-
-	while (swap_device_discard_one_cluster(si))
-		done = true;
-	return done;
-}
-
 static void swap_discard_work(struct work_struct *work)
 {
 	struct swap_info_struct *si;
 
 	si = container_of(work, struct swap_info_struct, discard_work);
 
-	swap_do_scheduled_discard(si);
+	while (swap_device_discard_one_cluster(si))
+		cond_resched();
 }
 
 static void swap_users_ref_free(struct percpu_ref *ref)
@@ -1594,33 +1586,56 @@ static void swap_alloc_entry(struct folio *folio)
 }
 
 /*
- * Discard pending clusters in a synchronized way when under high pressure.
- * Return: true if any cluster is discarded.
+ * Return a referenced, discard-capable device in priority order. A full
+ * device can have pending discards, so scan all devices in the queue.
  */
-static bool swap_sync_discard(void)
+static struct swap_info_struct *
+swap_queue_get_discard_device(unsigned long skip_types)
 {
-	bool ret = false;
-	struct swap_info_struct *si, *next;
+	const unsigned long flags = SWP_WRITEOK | SWP_PAGE_DISCARD;
+	struct swap_info_struct *si;
+	unsigned int i;
 
 	percpu_down_read(&swapon_rwsem);
-start_over:
-	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
-		if (!(si->flags & SWP_PAGE_DISCARD))
+	for (i = 0; i < swap_queue.nr_devs; i++) {
+		si = swap_queue.devs[i];
+		if (skip_types & BIT(si->type))
+			continue;
+		if ((READ_ONCE(si->flags) & flags) != flags)
+			continue;
+		/* Recheck under si->lock when removing the cluster. */
+		if (list_empty(&si->discard_clusters))
 			continue;
-		percpu_up_read(&swapon_rwsem);
 		if (get_swap_device_info(si)) {
-			ret = swap_do_scheduled_discard(si);
-			put_swap_device(si);
+			percpu_up_read(&swapon_rwsem);
+			return si;
 		}
-		if (ret)
-			return true;
-
-		percpu_down_read(&swapon_rwsem);
-		if (plist_node_empty(&next->list))
-			goto start_over;
 	}
 	percpu_up_read(&swapon_rwsem);
+	return NULL;
+}
+
+/*
+ * Process at most one pending cluster. Track swap types across I/O since
+ * queue indices can change while the topology lock is dropped. An empty
+ * list only rules out that device for the current scan.
+ */
+static bool swap_queue_discard_one_cluster(unsigned long *discarded_types)
+{
+	unsigned long checked_types = *discarded_types;
+	struct swap_info_struct *si;
+
+	while ((si = swap_queue_get_discard_device(checked_types))) {
+		unsigned long bit = BIT(si->type);
+		bool done = swap_device_discard_one_cluster(si);
 
+		put_swap_device(si);
+		if (done) {
+			*discarded_types |= bit;
+			return true;
+		}
+		checked_types |= bit;
+	}
 	return false;
 }
 
@@ -1925,12 +1940,17 @@ int folio_alloc_swap(struct folio *folio)
 		}
 	}
 
-again:
 	swap_alloc_entry(folio);
 
 	if (!order && unlikely(!folio_test_swapcache(folio))) {
-		if (swap_sync_discard())
-			goto again;
+		unsigned long discarded_types = 0;
+
+		/* Retry once per swap type that returned a cluster. */
+		while (swap_queue_discard_one_cluster(&discarded_types)) {
+			swap_alloc_entry(folio);
+			if (folio_test_swapcache(folio))
+				break;
+		}
 	}
 
 	/* Need to call this even if allocation failed, for MEMCG_SWAP_FAIL. */


