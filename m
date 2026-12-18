Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B487F606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCGl+yjK
Received: by kanga.kvack.org (Postfix)
	id 7B8406B05D0; Fri, 18 Dec 2026 07:04:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78EEA6B05D1; Fri, 18 Dec 2026 07:04:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A71F6B05D2; Fri, 18 Dec 2026 07:04:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 474CE6B05D0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:04:02 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BBED2A83D1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:04:01 +0000 (UTC)
X-FDA: 85556970282.28.CE70A8A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 02B2AC000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:03:59 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CCGl+yjK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595440;
	b=c4FR0g8SNWUaPqtaqMHQHUKw3+mUT3gt8Ux6OraCMhDnHRuUx8+wd5pYNq3hcwFWSMVp/n
	S37Wk9gv9+tw1YMhPxVt1s2pwGd36NnwrANVtauquUW2zWAmrSpAJ8SAMWw4tpv4GGMLvs
	gGhxCgQc3yx1Cg0fXghLUaETFnAK4VI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595440;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=doSmlV5Jib3PVTIdNiM/Bm0pXMElHSOg9PxjLJ46Xaw=;
	b=K2G/tDw+9j/PABC4p0uj8eEHdsq0WP3sF5wNSAuPRLcNrl9Bd+mQyz0K6KHB/4ZXsP/hDU
	+CVMtJ5CFo+/JidcbEtxLo/lbdNaIzaaphfyMDCYUs855vVtngydsm9wdOqediOwlLSLzT
	3AoNZr2ALbyVbu6Quh6v/UWJ+LgxHFM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CCGl+yjK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C75742B79;
	Fri, 18 Dec 2026 12:03:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC6451F000D9;
	Fri, 18 Dec 2026 12:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595439;
	bh=doSmlV5Jib3PVTIdNiM/Bm0pXMElHSOg9PxjLJ46Xaw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CCGl+yjKM5k5JKqitgZxfOz6Me1Yg11TTBbPqyQkjpFXRqOcSLuF46zqnLDaC75dy
	 jPFu3XtutMJMWEu0efM+yoE9uKbDTFK1LKjyTv3cqaifmpwIJw18BGVvo+l/QEZBvx
	 CQFmTFh2Rz3DxU3imDKAw9i4bzRThrG2wIc0Qy3OANDJevlB7DPgkdcTwLXSEB6/3z
	 IPp8xX+wIodS+YYewAcKSyjBp/fvuxHOv6DH6WNUx14bJMAdsZ9N6V/CVgsjzggONX
	 L8E+BLsTiE0vAWoHS6w4PXJvMZToknBHOAOkAcfSiZcOZU66R/y1G9N6S2yBAAOPr9
	 pH775yHfSOeNw==
Message-ID: <sashiko-outbox-277536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/4] mm/mglru: walk page tables under per-VMA
 locks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuanhua Han" <hanchuanhua802@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Chuanhua Han" <hanchuanhua@xiaomi.com>, "Suren Baghdasaryan" <surenb@google.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Matthew Wilcox" <willy@infradead.org>, "Yu
 Zhao" <yuzhao@google.com>, "Kalesh Singh" <kaleshsingh@google.com>, "Hugh
 Dickins" <hughd@google.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
