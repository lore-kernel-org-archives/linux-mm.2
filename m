Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23CEE606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DxuDsvRQ
Received: by kanga.kvack.org (Postfix)
	id 07F416B063D; Wed,  2 Dec 2026 10:14:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 056076B064A; Wed,  2 Dec 2026 10:14:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED4756B064B; Wed,  2 Dec 2026 10:14:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C8C2B6B063D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:14:03 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 52FD9A7E2D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:14:03 +0000 (UTC)
X-FDA: 85499388366.19.39823D1
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	by imf16.hostedemail.com (Postfix) with ESMTP id 42009180014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:14:01 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=DxuDsvRQ;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf16.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224441;
	b=zP2zo+NMPp3aID1UXumKp2s0rgGOQFVay7QAGeeoOqH2dghMiHY28XD8c32R5B4t08dPOs
	GIkmtE384EZBTiM2gybxFF9eSJ7INskujCJJE/8iKHd+T6JpUZWAY3t4m2v85HSDBjP0Ey
	8f8RMB9YzhqK80pTyfZ9PVf3uGqzTuQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224441;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qq4RkKZV7qmBLo5l77wouIUEk41ovo2LLP9zOSNV2/k=;
	b=lpxfk9CyyVWWyBIBWG4NgLht+L5vmohQVf0woJjhAP06SUR8gpt3DviFne4YzQWQOZ1rLe
	lWd6msAGwDHlN4cmC6BTMl23LEEa5TG2ik2w6js1y/1RrgxduG+cuJhonzzAJJU58tcMJi
	Z41cVIr4wQooHYarqSQE3QeUSdBlY8I=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=DxuDsvRQ;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf16.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 5AF223A4;
	Wed,  2 Dec 2026 16:11:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796224278;
	bh=0RRtMvoY0gX50zdEAawyo+o1SOt7HI/O3nLwCxPijH8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=DxuDsvRQgFou0Fqp4iZeWaGz2bV9VjHkViTk3eV0KtJbR2tcxqbtruZeMV7MDE11T
	 chkSETO7XJss1pZsnXs0J+nanhd131RbgvxA8dAPCiI/n/2z47tDMwVU1SXog8syC1
	 apWiKKCuLy2zwLAMJxdecMOLhXEkDIhAWDroDats=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Wed, 02 Dec 2026 15:13:49 +0000
Subject: [PATCH 1/2] mm: page_alloc: Add a "lazy" flag for
 __alloc_contig_migrate_range()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lazy-cma-allocation-v1-1-af432f823fbd@ideasonboard.com>
