Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F7E8606A327
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCEzsP9o
Received: by kanga.kvack.org (Postfix)
	id 166176B05B3; Wed, 16 Dec 2026 05:30:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 116D96B05B5; Wed, 16 Dec 2026 05:30:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 005676B05B6; Wed, 16 Dec 2026 05:30:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C6A886B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:30:43 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C9EBD40F5D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:30:42 +0000 (UTC)
X-FDA: 85549477524.26.03C15F4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 087F5A0019
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:30:40 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BCEzsP9o;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797417041;
	b=LVvAkkfmH3k5LNudZLk7Wp9lXJmRswNWOp3lBxOm7/XPGXgLOiFeqnrpjOIK7jnw63U5kH
	plE77gYbvX1PhQ3JvV6jstL1QSU5jmv6AbrGbJWlmzCFwlyGFfspqv/FY8QiAGxt5i+Hix
	KKY69Hpo1lgs4KjVhTvhFyIeGdAbHgk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797417041;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xs/WTOPh/zYY1A01xJ7zvY/WaTTIEho5v5d8c7YxwqA=;
	b=uP7W1ipWLyL3cwvunsqswfbTOpr966bfPGKemMdMCVALxF84E9YUJfddBFt59ob+UI+76q
	RGetu/BjdDiINa5JYuaBIzrA9BSps+nupaVCkkdRNMTGy6FAP/iozNBa+G+PcYCvYV2i6c
	4nNh+8ly1f8wUFQVV7x0sjuHBcHbVbI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BCEzsP9o;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3FF9C436B4;
	Wed, 16 Dec 2026 10:30:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 706671F00936;
	Wed, 16 Dec 2026 10:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417040;
	bh=xs/WTOPh/zYY1A01xJ7zvY/WaTTIEho5v5d8c7YxwqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BCEzsP9oA/xNfn4hv3U9ItxLXhZpo9siEnX2IhTD6jDIODIEKfyBEN930pBG3zEnW
	 Rlxp1WdJGydqE9XIuqDMbAp17rqunw6pFVyxgkjyr2ffKSj4+OZCv4qdqGoT8f/IV/
	 jpRrqi0XMBqTAmtvSV01KPPhgo1Cy5ZHG5temdFOjMsp/BPOtMJBacpQW25HXetEJX
	 +/+xXx2pWOBLxO3ckCu1nDEOyPIJ/Waq4px96fTsPI99ozjhXa5nhVGjcXprcfpN3B
	 Nm7ESyO2UMSQYQl1zme+HKDn8JW3yiMD0KvoHe4N2Q04un4Sw9rMAw9KR1IR9BD8dH
	 LEmyNHVeqjvvg==
Message-ID: <sashiko-outbox-272752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] mm/khugepaged: fix loss of mlock in
 collapse_file()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lance Yang" <lance.yang@linux.dev>, ziy@nvidia.com, david@kernel.org
Cc: hughd@google.com, kas@kernel.org, baolin.wang@linux.alibaba.com, liam@infradead.org, nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, usama.arif@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, oleg@redhat.com, songliubraving@fb.com, hannes@cmpxchg.org
In-Reply-To: <20261215102955.60951-2-lance.yang@linux.dev>
References: <20261215102955.60951-1-lance.yang@linux.dev>
 <20261215102955.60951-2-lance.yang@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:30:39 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 087F5A0019
