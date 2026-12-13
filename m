Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A92AB606A32E
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 17:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJrMXhr0
Received: by kanga.kvack.org (Postfix)
	id C45686B05B4; Sun, 13 Dec 2026 12:08:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1D876B05B5; Sun, 13 Dec 2026 12:08:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B33A56B05B6; Sun, 13 Dec 2026 12:08:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7F6C46B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 12:08:29 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F1BFF14013A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:08:28 +0000 (UTC)
X-FDA: 85539593496.15.EEDB51E
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	by imf14.hostedemail.com (Postfix) with ESMTP id 110FF100019
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:08:26 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NJrMXhr0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797181707;
	b=yIUlsU6H0gMR0bCSTbYXuewVGCXLkDHOUD6STz8PuZqHwqy4z23gKNceCRtOElwPYzl4p9
	eQuJLx+8tHoatnGZqWUUML211c4UZ3pCUpy7XjE0ihztr7oyX/mt+d8RNY83OAKjvKFsVS
	FKQLrcu1KY3qLkx5i/7IpBh9oGzmMMo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797181707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+rpcXSQ+oXNp+22cpvD2yOzNg2xx7Q16Jd9OChgNl6o=;
	b=77BAJLvH2HlpDQe3r9i3JIkZKBB8pdt94UZAimGjyLQo4fO5URmHfj+ucQtPsGodq3H/gJ
	TmMJGKbiRM/18qmnCX+/NmkwMcL1Nd6MoEkhbhk/V1hxwnBkdhE0FBbBmuKERYypZbKLFp
	AIezkyvf0NB3hriQgtS7jhY1U41Cl80=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NJrMXhr0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so12453365ad.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181706; x=1797786506; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rpcXSQ+oXNp+22cpvD2yOzNg2xx7Q16Jd9OChgNl6o=;
        b=NJrMXhr0AZYozacptC1d72r5OZyIRiU8UhYQZQ0okCZA2y8kyepsNiM4kRBCcx/RKB
         8K9SlOeCBEygwhaIqtBFLicQ+hMqroZ5c9cToWlIVHJyHa+R/gOfVpObfK3KMVX49hXC
         2NImZqbjX9SAD9W5QA2tYwhKrhelay/+QkrcXD02EzNV/kKIg9jfLxbfE4ycciznyQB1
         f5Zr27O3nLaDePegHI+EM2Ep1ZU6NdI/9DFs3xRwymxDWFiCd2rXp0nSgWIsROsam0Z8
         HhMs1LPV5j5dd5zHF6rSWdQReHpyyYAGuc1hI8BEeCky8mZxJlk2Mo2rvmrNxmhX13h/
         x9iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181706; x=1797786506;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+rpcXSQ+oXNp+22cpvD2yOzNg2xx7Q16Jd9OChgNl6o=;
        b=Mq2Q/Gkch+zAs9PNPa4wpWataaajxON8Yuu5aQXoMt33VQzROAtRZp7ZzHWD/goMTh
         kT4w8ttzfk9VE4pVCOopfS7aDoXyLhM3gs3A3fDgs4jOqXrGZ/39Y2P8WNAebYGRtJEO
         zcnavSu3cbpLiBMCd05u2KCt3c30TSpfZvDCsOF9ljdzIV1hB+mU6wL3TsXUmgYVawFd
         npe5CDDKyjETs30G7aT2VfP4/GRgTlrBpUd3NNrlbHdZqdpCK6lwRcgsAhMmHRHDmBx3
         N6EPvat+fZ5EPXILPgSDyVjYC6xs6HwYV6HFUl17AhUjUGiLrXEhikzQFCJfmUbCrkQb
         xzwQ==
X-Forwarded-Encrypted: i=1; AL+hErGLArat+e+IHB6vbUxa9bjYaYxOExY/zMXFOulZLnAdjZfCunETsOmHscWXf/SuL2MA5oE2tMWXag==@kvack.org
X-Gm-Message-State: APuU4Z8yV9BQq17vVetwxtJPBFJUxI92sPnB36eT2S6PIFn97akARxXV
	7tSseTQy4kPMdyjIyzWkUOyCWHsy8qJY6OEJWNqhoos0Ow6xPo6101qV
