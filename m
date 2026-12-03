Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3787606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=RR/894ZJ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Hqs/Uyep
Received: by kanga.kvack.org (Postfix)
	id 8F2EE6B05B8; Thu,  3 Dec 2026 11:44:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A3E76B05BB; Thu,  3 Dec 2026 11:44:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76B7D6B05BC; Thu,  3 Dec 2026 11:44:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 050666B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:04 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 08B3D1A058D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:04 +0000 (UTC)
X-FDA: 85503244008.04.1157901
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	by imf10.hostedemail.com (Postfix) with ESMTP id 9701DC000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:00 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b="RR/894ZJ";
	dkim=pass header.d=skku.edu header.s=naverworks header.b="Hqs/Uyep";
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf10.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.51 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316242;
	b=FkasDB7P39eC1fcgg6x/bRTf2cVZp8k2f4/hG6jxYUUnXDsoR2STbCzO8gpHQWo3f4nnJO
	HcrXq+VwFC9Zs5FSQDsaeTuAnf7zu0/DoRVxNMzJV5tBalF0cw6fKNXoON1NqWgcicyv3Y
	pJhrshJ4K+tW4EtKzO4TM0zcY+2JTUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=LLY8XVcZy8Yv2VurKIl5CzI/9GtgomlAlRGTrx5I4O8=;
	b=mgJhSUOzzDtMNunJO3DcB28TRgc8/vY1gCHztMiuLwPsyCql3bFOEIG6kIMI9RBcAPY73M
	zujP3nECufzZg1WPDc1yrsz3LJYOD/cMILr9iGIGZCSz/GMhD3iFLoaOPvmBibXyE6DA+L
	mhlfgD42TaE+z2bzDuV+kQQajwlQEOg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b="RR/894ZJ";
	dkim=pass header.d=skku.edu header.s=naverworks header.b="Hqs/Uyep";
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf10.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.51 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316235;
	bh=LmrlQPEpcqvCeR2nGIOTZ3OnfnvJmASSlgnwPvb+xl8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=RR/894ZJtoLnCzaCTn/N/BWRR0qkM8veHh6lJDH8+lT7cr1zKiQBfp4ndVMoEmJnp
	 fEeWh74AiOTNgcfwSVoSGxoLPUUI94L3lMHBVt4OzYjHpAhsIKj4HIpIo8x2N2liX3
	 Y6dskzZuhUXUZArR8BsX7QnJYWrSTHm8+cyrTrwd66W9vD3CWC45n6ZXEKB+GpB0pK
	 91OjLhusgr4gFa8sZcRxdIbbwMl0anvMdAXpbXmmZAqKULR5M3K96yK2CHax8y2Uw6
	 rYiNBULUXm1Pi03zAvkw4iKo/7jN9Rs+6kacaJZZ0LYJ4dE4NxS1znU9c5KNHEtpBl
	 sx/fW84xJEvKw==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id QIghkyZERfqJKzc8OlHPhw
  for <linux-mm@kvack.org>;
  Thu, 03 Dec 2026 16:43:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316235; bh=LmrlQPEpcqvCeR2nGIOTZ3OnfnvJmASSlgnwPvb+xl8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Hqs/Uyep3OoA4JgLD2iUc13KQgwVe2OpJBtAQ7ECVolS+jUtzbARimUojtBYYAl3L
	 Wg6oGexTwOPMUeKMEy4Ir4XQI8d9YU7hVyOZPvBhVCfaWXj1NepJmj71te8xNl9Vk4
	 ZQiS4Oevd6Hrq6z0siDJrOgL+ERYe4JZLtXutDPi25HFfaZHvmpViK0Dwosh1aUqdh
	 6YTMmfAMXQO/+rc2RaN+LxDaN2X7SjTK5jzJogrFOfqZ2/y/eIkaYMHr+/I5uUtfNJ
	 Qd94OyYRmSUd7Zl4Dh/WJNMr6MrkKtT98179TeH2qI+H6858ONxb3S0Mc6oCs3B7S5
	 LbCmjZK3zWkQw==