X-Rspam-User:
X-Stat-Signature: 1th5w38i31wgphbazzoea7u18n6i8nu9
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797417040-988852
X-HE-Meta: U2FsdGVkX1/sZJ6oeZ10GvSYarETJQVuXrXpxM9ghEhg+cA0G4KaUkUzcMEeK1I5rR2klnFJq7novNfvRjeGHvVHAND1FdwUiXWt0+i3ThgcOEp6XXmcItBi+WUQRi/aYYJHERMNyySj26oOS7qVHvyD9Zt/0xfOCGAl8GUADoDrq50HtX/g4BRHMmqDh+TlS6XibVyjajBkP1+FDMEcj+X0DnGi9TNazIc9OgGD9uvk3c9nUwRk7A8uIvghnafYQOPsPh4vvr97a+0E+MNGdeNscqlrQxGENRspnkZHdlbNhF47P8LeeQxUA7fVbFaeWc5ZigQO2o5GHs5l9II5cWIp7RxN6EUA6viy8aPU5+GAxtsETdkMpnG1t3wGOboa2lZsgnPkBgfonaHVzhJ472fYj0lk4hu4Gv6yBv6cplBj3qleQk1JP2V8ZPBs3mgEaATDMiUTKZeb4pLiLcp9IzEZELSH7BT9ZU6WbKWrcQBZfpV4OBcxR8FWwk4pIqfZQaV8wqhspQ0jFQXig6ZvYdVL+XW8P11GBsilAdT34oOUGThTXKWnF3E+dx/boVHL35y2KEQCpBxo7oNcd+amSAtG/22FSlM0QRM+3sIbsuP5xfSOExiujypTvrexUpZXOhiJJMfXyMMzhP5btvJfZR7IoShabjNNYyyJAEDE9iilczhpIUzgcT33UTUoa/HrOJKEv8IUmTcNUxtI4ttJjO8HksOp6FOI/iVwn6Qwe5/acYY2jFBMuXcwNcECDfA1juTgFYR//ZZM22EIyTfAT5iDbXs7hhvXIv7uk+7NGA7c4sJAC4O+1iV7LKweyBvzE23ZX9bS5Kh9gygMnD+shAfifRHqdktlqLdgJKfilXO9Whg/7bYsvxmYP+qAng9zlnjOAjvEWHZ4OfyQuEVp9vaxIFhQ55T8agRfOEaskYAO0TrtYDPOnj5A9g0TA9K2SymJGzOooMQhe/hlj6K
 LkBx08Se
 4jer1gM43d7cXyXVzTEd3srSrbZsWgJ1yI6VX5ICWiKVpHbODCardXAaBW+VBJA5EQIvA5CpRtOSpdVs88OIUCj0bTL2FfVjrklF79LfJBLO7MoTHvzuBu7V9wF/QAAyLlw5zstp5YTDONRdrDo5sRlndRgd3xla7pRm5N2KynMIyYoH4E0LkQXBZK5qi0Y0ZMdkbEwgJ6zDQZoQO8myeefdDh6glz8cDB5x2SBqaXOFJIQIoUe7i4PE0fYLH8400DGJCJXyiOHErM89bZnsjrh31c8M8s3OVlRgKY54+lmg+I+uIF8XwwcZq82l4YBBaaaEqsTq5JG8C0jgankuHGKVvX2yrORRapL0iGEgF5Q6sfqWW5YU6+EpxUigwUKxOprdfbt8uk4XGXb3NuM7pXkDmARNgkH0zWvRwPC/bC3V9R0KwKYLkrBxgiI5wcyfDptPE6DfTrHU80kO5iOtmFQ1cokOjwildQq/ctW6idhN24ZVKI93hGRVPuhP7N2Rrac3dc05H7zXtHbgtgfXVzzHnvGmZXGOZXYtGn2MKbZpvykUxngyIVKW9jFCcrmHuif6bKmmVR+RB93SysMc1i8i6qc8gIghHV6n0bzT1uLlA/aVLCdHAIUMLYXiUuWNc3ZJ1l0zZU0QFSpna+6Ipbi0GGAZlj9VAyhoWIHCGd0GJutnEEfBCdT5zwmg72Um8G9VbTmFPpFDBL6tj7dXqKeO9QNnP8cMKK0XejALmo9gC2wd3LUhwP8Ja37Py7/XHmWkms9Oniq6rkw4RyMkGd1ISIOGs+XqQUQRBJcDNlxVzW6E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] mm: collapse_file() overcounts mlock_count via undrained
  mlock_fbatch
- [Medium] mm/khugepaged: collapse_file() breaks mlocked MADV_COLLAPSE
  and returns EAGAIN
- [Medium] mm/khugepaged: repeated doomed THP allocs and TLB shootdowns
  on mlocked files
--

commit be819e0a2a56390cd0790fc1e6fb2a24cb254283
Author: Lance Yang <lance.yang@linux.dev>

mm/khugepaged: fix loss of mlock in collapse_file()

This commit drops TTU_IGNORE_MLOCK from try_to_unmap() in collapse_file()
so PTEs in mlocked VMAs stay mapped and the subsequent folio_ref_count()
check aborts the collapse.

> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 9826d5c8de849..278ae2ce2b5a7 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -2420,8 +2420,7 @@ static enum scan_result collapse_file(struct mm_str=
uct *mm, unsigned long addr,
>  		}
> =20
>  		if (folio_mapped(folio))
> -			try_to_unmap(folio,
> -					TTU_IGNORE_MLOCK | TTU_BATCH_FLUSH);
> +			try_to_unmap(folio, TTU_BATCH_FLUSH);
> =20
>  		xas_lock_irq(&xas);
> =20

