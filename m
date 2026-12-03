Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CA5F606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZyIE/ZNa
Received: by kanga.kvack.org (Postfix)
	id 571546B05C6; Thu,  3 Dec 2026 13:14:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 521D86B05C7; Thu,  3 Dec 2026 13:14:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 410376B05C8; Thu,  3 Dec 2026 13:14:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1CC806B05C6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:14:34 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8E7451A04F3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:14:33 +0000 (UTC)
X-FDA: 85503472026.24.C8F7FFA
Received: from mta0.migadu.com (out-31.mta0.migadu.com [91.218.175.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9DE5818000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:14:31 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ZyIE/ZNa";
	spf=pass (imf24.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.31 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321671;
	b=i1rRrvEOC57KrxEf9mY2SdnCyHMhHHhKVnDL72QaGX+Z+VCZqd4kYjpxin57/Sn0G+vSJS
	7R75+GfcMMDLDFcCjV882KglsFhQttYzzkvVFPY5eB2VBqwYTqEbtC38Y3Ob2IIgIJY2w+
	uVpz69t5W0kQijMU4ZEFt/IVu8xG4aw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321671;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eYy7kFfY57PoPMystCcZTy1yOZOJJXltAKDrVUoxrSI=;
	b=buDFaIm81mplSwPLwg4+Gsyf+0T490mzUCc+vl2XHEXhk3sfmwyg/HPtdUaxQ2WqU4IBAs
	vgzGIZBqP8iuNqJwMi+iFKymJnwooFgMWD+52gpOiWfk0PBwo6nGrGJwgjnvWqVKUwjw3o
	I6JFA0BIz7xf/mKrwwutvxuu1EdW3ZQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ZyIE/ZNa";
	spf=pass (imf24.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.31 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=BxNx8aU57E7C2lAb7cn7KgdogXtewnQUSkMWeVmfp4c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321670; v=1; x=1796926470;
 b=ZyIE/ZNa9SpqZVFUaP49hWiSvWOL4J2y6NyL7r07XGKMyM8xcxOG5VBlZUSviPQxRpyMBocr
 gCDZepKeq2ve2+CfP7FFbXYL7yi0wAyFjH8GSfF8LXQCicqX67holzupVGrd3jE+yKDD+SDlWML
 5NoJyPHolGMobPy1eQxyUMh0=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id fddf7328bcb874b6;
	Thu, 03 Dec 2026 18:14:30 +0000
X-Mizu-Trace-ID: fddf7328bcb874b6
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	yosry@kernel.org,
	nphamcs@gmail.com,
	muchun.song@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	hughd@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v2 10/32] mm, swap: drop a stale xswap physical slot range before reallocating
Date: Fri,  4 Dec 2026 02:12:57 +0800
Message-ID: <20261203181319.901844-11-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6im7szd6e3okyjqjhqzyaqee8qgnffo3
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 9DE5818000D
X-Rspam-User:
X-HE-Tag: 1796321671-517455
X-HE-Meta: U2FsdGVkX1+dTKaQP/fCyRkOkVBaFN2UVajhkTTi2snJWaJiUvYFnxdogjhKfT5TJ8fKkFC4pDjc1ChlxFZufqVLTFmPpyJTAFTi9uBD5PTXXFBAl+SB2FBtRl0Wd4/sNnWz2EQi5Mj2pcqLlBc9RLrIS1nHfUi+WADmxw/8lWHKTZVxymZA8gJkCa6OgTpPc9lENEF3ve/YhfQCaNMkOuXqQj7YhKO+CXSfMo8GEpngEX73knGqfpjH+h6CeWUxnrCqIea7LFiUk1Wdq+324iml+50T0WVsS9vhf4/jnxj93T6/ULPhBlS42VcBDvrdH7wVePUrnRumrIDu+ooJ9+EFCAuCShBQP6ec2nHYK1sUw+EQUcnULHztRfxuu065vCEr6DmHP5lvyV/PRusOeGAIrLQDskked/N6Zh39+SoPV5Q/fg6vDrbM5ZAT+rBts1dGus6XD+BEr2Q6yAhXgzoyKE8//6RBaY6hfyD0GMl7Fl+3/plbeXIqIQXITLXDJJLSEKZCwPXuShqtzIxxu0X611Q2KQm0uFcrl4CVY2KQYH22u8xBlGjy5lRFzC9nhFdEbHg8n2WNxjaCpkKY6PonLA6PWYO9Epi7wXHsG5YH1T8pyCNp34KU68zxbgflYqIg8Mo9s77p55C6Oqu5gZlP2Icx4mNzmoVTeIpWJDYS6G+WrNyqBn5BnoJ78+RE9y8bfHJBRGa6iaIyIIEQuZsuc/J74lcB8xCyh3A2yYqL302aqm1m5rF64FAXvTikzQ4Vxvf/xU41jKzOvm5dFdSU0VGkkB4SpAM/VvcYaL8cmI4UQLeyVbOwsJdkqtCYDcSil8EPZT18tAmbRE2Ar4NLKbyUOjUM4D2rso6Li5rhrxuzblG9Vk0bwWOmBIboifSeoNBqubmYQDtqZnBL5Ut3yKdXuO07oNuodo6DMNrk5XkanvBcup0Q+MQfHIn+qs7UXhhd6YOQvoD+TH8
 3nXzJJbd
 RB7yNdsbKD5lyPRe0M2l9GEx+9J5TgAv9bUSGv3IKYQJ+duuVfTGtDbG5Npjmk7jenRwGU/CT2ZhvIYqXLvt+ubihlapxW0QMEg4XqZsj73CX+AXYBhNKmQIiHbqeNHHsrVLSsg+ZD+frZvGDcmDwQrIthDcQU1gILzZOStmQsdOlyUTmy1hbIZ79lJk3lcen7GIbQI6kPNjZkij+yprekLGfV9pyqNtzYpGDljYvKmjBb2HtEgbgJqGszuCPLxnqLwOWAh5ZWb2OPHUWsQAWv+ARBFUTrG4ZI0qFF/PDeYiYJDRqz79Il/rW9gL17fLmtR51LvmeM/ZtosRGTnAzPQP4fYFCYr9mMjOGc1UmeuY7c7YXIXH0kCTeWktjy+VJop5ttDAWEepyJA64bZMXpkCx1uWH5wr7U9q9xDJReVM42wkR5/PWZeLjpTFBC7YaONql
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

A folio that was written back, redirtied while still in the swap
cache and is now written out again still records the old physical slot range.  Dropping it before the new allocation replaces it prevents the
old slot range from leaking.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index f90bddce62a0..e55711300169 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -4761,9 +4761,22 @@ swp_entry_t xswap_backend_alloc(swp_entry_t entry)
 	struct swap_info_struct *si = __swap_entry_to_info(entry);
 	struct swap_cluster_info *ci;
 	unsigned long off = swp_offset(entry);
-	swp_entry_t phys;
+	swp_entry_t phys, old;
 	bool recorded = false;
 
+	/*
+	 * A folio that was written back, redirtied while still in the swap
+	 * cache and is now written out again still records the old slot range.
+	 * Drop it before the new one replaces it.
+	 */
+	ci = swap_cluster_lock(si, off);
+	if (ci) {
+		old = xswap_slot_backend(ci, off % SWAPFILE_CLUSTER);
+		swap_cluster_unlock(ci);
+		if (old.val)
+			xswap_backend_free(entry, old);
+	}
+
 	phys = xswap_alloc_phys_slot();
 	if (!phys.val)
 		return phys;
-- 
2.54.0


