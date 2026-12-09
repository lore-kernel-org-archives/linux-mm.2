Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF3F2606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHNdID8X
Received: by kanga.kvack.org (Postfix)
	id D597A6B05B1; Wed,  9 Dec 2026 15:20:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2F446B05B2; Wed,  9 Dec 2026 15:20:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6C9C6B05B3; Wed,  9 Dec 2026 15:20:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4E9496B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:20:39 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 443F11A051C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:37 +0000 (UTC)
X-FDA: 85525562514.18.BD538CC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 6C4A4A000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:35 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LHNdID8X;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796847635;
	b=5ppQlLlPEOvT2R6C97sKPO1sn0cmaNZwAry8hvJbGsTTYDjPkclo2qFJFDqb1EAlzmAc1X
	0RfWcwZ9IJWYosjp9C7T4Qvtb+1F7+rCPsP0BSpwJ5Qib0TxNsVLKvHd5FyKFkR1MS9st+
	J/Lk5Mi4mBZG8+bqkYQDZmS/0RrDBC4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796847635;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=evaeOpwQHNbv3EPSQ5M0eRvQQbPoC8dQFLNPwmfk4+g=;
	b=orho7zSTe/Fu5DLLafSMixSCHDKdlfTvvxSAbD5B93yz99LZagSa2ZGihND+8WLlPd8Mde
	d980X4PxjGSk0gJEKa35FBCBTqw9uBsy6pNaTVPf2uFYFy5MJuZ50m/IHkyQuM5pe/wyuX
	WAiAHssKk6hSXCurfGIL2iyMltAlXZI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LHNdID8X;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B397E405AD;
	Wed,  9 Dec 2026 20:20:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53D61F0092B;
	Wed,  9 Dec 2026 20:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847634;
	bh=evaeOpwQHNbv3EPSQ5M0eRvQQbPoC8dQFLNPwmfk4+g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LHNdID8XP0oCF8RG4JnmmmQBNxuNhmN8b2DW5DPBZXXwhKOLWAfP1W/gT0qh2983I
	 7pT5+lyl/QGIHI2gem1mpo+s7/qwpVwHy/b9F8U5iXX8w1ThiFXgvjDwvt621jHQMG
	 HLvDrO84pjpuxbNLPyLi1dxAAO+LlU1NEBml4w+DlyPq5hcuEDbdYBDzA6ANTP+dlj
	 22i8Q+0XehHLIqES4uWsdbqHVEFA9vS7j8fWcDTPhZLiY8Bx/1JhhdUHsFhi7nU8u6
	 5wrmklKXXCyoOaOjrRaVlxyagfGKZDaclTFA2Hh2UVeEmRpDBuHSbiDGkWzVr5FXIM
	 vOpgt933RZMBw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 09 Dec 2026 21:20:08 +0100
