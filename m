Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06147606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QatiRakD
Received: by kanga.kvack.org (Postfix)
	id 56B796B05B6; Thu, 10 Dec 2026 21:29:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 542C26B05B7; Thu, 10 Dec 2026 21:29:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4594A6B05B8; Thu, 10 Dec 2026 21:29:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0141B6B05B6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:29:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6A135A07CE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:29:16 +0000 (UTC)
X-FDA: 85530120312.23.97B17C9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id B4D3940005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:29:14 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QatiRakD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796956154;
	b=sBZT6rQJybg1AET2unrYw9blkRK8VlDsBFXAi/+W6jS/Zhze6n0p54gS8tbW//hgqf9OPA
	ukj+EpGVMTm05rfeAXb5MQiynshtabLKbvOJqWGZ1NIho2qgKa7ccbWdkVNc4dqJwmBvhW
	RnCSqWKi9i6EhIE462IJZUqSXaHVYuI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796956154;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=azjMw4A/cRAXlC8q+pKsJr0yOwDN0zRaKBQOc8kHx4k=;
	b=6n457BMjagkB9/36h1OSfTwMHw12fgiK0GWNREbNHuyfenAglc/zSDN/dN0LlVG5WJgCm6
	AoDzwC9PK+VRTinG17QLnGhPoFiw6KZiY/RAT586YiMQ2xv9elZ4LpXWww9s2sGtwzv/eA
	bcaYcSwdo0UJLcFlJQBXvt0FYcCTKUE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QatiRakD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4896B614A1;
	Fri, 11 Dec 2026 02:29:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372441F0092B;
	Fri, 11 Dec 2026 02:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956154;
	bh=azjMw4A/cRAXlC8q+pKsJr0yOwDN0zRaKBQOc8kHx4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QatiRakDFygdz904P+QWYAQzEHwcoXlWHVsJ8RCMH4KBMFl+chvEYWdvgkSBlDkyT
	 6RIwyO8hnCxu8eHde1JiHMHuLS6WuoDDB0oRcYu+toE6eTSA6JC5CqoKC6iQ5SeiFx
	 SMrKuX5MmBsWpzPPgIkRfhc1+UPBy/rfDr4jgzUf/HEr6SHDTh8d7so40kHfXGhFtZ
	 GOC5GqIWAm4FQ/pN+QLMUA4GuRjYgg+TRpIyz8hb+0lvtvB8BjMvSGbBHm8b33V743
	 QOH8/P9uic7E3+u4wAh16suYcfp4XiCxF4+hhJPxb6ZPBND+QjDTk0YNbae4oFKuaf
	 xm5hjGI4Nddzw==
