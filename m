Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACCCE606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oq+oZ4zh
Received: by kanga.kvack.org (Postfix)
	id 909A26B05B9; Fri,  4 Dec 2026 08:30:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B9E96B05BB; Fri,  4 Dec 2026 08:30:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F65C6B05BC; Fri,  4 Dec 2026 08:30:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5DA726B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:30:12 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E92FE80407
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:30:11 +0000 (UTC)
X-FDA: 85506384222.14.908BCF3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 224832000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:30:09 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Oq+oZ4zh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796391010;
	b=kH7hbdH7BVsGvomwOmZduD3wwEirmwxmd2F9gpS3OfUp6MT+wZ8LuMf+BUmf+8vt/OdsfA
	O2c2XpwocO49lxVU6nLJ9lwa/HRUZOl2V6zHormoN/b7aH9EG5F29dvZ8Ff7qxdKtxrcpM
	DgWKt13mq4kkf5D6RYRCKnRSKsaEXqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796391010;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=1tWN5o3bGVIdRgHDbEQPJ0u2NPVa0wqM6TNCYpn1FL8=;
	b=Ti6GXbKEAiFD/PjDsLucs+oUTNwSyw4C19V0L80+d030oawXq9tg0RAB+QJhfRftTx8hnZ
	RkljU40A62t5MYlQJ6DWtVOJIt2TPxJljGtz6ypD7OgkjWs015heuR4qrZ+cfFqvBBf/X1
	cEZlJ0t5eczvwb+2e54b8MfBhr0RBRc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Oq+oZ4zh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 145C74023C;
	Fri,  4 Dec 2026 13:30:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F6631F000C2;
	Fri,  4 Dec 2026 13:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391008;
	bh=1tWN5o3bGVIdRgHDbEQPJ0u2NPVa0wqM6TNCYpn1FL8=;
	h=From:Date:Subject:To:Cc;
	b=Oq+oZ4zhDnNxCow64Rthb8GmroGz/zuzLLHpuFWmYrwF0UG0qltNryjU7paegNI+b
	 rLCxP5n8R6w4SfksEnSqetdH+S6FFebz+eF4c1+VKOQxX6+Ja34FQWjQR9MIzM5xTL
	 FCfm4LTvOAvKtNiqAjikADpFACMYOput0bXDHRd635FyREIEvfbZjgQRD416LxB3XQ
	 9smZd/AqbbLKoKxGH+aLDNYtGnPkSvvMI1STQBkOeh68WIQ6v2DaexXOZ07gtsAY1h
	 7H0PXBPdyw0wDeyUzP1b3qo0DkKh0rXYYRwcQ0zHu/74HOiBaLOBfSNCqAXTOUoWYw
	 uaT2rgC0XFEJw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 14:29:52 +0100
Subject: [PATCH] mm/memory: don't clear the last cpupid in wp_page_reuse()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-wp_reuse_cpupid-v1-1-c56ab5b5d79f@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQ6CMBAF0KtM/pompRpDexVjSCkjjAtsOlRNC
 Hc36PJt3gblIqwItKHwS1SeCwK1DSHNcZnYyIhAcNZdWmdP5p37wlW5T7lmGU3kcxy8986mDg0
 hF77L5zdeb39rHR6c1qPBvn8BtBWzHXMAAAA=
X-Change-ID: 20261203-wp_reuse_cpupid-ae4ab99920c8
To: "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Mel Gorman <mgorman@suse.de>, Peter Zijlstra <peterz@infradead.org>, 
 Rik van Riel <riel@surriel.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>
Cc: linux-mm@kvack.org, Simon Inizan <simon.inizan@arm.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4379; i=david@kernel.org;
 h=from:subject:message-id; bh=0lmyrlXDCK9/8Z0UfoEcpF/lopUcB0aL6KOnC1TFBy0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFDgTduXZgqqLK45pXew7+Np7zUSRw3u6AV/Zl3JOrN
 kgn7f7m2FHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBE8jcxMvRZpb64O3VH7K7c
 RS8SVwlmrc/52niOqzotpkjpybkwVS5Ghna1hInz8wtFfruwKnTOmR59ND5DalI4036G5Q8Lo88
 2swEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 224832000B