[Severity: Critical]
Can dropping TTU_IGNORE_MLOCK here overcount folio->mlock_count and
permanently strand unmapped folios on LRU_UNEVICTABLE?

When try_to_unmap_one() hits an mlocked VMA without TTU_IGNORE_MLOCK, it
calls mlock_vma_folio() on the LRU-isolated order-0 folio, queuing
mlock_lru(folio) on the per-CPU mlock_fbatch without draining it.  On
SCAN_PAGE_COUNT, collapse_file() puts back the folio and pagelist.

If 30 or more prior folios are put back, cpu_fbatches.lru_add fills and
flushes via lru_add(), resetting folio->mlock_count to 0 and restoring
PG_lru while mlock_lru(folio) is still pending in mlock_fbatch.  Two
concurrent MADV_COLLAPSE threads can then both queue mlock_lru():

CPU0                              CPU1
collapse_file()
  isolate F_0..F_29, F_30
  try_to_unmap(F_30, ...)
    mlock_vma_folio(F_30, vma)
      [queues mlock_lru(F_30)]
  abort SCAN_PAGE_COUNT
  folio_putback_lru(F_30, F_0..29)
    lru_add() -> mlock_count =3D 0,
                 PG_lru =3D 1
                                  collapse_file()
                                    isolate F_0..F_29, F_30
                                    try_to_unmap(F_30, ...)
                                      mlock_vma_folio(F_30, vma)
                                        [queues mlock_lru(F_30)]
                                    abort SCAN_PAGE_COUNT
                                    folio_putback_lru(F_30, F_0..29)
                                      lru_add() -> mlock_count =3D 0,
                                                   PG_lru =3D 1
drain mlock_fbatch
  __mlock_folio(F_30)
    mlock_count =3D 1
                                  drain mlock_fbatch
                                    __mlock_folio(F_30)
                                      mlock_count =3D 2  <-- overcounted

When the single mlocked VMA is later munlocked or unmapped, mm->locked_vm
drops to 0 while __munlock_folio() decrements mlock_count from 2 to 1 and
returns early, leaving F_30 unmapped on LRU_UNEVICTABLE with PG_mlocked
set and NR_MLOCK leaked.

An unprivileged user with a 4KB RLIMIT_MEMLOCK quota can repeat this to
pin arbitrary file or shmem pages in RAM.  Skipping unevictable folios
before try_to_unmap() as shrink_folio_list() does, or calling
mlock_drain_local() before folio_putback_lru(), would avoid this.

[Severity: Medium]
Does unconditionally dropping TTU_IGNORE_MLOCK regress MADV_COLLAPSE on a
caller's own mlocked file or shmem VMA, and return -EAGAIN for a permanent
failure?

Previously, MADV_COLLAPSE on an exclusively mapped mlocked VMA succeeded
because collapse_pmd() -> try_collapse_pte_mapped_thp() installed the PMD
and re-mlocked new_folio via do_set_pmd() -> folio_add_file_rmap_pmd().
Now try_to_unmap() skips the caller's VMA and aborts with SCAN_PAGE_COUNT.

madvise_collapse_errno() maps SCAN_PAGE_COUNT to -EAGAIN, misleading
callers that retry on temporary failures, and madvise_collapse() keeps
looping over every PMD in the range, allocating and rolling back a 2MB
folio each time.

This regression for single-process MADV_COLLAPSE is also undisclosed in
the commit message, and any single process mlocking a shared file
permanently blocks 2MB THP collapse for all other processes sharing it.

[Severity: Medium]
Will khugepaged repeatedly allocate 2MB folios and trigger TLB shootdowns
on every scan cycle for files with an mlocked VMA?

Neither collapse_possible_orders() nor collapse_scan_file() checks
VMA_LOCKED_MASK or folio_test_mlocked(), so mlocked ranges pass scanning
and re-enter collapse_file() on every pass.

Each doomed attempt allocates and charges a 2MB folio via
alloc_charge_folio(), unmaps preceding non-mlocked folios and non-mlocked
sharer VMAs walked earlier in mapping->i_mmap, flushes TLBs via
try_to_unmap_flush(), and rolls back.

Non-mlocked processes sharing a library or tmpfs file with a single
mlocked VMA then incur recurring PTE teardowns, cross-CPU TLB shootdowns,
and minor faults on every scan.  Filtering out mlocked VMAs or folios in
collapse_scan_file() would avoid this churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215102955.6095=
1-1-lance.yang@linux.dev?part=3D1