In-Reply-To: <20261217120221.4124777-3-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <20261217120221.4124777-3-hanchuanhua802@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:03:57 +0000
X-Rspamd-Queue-Id: 02B2AC000F
X-Stat-Signature: 91mkct3juoojjd1fe376q1eqwdh7i4cz
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797595439-857118
X-HE-Meta: U2FsdGVkX1+AGfNbgSEckE+ffwy/YPOmZo6x3Ydf/7BwVt0d6SrJ6B4WYMl5eIVevWH4+mIelPG+5s96m4Ivx5+qYg4Gt33BOkOkv/kRg3f6ycSMj5ne7Arzpv77hTnBTbvkGAcpXqjadXBxacHlNIeGI2dLEY/fXr5ra4aTj7drkmIN4S3jkA4uJJv/zKFJccKEsKznq8de22/Fm1s15ACoE8wjkNA3NydfuuK1TMdBjN4v3ZJlUu0iD/GkX+HG+VNGh4yBjsbQrrur6ZaKhwfoH9Na3boLojHGRAJ7PoZenIlo+Y7bURyM1niIC09HN7bvUQuTBuQdWKQuBJmf4D7sWEbGTWbXtLJtgH1jWGRipOmI7stGRH+GBVmaBKLiGN58FP/ws0IcQJKAEST+HDEgRbdSIURFh7IXmEHD7m4Zn2G1/OFw/y503ImmM0fwPlk9FEK9Rojl9Q150R2yKk5s5ctrOen9s1b9qccFeBCnXEeCBFaQjB5nCmGd7fY1JVbMeH1SkPKdBT9aHVmxxIctZYfrSSrcQ9bgLrNf/xhNHWsOapKG7TNhFCdOffyQ4hvEBrFDQhYNyLVqgYvpMhAN0s2m5g12ULcCB3FWAfEqRhLZinwj1JMrIbAmA+/DK/yPnHGyO8vCAjz3VSZJpr/BIqp5cbMrd0bIPeqOb3dTqBX3ss/fGlVtFlrxZfcZl1IPOCHSmY/xTEbUzPZly81xCxxI0ddksZtXoD8oDtIfGTWEoc9+PXLIo4nQDsSemAlA14zjvuPL3zwK2/DGJ5Uw7PMAIA5I9hiFZBrFFlYIwHFY0Ol/HdOLVzeaIlGURReAhoj5czKAZa39VDCD4ZF6LzkN7CC/v06VLf8gXb0T7z8N4uR7KmEmWBOZ/3Czy+ZgE1ZjOeD7vQ/NFIvUvFVCH2H+O9Vz3/uSIV/l13vbfA5jshA0lAZ5u8wxvWhtZe5sapTzIwJqlff5VZP
 /4Q+XDPG
 jeHFPZUdgtzwR6bpsO0qWgN1I+xDh4r4SoVM73OvpyV6nta+vRH/+GVpQSvvrm0O25RYPka+CEC8V2PuT+qZSKti3DKr9qxW6nfzR7RySn476GCKHHKxFLuzwpfUQEIDLB/+Tcf6kGFYXd6Fz7EA5+AAwuJjWhLdXKOZdA/qDQXgq5Idadiz7oQTBYG3ejjkZJkePrZvUT/+LxLoOj+AbFCZxbAt8YrV8Fg8nCtZ379jk9iwiVH85fvJ9Q4+nFYdrfiqYle7ByzuzahqkaGwjfEFx9ImcvCv4N9wt4agRL0WYh7DyEeVrwigtOx1JLCfPdmD7ZTGBNA5+9z2hrtCMFWmX+XG+G/U2Tdt/t8+eLei6PcJfQvuJqhOVQeymnT5j9Lr43l9CJY1w0cAvRznnmFpXHFMPUE+PYfGWAtkoVZ2b8j8cxVJUBcaw4yC0wJgp/oYGnF0kL7q+xPonW49ro4/CyEdEvwlgxOCdB8TteiLVWG11qGGUrHv5nCPYeGTwDKhi2AeClx5+d/K2PQT3qVJUlHb9QaOOfrXpjqWDhvR/Xj7UpA/uTWYU1QuDNTN0LxzKUZwgSpD0zDiD3yw46fcJTm6FGpxwvndPOZqB0e/h4+wlZ1NGdsrFFQVdu3azPvWvLfyjby6C+a/zZi1nrr8SXu5GU/crgqP456H+JXHjdUAmxDqa16SsOdPavVaQaKCMTFMmYj9zHTHVhjy5KUTbrlY7c/JU++JX5PfgFLkiZkgS/OXgVnR//ywiPOdfoMy5w9QwGpWIxHlPlV0Or69+6sxUryFwGn1+KW8pXWQQGuc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm/mglru: struct lru_gen_mm_walk grows past 256 bytes and
  shares cacheline
- [Medium] mm: unbounded RCU scan and non-preemptible retries in
  walk_trylock_next_vma()
