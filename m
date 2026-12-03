Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ACA4606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eunaA67T
Received: by kanga.kvack.org (Postfix)
	id 267996B05D9; Thu,  3 Dec 2026 13:15:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23DC86B05DA; Thu,  3 Dec 2026 13:15:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DF026B05DB; Thu,  3 Dec 2026 13:15:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E10616B05D9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:15:51 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6A99BC0852
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:15:51 +0000 (UTC)
X-FDA: 85503475302.27.C27C207
Received: from mta0.migadu.com (out-94.mta0.migadu.com [91.218.175.94])
	by imf18.hostedemail.com (Postfix) with ESMTP id 672541C0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:15:49 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eunaA67T;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.94 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321749;
	b=f8t3QhMx+/xQwo31ykEOX1suy9nMgZs/ju7OjbMd475aeImarKFGM6WBx/mABiM7vXBhDP
	TsJypuk3O2KkmdXqqgWAakWg6KihVhE1nWfmCaLDiH6D+2IfUiITqofQWyIKcC8NbRKYFS
	cY3LQiQAyycpYbfLagyFTIM29fR/sVI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AtGMBSxmdHWFM17iRjZPYis6xIyvmPPgeeWAAGQiMds=;
	b=65bxz1iabRM9lREEszMPjfqPN9qnGxao2rLOFvlLSUh5l5ZY3+Ifexc8uV97tmsWEY0CCd
	qqDmB+etd7PY4Wjd144Nx2mjnUwVEfuW7Wj36qWUxZkrf0TRgGOeE1KrORNCMKqN9+PFzZ
	BQbRQEcKnt9VCu7pvlEkvv8aXbJ9opo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eunaA67T;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.94 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=IM4aOmZUo0hdp22QujOpCJhVlcje1gJhU91d4PqAo9g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321748; v=1; x=1796926548;
 b=eunaA67TkbRVI8odqIoxTGKEh2D59LMMs93hv46IY49khc0SxxQufbw7i3kh7avoFrdi6Sda
 KvtW/yI3S47yNP0H8yjj9SbnbJEiqGrpvpiHna+HbdoG44ip+OjeKAcwTHXnRa4oKLm3viW/fGQ
 BDIK2ghGj2rwra4Aw05RbM1M=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 4da9cb45be60939a;
	Thu, 03 Dec 2026 18:15:48 +0000