References: <20261202-lazy-cma-allocation-v1-0-af432f823fbd@ideasonboard.com>
In-Reply-To: <20261202-lazy-cma-allocation-v1-0-af432f823fbd@ideasonboard.com>
To: Vlastimil Babka <vbabka@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, hughd@google.com, kieran.bingham@ideasonboard.com, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3286;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=0RRtMvoY0gX50zdEAawyo+o1SOt7HI/O3nLwCxPijH8=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrEDWzdjWGENMkzZxj0T25+PbFE0qiUMrYkNZXh
 rgpOkOCY2KJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCaxA1swAKCRDISVd6bEV1
 MpM9EACxKS/YV8eab6Afviioo88XoOP+bDww0875TCcQzvtCBJySl5QWcgyRDi5PQhYY4m3TqxJ
 HzIINVNTTmj+CP89xJyt6yZI5K7aosqjiCM33dRWqstmR496rORyQGxS9hXtPbCyGfvJp6lF9Ju
 OTOm4SKODXtkYyYT2XtUbHqlLkYJk2RcREvVt+1B7HrIMFf+F5rw8JhddjuchoiGNSNjFY7L2+c
 67wHJnWHdXx6MUSYylzyYQYlB4kcQDRWVZiAqWwzux9J86MNE/4IL3cjtSlOe//SVkW3DGcuQ7f
 0903D1slGRAGiYImrw958YwDanE6J7v0G3hZXdigAOrgzMpF2p4cS9JBWJb7T6B2J9RxZ2DsbfK
 +xvQ/p3TyyT8i9bLUuYPD92v1qGd9Pf8MuHncdxENkE88wmn7q6kEYyB4kq1IDwm6fuDffuClC4
 4FGHdx/Ur293asUmdjnf8Ltg8+YvrtbJxfGmBgUfm2MX+PNXghdovEyDKwj0HdTD0kqIymJzCOl
 cJ1/gslnSUMFMgGSlLppv4/+LaBzqpunSW4ajWIMF20XXK3a35ZFs1YNAgRFBlWXqF0Hut6ktsj
 oMWDlFWCzAr9cdCv1cyAdmwsJZj4WU5eTuVTcvl9SnVvfwc7257mA699WEsYe4NN8H34lOZHuAa
 /c0B0Xt3pwpx7ag==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 42009180014
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ik4hga8pdnimab39bfc5ff6yhf7kz9g8
X-HE-Tag: 1796224441-56093
X-HE-Meta: U2FsdGVkX1/LQDBFyiVb85Nply+W6r/p1fls9KxeL0CR3H7fZs7ZuHASOTjp0NNqPXdnhmxBsFPHLjtw8l+dtw/lsD0VZL4T7PrZlumO5pLXIJ840E874y93kH3FGStNsIYAS/THw99dV7ujhkDIzAwqf+W4Ie2nfTnv0Ql+EWNPiktl5fTjBkdHwxSlpscVMbbIVpZueIj9o9F4npncz1QxJdySnMhP1WOHsDLTmEr1xNZbteo5gaCPqksfMsttQqlwuHcJl545SVjmGHY/GK8F4GduUSQHl6c95V3Ze+khuGY36k65kTl5YVpEZnAe7f5Lb+dG/xXVcIhbgDBiiEam7tDy+HMCwX8vo14yNsQzl10exXVNxSSUWIq80Lyh9e9EyZSFL0CYsc3xlCvmJrNC6V5KSJyjfzsVM6ZAqZ8RevoYOe4GBME9SagNbcH6lbNQQm5g8JMZmkC5ZYBBFlHm4ueg4tes2auBTDUMfH8/PtbyCGez59DbdqCiaEr6ogSa0dVVZcjbj225240Z/+BUNdLuXBN5vBh9DZnmn7ylWIK9kyJiMXzrRBuDVG7dTsGoAEVF0nzVyFbfVlmR/6OMaWwGClyibAs5iYQVuKO1RqC0CyHEKYWrKRFc4v8bYf+3zu6cDeBENToKXasiMGLKjGbfYo134NfLl8HjHrYmhMZCcw3SwXzKelpm4wMk0EKKdo5nC2IN+1ese7n90vE7hQZLvbuusLe9rXofTZlnBSJWl6svxlwS/eaN7PogP1T040VhFeGr1LWXYlNWKbGslaeLqZhEGKtg5xmABUB4Qwtz3tSdcCVxHi/L5TB3D//OiWPHhhZrXdORoQxOQYSzOjIU0gU0X7jXgJrNdIfAMb8liNkWsbC8kHCdd+mVwcBYfCh9ERguf+SZOO0ImyoYgtsM6dXE/9ffK1dAGgv4w9E9Tl5zq+7fh2CGUTzfvbkH5fr+EC0W1xQRZr6
 P52JWS0n
 KZBg0G2dyduunf51O5uPTCbUqyOZ/DSj2X8aodp/I4M54Wr+xv7iUZ+PDyDfYtV/H3ujfXggrYE0GOSNVYfjeIg5tuFFfs4f0MNCURTHdCc8h7WVzn6EJMf7uSDylgdcI+cdeyP6C650v+4Hi8WTcqpCkiwU9OxtDXuJINw+IJ3/otXM/sIZbjsteeigomeXVbsmS1AfkQClFGQTrtBGIL9iXNYrZjPc7fliKOaoqeiz60lmMN/XZPH9SuwUDojKHoCFKvZgDEgaU3rHHFB/EOhTHJ61GXF8Em0t+7+rz8Aa6FeRuX2SGFAdcL18zjkRXCdRAVoowurMnq8kmAwvSHXyfDypnkAIAVO1XVLDJd0XC96NgnkKdaMhxKADCgWSR6jD7ybgjXT030vg+NitH73NnDqjlbhE6iIGxHzRN2Etbrps/zOaJYoaafZsAotvuLyx+6E1AiZiDEiRoo4puXTEoG/a+tpveQ1Cms73IhLzUukysH4IBX0UwtQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The lru_cache_disable() call in __alloc_contig_migrate_range() can
