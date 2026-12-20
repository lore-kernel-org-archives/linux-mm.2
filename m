Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0DEF606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 06:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy4B5TZL
Received: by kanga.kvack.org (Postfix)
	id C975A6B00EF; Sun, 20 Dec 2026 01:03:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C489B6B05B1; Sun, 20 Dec 2026 01:03:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B36FF6B05B2; Sun, 20 Dec 2026 01:03:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8DFB86B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 01:03:01 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 06C0CA0F95
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:01 +0000 (UTC)
X-FDA: 85563318162.03.C414E75
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 67C12A000E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:02:59 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zy4B5TZL;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797746579;
	b=8Dwyy/M33x0L3KRo5SPrVsoLRXgoGAXHCKUjVRypd0DaFQwXsPC/TJxIXOIINICZWGqccn
	r/DZ/Gu9NRit8WzsgwwPe+vnb3eZVE4tzrKNb/LpDH2h5LYWdIjEdk68XN8JzOWAcyvknS
	EngGYWd7rMyqC+TmoDF4dg8Yiv/SJSc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797746579;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pGyriAGOZoZxEcm1kzv3rMnC0BABF86HQviW0diNCgA=;
	b=0mVmUwdkL/h2rgPFnVp2+iLb13O9UWoZ8Qh+I+xH+fXhUsyPJJqMzW/yTUbrsDoQWKi4kw
	E/EHn4MmZ5HogGbLH1r1UCkZoUWNc1S6oBm9vltUibp9kKLqkS1d2DA8WqCMxxHXU4q57x
	VuZxO0ayMMtgMHzB5OqRTDs0udzlmmw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zy4B5TZL;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3BD32446FC;
	Sun, 20 Dec 2026 06:02:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6D11F000DB;
	Sun, 20 Dec 2026 06:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746578;
	bh=pGyriAGOZoZxEcm1kzv3rMnC0BABF86HQviW0diNCgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zy4B5TZLPn9LjtSyqvUG+pTiAjQNSTILqketexjfRpIe3CfhejVeh4/GHZDZSBLgD
	 PNLcka/hZRNRTnXRp07lYOzuLJlbqf9B1bbUotXWhAdM3rSexOVO5zcPwx7WB8ALrh
	 JvZiiW0/nFqfXpVBb1VCK/F0Vfg127OcmTrZFPN0ZxHNQ6YNzFJ11EMFyIOv18uvGl
	 79T703LYNPmuuP+9ngPZXLeS7lr75NKmC4b4ZTRbsgwO4s+kANdJYiDd40cwrTeH6r
	 iVU0I6u61tzLQ03OsKB/2oRvggzqmKmsoBczOJMp0Thlr+q4iee1zoGwy0N8Q+XgCP
	 ZlDOfoIpaGYwg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: kasong@tencent.com,
	hannes@cmpxchg.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mhocko@kernel.org,
	wangzicheng@honor.com,
	ridong.chen@linux.dev,
	hanchuanhua802@gmail.com,
	"Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: [RFC PATCH 1/6] mm/mglru: simplify folio updates in walk_pte_range()