X-Session-ID: 5FMEm4RoRs6CyJnukP+1sg
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqY/KoMlFqJZ+Hm9Kq2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 5FMEm4RoRs6CyJnukP+1sg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:43:55 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH] mm/damon/paddr: prevent address wrap in action walks
Date: Fri,  4 Dec 2026 01:43:55 +0900
Message-ID: <179614474316.1073623.13833808548597202010@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 9701DC000C
X-Stat-Signature: b96ewabegxeefusndqhxrk3xkckpxceg
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796316240-544048
X-HE-Meta: U2FsdGVkX19X7BnhR7tr4YOxv5f5atPOkPcYRSbqb7cu1394dkHpgPpy8f/PEKP1P13XB7vVTqLvSW9mL/9elkmlGUiXeyVwG5Hx0OjSrGsbnB2aYIEOcljSj+j49QvRkdFKlwHSIvYGbfmtOnEnyP001MsDMZ2M6TIi1JkjgLtrOmrxzeYoGAATmTWkLFm+oqqE4WiQbv2nuXqDW/QiGAtSlQA1tssfOT6yT2ITjEbGqJ3w5Bf4HUUbQWq3sK6JK0kEwq27Y8Z+aob80FTCeaMBAkrAWnn1CJe9r4RHkwlARAtDW6Rc38uy2f66PuP1g/eB5S6449IZhQBb10mM5dSriSobioOK2YmZZ0oPkn5TqX7Ezq0DhZYU/fxl8tMx6+Mg/XGJdlw6l8qm58uyivHkYiNSuC6nzbBJFWPCqAYRzeJNHNpzS7ef8uRsLks5aCRfNXWlrlK61hoqN0riqKFTPzPGqY5cL/HKqkP3JxlLV5RRCCk/0j78FoDlzXhf/X8/CBGhb5NGBFihguiXbYfmvjIh4W1DZDs6TdP+dUTuP09CfwLyqqLQzPRUJgpbKkS2wpPnhI9U1Z0nhO43PqcNAJAO5+bSAs5LC6At7t4Cwb/7e6hnA+s4HCXaHqJ6Sitz120QVuzESsQbqx9DhuWPViDOrKmEKL62wDTOOmqnmZhjf2eHxxxH4JN7Nyi37ENpv1OjJOVUFhOWEz0Hnl+taRQ0/el/NEK9LcNf3n/rGH26JCQuFOv/5M1ypva8SVkvUPH9SCSqZR7x7SpntVZoiacimnycrywlSGVyj9k+gdmTSe/LUY9Xdk4QjCGSOR/KwF09Ui1szwdt3CWvCZo5lo0HPqjurQl9uQxxNeyAy85eTbs+hSxSB5F2ZfvV/JDRSPq0lrbA5H/y7Hxxexttdh8B+w0BO1PeGN0/9uyprYzXjFJOCeogoNbdvH6HH2rgiSuEbMHy5e/1zmp
 zseHgbqn
 FabDv1XYXGzrMhisBdBvo+tk55DJTjS1+q+V/Cq4nOlXc7PfBXU0Aec3DXlTWt/tw64EwpTSz54G5NLlnpef87PNSjyhFZwbaYgv/GT8RDMpqC386sY0X2khCePqoVPPuUMVeuMj2QSFpoNqRMSe95pngCjWOqFFl5qALix1/q0mtNlaK5oIQO1cdfhcwFUNN8JT8NsqAg+kba4YuHX2Nc1QhT4JugWDbFXG1p7GRJdsffcDMlUhksUP6UB70qROP9lOmom0jNZAcPPQaQwfoNrZNRyFzfdMH12a6PYLjvDu/I1tm+BHEc4xUl054m2KlWgOeqjwfH7Orrsf4jELpcZPpDEmM4gRq0IxsEkvKcd19AoWaC1UZasy9KGfeqYMLKt76v9wjJlGM7VbVdSGisMUy6eFjXNiGeb8bAmE0VPyC8dsTKE2O4uOiQjFknAdlq28oPE1XYKC2r+p5djAt3pb15ndY7T/i8lWHjCV6VmJUA7LVbjX0+ctbSxiDD74Ng64LUD9cnyPeY+1x3S9yLQ1ntaawNt6znzwFTN7dwn8rtq+M8tScja0m2DN439gRx0NMqUr8r1KPYeTHzZ9PheD6hlaRZM/f0dIKp8L5h6rkYCI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The physical-address DAMOS action loops advance their cursor by PAGE_SIZE
