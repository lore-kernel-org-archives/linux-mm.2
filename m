Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDE17606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 06:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXxBq0fS
Received: by kanga.kvack.org (Postfix)
	id 237A76B05B1; Sun, 20 Dec 2026 01:03:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C1716B05B2; Sun, 20 Dec 2026 01:03:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 061A46B05B3; Sun, 20 Dec 2026 01:03:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D1C516B05B1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 01:03:03 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4D604A8FFC
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:03 +0000 (UTC)
X-FDA: 85563318246.21.8F8C055
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id AE9F04000E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:01 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PXxBq0fS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797746581;
	b=b8HV2mtvgJqYgrb6LGqyNMTpVQEw12K6wSOOYLPrVZJi34eDzOihwNJD0sHruqtRKn0NpU
	7sg80mn/Wfif8bvHBx1XPBuzPuz6XdLf0aLAUyMoaBulnhHGCygTwJsaAbbU1Sej7/mN8z
	uKjoV+hpOQ8AmzPdZSBmqrh8MQyR6Fk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797746581;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rJhJ8zKX2KItG+R/HeIFKQvbDcSjaiHD6/rz5Y5xDUM=;
	b=F+cHfbXKmihkNrmCsd2fMo/4cCrbW9EjScWV46VflXzLV4OtwDjDHPQvj8fcAubGYEZ93l
	o+UTiZUjhMUyV/8jwnWVosRvAIPSo5xYEs0+iASjKLbAbTeQmFwkxR/su9/u54PYE3B+yW
	+hy7Q9FCAndI/ASGOTRnaYN9h0B666w=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PXxBq0fS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0DE254479B;
	Sun, 20 Dec 2026 06:03:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8174F1F000D9;
	Sun, 20 Dec 2026 06:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746580;
	bh=rJhJ8zKX2KItG+R/HeIFKQvbDcSjaiHD6/rz5Y5xDUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PXxBq0fSJvSXnXYuIi1Mhcyih5OKTmxCXTsQDYdCTuBHYoYULa0M1dQv602NCeNlj
	 45bHjwnS0rEmTC85tSr7ONo6O4PNkcMT90tsYnOkyB7QiIisRTFFQbZRdi2RttUlWC
	 0S1NF+m+5GNd8KFQnD/wdbv10QAcY/X5qvwWCNBoc72NjRTluG6g1abLJ2kr92YAxE
	 ct1l4GCiW3WxkmMQIvrER/173DHuxYpFVrjQyf1a64gG0VyY9uR4AKmfHl64uqF/2s
	 JolOu0G8IFpHDwwYul8VWJNnGgbpt35kcMHHHr8RATfIMO3wCfP+sncWywYiatqBQZ
	 98R2xlNPo991w==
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
Subject: [RFC PATCH 2/6] mm/mglru: simplify folio updates in lru_gen_look_around()
Date: Sun, 20 Dec 2026 14:02:41 +0800
Message-Id: <20261220060245.11903-3-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220060245.11903-1-baohua@kernel.org>
References: <20261220060245.11903-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: i4uubwg64c3i3smdb1c54qfe77sbj6ft
X-Rspamd-Queue-Id: AE9F04000E
X-HE-Tag: 1797746581-951275
X-HE-Meta: U2FsdGVkX1+lUASurNx3jzSzBVvkHC6NJIxnKWrllqbvgvVAPl+VsmmjHsqkez7IKU2yjkJPeIV5njScfRJPzXeLmXKYMaDFJlzBXrgOY861LSzfBzBNGcY6FjYy3m8SbhNPgi+hZT1+KT+EPrUsyOYK2FzEwbcwEkXh5FE3+YsMzBM2oUeML68dFqaWzRAOaq7Mkfs2u/YG2M3oHjt/DaxXV/ZihVGj371elj1FsNt0G2nrLYEHKdeaAGNf9S2MtUz9080KYBr6o6TzIk6wgwGP3R6CZuqXOv7sxMOBvQxGm7DpeaEDhMP9lI+YbfaMpb9wqYGFX7mK3YIjKIowDTSxfeVScioTE67Nmx1+tqhozELad7wqZN9c/peB0rluTyLIv9YAjXQnpqdaur+5GZPex/R79XoDMtYgCFYKPHgVly0aZ2qkYVOEazrORglROrsSzyvDFzuyReDHVyWjItESRhOVvH3SCRDkaucE10J7NUjSeLblDB/F5p0MYpLeb4wk4M02V0bKbaza+4QE5JyR55bSP/aM+H/yEPeCLblQI9PFJFOghFXe6R7nNwqRdOFi6DW2k8t3/u38wJZtwDaibwPhXzcEnT5LYq2gOQ7Us1r4eqjOoFzOGVkLhUsogrA+odYaNZgYz4X1u2/dhQL1vMd99AJdsQqEldQgffQGpVtlKdaFwdb7pF+Rjk8MyluIgTopq2JsOuJWKLT/Q/mW+QvhEZyDZ3s7/j0/zLIAXfv3k1Uk8CY0mJhi2QfiURgPZq7nyavSXqYJ4vn/AG8SjCdMBulWVYRSML7jTDjPwID/sahY6U9eHXTvR+rYZOy2j30S1dc1kdMeZh/ERIMecSKFZ2ivETu14llnVnx8ocKm+bd0XyahuiG11QjWm1G5lnoxCuoPOmgU8jWNrX5Pf1hQ6X6DXXgMUS4tIuPbN1pmCM4KARZCj9rhyKpDopOdrapKKz8WrchmiMq
 ZbcIuEVJ
 ouv55jlyUo54hw4S6ZlXL1fVef0DLhz5tTgLkYElCRhYT162SWoF94iE0ioF9F4f/46ab5FRgSFegx3moDN5wwdqu6LxHcyENuy4fM8t7yJRbsXEG9ekq8uTcwYMlQrXD6HbmVQqCvTRjyoxXKlgIBGUjX6laJOKMxF3asRofhpyWUQVeb0Mt6XiufhaZPMweGeT6NB79VcMBrMR+ZXu8GNAPz9JHEMQ5fFP3IhZgwRDostlxTq9Vl3QwoRUxxNSDymC+v5ImYkV8zfeoGX+6BLaj4Hw3Bca8lXXdd6zTRDMZ48puLz1IuhjrG8C18DJfW8dOIMNavHrlkF5dsjl2+Hrl+/wvZsxYL9JsTu+U3eSROHC4Pt/LrP20NiifLrjDEI6noPHtf0992jCACP1aIsM2INHE4+GloLQ2QEqlT2memYsI35umUdU5OxnRRl237nkKfZEUIcgjjPUc3xrqbq0lx2IVFYDzILAON7SYLzGFOWaj1Gqea3/u+41SCRZNxKRy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With batched PTE scanning, contiguous PTEs mapping the same large
