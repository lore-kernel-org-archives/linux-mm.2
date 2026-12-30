Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6498606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Fm7q7kql
Received: by kanga.kvack.org (Postfix)
	id D90AE6B05CF; Wed, 30 Dec 2026 14:56:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D678D6B05D0; Wed, 30 Dec 2026 14:56:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA3DE6B05D2; Wed, 30 Dec 2026 14:56:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 626416B05CF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:56:46 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E6A681C46F6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:56:45 +0000 (UTC)
X-FDA: 85601707170.17.701DFA3
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	by imf26.hostedemail.com (Postfix) with ESMTP id 94E1C140002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:56:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=molgen.mpg.de header.s=20260906 header.b=Fm7q7kql;
	spf=pass (imf26.hostedemail.com: domain of pmenzel@molgen.mpg.de designates 141.14.17.11 as permitted sender) smtp.mailfrom=pmenzel@molgen.mpg.de;
	dmarc=pass (policy=none) header.from=molgen.mpg.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660604;
	b=B04zy9vobR7CyaiVI3utpT46RwuNa51urSrf0BYEf8al1AWM0WVo+pscpY+QOwPjnjJFJO
	vALiEdCB3tCGvixXEBCGKJ3l2pT0CVPszSdLdRW37zg69zk/7OWZa4EZ1aPZX8j8ZrdZVt
	1SiynMKuOUGFvs+iGoHuxsqlkdyoU0c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660604;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=VqMAYOopwE4QW4ZI7QDBHja/3hk4Rf5UcMz/7j/XZTk=;
	b=i1fIGZ6z0ASOICL9i5ZVa/TtMilV8ARjaJ3D5+w4LiPw9ZjQh5rCIP6Cc99dXOZ7N+oNED
	pClSNFCWx3EeXF/wjZNcUAgkhtLlhLSjll1LNW+LWTyHoBCcQdLG4/t1VPkd1t3qd9+nsW
	DyM1eMdQwcxw49bTWAZHqMd2cFeeluU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=molgen.mpg.de header.s=20260906 header.b=Fm7q7kql;
	spf=pass (imf26.hostedemail.com: domain of pmenzel@molgen.mpg.de designates 141.14.17.11 as permitted sender) smtp.mailfrom=pmenzel@molgen.mpg.de;
	dmarc=pass (policy=none) header.from=molgen.mpg.de
