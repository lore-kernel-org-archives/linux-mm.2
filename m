Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 946C4606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=IukCu/Mk
Received: by kanga.kvack.org (Postfix)
	id 8ABA86B05B6; Tue, 29 Dec 2026 11:59:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85B896B05B7; Tue, 29 Dec 2026 11:59:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 771B96B05B8; Tue, 29 Dec 2026 11:59:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0E88C6B05B6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:59:11 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EC634A8757
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:59:08 +0000 (UTC)
X-FDA: 85597630776.23.7AA6599
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	by imf08.hostedemail.com (Postfix) with ESMTP id 342CA160007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:59:06 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="IukCu/Mk";
	spf=pass (imf08.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798563547;
	b=ttPoo32PU5wZNuR7FQz1qLLy7+U9RmDsJLO2RLsOi9AxC8n84T+vRdz4/ZXkYsNvQYluAY
	pWDsarmmyMMt5TKKLoLWMIARHiPPmN11aB3v1jMGcrsc82o12H++DUB4tkpZrRbMqZ69oU
	lwtrE+fUM7tI8lu8snlwBajgvU3vfFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798563547;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kGBJxrnLxfok1XRJ/c3SIH2VygH6aLsXcobIBFzp0SM=;
	b=AncbG++1Tb3hi/SBF82hxjNCCLmck5f6meye37ocRHgcislyHOCKa/upL4hee7VCp17pbp
	PaJ/I1Wsa9LyifPFdQ3xRn2UwqxUcXcr9wdO78xXXJBJ7lhcGs5G0/8HrZfQgBtXEldVto
	KTf4nvKqa8hAfmzRd0xEbhTCto2av3k=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="IukCu/Mk";
	spf=pass (imf08.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798563541; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=kGBJxrnLxfok1XRJ/c3SIH2VygH6aLsXcobIBFzp0SM=;
 b=IukCu/MknSd782TqyJjPsewKWUF2FfVVtTWh1sNEITJfkZsHb2kKXJB/a5b7OTW6iZ+omU
 CbU8vgc1armurjmPBrLLpqNxHomfC7U5J+Hf8Tj4/0zoiHg3aIPSVIqN1mqn0Dor3vR3Ml
 pmdUA64u67YxXYxmU1UW/CRhnE6j5Z5SA5ZxVGbX1VOBInlDrIX5x2HTOTYaQhMpVnmdSm
 2Dhc64A2uKDqpfNDcWEDXrdZdu+Os2XmBo7G6at+yi5gsMRVe9Ev5CgW8nWypDmVe9SulT
 /M5NGlytlYc3MgaXPZejjCf0uBtiYLq35RLnFqI0pdTHMd2sRDdy0GO3mYewbw==
Date: Wed, 30 Dec 2026 00:57:35 +0800
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com>
In-Reply-To: <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com>
Content-Transfer-Encoding: 7bit
Cc: "Xiang Liu" <liuxiang.277@bytedance.com>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	"Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Message-Id: <20261229165735.1336595-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
To: "Barry Song" <baohua@kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b33e6d3+6712e2+kvack.org+liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
X-Stat-Signature: qac1kr64fincjqp6m93cuzs4xwbnk98a
X-Rspam-User:
X-Rspamd-Queue-Id: 342CA160007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798563546-272065
X-HE-Meta: U2FsdGVkX1+9fDibmkgHVwSjUSzSVurCeXmo/ie8HLH/KAPVWO2xKX5/7gppWMok7dfBozxl6+zIQouiyuNX5VNAJ7/1aXGNq+HcBR1samF+/J0YAwBNAMmQ4KUul+2z4hXe84Snt2P6o4RP6vyEntVx6BtnVj38rZKPkF5NvhzXasVt6PPOzOTTGpEYVC97Yvc1Gq5N2nYrxmTfOnV9hG3nzZ4K2uRJIZJd7nSide3LK1etBvH9hWnwLQs2NpkEFFarHsmCgxxUGrut/i7voJc7ONrcNA3obKOjJmCnST8TDIB7/NwKCuc3gFKrXwQp3Wrc+lV/0tE0516i3U7Dn6DXxSCwDGTzagu9naK72yi202qLUK+bzpokMQaI0f1WFmHaVctXBvnlx66Ym2/LVtHH3hEXRXARptDAoB7OnEcfvtTdqQtUPGzaFNcjnUxVMoHmguZ/TEFQn3NVaZ6aqLjCk4fxxrqHy2aG8owtRqPUq+ooEKrRNL/Aujot/iBJDOZOeSGqJQQjAW9OVaa03GTD+j/CqEN8ZcpXidh3W9ldSby6kb3Pd3m4pV78fESC8bJRZCAfXDVV1cnYoPmsRWwrF76Ol7LW9Oyi3T6XAA/RXDN00pm9pUfEf1y+xMCK84iUiqhICygm+3vX5+wm4vjyyQgRBQY53rVKnSurzP7bWiYaF7dw0I6SObIVncLzbUKpGOek/sAhlF6/1wqDvuicx2Z8d/LTrxuwpWDPjISRGGUDx4tA7fR/JAzbQbZ3yPcstbR+IbtACeezPqR0gPH5BebEhkYoMZxMBeAEB99kB0PHlUG4YfV6gs6JPGaUF0av3p8DaZqZ0NDuNrDJrXh0ZiijhXHuoN/ieSekKaOkHPW6WBWcBuffuhbn30GemDPTG51gmGF5q4YmReWzBzl8J+bknWAq0Sb3utwC0frERZvrpaepgyROPLHmXRb9qE8yeW8dwr7BmS0QQxX
 eqL2JH90
 ugJyGh6eEWOm9zx08hY/7zFo3Mv07oy14DHTILG3EqcrV13LToZHug/jJNtNp55oUcznPvEXtRXr+3KH78bpwwNAaYuDh85G8SiKWMpC9SupDwT8QTDxDegs05mHIU75d8dX40SQzbYwmMOTn5M2pQRr/bm+UBsXqjAwmYBtWOZMbwmPxKhYjrgPPZl/i26kmdipLRYb9NT83c1mSAaUxW+v3v+KEQmvuV2Rw81U4Q0XOo0cGmTGINa7rCdbN/4xQw+8Er3+o2h5lY6gs/MXQRW3YQ/J5HgmsfHeSqjQQ7ET3QwbLds/VtxX7fcMY6wowlvagptj36hfLhsoiRZD1Wfi2DxwiSAyqrFm0k7JwdhQmzEoDvd7/Myz65dQvK+Uz1PqPz+VMTxu8zwcnnViDPxNBcG6jkU5Y/4Eh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 03:23:44 +0800 Barry Song <baohua@kernel.org> wrote:

> Reviewed-by: Barry Song <baohua@kernel.org>
>
> Does MGLRU have a similar issue, although less severe since it only
> retries once? Could you investigate this further?
>
> evict_folios():
>
>                 /* retry folios that may have missed
> folio_rotate_reclaimable() */
>                 if (!skip_retry && !folio_test_active(folio) &&
> !folio_mapped(folio) &&
>                     !folio_test_dirty(folio) && !folio_test_writeback(folio)) {
>                         list_move(&folio->lru, &clean);
>                         continue;
>                 }
>
> If MGLRU has the similar issue, namely an unnecessary retry for folios
> undergoing readahead, could you send a separate patch to fix MGLRU?

Hi Barry,

Thanks for the Reviewed-by!

Yes, MGLRU's evict_folios() does have a similar issue.

Looking at the git history, commit 359a5e1416ca ("mm: multi-gen LRU:
retry folios written back while isolated") introduced this retry path
with the intention:

  "After evict_folios() has finished an entire batch and before it puts
   back folios it cannot free immediately, it retries those that may
   have missed the rotation."

That commit explicitly excluded folio_test_locked(folio) from the retry
condition (and sort_folio() also skipped locked folios at the time).
Later, commit 4d5d14a01e2c ("mm/mglru: rework workingset protection")
inverted the retry check in evict_folios() and simplified sort_folio();
its changelog only discusses reworking PG_workingset and
PG_referenced/LRU_REFS_FLAGS and does not mention locked folios, so
dropping folio_test_locked(folio) looks unintended.

Today, cold file readahead folios and cold swap-in readahead folios land
directly in the oldest generation (min_seq) via lru_gen_folio_seq(), so
scan_folios() can isolate them while read I/O is still in flight.  In
pass 1 of shrink_folio_list(), folio_trylock() fails and leaves them on
the put-back list with !active, !mapped, !dirty, and !writeback.
Without !folio_test_locked(folio), evict_folios() moves them to the
clean list and runs a retry pass:

  1. If the read I/O is still in flight (the common case, since the
     window before goto retry is typically short, mainly
     move_folios_to_lru() on the remaining rejected folios), pass 2
     fails folio_trylock() again and wastes an extra
     shrink_folio_list() and move_folios_to_lru() round-trip (including
     another lruvec->lru_lock acquisition) while still putting the
     folio back to the LRU anyway -- even on a file batch that had no
     rotation-missed writeback folios.

  2. Even if the read I/O happens to complete between the two passes,
     when no reader or faulter has grabbed a reference yet (since
     readahead_folio() and swap readahead drop their temporary
     reference on submission), pass 2 may lock and immediately evict
     the freshly read-in folio before it is consumed, whereas skipping
     retry would simply put it back (e.g., into scanned_seq + 1 when
     scanned_seq < max_seq) instead of retrying it immediately.

Separately, while checking debug runs on unmodified MGLRU under NVMe
workloads, I also noticed another group of folios entering the clean
list and failing pass 2 -- unlocked, clean, unmapped folios holding an
extra reference (for example, concurrent filemap_read() copying out of
the page cache without PG_locked, or do_swap_page() after
swap_cache_get_folio() before mapping the PTE), which fail
__remove_mapping() (goto keep_locked) in pass 1 and again in pass 2:

  - Mixed async swap + concurrent ext4 file reads: 15,886 file pages
    were moved to the clean list, including 10,852 still-locked cold
    pages put back after retry and 5,037 pages with an extra reference
    (all 5,037 failed pass 2 as well).
  - Anonymous swap workload (no file reads): 4,213 swapcache pages with
    an extra reference were moved to the clean list and failed pass 2.

That said, I have not yet investigated all the extra-reference paths
thoroughly enough to evaluate the tradeoffs or potential regressions
(such as the cost of checking folio_expected_ref_count() or any corner
cases), so I cannot draw a firm conclusion on whether the
extra-reference part is worth changing yet.

For now, I'll focus on verifying the locked-folio case on MGLRU and
follow up with a separate patch to restore !folio_test_locked(folio)
first (while keeping in mind not to copy classic LRU's
!folio_test_referenced() check, since MGLRU uses PG_referenced as bit 0
of folio_lru_refs()).  I can look into the extra-reference cases
separately once I've studied them further.

Thanks,
Xiang