or folio_size().  A region whose converted end is near the maximum
physical address can make that addition wrap to zero.  The loop condition
remains true and the DAMON worker scans almost the entire physical address
domain.  Control operations such as damon_stop() then cannot complete:

  INFO: task test:117 blocked for more than 10 seconds.
  Call Trace:
   __schedule (kernel/sched/core.c:7437)
   schedule (kernel/sched/core.c:7529)
   schedule_timeout (kernel/time/sleep_timeout.c:75)
   wait_for_completion (kernel/sched/completion.c:153)
   kthread_stop (kernel/kthread.c:760)
   kthread_stop_put (kernel/kthread.c:781)
   damon_stop (mm/damon/core.c:2207)
   kernfs_fop_write_iter (fs/kernfs/file.c:345)

Calculate each converted end once and saturate every page or folio advance
at that end.  Apply the same cursor handling to pageout, LRU deactivation,
migration, and stat actions because all four use the same open-ended
addition.

Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer configures one paddr
region whose addr_unit conversion ends at PHYS_ADDR_MAX, starts a DAMOS
action, and requests that DAMON stop.  With the patch the cursor reaches
the region end without wrapping and the stop request returns.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5); the patch is
against the DAMON next tree at 88b4c437ff4c.

 mm/damon/paddr.c | 46 ++++++++++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 16 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 2292f0d1aca9..cb67e0cd657d 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -36,6 +36,12 @@ static unsigned long damon_pa_core_addr(
 	return pa / addr_unit;
 }
 
+static phys_addr_t damon_pa_next_addr(phys_addr_t addr, phys_addr_t end,
+				      unsigned long size)
+{
+	return end - addr <= size ? end : addr + size;
+}
+
 static void damon_pa_mkold(phys_addr_t paddr)
 {
 	struct folio *folio = damon_get_monitor_folio(PHYS_PFN(paddr));
@@ -319,7 +325,7 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
 	LIST_HEAD(folio_list);
 	bool install_young_filter = true;
 	struct damos_filter *filter;
@@ -341,12 +347,13 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 	}
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
 		if (folio && !folio_test_lru(folio))
 			goto put_folio;
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			addr = damon_pa_next_addr(addr, end, PAGE_SIZE);
 			continue;
 		}
 
@@ -364,7 +371,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = damon_pa_next_addr(PFN_PHYS(folio_pfn(folio)), end,
+					  folio_size(folio));
 		folio_put(folio);
 	}
 	if (install_young_filter)
@@ -380,14 +388,15 @@ static inline unsigned long damon_pa_de_activate(
 		struct damos *s, bool activate,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied = 0;
+	phys_addr_t addr, end, applied = 0;
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			addr = damon_pa_next_addr(addr, end, PAGE_SIZE);
 			continue;
 		}
 
@@ -402,7 +411,8 @@ static inline unsigned long damon_pa_de_activate(
 			folio_deactivate(folio);
 		applied += folio_nr_pages(folio);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = damon_pa_next_addr(PFN_PHYS(folio_pfn(folio)), end,
+					  folio_size(folio));
 		folio_put(folio);
 	}
 	s->last_applied = folio;
@@ -427,15 +437,16 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
 	LIST_HEAD(folio_list);
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			addr = damon_pa_next_addr(addr, end, PAGE_SIZE);
 			continue;
 		}
 
@@ -452,7 +463,8 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 				folio_is_file_lru(folio));
 		list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = damon_pa_next_addr(PFN_PHYS(folio_pfn(folio)), end,
+					  folio_size(folio));
 		folio_put(folio);
 	}
 	applied = damon_migrate_pages(&folio_list, s->target_nid);
@@ -465,23 +477,25 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr;
+	phys_addr_t addr, end;
 	struct folio *folio = NULL;
 
 	if (!damos_ops_has_filter(s))
 		return 0;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			addr = damon_pa_next_addr(addr, end, PAGE_SIZE);
 			continue;
 		}
 
 		if (!damos_pa_filter_out(s, folio))
 			*sz_filter_passed += folio_size(folio) / addr_unit;
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = damon_pa_next_addr(PFN_PHYS(folio_pfn(folio)), end,
+					  folio_size(folio));
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.43.0