Received: from abreu (ip-095-090-243-043.vkd79.pools.vodafone-ip.de [95.90.243.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 57BF44C1511A21;
	Wed, 30 Dec 2026 20:56:14 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	stable@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH] mm/khugepaged: Allocate deposit table after checking for exiting mm
Date: Wed, 30 Dec 2026 20:56:00 +0100
Message-ID: <20261230195600.30336-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798660575; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=VqMAYOopwE4QW4ZI7QDBHja/3hk4Rf5UcMz/7j/XZTk=; 
	b=Fm7q7kqlvfr5c4Fvlj5TfznAxTY8PE/UXnYGL6NiXko8H1EY9iHmjAyouH6gbPaRDeKijq3LxcqL
	YYJYwbvOV0k1FuQW1PLDVZ4WnRpt50Gb28hLD6qbeFzog1GtcIeJDpgTk3RsqzyNeEkChKXJSl3PQZ
	Ep65xB5WfEtwScZbwlue8j5DdwT2P/QNz2GvdPQ3esKj9OIu2b/K3N5HzrRG2s45M9Rc5whvrabIJa
	2YWbpzrQyX4hS5AbnMIEqLSBGtdSGg8MkzMIkXaTw/uGGzaZ8Rt0aTXnKhdhFYLch0bT6lXWx1aads
	b1c4NmQpRnm8lZAj01xLNP6TYjRlEEZQ==
X-Rspam-User:
X-Rspamd-Queue-Id: 94E1C140002
X-Rspamd-Server: rspam03
X-Stat-Signature: uc18qub498tk4s416h5maksck174x1d7
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660603-886084
X-HE-Meta: U2FsdGVkX1+d/JbJbPk5AM/KM4oQxPBJJhVyDN28nhi/lPV+tImJ6uVolI27cih35F7AaV2iT+0FcSU9NG2N28MyoLWFnw3BG5c+8cYymv5SOM+ZF/eWz3GQU7UxMjacTGrBuUEawVHgQIKC2Tel+PVBWlFxP25QaZ1Ak/b6ejDKXtvowD8u2VCrtTLrxG8KCJor+a2DMLz0TkqRoNupsF2dZBf7o58EmAiG61kOnD60AsUbTsALE8ZlPDgDccu9Ez9OxKbdBOkRdcalRfYeSIkSiqDmYU4Kys1au2WjyhS3jX+eGykn+jVFHMR71srZvk5sVV/u9WFfW/rXi+NpGZg4bofwm9gjERf5ViOqOCDNy6S5tpvrKNK3dZcoRyF5kifgzKnDMwn8R553WvJ/fHSWMTXXmVYbT7rMyhu4uzwZDdo3/FEXcZdUOmpdhSE3S9mnmCrglxPvQDuie8GpOO2C31TB7q+i+cfNcFqPUH++G3YsEQQ6ERswAPDnGToufkqnf2TcptXEIqPxk17pn9ZkwMxScrxX5hyh2G90d9oeA3bO/TTjO8xgBvUOwURYD3b6JqCPfwz+p7L5KuYtBgMqN51H+lfKXepvMY5eUGRk63+8MacAIU3exSB/3ZlUbXVcOxrqG8d6wkEKlgorGlV/Yi/1kxVVzKFsVzIQENZxb09FSCX6J1oCkozngDA2cb0E5SZ8vQfaDcExKPu9KM+mp3RXzRnHnULnUwt2ak48SWC4t6glHRZbQ/ObJcz4q1DR84rH6t5s2eR6OIaP7+Un7beSsEj6jZF07J5SUKXh0kHMCSIh5ttEE0FI+/qUMvqdPynXj3D2TPW5mRgy+11YraD8ru+8ePbSLV44oINh7lZ5lTPCXS2mN40L8auB9m62GUEPHfG1Zv0ZdDhHFzHbCyQMQwv+0lngC3sKiPu7svxwqgWGlT7DWe/VifMj/ZMsStRslgjMn5S417s
 hiUH/AHb
 misi9GjP24307gBaY4J7bDRU6ajW87ROidjbyx7UtEAdHO3d6L5/Rm37M1Z5DxYub7UxCfG7eNg/yop9Lxen1d/V+74ZXeuIfz4uQf7K3OMJ2LUnqMam3ZTLpUMXNTEOo3gNsBZzb/xpgwFUnkjltQJM/11/FNFmw55mTZf4CO78cFlXobKOsHpWRajScbgXXfCVGtdYkdUnwEORmx0OyWX0rKaZmn5znbuu7TIftvfc+zwLRx2akaCswXgpPEG8hOHPDErhXLUxQNGJ6GYM4ckUKBBwdfzEQWaTM6pcrvNxy4N57zwwuhvRJcrao5AipwOtkzTeA6IOrbOGMDJDsJa+0WKsDWyCSLXpyYrAF+c/HVAFhzjj8QvDvxu8JHt19/UaFw4M034U6hiGVWILlrbV50AjJZBt++mIA15HOClByD4E6NdHds2RzPDLQd4ERVkTgGdc4fCNG6eA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an IBM S822LC (8335-GCA, POWER8, hash MMU, 64 KB pages) an exiting
process hit the reference count check for page table fragments:

    [309062.005052] kernel BUG at arch/powerpc/mm/pgtable-frag.c:122!
    [309062.005237] Oops: Exception in kernel mode, sig: 5 [#1]
    [309062.005255] LE PAGE_SIZE=64K MMU=Hash  SMP NR_CPUS=2048 NUMA PowerNV
    […]
    [309062.005876] NIP [c00000000009643c] pte_fragment_free+0x50/0x108
    [309062.005899] LR [c00000000073ee60] zap_huge_pmd+0x35c/0x3c0
    [309062.005915] Call Trace:
    […]
    [309062.005966] [c0000092defe3980] [c000000000668af4] __zap_vma_range+0x540/0x7a8
    [309062.006052] [c0000092defe3a50] [c0000000006692f0] unmap_vmas+0x98/0x1b0
    [309062.006138] [c0000092defe3ae0] [c00000000067d8ac] exit_mmap+0x104/0x568
    [309062.006156] [c0000092defe3c60] [c000000000181634] __mmput+0x5c/0x170

Since commit eb823057e092 ("mm/khugepaged: deposit a newly allocated
page table on collapse"), collapse_huge_page() allocates the page table
to deposit before it takes the mmap_lock and calls
hugepage_vma_revalidate(). khugepaged only holds a reference on
mm_count, so the mm can already be exiting at that point.

powerpc splits a page into several PTE tables, and caches the unused
fragments in mm->context.pte_frag. arch_exit_mmap() drops the
references of these fragments, but leaves the pointer in place, as
nothing is supposed to allocate page tables for the mm any more. If
khugepaged does, it gets a fragment without a reference. Freeing it,
once the revalidation has failed, drops one reference too many. So the
page is freed while its other fragments are still in use, or a later
free finds a count of zero as above.

Allocate the page table under the mmap_lock after the revalidation. If
mm_users is not zero there, __khugepaged_exit() waits for the mmap_lock
before exit_mmap() is called, so the fragment cache is still valid.
MADV_COLLAPSE is not affected, as the caller holds a reference on
mm_users.

Tested with a pseries guest (hash MMU, 64 KB pages, DEBUG_VM) emulated
by QEMU under a THP stress test. Without the change, four out of four
guests hit the BUG within 90 seconds, with it, four out of four guests
ran for ten minutes without a problem.

Fixes: eb823057e092 ("mm/khugepaged: deposit a newly allocated page table on collapse")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    The analysis, the change, the test program and the commit message were
    created with an LLM (Claude Opus 5.6 in Claude Code). It was given the BUG
    line from the server, and asked to reproduce the problem and to write the
    patch.
    
    The change was only tested in emulated (TCG) guests with the hash MMU, not
    on real hardware. From reading the code, the radix MMU with 64 KB pages
    uses the same fragment cache, so should be affected too, but that was not
    tested.
    
    The reproducer can be sent to maintainers privately.

 mm/khugepaged.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index d0a07f83b0065..955f10819ae2b 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1311,14 +1311,6 @@ static enum scan_result collapse_huge_page(struct mm_struct *mm,
 		goto out_nolock;
 	}
 
-	if (is_pmd_order(order)) {
-		pgtable = alloc_deposit_pte_table(mm);
-		if (!pgtable) {
-			result = SCAN_ALLOC_HUGE_PAGE_FAIL;
-			goto out_nolock;
-		}
-	}
-
 	mmap_read_lock(mm);
 	result = hugepage_vma_revalidate(mm, pmd_addr, /*expect_anon=*/ true,
 					 &vma, cc, order);
@@ -1333,6 +1325,22 @@ static enum scan_result collapse_huge_page(struct mm_struct *mm,
 		goto out_nolock;
 	}
 
+	/*
+	 * khugepaged only holds a reference on mm_count, so the page table must
+	 * not be allocated before hugepage_vma_revalidate() has checked that the
+	 * mm is not exiting. From then on, the mmap_lock keeps exit_mmap() away,
+	 * and with it arch_exit_mmap(), which on powerpc releases the page table
+	 * fragments cached in the mm.
+	 */
+	if (is_pmd_order(order)) {
+		pgtable = alloc_deposit_pte_table(mm);
+		if (!pgtable) {
+			mmap_read_unlock(mm);
+			result = SCAN_ALLOC_HUGE_PAGE_FAIL;
+			goto out_nolock;
+		}
+	}
+
 	if (cc->scan_unmapped) {
 		/*
 		 * __collapse_huge_page_swapin() will return with mmap_lock

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.56.1