Date: Sun, 20 Dec 2026 14:02:40 +0800
Message-Id: <20261220060245.11903-2-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220060245.11903-1-baohua@kernel.org>
References: <20261220060245.11903-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 67C12A000E
X-Rspam-User:
X-Stat-Signature: uw65pqt9kheone7g8pdm667jwr77uw78
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797746579-446907
X-HE-Meta: U2FsdGVkX1/Slx71L89sMAs3FTPLaPu6b8sEFwuApGWERb1LlUbr5hWPH/3KRrOHfRXIT8VYpz6YBFn8Gg3wTf0W4Kk8CVyl58O9fbcNAc+3qxGUrv0Y1LUoWZ/A0dEUS0kVk6JEs/N1VGU34LzgVf19kiHH+6a70zbKzXNucHvLU4sm8ebQ2OTu7OksVvUfvjC/pNIrgBkGkzYobFjMFP9L+FE7rqgHZZyY4x0qlWYPOmrdyRNnAvzxkfk6XnIHF2xPtx+8yQIu9IdUpFcOVkWwFwS+Jn71FAIxhixE79vonoYNfF8O2qfrd8VfDJO6t42ZOkaTRWxXHwAumof31tZhte9s0JAchw2tTWFj4JEnNDTFMB7OJlN1TQdH7rGOcRG2HTppp0Ohdi6UBt25icW4lY3dS3ojiBSHQpHvpu7BZmXqWV3h3BSTZm+rjA+mYtiX9q3jQucQRX88ESZtgAiQjEY1uN6AEqeyV65X5WHRFah8aEjHEW6baZF2vDyVqIbA1tIe34O8wJUSFOUfjJk72NY/MWTYN9pDIu+eJA0IG+FiX9MDarC3SIwBYLKUfNyHh7LGq7GtT8YA7am8ujz6flDD3UVsMHErebMTe+G1zjyphj94jrOJALXmkMrSawyxPZwMcJXjbQSbysx6cNiuOwuwdvIfBN6m2FSFbIT1MaU8by1f0Om697fabGB842tsJg3187MxtQcV3M6TgvZzKCDSGhsMpEAthO1MIF0dQo0GQcPIT4iw6fbHDya630shx0a5r0aZNqnStDxGF/IA0U1Ly9xrorY/Qg5O9iMo6gouQnxQrLcUYDLANVbDlRGjYFZlaKsuUlqnFh8Za62j+PeTaEvk4aSH9Ovk50qZhQRTDRM8XgQoYdn2JeSZvbnA4u8y96CaIeuN33yV/+cThlH8sqVHdea44gwdaUM3QFtaTXETSFdGfeBoHupyLUx598vkPpPpywDt5Bi
 ZsA/gQgX
 agaN7jl/fsA4fbzUH6Ge4NVdY53blgIK8K8GLdUXvbb6DWcnemVInFc71CXiT988dm8aXuiPqYV204ZXkIQ6END27yAusgyr6mIrq2RtPpLa1ZwDkVPtE2M6M+LJzEVuwBEEDzB+lH0Jcz2V3LymSSkHvajElGHRFNr00JK3nsRT7tcTFzQjWA+kcRQ8W7xNGWU1hxHQ5ZuLVMHhPYWFpYwfe5OtYsWJys2HgwgOSdR+9EiRtQGxWtb3a9rB0L4J7SdFHLEW+rV9zETesdGSyUTOqBqb0HCbNV9XPBnVWe92kIv+FIbY5iU6TEl0cjjIQm+xu0q9BbHOanlLDnBVeqDmClnKIrqMjXk8acmxYWGJaKRgCOd5KHYipPc8LJLyWpL6iYibVj3ZGDkvk4ARy8eR5OC5zfnyOm1gRMgyQ7pqDk4AGRRYOGvafeWG6axMBfmfD3y8dmRGArd4H5/1NRijN73ZnV6Sm6siQMx3Z+lwzDF6Ge7hkQPXxQYwTTNIbn3pl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The "last" and "dirty" variables were introduced by commit a52dcec56c5b
("mm/mglru: fix PTE-mapped large folios") to avoid counting accesses
to the same large folio multiple times and promoting it prematurely.

However, with the batched PTE scanning introduced by commit
56e5b60b2114 ("mm: support batched checking of the young flag for MGLRU"),
this mechanism has become largely redundant.

Partially mapped large folios may still be updated multiple times,
but this is already possible with the existing "last != folio" check.
Removing the check may increase the likelihood of redundant updates
in some corner cases, but the limited benefit of retaining it does
not seem to justify the additional complexity.

Simplify walk_pte_range() by updating folios directly.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..6ca4ce3d7980 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3849,13 +3849,11 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 			   struct mm_walk *args)
 {
 	int i;
-	bool dirty;
 	pte_t *pte;
 	spinlock_t *ptl;
 	unsigned long addr;
 	int total = 0;
 	int young = 0;
-	struct folio *last = NULL;
 	struct lru_gen_mm_walk *walk = args->private;
 	struct mem_cgroup *memcg = lruvec_memcg(walk->lruvec);
 	struct pglist_data *pgdat = lruvec_pgdat(walk->lruvec);
@@ -3908,23 +3906,12 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 		if (!test_and_clear_young_ptes_notify(args->vma, addr, cur_pte, nr))
 			continue;
 
-		if (last != folio) {
-			walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
-
-			last = folio;
-			dirty = false;
-		}
-
-		if (pte_dirty(ptent))
-			dirty = true;
+		walk_update_folio(walk, args->vma, walk->lruvec, folio, pte_dirty(ptent));
 
 		young += nr;
 		walk->mm_stats[MM_LEAF_YOUNG] += nr;
 	}
 
-	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
-	last = NULL;
-
 	if (i < PTRS_PER_PTE && get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
 		goto restart;
 
-- 
2.39.3 (Apple Git-146)