- [Medium] mm: per-round mm_users atomics and sparse-VMA rounds in
  walk_mm_per_vma()
- [Low] mm/mglru: data race on mm->mm_mt.ma_flags against exit_mmap()
--

commit 69f09b748c8e421d0c36acea9416a94bd92c83b4
Author: Chuanhua Han <hanchuanhua@xiaomi.com>

mm/mglru: walk page tables under per-VMA locks

This commit switches MGLRU page-table aging walks from mmap_read_trylock()
to per-VMA read locks via trylock_next_vma() and walk_page_range_vma(),
handing off the VMA lock across VMAs within the same page table.

> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index d65c75f465625..3f79906ae48cb 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h

[ ... ]

> @@ -669,6 +670,8 @@ struct lru_gen_mm_walk {
>  	int batched;
>  	int swappiness;
>  	bool force_scan;
> +	/* the VMA read-locked by the walk, which may change mid-walk */
> +	struct vm_area_struct *locked_vma;
>  };

[Severity: Medium]
Does appending locked_vma grow struct lru_gen_mm_walk past 256 bytes and
cause cacheline sharing with pgdat->memcg_lru?

On 64-bit kernels with CONFIG_ZONE_DEVICE=3Dy (MAX_NR_ZONES =3D=3D 5), appe=
nding
locked_vma after bool force_scan leaves a 7-byte hole and grows the struct
from 256 to 264 bytes.  set_mm_walk() allocates struct lru_gen_mm_walk for
direct reclaimers from emergency slab reserves, so this moves every
allocation from kmalloc-256 to kmalloc-512.

In struct pglist_data, mm_walk sits directly before memcg_lru with no
cacheline padding.  Placing locked_vma at the end of mm_walk puts a field
written by kswapd on every VMA 8 bytes ahead of pgdat->memcg_lru.seq, which
concurrent global reclaimers read locklessly in shrink_many().  Keeping
locked_vma on the stack in walk_mm_per_vma() or packing swappiness (range
0..201) would keep the struct within 256 bytes and avoid both regressions.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index fbd087f664e66..11781fb1eb6d2 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> +	rcu_read_lock();
> +	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
> +	while (addr < end) {
> +		vma =3D trylock_next_vma(&rvmi, addr);
> +		if (IS_ERR(vma)) {
> +			if (PTR_ERR(vma) =3D=3D -EAGAIN) {
> +				/*
> +				 * The tree changed under the lookup: look again.
> +				 * This repeats only while VMAs in the range keep
> +				 * changing. RCU only covers the lookup, so let it
> +				 * go between tries, and start again from the root,
> +				 * as the maple state may point to freed nodes.
> +				 */
> +				rcu_read_unlock();
> +				rcu_read_lock();
> +				vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
> +			} else {
> +				/* skip a VMA which cannot be locked */
> +				addr =3D vma_rcu_iter_last_end(&rvmi);
> +			}
> +			vma =3D NULL;
> +			continue;
> +		}
> +
> +		if (!vma)
> +			break;
> +
> +		if (vma->vm_start >=3D end) {
> +			vma_end_read(vma);
> +			vma =3D NULL;
> +			break;
> +		}
> +
> +		if (walk->locked_vma)
> +			vma_end_read(walk->locked_vma);
> +		walk->locked_vma =3D vma;
> +
> +		/* might be the last user: don't run exit_mmap() in reclaim */
> +		if (pinned) {
> +			mmput_async(mm);
> +			pinned =3D false;
> +		}

[Severity: Low]
Can dropping mm->mm_users via mmput_async() here cause a data race on
mm->mm_mt.ma_flags against exit_mmap()?

CPU0 (aging)                      CPU1 (exit)
walk_trylock_next_vma()
  vma =3D trylock_next_vma()
  walk->locked_vma =3D vma
  mmput_async(mm)
                                  exit_mmap()
                                    mmap_write_lock(mm)
                                    mt_clear_in_rcu(&mm->mm_mt)
                                      mt->ma_flags &=3D ~MT_FLAGS_USE_RCU
  trylock_next_vma()
    mas_find() -> mas_ascend()
      mt_is_alloc()               <-- data race on mt->ma_flags
                                    free_pgtables()
                                      vma_start_write(vma)

exit_mmap() clears MT_FLAGS_USE_RCU before free_pgtables() serializes with
walk->locked_vma via vma_start_write().  Subsequent RCU maple-tree walks in
trylock_next_vma() read mt->ma_flags without READ_ONCE() (for example in
mt_is_alloc()), causing a KCSAN data race and suppressing
CONFIG_RCU_STRICT_GRACE_PERIOD checks in mas_lock_check().  Moving
mt_clear_in_rcu(&mm->mm_mt) in exit_mmap() after free_pgtables() avoids
clearing RCU mode while per-VMA walkers are still active.

> +		if (!should_skip_vma(vma, walk))
> +			break;
> +
> +		addr =3D vma->vm_end;
> +		vma =3D NULL;
> +	}
> +	rcu_read_unlock();