Message-ID: <sashiko-outbox-262377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for promotion
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, linux-mm@kvack.org
Cc: kernel-team@meta.com, david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org, joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com, ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com
In-Reply-To: <20261210022805.3519876-7-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-7-gourry@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:29:11 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1dz6hki1bw49b4orxwhfc1jshf6bhweo
X-Rspamd-Queue-Id: B4D3940005
X-HE-Tag: 1796956154-398460
X-HE-Meta: U2FsdGVkX1/J6EUBaxokGIMfPt0Y9kv4GinZw2WrkabseT7hBZV8evoMoFuUuKUBcMynzs/GqTlOnf+XWmaTvxK5UQfP52kpa9wQjwmMHitHOBKNETijVNuqKrLMLcOI+iVMzSYJLukMcOL8bhPUK0d180L8K8WmL1IJE3zMxiTbvPf1BZd4jYZgEjCuTTNEOnCgK46TMijNmVZ0Nf2iXv2hvncVGjXq/jk/nyf1hZq8c8gHgleHhzcNC2TwmpQFj0spYgqZ7r+7FmhGMaX8TVWEZ/T2NF3qmT+cvx/TT7BoovGU45K2Zj/gYIM5KO7La6MbQwDN0loDbVZNho4SJD3xIfICy7u2rqeLMP5H9DCfW2UdgKo/MzN9YSEKtIOCv6d59auO/kRhiXTz08g2yPFqFCX3a5RcN/M7MhndjnAFesXNqiX3ARTa7B5eBRgyQTDFaHO2Wl1pFo+K5+7pwXH0sPIlCFb+LvYDnDadWiS1RoszTBSPmFPedTEKKMkUk/xMR2Pn2g5Emj84qMZAbALi1JQ4J5evDXWoLragB9d4hQw557daBngEqEqpzGR5yMPCzh7RcTJXLVuib0d/2ePc4SOYUkTaarTyXdkSf7tvtt1pv21a6DXC2mA2rdnRMw/hJR4oXNwDPqqvLtQcfxfPsBdt+N3qdia0iu7BBU3IX719/TfgM+mkb7zf2+F/snWpP+KZxhtR8cmxe7oDKc6AMCFHu5jlWrCrYw9ITCl1TAgcuZddkuDrygSyMnZ5utwgm26fyEbemJzuDAaQcjov1U/yjUbIPWFIH4X2gSJETWbYviXMkwd1qcbBZ2lKEWbae/hbQqpREKaCI4JN49KgA9VH029GVubegWTCFff8krn1HMVmr3i/3pZzDJu0DSqqN542HEteWHpatKcuaLVLTZ2R6lBLiYCTumBMAdOy8QkFvZ4zpTpnX3/qYULJxUaS8kc0aFDg7Gn/SGs
 KEqaqImS
 mkJvbpEY94PDxg1CcncoYTihqXe5HxL+TYX6JdlIuTL0r/RSOPovuN+0rKBAcSUCGnO4xW4oXQS8NLV07BUIQjIZfONKUgO+xia5KNdh5bp5LdZ+057jUBx/lkBE4Z/EVDjYpToRgTBDGn4882MxanC0kN1eeXAf8yXAL/HH9p8x56oMPFZZWJhJJm0AquORwVCQUl33hHD1GQ8JnQAEXX8pV83XH+p9XfBs+MyDQvqt+sbp8zO7EO5Aj+jcKCTcHb13od/vvdycrmbJO4BkvbSGgnvlHq+GLalpwXyxpy4YE83fgFYWUOscQWSoufC7uq8MmxsURgJBxa5362KBHMTyHd4XDgRz1fJyZtxNwIh1uNMG6InKfGG5RoFWpEW2R3pi9zJrTmavRrCuD7saV0x06R/NNsC1rNV0xt+Y+dlayR4GRqsX5I3ZRFNLJkYR3HXg4tHT5F7pigQHk4xlxb46G/a7kaMqrcWaYk1xEzrsxJPLmB3PrQDAXl0k7bGnjkc2o3q1mGC6rWWMhrmzwyMPzn3FzsFyN9HVmplN03uq1oRJ6YTSgbVlojWFhxv7/+8zNL5GPgsVwpHZEaK/ewn7jDVV/sCxunSUIpWCcO33wgGD2crj57fVhhEv0Mvjw6cNCF5msTepc7+wy+/73/TYWE4Xmqy3WOcutASTQd3G7JEQaWI1CEJ1OKtGq7qNoFsWGLcMCAb6cGYGxDqkqDfNc7bkuGTjxOXNmTwtBtjCPE7QLeLVfNyg6y66DdOtwAPLP9nQzu7P2feVa66RlUGlkjQIloSjzTYPWf2QMMJRbF2kvjvaeP1TSmnBxaQGbBFRCIZoiyALZzx7fxoPxOhG5GCbWkzuQ/P0NJcxNmmixpbIi9ysCoB84zCeGbCQ9c+7YxIJ613R/MgMntN6wX6B9IiSYaKt6yQAg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/numa: tiering bypass in task_numa_work() starves
  placement scans
- [Medium] sched/numa: tiering bypass triggers zero-yield walks and KVM
  EPT zaps
- [Low] sched/numa: unsynchronized promo_only and
  prev_placement_scan_seq accesses
--

commit f708787a0c151e3466369814420d2d0d39e7fe5b
Author: Gregory Price (Meta) <gourry@gourry.net>

sched/numa: scan PID-inactive VMAs for promotion

This commit allows PID-inactive VMAs to be scanned for memory tiering
promotion in task_numa_work(), keeping the scan policy fixed across
chunks via promo_only and tracking placement scans separately in
prev_placement_scan_seq.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 7cd8a667f1948..3e1faacca6c83 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> @@ -4464,10 +4465,13 @@ static void task_numa_work(struct callback_head *=
work)
>  		 * Do not scan the VMA if a task has not accessed it, unless no other
>  		 * VMA candidate exists. If a scan is already in-progress, finish it,
>  		 * but track continuation separately from starting a new one.
> +		 *
> +		 * The PID filter must not gate promotion. Allow PID-inactive VMAs
> +		 * to proceed when memory tiering is enabled.
>  		 */
>  		placement_due =3D vma_needs_placement_scan(vma);
>  		scan_started =3D mm->numa_scan_offset > vma->vm_start;
> -		pid_scan_allowed =3D vma_pids_forced || placement_due;
> +		pid_scan_allowed =3D tiering || vma_pids_forced || placement_due;
> =20
>  		if (!pid_scan_allowed) {
>  			if (scan_started) {

[Severity: Medium]
Can unconditionally bypassing the PID filter when tiering is enabled cause
zero-yield page-table walks and KVM EPT/NPT zaps on top-tier DRAM VMAs?

Previously, PID-inactive VMAs were skipped in O(1), and the vma_pids_forced
fallback scanned at most one VMA per window.  Passing every PID-inactive
top-tier DRAM VMA to change_prot_numa() -> change_protection() ->
change_pud_range() fires mmu_notifier_invalidate_range_start() with
MMU_NOTIFY_PROTECTION_VMA for every non-empty PUD before
folio_can_map_prot_numa() filters out top-tier folios.

For KVM guests, kvm_mmu_notifier_invalidate_range_start() acquires write
KVM_MMU_LOCK, unmaps the guest EPT/NPT range, and broadcasts
kvm_flush_remote_tlbs() IPIs while updating zero host PTEs.  Because
nr_pte_updates is zero, task_numa_work() does not decrement pages and keeps
walking under mmap_read_lock until the 8x larger virtpages budget (2 GB
default) is exhausted.

> @@ -4479,9 +4483,18 @@ static void task_numa_work(struct callback_head *w=
ork)
>  			}
>  		}
> =20
> -		/* Keep scan policy stable while processing a VMA in chunks. */
> -		if (scan_started && vma->numab_state->promo_only)
> +		/*
> +		 * Keep scan policy stable while processing a VMA in chunks.
> +		 * placement_due is evaluated for the current task, and a
> +		 * different thread will usually resume the scan. Finish an
> +		 * in-progress scan with the policy it started with.
> +		 */
> +		if (scan_started) {
> +			if (vma->numab_state->promo_only)
> +				placement_scan =3D false;
> +		} else if (tiering && !placement_due) {
>  			placement_scan =3D false;
> +		}
> =20
>  		vma->numab_state->promo_only =3D !placement_scan;
>  		cp_flags =3D MM_CP_PROT_NUMA;

