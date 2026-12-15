Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD3A2606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UJbUXSYw
Received: by kanga.kvack.org (Postfix)
	id C6DA46B05CA; Mon, 14 Dec 2026 20:34:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C43A36B05CB; Mon, 14 Dec 2026 20:34:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B52086B05CC; Mon, 14 Dec 2026 20:34:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8B0B36B05CA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:34:39 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0F8FE1205E1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:34:39 +0000 (UTC)
X-FDA: 85544497878.25.F7A5961
Received: from mta0.migadu.com (out-210.mta0.migadu.com [91.218.175.210])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8A0F540007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:34:35 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UJbUXSYw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.210 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797298476;
	b=Z8EaTX3f1DyN5+aZSA0gdJO7S8ZCThtDDGOC3qeLhyTLfsUjnl3IRuwUq0zdm/iALOAlo8
	5p1DMn6rHwfpKOeX8YLHFx/vQkxAWaIYaibObuNKSPkPurKQCrOingLDyCJ5N94JllLC9w
	AURXzWbaAMU2Njv65SJC89X3oZbF6Gw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797298476;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ApGTgUxJECBKy/98mtxrxEWKBK0QqXwejriZti1a5lA=;
	b=36P750itzr7ls25bYNnQ0d59b4Y9yp5J8aUopaopFGDs4NwHA9BQ9HY/sG4Io4LVi8XqCA
	pLjkKdrJ1K8N4dvgWyttkrJJNz2E6/kCYOYEl/eZHrlg1mDsYckUibNyaRPCMsnSmarMww
	93JJbf1GVvsoXZiEdkQlf0d6LF2Ztpc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UJbUXSYw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.210 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7C6Hd0MRdV5tr2A/N/VlTnKAnU+qsQQZUODOk1ZsItY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797298474; v=1; x=1797903274;
 b=UJbUXSYwCoW+4FtY2mgMKJkd8vVr4LT/wLMv06LQy7NVcxoRfZmiVW/a2uESho+Ota7Jn+9h
 PEKiH/BnEHZ76F4ALwM1efKI00/Tei2OfBXbyWRPj2fLhZ34lN+QePNTc8HBNnYnaLRqCUx/1bJ
 lg2VqXAj7LRWvDS3IAn+z68k=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 6fbc708bea84ee6a;
	Tue, 15 Dec 2026 01:34:34 +0000
X-Mizu-Trace-ID: 6fbc708bea84ee6a
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:34:20 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>, kernel-dev@igalia.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
Message-ID: <ayCZHK6C5jnW9yf9@fedora>
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
X-Stat-Signature: ee653gzajst48yhh4dj4yutdmtb4sqgk
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8A0F540007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797298475-610836
X-HE-Meta: U2FsdGVkX18bXdyDZcviVbShxmonucfNmU9PIwQGcjsOfHEinBIKfvDBgmBx035RXp5TIh9QPjZPdYgfUp5Z4QQUZe4Gjrpuqpc32cJMLbmz6oSe92qCZKbqUJrkL6RhFbWqnHk91uUSKRqfjVi55+/JfesG+oLbcHEoNO6E2EMqfMV1B/ka4O6eSHpsUlPc24U625rAaJ+YqzzUnZqebaqaam5B/KexwVX8C+PM+0zxHHZmge5vlh6tQLEQVgY1voCNNwWXueou8fT97UJTY8w2Ff4AtjNly+V6dDmzeZcuTFUWqSBE+BHjeEA61Hg39JdITommmRNJ95NGwk6s8TGdEvNnCwUyeUpgWWgo6m77PbleYNPSTmcGgrDbrSivKZ+GPbhy1iTsU5PXcEQWO40Ke7MOpxt7LPhZ9ghofYiZWm7aioUVJ6booOEXnjLqoYmHar9JhXcZkM3VpAeziIN0nqthUYwROooN5lhY5mV5nFLZ41d+5rn2faUzS7dDzIEnBi7hPMpeg2y3B5qkn0L/skJwb6KhR10GkZR3lWeKICG2gslwbhFBtPzPJKkXxrI0OGy45TRzubyEH96Fa+o53+CGOA/aq+XpO4pVhUiPHDAJG4fe/hIrmBL35B+jrDH2lwY7bYmr1jAtiyDSYPfulz3QXpLQjbzjQ/6d+HOZH4N3k2l1BWRdWNt+pEwQHcrPo8fnmmvwCxSxHrtyZYKeahkHFbt3zjuV3cJn+SzMN2rKqOHbHplbYEpeDNQRdgFWrcysSWzYgK9dFbMsAgCcfcoAs3wP7cOqquvNfgou6HuOnuFs5aKHQgIEUuYNjCok8PieoxXDrdxhuXebiiQEbhZFIuKzRLWLaCY8Aa4URmEd9tZ4P84JqiO0C+SbMURbeLX9alkovXAV42+LccpEzsh0vazM/sHw2s5nStoMPBACad8jqFp1MdVdh3+H5UR/uPcUBPUxut0NQXo
 iL1junuo
 oWp+smNKLYsNE7GbQ2kOkMl53xcOGTQyBpuGkBdMhO7WiWMBi7oCaVb2rriJk3GFWw7uhR7obwBhIDNioLNpKhd1qUkK9gEfd0GftkA42ZMkqgPtQCDIRLWORbHICAgyO9YSnxN7csQ+pEk1xAukoiOKBKaThx2Ia2i65eqWPUweVfZoWqZsfO16UkJFuHE5VYSZQRAliWinyuvVLDhqn/6ZMG4UikelmZQY4JzKkrpKIIBc4e+g2X8Z4ea8NgJP/z0L8/9R07vLx9TABFaFxHrGOU+P5tfnPrU+t0SNkfK9wZx3CyofDQem3kI5Q6dhl10axLMHyiFU8mGxjz3jzugjhkU2JmND0bqUABBgwNjb01LuP+7ozkY64EzlDROdNk//oNy7eMzdEIi1IjoxmVsrxvU3QDbUbwhkCDU1fzV4Zvy8cHv1IqCpAPpL+6z5mMEz5fizNljz6Dov6pW2kkZS5a2OUodHstRq8ZgfzeBUGdELKy7CiRUizo00z6bQ1JLEy6csGDDOWkQFCx34cJCF9Wkmr1RnnRO8ly8KzG1eIEUY1VHVvAmP04QtyweYp840TCEXf+JVhb3nrPy+47eB5zpjEeBKjL7av86ndn+v2igK4ZiUvAiExH2XbWuGyICXi98k7orbsQVnt0FL9hpT/cu3xPEfZd0JnPfk8S0zb0dBKygHdZ2e38R2kJYOZaMC0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 at 05:15pm, Thadeu Lima de Souza Cascardo wrote:
> On a 32-bit non-PAE x86 system, CONFIG_THP_SWAP is disabled and
> SWAPFILE_CLUSTER is less than HPAGE_PMD_NR. That means that attempting
> to swapin a huge page would try to allocate a swap cache folio larger
> than a cluster, which is not allowed.
> 
> That would trigger a WARNING like the one below and an unresolved fault
> that will loop until the process is killed.
> 
> [   51.828467] ------------[ cut here ]------------
> [   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
> [   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0x88/0x5c0, CPU#0: swap/49
> [   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #239 PREEMPTLAZY
> [   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
> [   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00  0
> [   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
> [   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
> [   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010206
> [   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
> [   51.832762] Call Trace:
> [   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
> [   51.832762]  swapin_sync+0x5b/0xc0
> [   51.832762]  do_swap_page+0x223/0x12f0
> [   51.832762]  ? madvise_do_behavior+0x190/0x4f0
> [   51.832762]  ? folio_add_lru_vma+0x2d/0x70
> [   51.832762]  handle_mm_fault+0x790/0x16c0
> [   51.832762]  exc_page_fault+0x35d/0x7b0
> [   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
> [   51.832762]  ? __common_interrupt+0x44/0xd0
> [   51.832762]  ? doublefault_shim+0x160/0x160
> [   51.832762]  handle_exception+0x12f/0x12f
> [   51.832762] EIP: 0x4f2278
> [   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe ff ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45  7
> [   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
> [   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
> [   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010286
> [   51.836781]  ? doublefault_shim+0x160/0x160
> [   51.836781] ---[ end trace 0000000000000000 ]---
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> 
> As large folio swapout on such systems will be split into 0-order
> folios, and those will rarely lead to aligned contiguous slots being
> used, such mTHP swapins will rarely happen. That means that checks for
> such alignments will also waste CPU time, so just not try to attempt
> such large swapins in those systems.
> 
> Running thp_swap_allocater_test shows no such large swapins happen. That
           ~~~~~~~~~~~~~~~~~~~~~ typo? 

[~]git grep thp_swap_allocator_test
tools/mm/.gitignore:thp_swap_allocator_test
tools/mm/Makefile:BUILD_TARGETS += thp_swap_allocator_test gup_bench
tools/mm/Makefile:      $(RM) page-types slabinfo page_owner_sort page_owner_filter thp_swap_allocator_test gup_bench
tools/mm/thp_swap_allocator_test.c: * thp_swap_allocator_test

> is due to the splitting of folios leading to a reverse order swapout of
> the 0-order folios. But even with that fixed, large order swapins rarely
> happen.
> 
> Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices")
> Cc: stable@vger.kernel.org
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> ---
> Changes in v2:
> - Do not defensively fall back in __swap_cache_alloc_folio.
> - Instead of masking orders to up to SWAPFILE_CLUSTER size, do not
>   support any large folio swapin on non-THP_SWAP platforms, as suggested
>   by Barry Song.
> - Link to v1: https://patch.msgid.link/20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com
> ---
>  mm/memory.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c..312d488d8214 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4903,6 +4903,9 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
>  	pte_t *pte;
>  	int order;
>  
> +	if (!IS_ENABLED(CONFIG_THP_SWAP))
> +		return 0;
> +

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  	/*
>  	 * If uffd is active for the vma we need per-page fault fidelity to
>  	 * maintain the uffd semantics.
> 
> ---
> base-commit: c27a2b8918178edbb28c3ae5ed0317f10ce80295
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
> change-id: 20261209-mthp_orders_below_swapfile_cluster-ed4650d73644
> 
> Best regards,
> --  
> Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> 

