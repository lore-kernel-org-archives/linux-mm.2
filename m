Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0A72606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EtjGQxMq
Received: by kanga.kvack.org (Postfix)
	id A43D66B05B1; Fri,  4 Dec 2026 23:36:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CD0D6B05B2; Fri,  4 Dec 2026 23:36:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 894C96B05B4; Fri,  4 Dec 2026 23:36:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1A3756B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:36:04 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A68EFA7FB7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:36:03 +0000 (UTC)
X-FDA: 85508667006.17.6F6649E
Received: from mta1.migadu.com (out-27.mta1.migadu.com [95.215.58.27])
	by imf08.hostedemail.com (Postfix) with ESMTP id 75DE816000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:36:01 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EtjGQxMq;
	spf=pass (imf08.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.27 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796445362;
	b=lbpm7ldEH99OBHobqfon2yMhYGjHW/mquTLmIbxw44xlYbGrOHUO9dvTks7MVytwNdU1UL
	sJYEOs3ukN9yFvPhxb1OnfQ/bUhl462bzarFGQDbZ0BPKR5z8webSnDw24j9b4cB/SUabp
	erq7b/Sdv3BEAoT7WDfWjjxDE8q8uz4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796445362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dYV3h9HHsK9UGIcWg4QdyEEorogiCdmIzPrEl3ttXoc=;
	b=H8bfpIpescHddbijnxZwpDNVAxh/IVRmV5+tqbc8etmDxNHlJSVnHYZf4q08/jecu722fN
	YZJu7uutsN0VEGiyXGnKS7Uaf6t5IdtQpmaeQnpOW6Xs12XYOwMlgeRLyFy9EnRgLnrvxj
	TrA3HNVjt4mYUode1h4lP6cyFPufKfA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EtjGQxMq;
	spf=pass (imf08.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.27 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ugB3km0OOltmPBH0IXOEPQvKKD6osu0Fh99kF445nPc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796445358; v=1; x=1797050158;
 b=EtjGQxMqLh3MLCTvIoK+J77QQHvKqvbbbZ0j7x2fS/3RzcBVzfCJvZdM4LQHJuO14oly5/WD
 fmIbZW1liykKu3c195svHQhL7qP7GB8WzGATsiIz/YAAxgwYHtCwzR6C6SrH3RkJrshSwmvncrX
 rVtL9MZx84FT5I3niPHaDERg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 47a5f27fbc0792b6;
	Sat, 05 Dec 2026 04:35:56 +0000
X-Mizu-Trace-ID: 47a5f27fbc0792b6
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: ziy@nvidia.com
Cc: david@kernel.org,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	vbabka@kernel.org,
	harry@kernel.org,
	jannh@google.com,
	kylebot@openai.com,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	jgg@ziepe.ca
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during lazyfree reclaim
Date: Sat,  5 Dec 2026 12:35:47 +0800
Message-ID: <20261205043547.70919-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ywjfxezwcgk1truw6jzp6u44f3tqrxi1
X-Rspam-User:
X-Rspamd-Queue-Id: 75DE816000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796445361-768382
X-HE-Meta: U2FsdGVkX1+TioTex+JJsnRQR2T8TixzzGkJ2TfXP8lg4cJqyLzyPdhsDOzFeGLeN0QfApuI17I5SmGHd49m2SO94BGP9jcaVE9ed8uVkwgMUc8R0Ir+SoHEuwY+BCrv6nDxpxPf6IyLun4pff3gp3F/ynRC3QOxlvV3kiLneO/aiian6f5eG4PVqh7zFoT9XtaVFNBSj/1jq2DQQkOelTphwht7gb645IuVouue3ij+9ScXvEl6Qg9rnmKqqSiUoaySWsqGJLR8YaeAspLuG6GY/Y6KuF1AjzCEz2Gg5m5VEQ2oJbxJ4R7IaOsbeEMFqsH5OvXHU1MtGdcnQc+c+DxPkJ2mUwolCNeOQ6tlDrijzg6jrnFJUEvnOAApgIoZ2FXQyYiO5akDplnSc4y5dfi5vMwhpGd4Pmd2f74JT6Jj3oWiLYwldFuiopQEpZYwedBzsRRWjW1UeI6TINmte+EiDG1jM3t7sDwF1GELgUP4i3rwCkIXxdw1io+gbAmehJVxkLBMA7sDInGfmd2u9eT9sMZ8ce5DmiOSiX47EWgb+lHJmpjTCjd35obtRwh65TEV7ot4pUpowcJHVZxM9Q5F7GN/GXCJ7QStIpRFvzeMzKKQyfV7ZLE0Bp+0Fo2TXXNkF5d9OW5QIx0XlRtZRYnhY8eXr2cUVrPc5rdhwbbU9jJ5lRwAT59f0YLankFAXXxYF6QuPJHc3fPFErvQsNSjEhPpQGm4vpvNxON0alzhtHfw1U0Jfo3o77zqGeeJKYwPA1JO1uWh6pjREIFXOneKBSLm+Ae263R/nsNA88JsyFVdje+QQVBUNH1cIklpX909JQOxvaDzznCoyH9dbyxcEHjHTd5FCEc5a+PUuQdiJrUXldSloTdVF6u87sRHKFfy4rZKvlR16vrAyULQHMHnc5EXg9LhLqFg/fJUscUTzFPieXVlgVZat7b9cyb84pd19Cl3Kl5pDbz8Gh3
 bcpN9OWd
 ubhhM74fAb9/zxAPZFUuPbcmIQPuzw2Pep7Om1vK5/rzN7xbHR7kLggKbMvDivAfW+bnCCu3gn99AdZLOh+JH9JN/pNsrbVZn0z403DzJjGF+qDF3E6nktuFLBZUHyAW0d856wzjHVdZA9VSdqEk/YBvLb98+6lhtMhsggsfZikRvViHeCLtwZiUJMAbnLxLBpFClFk8Vgp8y4kHkAQMf8FQ8VC+TjaUAx0VIl7L+q/reyj2ispl5olHOHRzReNunk52NkBzdDk9/KOZyDpHxDM2CLaXPMsjWGh0drreHOcEmSSs17KUGpxpZ5sHbovPC/xAxCTRkV8GuGqVfK6/6LnL1WbwdFi7uSvMGe43nLqQYnjcXpsoneKXYQ7pP+1qzuzMvvqhrGG9Isw/NB4Z6+D8gskEgiTRCXHzJGm52TrhFP9J9FnsIElKCg2XqHma3HUner7J9lxK072wrpJNMfBPfXXsTMu3/7v8IbWfycX3DyiOGRCXpUUQkSsDbflLFvNb14qgogmPBcTzfm6s4OXnH/fF6Edoneq4BKwfCnCKTmQw9o2W5Yo+BCA5IWiJc+BvR+BoaG5D/LQ951QyGTyu3l4EOQuS9vM+xxFvIKn+lrEv+44rB/6LfKmqq7KN/4sJ/4JVdcfrwWmOf+I/ALcuPWcWm0qoy+c0MMZeAm7h7Uwwq9dpU2epfFYBmoqLKgM7t1EQnh1cLPaO7/Sv6iWZ4Hx7EsSCS+MXO7NRhfMs/yoQK2jdGfLcWxQ2KlmZxziT20F9MTSY+YIJ6VeK4fnol0BaWqv1r4JDOOh8+uS8LDhxXIUeWX/INdj+nNwF0cUT0wA8nRqgEsTwim1reTO8bDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, Dec 03, 2026 at 11:17:55PM -0500, Zi Yan wrote:
>From: Kyle Zeng <kylebot@openai.com>
>
>__discard_anon_folio_pmd_locked() clears and flushes a huge PMD before
>checking whether the folio can be discarded. If the folio was redirtied
>or has unexpected references, it restores the original PMD. Reclaim holds
>the PMD lock and the anon_vma read lock, but not the owning mmap_lock.
>
>Both zap_pmd_range() and mremap's get_old_pmd() can skip a none PMD
>without taking its lock. A concurrent munmap() or whole-VMA
>MREMAP_DONTUNMAP can therefore miss the PMD and later unlink the source
>VMA from its anon_vma, leaving a restored mapping behind. The anon_vma
>write lock taken by unlink_anon_vmas() waits for reclaim to finish, but
>does not repeat the skipped page-table walk. Once the remaining VMA
>links are removed, the folio's positive mapcount no longer guarantees a
>live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an
>unprivileged user reproduces a KASAN use-after-free in
>folio_lock_anon_vma_read().
>
>Use pmdp_invalidate() to keep a recognizable, non-none huge PMD while
>the discard can still fail. Concurrent unmap and move operations then
>have to synchronize on the PMD lock instead of skipping the mapping.
>Clear the invalidated PMD only after the dirty and reference checks have
>succeeded, before removing the rmap and withdrawing the deposited page
>table. The full invalidation retains the TLB flush required for the
>dirty and GUP-fast checks.
>
>Signed-off-by: Kyle Zeng <kylebot@openai.com>
>Signed-off-by: Zi Yan <ziy@nvidia.com>
>To: Andrew Morton <akpm@linux-foundation.org>
>To: David Hildenbrand <david@kernel.org>
>To: Lance Yang <lance.yang@linux.dev>
>Cc: Zi Yan <ziy@nvidia.com>
>Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>Cc: "Liam R. Howlett" <liam@infradead.org>
>Cc: Nico Pache <nico.pache@linux.dev>
>Cc: Ryan Roberts <ryan.roberts@arm.com>
>Cc: Dev Jain <dev.jain@arm.com>
>Cc: Barry Song <baohua@kernel.org>
>Cc: Usama Arif <usama.arif@linux.dev>
>Cc: Kiryl Shutsemau <kas@kernel.org>
>Cc: Jason Gunthorpe <jgg@nvidia.com>
>Cc: John Hubbard <jhubbard@nvidia.com>
>Cc: Peter Xu <peterx@redhat.com>
>Cc: linux-mm@kvack.org
>Cc: linux-kernel@vger.kernel.org
>---
> mm/huge_memory.c | 5 +++--
> 1 file changed, 3 insertions(+), 2 deletions(-)
>
>diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>index 716bcf6873656..72322bb86ff4f 100644
>--- a/mm/huge_memory.c
>+++ b/mm/huge_memory.c
>@@ -3660,11 +3660,11 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
> 		return false;
> 	}
> 
>-	orig_pmd = pmdp_huge_clear_flush(vma, addr, pmdp);
>+	orig_pmd = pmdp_invalidate(vma, addr, pmdp);
> 
> 	/*
> 	 * Syncing against concurrent GUP-fast:
>-	 * - clear PMD; barrier; read refcount
>+	 * - invalidate PMD; barrier; read refcount
> 	 * - inc refcount; barrier; read PMD
> 	 */
> 	smp_mb();
>@@ -3699,6 +3699,7 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
> 		return false;
> 	}
> 
>+	pmdp_huge_get_and_clear(mm, addr, pmdp);

Right. Clearing the PMD while we could still bail out was kinda asking for
trouble without mmap_lock (that one's on me ...) ;) Thanks!

I would assume the arch issues Sashiko flagged [1] aren't hard to fix :P

Invalidate first, then clear once we're sure. That's how it should work
anyway.

[1] https://lore.kernel.org/all/sashiko-outbox-251076@kernel.org/

Reviewed-by: Lance Yang <lance.yang@linux.dev>