X-Gm-Gg: AZFdTZd52HMNt58LRBSmHWdvtgbOUlXWy5/cs3npMYS/h1juFIChAQ+C8EWGlMw19k6
	tXhsMVPBLZug3i+BwrgK35CMIAKwra0DTODahWPgkbup2UAtgTHFaay/NaN6dYGLypl4E68feJ1
	jRcCSBB+CSa0YK0rVPc27wHAucLShuz25qxkxd54kTU2cKbNIn8Hl9tRPYzVp/+u3gr2dylEDUJ
	8IgvoLuj8T2tmJ5BEBuKh6Liip/Gc3ifA6LfQVZnAw7zGQBUzuFHRQmSA1P957AjoqTG/fJY8iW
	TCenF8m6UH1nc4YwleDsFLGTPfKvW/zJMCD6iI5IJrQu1P+r2q04yd9EWVqfJ7KDssqIXnndpQw
	QkC8Z3g9bN6H1sqyJ4XJ9wbZiRfigcc4KaMg8YVaVSU9dylVjgfX3DZ4N3TNuYSNQgbtuSaBDZf
	3pUgSdm30gi5nzuaq98bANQGGCQn1qLrXqUKh04eQ2eauiaHdJh8VsFdEmdNZH7fREvr9Ojq4bF
	fQyNbfnh+PVGi7SwCWjcD/McCndGZ+ObDOvZze62KhftkwKXa5Lviyc3bum+85ILq37Blu1XeWr
	NwV33/WK4MWkxiEH3aiu7sMmfC4IJrxGFETuKsRgxvlPYxYUXjrGSYiZNHFCCBl1jFTsjL1XWF1
	+edybT81DS4NlbeezNKaOXOniOAaMBPKyfLyqTAaLkAk187bmwr7IQugNpLPxYA==
X-Received: by 2002:a05:6a20:a122:b0:3e2:2234:62a with SMTP id adf61e73a8af0-42341f1c7c5mr3392144637.55.1797181705677;
        Sun, 13 Dec 2026 09:08:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm1166104a12.16.2026.12.13.09.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:08:25 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:05:20 +1100
Subject: [PATCH v3 2/2] mm/hugetlb: fix subpool usage leak on
 alloc_hugetlb_folio() failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com>
References: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
In-Reply-To: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Wupeng Ma <mawupeng1@huawei.com>, Lance Yang <lance.yang@linux.dev>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: hy6ashy7ugztmjned7tpstcruoa4wize
X-Rspamd-Queue-Id: 110FF100019
X-HE-Tag: 1797181706-816876
X-HE-Meta: U2FsdGVkX19/QmoOAjt7c/x575My+9ZUGqbL2dqryLwEk1Wecd6QdNWVNgVG4N2RHFh2ct7zE/VVqrvdHnpUfHS8pRWgKWA+cZHjJN8ldnF8s9vnDwhs/WFbaiNvROTp/JIuvuu/o2T7xEVNVKG/eaZ3Amzhy9IYmfbxCS6c4nbg1KaQbtyUjE8SiQp7Mv+7p/RYjPnN81tkFSScnWmspTwFe5wJN8ArgmKP5MFgMJe1c2jVDgwbnNfKX0UA+uJYgAnvOgxOvcFYkGBKnS6KDZgxKhBdbmVznqAxVIbnDcVutfbr2KxVbB1LeILT/slw+WaKmaPOgPdIphds1Juc4R0VfJk+Iwc5VT9sWF2hl0soa0ACsNVPUVrk8b2KoI9jAfejaGhnsGGZt1ZUVg5mutPTKPMCs9cOS5FUMKYj5D2BXuG7IpHEn76UP5wLhW2aetwzz+mtgrgdGLK9pzkI7+YRIm9iS3sA79Bo+l27QJOqb7vCdL/CJmDg9eUqnuieD7UbG0sr11Tq4oCEOZoRQ3gmz8vHtKGWjDcto+GUm4Fner27L8iRcOHQ1PU+L/1TwexE96io7xxQLcJVoiQ23p5ShURGEV6iVGikAkPiM42uOm/4Yiw99NNzw2Wwdf/szuYEhHHBTtwkSH6uweAqObkJ8Kubom7dwP/D0nJX9jl0Y9EeyI+P60B+578GivJ/q5X0MmrMCnATdlptAzbzvHXYle14TdO2tCpska5UpUZqloKLKkfAyDqBCG8v7PvtUF4b1bvixpSomUiaSMhe8bW675arFIaQmlZl4M/N63aOoS3mzwrMBTfTDabZDmfyykP1BVroQ+8eZUmEM/PpyaYaf6NO7Sng7nzH0GCRPn3r54gAvhzyFyWNmmJ7APRrGkDVQp6tiXwFZRJscwii3YjVgC83ZVNdOFg6qNZxqZN59jLU/VLZ/QTSFzVBnh62FtxN6MqUOjAG8xnE3CX
 3fpxK7sZ
 nGXka5xdzsV6X2rcBL9vpfuNCi9T5gZOIW30J2N0cikP6+cPNdmVuyFUZb6TnKCrvTnxweOqrJXbCuHgnmAIv080iiXWg94hyF2ioFh9+1LnW9UVrJsHPuDswnq9T/6/JZvjY8f1Z0dEq44qBeb/yOco3DFOqmkC6LQzxB94gJwt4DZtynCz8tRR16hJYtRdbz1xhB36K0bZbMyFcUaSVK+d1QmqW1zhkfCm6gEqJSonDXa4LtFTvwZJUeYq/B32Bd8KAQYBJijRHRagOKkCE150dRZ+xMT5yhYOsQHkCSmlQMLMcXQpSuJMiYmolEyM/tsoRN2PvOS8CaRsRLjz0Tj0KNsHk76pDjOD9+H8D+/hU1+li/3mwMY30F4klg+VfjaoM1/DuND+JF0Mh/3+VPxB5hCTu/IV1doS6SHukW9PTAurlriZBnV1hXmOaeK0iaxHp8EujMbAlUGsNmA9VD4O6Z+lCFpDpEGIbJPz1PPOUmuOZwsEC2MUugo/+81ZnfX57mK6/E9DZm53CijIuVFrbU5clwv3DqI8bocBnE+i0M33iOZta2JJ3bdngBQBDw4Q7vjDvB3xgKbAyuvdImdGxDaq+sGZofyg4uPBcAYBcKvOI2dokLzAuNoCULBDc7w5s7+IB0SJM+qETKT/FDUa7OZB2o/xKcXgFKmtN5uzTWjf4G5ts2KAElpbO+9oPGNZSaoEItLGs8ROWShBZQZnQrMIfdLklhog8agbUbSRVglQlfwX3ceK2NX9+2wwaTf4uLlB6cCBuLPc7dbgUt+EWGp+an3biJAaSkB2XQFDhuU8sZrI9SIbX629yMBp+sgD9WYtnWhdWwKQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed hugetlb fault without a reservation permanently consumes part
