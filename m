Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EEB7606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U8bWp2SL
Received: by kanga.kvack.org (Postfix)
	id 6805C6B05BA; Thu,  3 Dec 2026 13:13:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 609636B05BB; Thu,  3 Dec 2026 13:13:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D2236B05BC; Thu,  3 Dec 2026 13:13:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E233F6B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:13:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 74A9E407E0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:13:47 +0000 (UTC)
X-FDA: 85503470094.01.0D7AF84
Received: from mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6CD962000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:13:45 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=U8bWp2SL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.244 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321625;
	b=bMwU1BnLlsSU74OrQaJ4JtIfoxtpeUin66SI8BaXCaJKvADT4oE/8JN2YSAwY45Mi5H2lV
	wxhUYsarZiNRD9i8djeQOLXGh7V66qJ4dKbHWTNMZa9pLGTStfOrbzMzRGmuWHBcIN4led
	CRuoO3xVNp1p5rzSappnx81x7Ojvrcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321625;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5G6ZkWyvXiS3Puqm9L6cP6xZClvT8qDBi7GCSHrwZ8E=;
	b=EeqZCJenc0GIZ+Fih6ZdVWkWtvWUuAGjE4spM/x8N7+1KhbuHkapWjF94iNtmOCnffFJAj
	LQNuS0y9IF0f8k90aqQsmpjSQg4mW49VB7/0qbbAPG6fRX+/0u4hS/rc2TYUpt0fmA9APi
	wln84ccVXZrNcHBV9CxEABWWHb4fGyI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=U8bWp2SL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.244 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pJmJDwYB8OPJGGjc9mEd7EnFBE1iiGohCKClR4UOtzU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321624; v=1; x=1796926424;
 b=U8bWp2SLansKzm9RsnC5WVrq9E9Pt2UUBDQp0tgHDrPR4c93wLRfBbsUARyXb2k3UsU1HwfS
 9EmfnTwmxe+8L6l5uOkknv+QXVBxlvSwL9EO+wLWbsXgJopHcBwhNCGSjR+xGE/evTSIAhZB6eZ
 29e9IEgk2cjgPsu/qGTzUhsk=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id a459557c431e7dcb;
	Thu, 03 Dec 2026 18:13:44 +0000
X-Mizu-Trace-ID: a459557c431e7dcb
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
Subject: [PATCH v2 03/32] mm, swap: prepare the folio-less allocation path for xswap
Date: Fri,  4 Dec 2026 02:12:50 +0800
Message-ID: <20261203181319.901844-4-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 6CD962000A
X-Stat-Signature: zni4rk1qq3przww6k1shzmnfrutinis5
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796321625-334051
X-HE-Meta: U2FsdGVkX1+EnBViKnNvYaIiRyLKMFl6ttxXflrQgo6qMaLzVKXH3G0MPsUT6aVQc7gyGmhdnI6HfCCc2fcHx6kfjeoCDbW2sdCX7JGOfkXmgqNetaR2xgrvrKLxoxltX10vE/JlzbSGCOK5PMKh589xD7kjb/gHIYzvqU52ZPqI5UrTuKsqUk/YzWkjo8qKML0TrkfQE4qrCY6VI2gVbEz0IMdL/KCQwkZQxAWWUREAlbkuJUp+cX6be+LVoz4RKAeDB/RL+Gat8cz6pqgtcySIAnrY5n5+OUiO5nlWsFsxzmfRVr9bydXLJzPju/e1bJP60QHQLKWCKn+5XZEPV/2SBgGnNfwKnMsToIacIdDsIcgSw3kGcdOUpqNT567HXrZkzqjaPg7LmCrBOsIS5WA28eBBSMXu6ha2Oqij0EDVJk6LTOUST1Adr5xEjGDXJkFf4G6CpLGSU2l13CgNYhECb7gF7mHfT1ZS5elBPlJI/KoIFhBzI8uYeZJC24RV5hiuTx9bfxPYJssBdCuqKqMEDUQnRCL2gPQmQcRIFj/krEdpKrIziBlMyotIthlJPhNBmFyWLcEqgaBjcVu5EPdWAVbj4VJd/KW1Z3MAFNX+tOKgOwpMtulaQsxj+ONAw8ZM1DRVuzF67pMUkaij+VTAoR2m5gMhfGBpbuaWOpN3M2/d96t0PVRNLx/5T4jBlhqYuf4J03gml/660X6f7X/fHeD8MXRpHgQ5CMR1n5zOOS4CJMJY5mZ8TwJKtZ2Ih+l3KlYkRtk9bl9rkUU6zzTn9NXQvjYw3G7YTFb8sOOdDo1kUJKWqlOoC4w1BKv1dSx3W81QjGA1FvEFc9CHahRvz8fsDp4lIFj6VmVUflvmBHE2upkOsSoGtokwFVryZLBF1lgOo6mNU9AdAAushT1j+lFh2yl6mDgnsMl71DpkoBgrgFq5+zOJuLPOTDvRfnaC/c4iSbk5B/AHL6h
 da7slVyW
 StdyUFxyza3hjEFdygzrY7XQ+vTpKynyyadoS8WNVVOTdRvKPRrMoT3zbNZF7y6azNIvjzU02yaxNakafP63MtKcIrg7w5aKHUlG2lf/k6j3mCINfMBRFAthg4YjOGqvz3NG5caYN6i097u3hDFJy3cfpHJaxtk+Ysjp48nb5IySERNkqQhQmnxCHvVYfBpS06IiI23VWFHKYpscxTV0lShdWWlJhu4PEcL9SxPiKBx7I38pjmXCPDwPkMhqwJZtMVMM7c/jfXmfXnJYZNrpg1rb0FUc6lqxfBMr6O5bGqfJMaHDlN4HamWwZMFXSC6FSxSvSOxpz56UZa+/AAp0S9HsQmqV6difk9Hyp02KxUAj00ZCC9AXiD9EthtaA1KSHRloWw2m4gdsu0Dw4CHHBaoxacbrRHLDUQSZi7Fx9tjkADQk7QgJl64GXAj2YN8BIqAA7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