[Severity: Medium]
Does this starve east-west NUMA placement scans of top-tier DRAM VMAs in
combined mode (NUMA_BALANCING_NORMAL | NUMA_BALANCING_MEMORY_TIERING)?

Because pid_scan_allowed is always true when tiering is set,
vma_pids_skipped is never set and the vma_pids_forced fallback from
f169c62ff7cd ("sched/numa: Complete scanning of inactive VMAs when there is
no alternative") becomes dead code; the else-if branch above also demotes
placement_scan without checking !vma_pids_forced.

In a multi-threaded process, when mm->numa_scan_offset reaches an active
top-tier DRAM VMA owned by one thread, a non-owner thread can win the scan
window first, see placement_due =3D=3D false, set promo_only =3D true, and =
record
prev_scan_seq =3D mm->numa_scan_seq upon completion.  That locks the VMA out
of placement scanning for the rest of that sequence, and because
folio_can_map_prot_numa() skips all top-tier folios under
MM_CP_PROT_NUMA_PROMO_ONLY, no hint faults fire and pids_active[] decays to
zero.

Once pids_active[] is zero and with vma_pids_forced unreachable, only the
starvation check in vma_needs_placement_scan() can trigger a placement
scan, starving placement sampling for get_nr_threads(current) + 1 full scan
sequences.

[ ... ]

> @@ -4518,8 +4531,14 @@ static void task_numa_work(struct callback_head *w=
ork)
>  		if (end !=3D vma->vm_end)
>  			goto out;
> =20
> -		/* VMA scan is complete, do not scan until next sequence. */
> +		/*
> +		 * VMA scan is complete, do not scan until next sequence.
> +		 * A promotion-only scan did not cover top-tier folios, so it
> +		 * does not count towards the placement-scan starvation check.
> +		 */
>  		vma->numab_state->prev_scan_seq =3D mm->numa_scan_seq;
> +		if (placement_scan)
> +			vma->numab_state->prev_placement_scan_seq =3D mm->numa_scan_seq;
>  		vma->numab_state->promo_only =3D false;
> =20
>  		/*

[Severity: Low]
Are the plain accesses to vma->numab_state->promo_only and
prev_placement_scan_seq safe under shared mmap_read_trylock(mm)?

When a scan takes longer than numa_scan_period (for example during a slow
change_prot_numa() or preemption at cond_resched()), two threads of the
same mm can overlap on the same VMA in task_numa_work() before
mm->numa_scan_offset is updated:

CPU0 (Thread B, promo_only)       CPU1 (Thread C)
task_numa_work()                  task_numa_work()
  scan_started =3D=3D true
  placement_scan =3D false
  change_prot_numa() (chunk 2)      prev_scan_seq !=3D numa_scan_seq
                                    scan_started =3D=3D true
  prev_scan_seq =3D numa_scan_seq
  promo_only =3D false
                                    reads promo_only =3D=3D false  <-- data=
 race
                                    placement_scan =3D true
                                    change_prot_numa() (chunk 2)
                                    prev_placement_scan_seq =3D numa_scan_s=
eq

Thread C can observe promo_only cleared by Thread B, scan only the trailing
chunk, and advance prev_placement_scan_seq even though the start of the VMA
was never scanned for placement.  Similarly, two threads starting chunk 1
concurrently can let a non-owner thread overwrite promo_only =3D true over =
an
in-progress placement scan, and the unsynchronized accesses to promo_only
and prev_placement_scan_seq also cause KCSAN data races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210022805.3519=
876-1-gourry@gourry.net?part=3D6