of the mount's size= limit. Repeated failures make the filesystem look
full: statfs() reports fewer free blocks and later faults get SIGBUS
even though no huge pages are in use. The subpool is never freed on
unmount, so with min_size= its minimum reservations also stay in
HugePages_Rsvd.

When the VMA has no reservation for the page, __alloc_hugetlb_folio()
charges the subpool with hugepage_subpool_get_pages(spool, 1). If no
subpool reservation was available (gbl_chg > 0) and the allocation
fails, out_subpool_put leaves the charge in place, because it only
handles gbl_chg == 0. The charge sits in pending_hpages on mounts with
both size= and min_size=, and in used_hpages on size=-only mounts.

Move the rollback of failed global reservations in
hugetlb_reserve_pages() into hugepage_subpool_unuse_pages() and use it
for this case too. The charge did not consume rsv_hpages, so no global
reservation has to be returned. Zhao Li posted a fix for size=-only
mounts [1]. The min_size= case, which Karl reported [2], is fixed here
as well.

Fixes: a833a693a490 ("mm: hugetlb: fix incorrect fallback for subpool")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-mm/sashiko-outbox-266563@kernel.org/
Link: https://lore.kernel.org/20260428113037.88766-2-enderaoelyther@gmail.com [1]
Link: https://lore.kernel.org/20260923065714.20781-1-kmehltretter@gmail.com [2]
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 mm/hugetlb.c | 36 +++++++++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 2e43cd09be2c..615640c2b7d0 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -296,6 +296,26 @@ static long hugepage_subpool_commit_pages(struct hugepage_subpool *spool,
 	return excess;
 }
 
+/*
+ * Drop a charge that never obtained global backing. It did not consume
+ * rsv_hpages, so there is no global reservation to return.
+ */
+static void hugepage_subpool_unuse_pages(struct hugepage_subpool *spool,
+					 long delta)
+{
+	unsigned long flags;
+
+	if (!spool || !delta)
+		return;
+
+	spin_lock_irqsave(&spool->lock, flags);
+	if (subpool_tracks_pending(spool))
+		spool->pending_hpages -= delta;
+	else if (spool->max_hpages != -1)
+		spool->used_hpages -= delta;
+	unlock_or_release_subpool(spool, flags);
+}
+
 /*
  * Subpool accounting for freeing and unreserving pages.
  * Return the number of global page reservations that must be dropped.
@@ -3384,6 +3404,9 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 	if (map_chg && !gbl_chg) {
 		gbl_reserve = hugepage_subpool_put_pages(spool, 1);
 		hugetlb_acct_memory(h, -gbl_reserve);
+	} else if (map_chg) {
+		/* No subpool reservation was used, drop the charge. */
+		hugepage_subpool_unuse_pages(spool, gbl_chg);
 	}
 
 out_end_reservation:
@@ -7210,17 +7233,8 @@ long hugetlb_reserve_pages(struct inode *inode,
 
 out_put_pages:
 	spool_resv = chg - gbl_reserve;
-	/* Restore used_hpages for pages that failed global reservation */
-	if (gbl_reserve && spool) {
-		unsigned long flags;
-
-		spin_lock_irqsave(&spool->lock, flags);
-		if (subpool_tracks_pending(spool))
-			spool->pending_hpages -= gbl_reserve;
-		else if (spool->max_hpages != -1)
-			spool->used_hpages -= gbl_reserve;
-		unlock_or_release_subpool(spool, flags);
-	}
+	/* Drop the subpool charge for pages that failed global reservation */
+	hugepage_subpool_unuse_pages(spool, gbl_reserve);
 	if (spool_resv) {
 		/* put sub pool's reservation back, chg - gbl_reserve */
 		gbl_resv = hugepage_subpool_put_pages(spool, spool_resv);

-- 
2.56.1