The xswap backend writes data to a slot on a real swap device. That slot
has no folio of its own, a case only hibernation used before, so the NULL
folio path is no longer limited to hibernation.

A folio-less slot packs into a cluster already in use instead of taking a
free cluster. Only a free cluster can serve a large order, so the free
ones are kept for large folios.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 7b6c7e9614b5..b164a6c50c29 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1169,8 +1169,10 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
 	 * Such swap slots starts with count == 0 and will be increased
 	 * upon folio unmap.
 	 *
-	 * Else, it's a exclusive order 0 allocation for hibernation.
-	 * The slot carries no swap count and is freed by offset.
+	 * Else, it's an exclusive order 0 allocation for a slot that has
+	 * no folio of its own: hibernation, and the physical slot that
+	 * backs an xswap entry.  The slot carries no swap count and is
+	 * freed by its owner.
 	 */
 	if (likely(folio)) {
 		order = folio_order(folio);
@@ -1178,16 +1180,12 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
 		swap_cluster_assert_empty(ci, ci_off, nr_pages, false);
 		__swap_cache_add_folio(ci, folio, swp_entry(si->type,
 							    ci_off + cluster_offset(si, ci)));
-	} else if (IS_ENABLED(CONFIG_HIBERNATION)) {
+	} else {
 		order = 0;
 		nr_pages = 1;
 		swap_cluster_assert_empty(ci, ci_off, 1, false);
-		/* Exclusively owned by hibernation, must never enter the swap cache */
+		/* Owned by hibernation or the xswap backend; never cached. */
 		__swap_table_set(ci, ci_off, SWP_TB_HIB);
-	} else {
-		/* Allocation without folio is only possible with hibernation */
-		WARN_ON_ONCE(1);
-		return false;
 	}
 
 	/*
@@ -1402,11 +1400,12 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 
 new_cluster:
 	/*
-	 * A no_cache allocation cannot keep a per-CPU cluster, so pack it
-	 * into a cluster already in use and leave the free ones to
-	 * allocations that can use a whole one.
+	 * A slot with no folio packs into a cluster already in use: a free
+	 * cluster is the only thing a large order can allocate from.
+	 * nonfull_clusters is not pulled forward: free vs nonfull is
+	 * swap_prefer_free_cluster()'s choice for every allocation.
 	 */
-	if (no_cache && order < PMD_ORDER) {
+	if ((!folio || no_cache) && order < PMD_ORDER) {
 		found = alloc_swap_scan_list(si, &si->frag_clusters[order],
 					     folio, false, no_cache);
 		if (found)
-- 
2.54.0