Subject: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
In-Reply-To: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2560; i=david@kernel.org;
 h=from:subject:message-id; bh=6M464jJtXvOuzAoFi8TTdZKMEqKJKz8dqFj3s2U+tm0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIldzB39eo9Y3pctmjZdWU/l6RfzVu2Szk724iUM913C
 JcQumPSUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwEQe6DD8r574OmtljJjD1rif
 l74tZEuNE7tzx22qe5Rf36x5n88kVDAyvOPnXfin3Mj9UO5/1/flxXPrXB/t3H/Nsf7FoYjtduU
 PuAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: npymswm8frkgxm37jdz6yobm5ihn4euq
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6C4A4A000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796847635-712869
X-HE-Meta: U2FsdGVkX19M2RC+5APObQ/ma+kI027s1Nm1XPbsFtNpRKdnoxKhB7iBfYrCiJDnMPEcE6uRr6NmMEcX7krHVoBAQCQtYhiGZ39MBKd7S0QM46F8NVh1m7jKC+g3eTkpij4ZBXiOuaVnVJ5NF6gXSu7mXN2yTpTPYxaK8JbC2MqVA74DdSr33s4+E8hYWvai/ubZ/XKxRaBZAxTjYeaX1XqK9FDbE25iemTJTsUZMXImc2s3pkD4HLjRsxeLrKHNGe7qWkNiZBG4U+xd6yOb1+GOzW/rAkqHfuy5SmDUp2wYMJM4XbgM1FTpNAR1RBTDXFft4sm8ykelJ6ChmJGcSPxWItqNoO86qHo1HMO9jwDs0JyolZUe6y/yEEl/S8xU0+r9FOAsj1D5gHjcT6ec2noUyv7E5phDwrqjvhChY08kbM8JSE+2G/c+Mo1nE2y4x03OJqS0vXITuhoWlXyfAyh2Lf+7mWXiUfRjRsHVhRzigWKguNuma10EgSL3pWj/xgrnMndFW7IYEm42h1yXBT8CiWa1jR102BUz2BJiiZRttBAZUecjbwFKIwYVsA6K6shw0xH3a3LHXQopFWd5pwALWu1me365ucICdUGr6n9NGIMrt6vJYlEtewCyF7uQYPoLQM3H87tuagAToRyez8k1gG90NzOp478cL94+nC9m8FVe7YH+hIfkCO3bMXMb9o6XFRlUleLNHjG87jnfzmT852z4vZMF7JF46N3d+NFixeL8fhZN5IP7KSpT+GSpn2o1QyJzsWKPCpT9IaBRQ5Bj4we1nLzdPcOmEwWL6wb9yBDcZveySQCUssDkssS9Nf1nyCcufllylfvdzdTSM2BSxKfyvZ3DzIa5WdkhfyY9mm/J3pjMFHIditaISfQ5q0GxzoeSt54ekRiVKThofq8EdzoBUAmnrbHlKOepq7NlUXBo94R3IaOa96Qu66NzO16tra6QVYYJUZIK1oA
 iJSrF/NH
 E9AjZx7aXuqZ09fy927qsf53+XNULhVqzTrHkftWU43HEy3IgklilYjEtKTLG9cf6rWTl4R7AWpaClDLzfs34kmJroh4+2hQUX/LolqXDKKgCs0+t2G2nKDmv+ZZ6SgrV5o9AdAlXgRENpoLNPLVBhZ2RztfZrXg1wNQ/mDNsvQFDpLHQjCNZzv8kf+8cTzXHTk0ntPgcx64uDN1yZ4s8vjGa6mukeb/JahkANRaNUEy1PBuvpptJFjXXEtRcxyE0FCkYq7LVGHmKgx/jQIRhckdrZ83IVVjOy6TI4ypxMfhSvtBhjRPbqxsJ6lPtwk5+KzFb/WcEKbdpweSGuY8hHYDHnaU7oTi/Y+o7SMkbEP9RDaTRatN3bQqLrKCvWlYLduuF65LVsVLr7nPpdwZ3l6x8shRkmyIMHXH4cWy80j3vC7bGdzhOJsUGBu21uYJ7BwuyVaU+FA2DKJYQ11fLNRQMHjLGzzGNHmP58wWOy2MXlAb+wPGDuUZgehbQMgJJMD8VbQ/33jEIXKg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we hand out a refcounted page from the page allocator, we can get
speculative references as soon as we set the refcount to 1
("unfrozen").

Users like GUP-fast expect the page to be fully initialized at that
point. For example, they assume that a compound page is fully
set up (especially _pincount initialized and can be modified).

However, set_page_refcounted() uses a plain atomic_set(). Consequently,
on weakly-ordered architectures, we can get a speculative reference on
a page before initialization finished; for example, GUP-fast can then
corrupt the _pincount, or leak references on large folios.

Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
just like we do when unfreezing frozen folios.

We'll now trigger the page_ref_unfreeze tracepoint instead of the
page_ref_set tracepoint.

The release is free on x86 and costs a store-release instead of a plain
store on arm64. Even when setting the refcount of many pages, for example,
in alloc_contig_range(), this should not be relevant. If it ever is, we
can optimize in set_pages_refcounted().

This has low urgency, as the race window is tiny. CC stable, as hitting
it is rather unpleasant.

Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
to callers of prep_new_page()"), the page allocator set the refcount even
before prep_compound_page(), so kernels without that commit require a
different fix.

Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
Cc: stable@vger.kernel.org # v6.14+
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/internal.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index b8b16ec8fa0a7..db4c7aff2e365 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -691,13 +691,16 @@ static inline bool folio_evictable(struct folio *folio)
 
 /*
  * Turn a non-refcounted page (->_refcount == 0) into refcounted with
- * a count of one.
+ * a count of one. Fully initialize the page before this call.
  */
 static inline void set_page_refcounted(struct page *page)
 {
 	VM_BUG_ON_PAGE(PageTail(page), page);
-	VM_BUG_ON_PAGE(page_ref_count(page), page);
-	set_page_count(page, 1);
+	/*
+	 * Speculative references (e.g., GUP-fast) must observe a fully
+	 * initialized page once they observe the refcount.
+	 */
+	page_ref_unfreeze(page, 1);
 }
 
 static inline void set_pages_refcounted(struct page *page, unsigned long nr_pages)

-- 
2.56.1


