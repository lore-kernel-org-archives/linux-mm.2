Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5AEF606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0Vc8nKLd
Received: by kanga.kvack.org (Postfix)
	id BD7846B0703; Thu, 10 Dec 2026 00:55:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B88696B0705; Thu, 10 Dec 2026 00:55:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9D7E6B0706; Thu, 10 Dec 2026 00:55:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 367786B0703
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:55:17 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C387980587
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:55:16 +0000 (UTC)
X-FDA: 85527010632.13.5D137C9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id EAD9310000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:55:14 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=0Vc8nKLd;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796882115;
	b=38C+I7ISiNR4PkEdjsOEYrp8rNVZ2KN+xpg/lFBIQOTJIGptfDoUfiRCLsRiw/OiyOAjKO
	N9TTy7CfZFk3M2+JGNTBiADdlyWfESXNyLK5c4UzkRogZOa+sdzm+ouYDeZoi9x0ykwj+P
	qgRA7R/osrGcrnIBpef1llYvgZlqhM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796882115;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7mxxjTYbIkdNgJWXh8mB9SpXq1aJRILTwI/BpQi+ark=;
	b=yK9v7VjI1ALUEtl84fISf3h7E0tcC7qRVVj/j4xOvxEgujweBrfHuTj3U+GSwT9ZAcFwy/
	SQeIzhciNuinHEKHzRkxx7mJAd3Mz4imZzOorUmJ/MXLJePZaTXzGeARQc8pb0fiHnWys8
	idK6/Mjdzi3I2YP9/bLIwGrtA0t9aQA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=0Vc8nKLd;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4CCA94351A;
	Thu, 10 Dec 2026 05:55:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8FE71F00936;
	Thu, 10 Dec 2026 05:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796882113;
	bh=7mxxjTYbIkdNgJWXh8mB9SpXq1aJRILTwI/BpQi+ark=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=0Vc8nKLdwzuqhANF/qTtcb0okxYepZv9t+zlfpeO2sIiVXhJERrBR1oap2SFBK1Io
	 XsLbG5Ns6bSiBL6jVJ0W9d6+DYkQX1zwu7T54i42LWGtlPg7Ie4qjJljCvXK0mGk2V
	 1Vk69VVIAiz7UkIsGyJLHT9mww93eIwO+TTQsZhw=
Date: Wed, 9 Dec 2026 21:55:12 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Muchun Song <muchun.song@linux.dev>, David
 Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down
 <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>,
 Michael Ellerman <mpe@ellerman.id.au>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
Message-Id: <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: EAD9310000C
X-Stat-Signature: tcd9pxqnuauikz5mn3ab4um61m7rke9i
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796882114-674965
X-HE-Meta: U2FsdGVkX1+32CvfvXGZknc3ZmFmHMCrXRTSGD9Z7e1tEdVk/IKLmNS/hGK4sqktIH6NfYA10cR1Xu8LQfL6lGYoO4ALNhKaVOT8ciodhA/mPgw0eZuvp2F74S93EFk/soqx1c9YHXdct2gcld/6Mu0Rz5SlUFefyokWmxvTW8xPWCNOKc5MyvkK3GBXy3nfOmlbqOS5gOcBAPpSsHTyYnCA9U5z/STCjRsBGrhGZt/e2YJnVvOTuQHBfXg9EzplJxx3Zcf6nP1NNkqU/2wTI3jkgxWccFWyDzL8wAHTTu5WSoDE87XHLTzkjWvhaEtVGKSPimiGT/R0BsCJLvrhQvVjFnhUxhcwa6U1VaLRaVf4aq3A1bgTwlnfvg6ZNXSRESilopnNHrPOczHdbY6KAFI2PqxANZeuyjT0G5MilgMPm4JvG0z2KgVZWjApzCLi1cT+np/oOqMTaZY8y4+rzXJjdZQ7tfE54dzi9p9TEuo6E0lZ2//zbY+OCvHlzivUw4zVTNLC2n1M3vfZF+1kSoYS7G2qA1Anp8gnQyDShZyY8QuoBQO4aMhWBkGxl0KRNd3ql3w14gGtFPcXUXO1EmXHKhCJgpZ3FnayA7BIsBV0oKx7/0QDVtgoC0HALHkqTruHPN8YtG9N9FGbosg+Mwz4fgAFVQApXDpgKVo4xsMDMVvu34qsXaYhFI2OsAvbpTecoqFQNU/nM4AUAsYeFwN320L+wUjbUZ63djGHpy2AcVRo9t19H2zo9uambq/m24QOxGryrONjhlyGFXDvbeYZMucAIiHOWcyhnx0AhkhRR8Xxv3RrQExZ/uCtLAYz+XqUX971eYNpPmDBHd6umBugfTPaJwT6FUleNbbFOgPcv8qaf80ToNCsHusVqq7WXwrrmvKhbU+yBQZ2CYGUKbB1q6RH6H0SdSImeTZ5LERpM7m82x4brrAOirZjuLqVpYyjjyIGfCyYYD/WYy+
 +iuFCBTO
 cD/EZy1x2Fsxz8R0vJ9dV6/55GTNM7i1RB4DxdarFkBBETtkxh+7bjlb584TDdIxMqYEAgA8xvfVdPlRSeTRfpmWqTGvXUVni7qglKFVYd13oufYYT2m0tshTx6UvNLCxpJaDp2YaTtCm1oBvR5kGggV+d4veEMbILThWdYOI0zZGUWOaGEBt9QGejGIa8FI8qPbLa9e8UX913jfvtJVXar5ogDQG+jkDW2RTNHXSsUw8X8IyGxPoMfKWP3UUtKHSbuQxdRwDAaX0sRz2TGDTe/uQpEAoV9jN7U1DIEGAI66D80eFmohoS5hiRccF9J2iPjDd8as3eaAO2OZbDcel5PuvzOE1yNsga8YVWXruVrXtG0BTOPBl4ZZnUFLfCDCFAW4MAaIVAF4Y30d83PVSNTAjiO4KchtcZaDYrH3tWTNgpm2cW5x9n6AzexN/XY3JvxAS2193xaCHNeArndwzQVajv+3xHX8jPQmLTsyzYa8VjMNftsZ7GHnAPj37tRqoefypHturu4BiLkIaBy4IsoapQLoIBTpOeIDcHqr9Rd4R26pZUBCe5g5Qp6TU2HIErzEh6u0XG31Ftp0mY99Hj7AMSNuzw3GmdHPovmASP74lktZd3Vdp5r0DZP1QAcMNlledL1QkcHadP6wB4+3Yej0UNA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song <songmuchun@bytedance.com> wrote:

> PowerPC radix currently uses a private HVO vmemmap population path because
> the generic path lacks several properties it requires. This duplicates the
> generic sparse-vmemmap page-table walk even though the HVO layout itself
> does not require architecture-specific handling.
> 
> First, PowerPC uses the regular page-table allocators for runtime vmemmap
> tables, while the generic path uses vmemmap_alloc_block() for intermediate
> tables, bypassing the normal page-table constructor and destructor
> lifecycle.
> 
> Second, with 64 KiB base pages, multiple sparsemem sections can share one
> vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
> the expected shared tail page.
> 
> Third, a PMD-sized vmemmap mapping can also span multiple sections. An
> HVO-capable section can therefore encounter an ordinary mapping created
> for a neighboring section. The generic path rejects it instead of reusing
> it and disabling HVO for the current section.
> 
> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
> ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
> for every PTE, while the generic vmemmap_pte_populate() did not. The
> generic path now calls flush_cache_vmap() after population, which is a
> ptesync on PowerPC, so the per-PTE ptesync can be removed.
> 
> This series removes these restrictions. Patches 1 and 2 address the first
> issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.

Tested, thanks.  tl;dr: I tried hard but couldn't break it.

: Tested on x86_64 under KVM and emulated powerpc64le (radix, 64K and
: 4K), base against base+series.  The [6/7] problem reproduces on the
: base: a 1G-aligned device DAX namespace under an existing vmemmap PMD
: gives the mm_init.c:600 warning, and in one layout O_DIRECT I/O on the
: device fails with ENOMEM.  The NULL deref oops didn't show.  With the
: series that is all gone.
: 
: Failing 10 of the 11 changed error paths unwound cleanly, populate and
: remove serialize on mem_hotplug_lock, and mode changes and 1G hugetlb
: boot pages are fine under KASAN, lockdep and DEBUG_VM.  No timing
: difference in bind/unbind, hugetlb free/alloc or namespace creation.

> Patch 6 is a standalone fix posted earlier but not yet merged:
> 
>   https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.com/

Someone merge that patch!

I kept on hitting oopses so I added your "dax/pmem: fix unaligned
compound devmap initialization" which fixed them up.  That patch is in
libnvdimm-for-next, presumably as a next-merge-window thing.


Fault-injecting allocations triggered a WARN splat which Claude fixed
like this:


From: Andrew Morton <akpm@linux-foundation.org>
Subject: powerpc/mm/radix: map only the requested vmemmap range with base pages
Date: Wed, 09 Dec 2026 20:37:14 -0800

On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
vmemmap allocation fail, and kept failing after the fsdax namespace was
destroyed:

  WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470

If the PMD_SIZE allocation for a vmemmap block fails,
radix__vmemmap_populate() falls back to base pages, starting from the
PMD-aligned address rather than start.  That maps vmemmap pages outside
the requested range.  A later hotplug overlapping that PMD finds PTEs
already present and hits the WARN.  The device DAX namespace then fails to
probe.  Skip addresses below start in the base page loop.

The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
population", which makes the left-over entries fatal.

Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Donet Tom <donettom@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>

 arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
 	pmd_t *pmd;
 	pte_t *pte;
 	unsigned long pfn = page_to_pfn((struct page *)start);
+	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);
 
 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
 		return vmemmap_populate_hugepages(start, end, node, NULL);
@@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
 		}
 base_mapping:
 		/*
+		 * Base pages below the requested range would map the
+		 * vmemmap of other sections and would never be freed.
+		 */
+		if (addr < base_start) {
+			next = base_start;
+			continue;
+		}
+		/*
 		 * Not able allocate higher order memory to back memmap
 		 * or we found a pointer to pte page. Allocate base page
 		 * size vmemmap
_