X-Mizu-Trace-ID: 4da9cb45be60939a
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
Subject: [PATCH v2 22/32] mm, swap: do not retake the cluster lock when uncharging an xswap slot
Date: Fri,  4 Dec 2026 02:13:09 +0800
Message-ID: <20261203181319.901844-23-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3i8scxi6uddc6i1qsxcjc4nzk3p7dm31
X-Rspamd-Queue-Id: 672541C0012
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796321749-118553
X-HE-Meta: U2FsdGVkX18BgCPru0KdqcfYt0k7fgvBfghF8lflBp7/Dl2KqoKFhm0Km3UJR8cQyL3zt4hAKB7cQ2Sg1WLMh/T+/TskEwb0ZTRjRpN9m0E+jIFzw0S81jzE8Bo/1WVr6lTZuyzCtuc4rI9HRjFvIjsOAdZG9h7YOPGSwMdfFV8/aj29CdpSY1a8QBqaBtcSiCZgrAkiUMlsyE78T1ZuxZl8GMIGucqxK54aQWmIjNX9/2L+8XwD2ZxXkWJJBqvEBVAIxM6689QJUfJyJ+A4yl/nQGUjyG109Ml2xjNY4WdcEsgP5DdJpXJ7ZR6/Oe6Ecyhfmr2Ezl+//LPsUJqRPeiaAZENhq+O3iXs43DTxg5HgaUo6N/eN1XyXnsPTyYFP6whPo7Px+ckT6+y8UeZyvljVLuPH3FQ8X+77HzomP+3i8R/E+41msMuLOuIyWioOIaCaCuYbJZ53jYYDcQH5okVP1MTRyMGyuq9QZv8qVYrKuAEOj7jMSOkJCL2KAL1go8LZYE5Y84xGwRrgyOlpAAn1GPpU2/1ts+6gVXqgZLqb0WEHe5pZwqi1jprH5FAzF88VAW5E/CIrBf8EOjk1Fl/YDBUZwV80/aqICRfjjd1k2UBIekDGlxSLeQqfG97nVxoiq2U8o1TO520qMe4dVPJrvhj8kCK3j25cCXXAKZ+qaC+x+XXDxC5IVD5vT0cIKS3Ha7BpB4w5YxWxEC+OUaSN6rhzTigqoy8JcWndQW/vMOvKeAZCUE7kLzaNcQDXPIOYZxzEhScV5drp9wxALdokRGg40hlShhM+d3j9UxLnS8qnlRGIpTqrHoiSHSq0lQIDbQk/XgrxOGF6aUWN2C5NUZrEAkcKvYgqUnQ53zqPxsaOVre9IleD3Hb4/apaZ3M10Mj2WkGd0GpevnAyRsMVauItIJMptYb1estmpU3NMDwdQHs+PsajzePwZtan/Kse4aqWScEoiUmjMN
 +TTbjPU9
 7G92DeAT8VaoRDARoAbyz37roU3k80id/u/8S5NLdLEp2k3v/MJwCEIstBB1FKEuMyxhoJMbkkASSg/VzCY6vW6z2AROnaN8kMb9a6j5xdUEsOYO9N0bhuoQ40nP8+BMa9EZP2IkRg0sDlsWFLXewF/RgnSQAz1Fq8vj08T/1xF+1vxWaQDLRQSYJZDgPQfiCjRe4VrUOhX6KTDi5e/vL+Gk/S42pMKrGqXSL93eI3Bz94BohXM6SonQDtbdwcnMz1ufEJCnFov6/pAurhjk4hH7ZUoFNpXmpK0DzXWnjK1GSNkeXE3N+nnYUmUBhynh6bQwOIo840BpGM3XgG9gllj/g4XZ1K7F3YSsYkxpPzrYYf01GCj9IHT17QsZ2KjOBbnK2wzkzXdS8Yi8ijtFmBMKSogn9cKSwqIwBQvo012uc4K3x+3X2PUqkf7G/gYOaNI7A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

xswap_release_slot_backend() runs with ci->lock held. Its callers free
the slots of a cluster they have locked. It called
xswap_backend_uncharge() to give the swap charge back, and that takes
the same cluster lock again to read the owner out of the swap table.

A spinlock is not recursive, so it spins forever. The swapin path hangs
on it:

  do_swap_page
    folio_free_swap
      swap_cache_del_folio
        __swap_cluster_free_entries
          xswap_release_slot_backend
            xswap_backend_uncharge      <- spins here

Read the owner from ci directly instead. The lock is already held, and
the cgroup id is still in the swap table at this point: the loop clears
it after this call.

xswap_backend_uncharge() stays for xswap_backend_free(), which runs
without the cluster lock.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index f7ffbc659716..baebd30cf889 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3437,6 +3437,7 @@ static void xswap_release_slot_backend(struct swap_info_struct *si,
 {
 	swp_entry_t entry = swp_entry(si->type, cluster_offset(si, ci) + slot);
 	struct swap_info_struct *psi;
+	unsigned short id = xswap_entry_id(ci, slot);
 	swp_entry_t phys = { .val = ci->xs_table[slot] };
 
 	WRITE_ONCE(ci->xs_table[slot], 0);
@@ -3445,7 +3446,13 @@ static void xswap_release_slot_backend(struct swap_info_struct *si,
 	if (psi)
 		xswap_free_phys_slot(psi, entry, phys);
 
-	xswap_backend_uncharge(entry, 1);
+	/*
+	 * ci->lock is held here, so read the owner out of the swap table
+	 * directly. xswap_backend_uncharge() would take the same lock
+	 * again, and a spinlock is not recursive.
+	 */
+	if (id)
+		mem_cgroup_swap_uncharge(id, 1);
 }
 
 /*
-- 
2.54.0