X-Stat-Signature: 5ffq8khgmb64ab531ppf6xhb77pat46p
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796391009-94205
X-HE-Meta: U2FsdGVkX18Quk6TZsGSgX13GdNhaxLauGzJcW5AMljjGxT7R7l8xFfV4Cak4kQ5jmSRSarRLJoZ1hgVXEbha9h4fW/2dWeaAcHSFkBhxwKNcAygrnzxgrNj7RR0wX3ySTm0Gd4VCwkOMS44f8r9jV1sY3ZlvQzi04DEPrWfW00dmQz1EFf5EMTxJlPoYEMyHIKwUqqUUdRJ/9sJEWdw/TK7zIa2bu2yfO33/MrAQd7ZcwWfTZ/ZIQ50F7UHjyOpxjTamSL1/2JkCiNBocKUp7EqfSIJ8MoN3+TYUCjKXqVCwIda+eQOiQlNl1T3av3sM6cL37HtVbcW1JpDRlStl24gD0/H32V8shnF2Qm1Ke6QKWImXTqtWVQQ0bPZ4jgzpfoBYqihnGkJjt+/XkNAW4zV5V7N4oeRnNOwp1SNcuHjdNlLjRNkBftH83x1CsRTV5VPIMhPsfWg4knOn0NMNpttSdMz99MIFPaQgZA3RSnI77D4Hj/zYZ56bqsWHQGwppPyEJEnAXZTbfry30VTEqooASgU7jM6vtqxua4WZLf3PyhDsGOLoOAP7ABWtMRZyxC5jVPVhYCmIS8fLNJTT2fSIFUBhZ0P3nZmyJotl6Z3L7r4gnGM5ep0TP9lAkCfJ2ip8OM11U5Z0zFagrPlDkylb518YCniOd/2Bkma8e6GZp5VHxcUawHJXnUDHR7Y5w2YErZM1UUwN7AF8ebHfNS9BCiK4JMWkABQzPRPBnLsHhsW+z71T/5Sf3pcP3197Gg1ifMTJKKbafcdukM0m0mpVyl81+Y2+4OUBxg3p5B11gljKV3y3tJN+EGETfuohnAluMzCnOGKyit+gAD/66W5Xj/gocSl9+yvyxWS9evcfMEKrMxoWwnr/Ecbd/ZxhHrkep/8Ip6EOLZoUgrSGjMmmPEyeyoIrzMC1+sXQDisZZ4PLo8mbIW5u1RKfL+u4hTIOOHIAS5qjJvz3uI
 aL5zk0mm
 sA+8EIp8HKwHryQX+RFI62C2gnKAmoqTtMODGtiWa/RKe2wygtQn2wDLRKsGotn+hcXEDDnrwE8gYaTDQ0d5qq34Jh1AdqLRYVwqVH1tC1CwifhzSX5HpJSZc/BwROi0kCRlTzJaPjKAJArPWnqsDowTet6Po59Nb6bbpEj7GzYz7EOUtRBvJz1Tms6kOnCHmUiYHgOifEr63Cek6Fpo1NwtqLDHQyEWT0LR84M/2SAzUukqQUN+nIBki5jDOVJeTs6pA61978Q/H4K6EbvTlH0OEdKqmtCI+cC026mT6HVphu23tIZO0NBtwuanPpJs9PAk+Ou5EUj4eS4kkg/E8NSs4L4rqHWZmh+STM2uTH7TTXfqhN61x+7hFCiejZVYmbwvJuW9UHAjJuYAgKAsafZSoxyKvJou48fAFNwRlo4eEkgNvwFCCIJcF1f+5ODt3FCafLMtqaXMzNi7KSh6wEJtdJC3DuKMvFSCMgsCbm/RVzT14P1aIK3WXR5/PwhVAc85fSwoID585LzEAjYfUGqI0i0f6lWRhkzpQDAQKezZ1gLVlHjZPmjzTwB6KKqD8k1M5SResfgRYptJcrTKPrY96aWs+KcwrVFTsNYTdB3ntBNGt96NF7M7/oUviY1PmSc+aPwbW7UhC1bXrVBbzTYHu8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NUMA balancing remembers the lower PID bits of the task that last triggered
