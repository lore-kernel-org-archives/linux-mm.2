Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89ED9606A68D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kNapmVhq
Received: by kanga.kvack.org (Postfix)
	id DD9E46B0693; Wed,  9 Dec 2026 22:24:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D89666B0695; Wed,  9 Dec 2026 22:24:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C51166B0696; Wed,  9 Dec 2026 22:24:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 45B816B0693
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:49 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C761AA81E9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:48 +0000 (UTC)
X-FDA: 85526631456.30.409F3DB
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by imf21.hostedemail.com (Postfix) with ESMTP id 162DD1C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:46 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kNapmVhq;
	spf=pass (imf21.hostedemail.com: domain of 3fRsaawoKCHwoymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=3fRsaawoKCHwoymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873087;
	b=HJ0tBnMO7xIjnSc54WeZ0ylLPfKqQmyhcYojZLPZIn7WU9pA6KfKzw/W1nLUddiOmi2ZXD
	zDgRggU1Rwe5vWKcjEdetfvwMbCquoQx4mnhHVpOYxBp99F1Vzjm6YbnehTMQMx2tTFXWf
	J/XTcmHERcBSCcjUTzGd+S+n9CY0664=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873087;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4pw/wgZOfVdit0hUqc2lLFJFbVjTPg/Pt0y2utJS6Rs=;
	b=7qUCctLMWmh+55bse6ri3HKCrSxak3JfwQCTrrMnKa+A1YrEMR0LRBqQ6n+zmVoIH7Ydpx
	176vwwAJXDROrTyDimz5Zhbdy59SA7ZET++aIrl1oIKDPymj/woQOysKEJp3Ky+y933s1H
	jUHaO2kr+qqw0U4Vr5tD/j4i6npCOrc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kNapmVhq;
	spf=pass (imf21.hostedemail.com: domain of 3fRsaawoKCHwoymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=3fRsaawoKCHwoymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so23734325ad.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873086; x=1797477886; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pw/wgZOfVdit0hUqc2lLFJFbVjTPg/Pt0y2utJS6Rs=;
        b=kNapmVhqT2J+SD8H4Rq67fqP45TZuNtne8kU5kiJQYfzxJFwhFSB/hYZrKLyOiiAdI
         h5pqLcITxfepczzTl2wN/Y1+SFeLU4NQvT4zuG18DvwjyNlRhP9orFrH7p80+uNNO89K
         4+JFNkhevSbexONTTJHR0oDoVcIOoc3q9qMPDUP9PzdGRMccR89TQ5K2jxp7RDehrdx9
         n3dSUAfGiszFrNC3OBphaHR8dZhP49qEqPwxTIhraFtwI2vDDgqs1An6Il+7eL3bZ0gq
         Ce9ktUuP0YP1EzrTK5HOT89s+u+UsdX9qYBrW9p29DIlLoVqYIori85WXvRIf3O7B14K
         iiWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873086; x=1797477886;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pw/wgZOfVdit0hUqc2lLFJFbVjTPg/Pt0y2utJS6Rs=;
        b=xYG5MYBUNWy24eYvmfCNb/dW45LoZCmMdUZsXqOiWM30L4yvjTohMnnv9gV2MHvVEA
         FAMNM8qUMO3Ok+vu6JZnTzi9gdwD0Djo5Nkc8SAornJ9SFPdvDRx21txdqIBGX1fIZ5E
         K1zp67OliN2/nzils8LxBk3/8OgXy5B4Fh3HLzFNGFgsuRTIkVCW1vNk29N4rX0aRRn0
         f3SAynmquDO0/zpj7x0U+Egim5Bj7eLVSdcw/VLHQbRguJOVEN0BIYXWQPuhp1xqKkEu
         2IUq31YGLFQ5kovRVNVfnr84JafWjB2iX77EVL1R2FhCj1gnXZP+A+5iLNN6t6xtSx00
         VcpQ==
X-Forwarded-Encrypted: i=1; AL+hErGrkXrO3HKek0BsLw3nFaShkPvCvexR7HUKKTe+nqh7WSWA3RwrfBSTE7XrW9j4tBzVE8p3TJcewQ==@kvack.org
X-Gm-Message-State: AB4q+uFBYpJD8PLDdL8IAtm6onBknvtsSGtDAEL7XUqxpAP/U6KOYqbr
	qxR/R8jJ+IUAKXHFqUmenQWKHpjyuLyFUKo/vV169jk7wxshYnAVVrdp4yvscgt5up3NIjvn9js
	pkEGjeYa/pogicLtjioXO2g==
X-Received: from plma8.prod.google.com ([2002:a17:902:7d88:b0:2f0:bc7e:63f1])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3245:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f42c5838dcmr48873935ad.58.1796873085839;
 Wed, 09 Dec 2026 19:24:45 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:14 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-7-jthoughton@google.com>
Subject: [PATCH v5 06/18] hugetlb: Optimize bootmem folios that were not pre-HVOed
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 162DD1C0004
X-Rspam-User:
X-Stat-Signature: 16ht9tp9tb9z9rhz6j9wg4qqpfekawd3
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873086-4346
X-HE-Meta: U2FsdGVkX1+34bi0m7j6bUkqjkJotfviVKkol75FT4qP2+mJy4oGWWekDV+Es12E1gOJuZp31K1jHriK36cjL8GG0qjBVRaiA/l9RRPCQrSdpoa9qhKZcPCeZ81acq2mPph2/C+Qwm3F5YVgOY5U1ZaHKlAYfifoKBwAhrRbj9udiqi+OspaMvxTW3QvvyhWEqpVzRLPd5MoKeXEz4zlFy6VarDQzf+T0Y/Dss0KpYVkUGzvII3M/647gWfjNHOQi4tdLqVq10xM9TxKBVeUKz8sYUNFcPLskRWrP8ZMKfhJC76jjc+YJyMnjDHAi+whn2b90LJv+ktO3YCLp4kBLkrLvdD8WNNBroYjDDzfEfzS6sVWrg+7yPQ3Z16e1SvlTMcbSLnsZFpTizxaYx4IpqYRaoR1Da9FEe4yuV9ululDRweO1vrQUTzp040WGqs49u5hC07CFFgeNMU9Ekwom1tiVEv44g24yJ9hQ+0iDyV1rwtCUia76wcgqk549WmexpUQhMOn5VHwGc7F+ZDPNKio35tPVD/gGDXiYnmujLg4YU97CLBOcP1g9+X7amHS3MA93L99qHjeJnq7Q3mV6ZJTBbXh4fB6zXFLH/xUSliYJic/vSdDd8UzUe3DNm9oBkEP4ujlLO2nNMGdAh1igUbid1s1kSAmJydtBZdi/nswn+r/g5K7sr0BUZWPv9rOsEEx+HimxbFEWfaagjstvPQesC03q9nGu8DJRIDaiJGNCWLf6oGoiM+vpcEkWsxPwbxEyCfryQNdvkdTUsnmevhQ/YFJn64ENyQ5dMG0igUFcGyN+dfGsgEQr643YiD7jn1IR7oUN1c05ZdstuFUhZHysQpKApptUjNPQrMUCftVTDezdxNJo/aBqd1BPdMAd97t0yuJernYd9aEca1M6Yv60WdeY/5Ew7bqIPLXcIAJmYCD2MgfHMiU733LSpVQfI5earh9LXHW7kilfJS
 +nkIBpD8
 Y65OlA9CeHWpKvR7yb+HOdP1FQLWvu9S4DQVVB4kgfMoKwgxSMn5SLck2uYibxsunE4K4ir+tFoyYvdNr+xFJaCH/DYGDdAwgxMF2hfI1IMeHm4gsv7aeIQMDg4Locb77RzHJxTjz5XyogAVrDMsdSvTBnzMR9PuHWm5zdrEpIxBZG5GL5W5U5xPFW9SfEpX08WeEmpKoEyNRkeOFs90pT3IndA59afXdDie3cRxoprVJR8nqh3ge6bwEvNU0khWN59UdOMvNGPE6GiPJUF/egktyHAf8Uhoo6reKn1AabBlB9AICrPfg35L6ycwmrJIHWIsYvKo0TtlcBhxOgCqkI/xT+GNO+Z2ifNJrUHoU1HTGkQd29+stHw+Rrk1aGdxndL5C0XbpSYg0geR7QdrY/8EJHAAJjvGJkQVZAsBOiGAj6BVBTlDA1Ql2yDK++hKMYjGetbJrPSaeIqwtXpRPKIpuvpev5HI7NNwLK/omfzPcTQY37UGAahYeT013J1o+OTdizNL0ijm6xUDL13rFyzCfOKleICpKWwom7NyEN0AVZwJH2cwB5iek3MEhYv+oJtXUCE3Q+WvfKHGFzCsS2cHpurBhsdAN/if5OMknJpGXliMDBCnNrPLfwgkEcBMV9HEnOchY84BL3a17z1mqjDq9XOQjahPEktqmKhI4x4TilfRDS7iHxY6Ai8csqj0AbfWi4DdfTSuJJ7aQem+lDjMLbMVkQ4d7d1sdtOtvjzIgBUvYU0YQ8inBa/wiN14arj3O5FYK4MRY2LGj0MCsdPPOi7Xg4VfRyWEhlsEOr5C3yIM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boot-time gigantic folios are expected to be pre-HVOed through the
section-based vmemmap optimization, so the bulk optimization pass for
bootmem folios was dropped.

However, arch_supports_vmemmap_remap() may not yet
return true when bootmem folios are allocated (e.g. on arm64, where
support depends on a system-wide CPU capability), while it does return
true by the time the bootmem folios are gathered. Such architectures
disable the section-based vmemmap optimization in their vmemmap
population path (see section_vmemmap_optimization_disable()), so the
folios are not pre-HVOed and would never be optimized.

Optimize such folios when gathering bootmem folios. Their tail struct
pages have all been initialized by memmap_init_compound_page(),
as they were not pre-HVOed.

hugetlb_vmemmap_optimize_folios() no longer checks whether a folio is
already optimized, as its callers used to pass only freshly allocated
folios. Pre-HVOed bootmem folios must not be optimized again, so skip
them in both passes. If no folio needs to be optimized (e.g. when all
bootmem folios were optimized through the section-based optimization),
return before flushing the TLB twice for nothing. Also check for an
empty list before calling hugetlb_vmemmap_optimizable(), as the hstate
is NULL for nodes without bootmem folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb.c         |  7 +++++++
 mm/hugetlb_vmemmap.c | 24 +++++++++++++++++++++---
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..27e22a7fdde5 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3442,6 +3442,13 @@ static void __init prep_and_add_bootmem_folios(struct hstate *h,
 	unsigned long flags;
 	struct folio *folio, *tmp_f;
 
+	/*
+	 * Some architectures do not support section-based vmemmap optimization,
+	 * so their bootmem folios should be optimized here with folio-based
+	 * optimization.
+	 */
+	hugetlb_vmemmap_optimize_folios(h, folio_list);
+
 	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
 		/* Subdivide locks to achieve better parallel performance */
 		spin_lock_irqsave(&hugetlb_lock, flags);
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 440692f8cc3d..0119c530dcf9 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -587,21 +587,31 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
 {
 	struct folio *folio;
+	unsigned long nr_to_optimize = 0;
 	LIST_HEAD(vmemmap_pages);
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
 	if (!READ_ONCE(vmemmap_optimize_enabled))
 		return;
 
-	if (!hugetlb_vmemmap_optimizable(h))
+	/* @h is NULL if there are no bootmem folios on a node. */
+	if (list_empty(folio_list))
 		return;
 
-	if (list_empty(folio_list))
+	if (!hugetlb_vmemmap_optimizable(h))
 		return;
 
 	down_write(&vmemmap_remap_rwsem);
 	list_for_each_entry(folio, folio_list, lru) {
-		int ret = vmemmap_pteify_folio(folio, flags);
+		int ret;
+
+		/* Bootmem folios may already be optimized. */
+		if (folio_test_hugetlb_vmemmap_optimized(folio))
+			continue;
+
+		nr_to_optimize++;
+
+		ret = vmemmap_pteify_folio(folio, flags);
 
 		/*
 		 * Splitting the PMD requires allocating a page, thus let's fail
@@ -613,12 +623,20 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 			break;
 	}
 
+	if (!nr_to_optimize) {
+		up_write(&vmemmap_remap_rwsem);
+		return;
+	}
+
 	flush_tlb_all();
 	downgrade_write(&vmemmap_remap_rwsem);
 
 	list_for_each_entry(folio, folio_list, lru) {
 		int ret;
 
+		if (folio_test_hugetlb_vmemmap_optimized(folio))
+			continue;
+
 		ret = __hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, flags);
 
 		/*
-- 
2.56.1.987.g2ec0ab4260-goog


