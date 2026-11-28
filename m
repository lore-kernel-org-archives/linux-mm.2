Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 696AC606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 13:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IFOtw7i8
Received: by kanga.kvack.org (Postfix)
	id 44F546B05B0; Sat, 28 Nov 2026 08:40:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 426E16B05B1; Sat, 28 Nov 2026 08:40:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33E546B05B2; Sat, 28 Nov 2026 08:40:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 181976B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 08:40:51 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A2C91A82A1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:40:50 +0000 (UTC)
X-FDA: 85484638260.28.D45F59C
Received: from mta0.migadu.com (out-243.mta0.migadu.com [91.218.175.243])
	by imf10.hostedemail.com (Postfix) with ESMTP id 94226C0003
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:40:48 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IFOtw7i8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.243 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795873249;
	b=Hsfaa9ureSGys3wEStQgRynk6tDxlCJqgRAdMNfCAwgGlVnLoDoMV/aCTmmbL7rcKSOq58
	Nf3427rVNHd8OgU3bgEXN2dDmCAMdtdJ/0QLJTJUbD7aYYiHpX81ywmf3uMIerT/bZWYkE
	l0/tcOKX4TC3Xnd0cvM0E3em9ud+rv0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795873249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=59kavunW8LyjkjSF4Diw/vrEnxOdJMIelzC9bb6PrU8=;
	b=YSL1/nXKVl7QfjDEb3P0YgAYBbj/C0BZZjFde5Gd/HlUToaCIjXBVPzXUbJoiFfTzEHa3h
	k+VKiMxib2AiCoW0e/rJSdeh8ST/dN1ngmC/xnwuTHQDzufs4Jo2oNwI/OXn9u0crsO4tJ
	8zZbDRcaNVhHC6u4WmL5VVaSCuZgUWs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IFOtw7i8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.243 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=bowxPvRUpYPlMXpx2e8T2qMXXwEiiSanIx8EdBqT4nk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795873246; v=1; x=1796478046;
 b=IFOtw7i8pLu28vpzQYQMRHTeg79BYZXojeyqrTJ29Wyd5JEUAD+LjYood7THg3B5ua3ooblZ
 vRQqcH+AOHmX5cUY6+Zm1zNCIKfLuZCJV7vT9g7zUVuAnuj+pfoe0TtAhJbleHtlw3HrL3w1vBY
 7TXz25TG3RueigdjlYAuIIn8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id dc97ec7138e0b151;
	Sat, 28 Nov 2026 13:40:28 +0000