a NUMA hinting fault on a folio alongside the CPU.

Since 2013 through commit 8c8a743c5087 ("sched/numa: Use {cpu, pid} to
create task groups for shared faults"), we reset that folio information
when reusing a folio during a write fault.

That can result in some suboptimal behavior especially for anon folios:

  (a) NUMA balancing records the task+CPU and decides to migrate the folio.

  (b) Migration code maps the folio R/O, and on next write access we
      reset that information.

  (c) The next NUMA hinting fault then looks like a first access,
      so a single access from another node can be enough to trigger the
      NUMA balancing migration machinery again.

As Simon Inizan reports, that can result in some unexpected folio
migration back and forth between NUMA nodes for some workloads.

The original reasoning why we added that NUMA-hinting information reset was
that the folio might now belong to an unrelated task. For example, after
fork() a child might reuse an anonymous folio that its parent last
accessed, and we don't want to group both tasks.

However, since commit dabe1d992414 ("sched/numa: Be more careful about
joining numa groups"), task_numa_group() only groups tasks that share the
MM or that share the folio through a MAP_SHARED mapping, so a stale cpupid
can no longer group tasks that merely shared an anonymous folio after
fork().

The child's first NUMA hinting fault might still see the stale information,
such that we treat it as a shared fault and delay migration until a later
fault. CoW-reuse in the child is less common, so it shouldn't move the
needle. If we ever care, we could decide based on whether we likely saw
fork() before, because then we have to set PageAnonExclusive again.

Further:

  (1) do_huge_pmd_wp_page() doesn't reset that metadata, so our handling
      is inconsistent.
  (2) there are other valid cases where we run into wp_page_reuse()
      without ever involving fork(), where that information is still
      perfectly fine.
  (3) In the context of pte-mapped THPs where we reuse individual pages,
      it doesn't quite make sense.

So let's just stop resetting that information in wp_page_reuse().

Note that task_numa_group() will now also see accesses from different
tasks that we previously treated as private first accesses, which is how
it is supposed to work.

While at it, convert the VM_BUG_ON() to a VM_WARN_ON_ONCE().

Cc: Simon Inizan <simon.inizan@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Hi,

this was reported internally; I don't really consider it a BUG, so
no Fixes.

This resolves the issue with repeated migration back and forth that
Simon was seeing.

I don't really know which benchmarks to run where we could see a
regression through this change. Migration might now be delayed until a
later NUMA hinting fault when a child reuses a folio after fork(), but I
don't expect that to matter in practice.

I'd assume most performance-sensitive workloads will use plenty of
PMD-mapped THPs where the behavior was always like that.

So in the end this just makes the handling consistent.
---
 mm/memory.c | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index b794444db449f..c53950d01e3e6 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3988,17 +3988,8 @@ static inline void wp_page_reuse(struct vm_fault *vmf, struct folio *folio)
 
 	VM_BUG_ON(!(vmf->flags & FAULT_FLAG_WRITE));
 	VM_WARN_ON(is_zero_pfn(pte_pfn(vmf->orig_pte)));
-
-	if (folio) {
-		VM_BUG_ON(folio_test_anon(folio) &&
-			  !PageAnonExclusive(vmf->page));
-		/*
-		 * Clear the folio's cpupid information as the existing
-		 * information potentially belongs to a now completely
-		 * unrelated process.
-		 */
-		folio_xchg_last_cpupid(folio, (1 << LAST_CPUPID_SHIFT) - 1);
-	}
+	VM_WARN_ON_ONCE(folio && folio_test_anon(folio) &&
+			!PageAnonExclusive(vmf->page));
 
 	flush_cache_page(vma, vmf->address, pte_pfn(vmf->orig_pte));
 	entry = pte_mkyoung(vmf->orig_pte);

---
base-commit: c03465593e556e594b4efb1f6cb26565f11dc8b8
change-id: 20261203-wp_reuse_cpupid-ae4ab99920c8

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