[Severity: Medium]
Can walk_trylock_next_vma() stall the CPU and delay RCU grace periods when
scanning many skipped VMAs or retrying -EAGAIN?

walk_mm_per_vma() calls walk_trylock_next_vma() with limit =3D=3D 0
(end =3D=3D ULONG_MAX), so a single rcu_read_lock() spans every skipped VMA=
 in
the address space with no cond_resched() or walk->seq !=3D max_seq check.
On a process with tens of thousands of skipped VMAs (such as anonymous VMAs
when swappiness =3D=3D 0, or PROT_NONE guard regions), each VMA also takes =
and
drops vm_refcnt inside that unbroken RCU read-side critical section.

On PTR_ERR(vma) =3D=3D -EAGAIN, the loop only does rcu_read_unlock() follow=
ed
immediately by rcu_read_lock(), with no cond_resched(), retry bound, or
walk->seq check.  On CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY
kernels, that neither yields the CPU nor reports an RCU quiescent state, so
sustained concurrent VMA mutations can spin kswapd or direct reclaim
indefinitely.

[ ... ]

> +		vma =3D walk_trylock_next_vma(mm, walk, addr, 0);
> +		if (!vma) {
> +			/* the lock may have been handed off to a skipped VMA */
> +			walk_unlock_vma(walk);
> +			break;
> +		}
> +
> +		start =3D max(addr, vma->vm_start);
> +		walk->next_addr =3D start;
> +
> +		err =3D walk_page_range_vma(vma, start, vma->vm_end,
> +					  &vma_walk_ops, walk);
> +
> +		/*
> +		 * Resume where a round cut short stopped, else past the last VMA
> +		 * walked, to which the lock may have been handed off.
> +		 */
> +		if (err =3D=3D -EAGAIN && walk->next_addr > start)
> +			addr =3D walk->next_addr;
> +		else
> +			addr =3D walk->locked_vma->vm_end;
> +
> +		/* a writer waiting for this lock holds mmap_lock for write */
> +		walk_unlock_vma(walk);

[Severity: Medium]
Does dropping walk->locked_vma at the end of every round introduce hot
cacheline bouncing on mm->mm_users and per-VMA rounds on sparse address
spaces?

Because each round ends with walk_unlock_vma(walk), the next round enters
walk_trylock_next_vma() with walk->locked_vma =3D=3D NULL and executes
mmget_not_zero(mm) and mmput_async(mm).  Unlike mm->mm_count, mm->mm_users
is not cacheline-isolated in struct mm_struct and shares a 64-byte cacheline
with mm->pgd, mm->membarrier_state, and either mm->mm_mt.ma_root or
mm->mm_cid, so per-round atomics bounce hot context-switch and page-fault
cachelines across CPUs running threads of the mm.

In addition, vma_walk_ops only sets .p4d_entry =3D walk_pud_range.  When a
VMA lies in an unpopulated PGD or P4D, walk_page_range_vma() returns 0
without reaching walk_pud_range() or get_next_vma(), forcing a full round
teardown, cond_resched(), and mm_users pin/unpin for every individual
unfaulted VMA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217120221.4124=
777-1-hanchuanhua802@gmail.com?part=3D2