X-Mizu-Trace-ID: dc97ec7138e0b151
X-Migadu-Flow: FLOW_OUT
From: Enze Li <enze.li@linux.dev>
To: muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	akpm@linux-foundation.org
Cc: linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2] mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()
Date: Sat, 28 Nov 2026 21:39:54 +0800
Message-ID: <20261128133954.87349-1-enze.li@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: kmoymytewbtj8ep37mzz7r9maqzhn6t3
X-Rspamd-Queue-Id: 94226C0003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795873248-714044
X-HE-Meta: U2FsdGVkX1+/zKQMbr5uqDH0sAOLpt3Xc2nuBKJ19XjdLKmBXMzW1BJGcYYY34fouTkP634WA/Rd5qRKiDNm6SCWuTiB5uX/WSYoaJRq7IQvP/vj8aMOXOY1/ediuzk8/uTlkhwmm1K+G3fOqAqKzLFRlvi+yKZuWmYINwaahWRZoCIB2T2iJlgnLkTFx0EbGJIMvUBNWo717zeA+ITrMdflaCOvwE/KX+KzW4F1mc93tU1c+/nwV8+hICAscjJOt0q+BNQxixfzqtuiBsLcVMaykJ+8R7svYQ/SMVuVon4lpOOhB5/8BDq0AzuMoxQ90jz+GXriuat3bxoHRK7gX2oNUeYE7cgF2vexiWpXYayU96986FHsCF2DnCHsVcKq7Lxj5FNsF5RADVaG5v897Mv0nlGEDlm8UIKrsE3MC0eSXLtjW94XrgkHPaL1lieKLMQlwjkm8nsnsUZIjmOgZT+mD0Jo3oQ81XIAfOJtBcaEhIw64rLN7q01wlBG3UjF7cB80CFBWLSQRhJaglLy3GSXhkQ7yC4rBch7vt+zwrJTWfihbqaFdOm2DcSosRF7Lm3yQxTuY8LFy/mQpVSROITkjwKEjxQD5A7MA0mFKSM7hbZ4PcRR+6FVoZ6CenHvX/iTprWJj22OGC/46nrZfGSKrEjPmbKuQCV5iAp9gRRHaHYzTyFYBIf4cj9+zGaHXLBepdp1qsswgPuAOAqj6l74W6T2dQluNbI39VqPh45h0B8G2LpcdBe8onlofSbDDSEU3lqx7FHMAv6YtSdPLjpruqTDDCaN+w1F27i+xEYeUPSkCtA7NA0GTk3twd2+RVdY4xKOjuAe9qTE7Z0Ne5evvdDoySkAVD2Z9rdCDv0y43xeK+b3/goJARaXjqrWK31DQK1gWvV4quXS390GTm1cD/PC9TFB/LptEsa7e1dI8RTmkzwCMphDnGoHrJ9EArbR0lEKToXQlHEdpa/
 F9i5EVzk
 UnB2QmK93o7Z4tpFAM4v5B19OcvK/qY6UqABHUaGqbrZDuQYHMDW7qkaENwt22oZmTT+AIfOcrbEIFuoUOrVyjSGAentkM6sjT3w0csIt/AI+JWxq8gi8Xu6dZBFHihb93z1QeLabAFK+EQapLzx9CcjRzu4xAftnF50X45gYQlnONOfCO87Sn5Zv845Iza+MVlH1L3kZ8iGG1tnv/zeAXB9GzuxTLTNVCgr+dt/vjdJJ9oNoDgcrmrBvHizTevyAhXzbgpG0N//uWs1P7qxq41FAB3WIcjDXkoIW4+B0L3wFmirLsILXI1cTlguV7BQmKDTNbkZqzOn0qp4Y+eGbFlmo8yuPyQBnd7m6vprN93qj/2j7WfBQC3c14srIlQ75jRxN/iuxMYcBlmYCcUv6cnfS42NQRX0a1jurOj4GVYTK3vZbL1lW5aAsHJfwY/usTIiCkjzjsevTUceTIkSNKWitQ5kC73XriS9OZPhJrM80pobrSDirE7psZoSPUSA9enPJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Enze Li <lienze@kylinos.cn>

Every other place that accounts a new huge page already calls
account_new_hugetlb_folio(), and add_hugetlb_folio() was the odd one
out, still open-coding the same two increments.  Swap it over.

The helper is defined further down the file, so add a forward
declaration for it.

No functional change intended.

Reviewed-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
v2:
  Resend now that David's fix (commit 51154a62373b, "mm/hugetlb:account
  temporary folios separately") has landed, as discussed in v1 [1].
  Rebased on top of mm-new.

[1] https://lore.kernel.org/linux-mm/20261027060446.289404-1-lienze@kylinos.cn/

 mm/hugetlb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 4386425b5ce5..92cfcd469813 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -142,6 +142,7 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
 				unsigned long end, struct folio *folio,
 				zap_flags_t zap_flags);
 static struct resv_map *vma_resv_map(struct vm_area_struct *vma);
+static void account_new_hugetlb_folio(struct hstate *h, struct folio *folio);
 
 static inline bool subpool_is_free(struct hugepage_subpool *spool)
 {
@@ -1489,8 +1490,7 @@ void add_hugetlb_folio(struct hstate *h, struct folio *folio,
 				BIT(HPG_cma)), folio);
 
 	INIT_LIST_HEAD(&folio->lru);
-	h->nr_huge_pages++;
-	h->nr_huge_pages_node[nid]++;
+	account_new_hugetlb_folio(h, folio);
 
 	if (adjust_surplus) {
 		h->surplus_huge_pages++;
-- 
2.53.0