cause a performance hit. If we can successfully allocate without it
that would be preferable. Add a new ACR_FLAGS_LAZY to tell functions
to take a lazy path for allocation (I.E. prefer fast-failure over
slow-success), and use it to avoid flushing and disabling the LRU
cache in __alloc_contig_migrate_range(). This will mean that pages
still in the cache are not migrated, and if they're busy will cause
the allocation to fail on __test_page_isolated_in_pageblock() and so
return -EBUSY. The caller of alloc_contig_frozen_range_noprof() would
therefore be expected to re-try without ACR_FLAGS_LAZY.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
 include/linux/gfp.h |  1 +
 mm/page_alloc.c     | 12 ++++++++----
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/include/linux/gfp.h b/include/linux/gfp.h
index 63a7654c725fcc8854159130ebc106e611c15b23..b0d53ad7885ec726857379eb8a9b999e2350bdb9 100644
--- a/include/linux/gfp.h
+++ b/include/linux/gfp.h
@@ -386,6 +386,7 @@ extern gfp_t vma_thp_gfp_mask(struct vm_area_struct *vma);
 typedef unsigned int __bitwise acr_flags_t;
 #define ACR_FLAGS_NONE ((__force acr_flags_t)0) // ordinary allocation request
 #define ACR_FLAGS_CMA ((__force acr_flags_t)BIT(0)) // allocate for CMA
+#define ACR_FLAGS_LAZY ((__force acr_flags_t)BIT(1)) // take the lazy path
 
 /* The below functions must be run on a range from a single zone. */
 int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6b7ed697e9015b5e024c46b16c28c..fcbe405057d5a5fce816acc706dcb5e5441ac23b 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7197,7 +7197,8 @@ static void alloc_contig_dump_pages(struct list_head *page_list)
 
 /* [start, end) must belong to a single zone. */
 static int __alloc_contig_migrate_range(struct compact_control *cc,
-					unsigned long start, unsigned long end)
+					unsigned long start, unsigned long end,
+					acr_flags_t alloc_flags)
 {
 	/* This function is based on compact_zone() from compaction.c. */
 	unsigned int nr_reclaimed;
@@ -7210,7 +7211,8 @@ static int __alloc_contig_migrate_range(struct compact_control *cc,
 		.reason = MR_CONTIG_RANGE,
 	};
 
-	lru_cache_disable();
+	if (!(alloc_flags & ACR_FLAGS_LAZY))
+		lru_cache_disable();
 
 	while (pfn < end || !list_empty(&cc->migratepages)) {
 		if (fatal_signal_pending(current)) {
@@ -7245,7 +7247,9 @@ static int __alloc_contig_migrate_range(struct compact_control *cc,
 			break;
 	}
 
-	lru_cache_enable();
+	if (!(alloc_flags & ACR_FLAGS_LAZY))
+		lru_cache_enable();
+
 	if (ret < 0) {
 		if (!(cc->gfp_mask & __GFP_NOWARN) && ret == -EBUSY)
 			alloc_contig_dump_pages(&cc->migratepages);
@@ -7417,7 +7421,7 @@ int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
 	 * allocated.  So, if we fall through be sure to clear ret so that
 	 * -EBUSY is not accidentally used or returned to caller.
 	 */
-	ret = __alloc_contig_migrate_range(&cc, start, end);
+	ret = __alloc_contig_migrate_range(&cc, start, end, alloc_flags);
 	if (ret && ret != -EBUSY)
 		goto done;
 

-- 
2.43.0