folio can already be processed in a single batch, making the
last-folio tracking largely redundant.

Furthermore, the existing mechanism does not guarantee that each
folio is updated only once, as other young folios can be encountered
between batches of PTEs mapping the same large folio.

Remove the last-folio tracking and update each folio directly after
clearing the young PTEs. This may slightly increase the likelihood
of repeated updates for large folios in corner cases, but avoids
the complexity of tracking the last folio and aggregating its
dirty state across batches.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6ca4ce3d7980..2e04d6587df3 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4582,11 +4582,9 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 {
 	int i;
-	bool dirty;
 	unsigned long start;
 	unsigned long end;
 	struct lru_gen_mm_walk *walk;
-	struct folio *last = NULL;
 	int young = nr;
 	pte_t *pte = pvmw->pte;
 	unsigned long addr = pvmw->address;
@@ -4662,21 +4660,11 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 		if (!test_and_clear_young_ptes_notify(vma, addr, pte, nr))
 			continue;
 
-		if (last != folio) {
-			walk_update_folio(walk, vma, lruvec, last, dirty);
-
-			last = folio;
-			dirty = false;
-		}
-
-		if (pte_dirty(ptent))
-			dirty = true;
+		walk_update_folio(walk, vma, lruvec, folio, pte_dirty(ptent));
 
 		young += nr;
 	}
 
-	walk_update_folio(walk, vma, lruvec, last, dirty);
-
 	lazy_mmu_mode_disable();
 
 	/* feedback from rmap walkers to page table walkers */
-- 
2.39.3 (Apple Git-146)


