Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05CEA606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbuPeLTN
Received: by kanga.kvack.org (Postfix)
	id 0B6586B05B9; Mon,  7 Dec 2026 06:40:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03F256B05BA; Mon,  7 Dec 2026 06:40:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBDC36B05BB; Mon,  7 Dec 2026 06:40:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F9786B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:40:54 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 37E4B8032C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:54 +0000 (UTC)
X-FDA: 85516995228.10.6398738
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 850318000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:52 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lbuPeLTN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796643652;
	b=oANx4D7XzljUSFq/K4jvy2DuuQxjQGkF18D5JtPKeBTX7hpCdTcFXTFqYpx4ZziXGGtVoN
	6eUamcDHcgTO0Ll9UMkWsRzOXF1dQKnyFOV+g+xJKge1IiWxnv5yZfHxtB6EKjU4R7VTKm
	ztWCJ0tIi6i9U78F+8u7p8CnicLk86k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643652;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hilyjlTYsJLKD0ZU8Y+8EcrOAmjlO0P8KK1oBlHRoiA=;
	b=VaOdc5gIMpWMTaKfh9WUfmdPYglnoAEfYUJWNtCiRdJ6KeySbsFx7BfPzzBrCYuchnyFRL
	LV22RIFAP48d5lP5Av5LvDDwiIP7bFyYhg5DNXb0iIGnnMJJWaJ5J74DaCew5h6hyZB6ya
	AOwXA1yjInjtbXfWP4MIqaZM6q8iqpo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lbuPeLTN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF99F416ED;
	Mon,  7 Dec 2026 11:40:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4711F00936;
	Mon,  7 Dec 2026 11:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643651;
	bh=hilyjlTYsJLKD0ZU8Y+8EcrOAmjlO0P8KK1oBlHRoiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lbuPeLTNHF5SK0FjQQ1Ox96T4e5dJM91dcRYItNIekv2/f3bRuB3yj6pIbZDG64BJ
	 OVomlxHiB/h2migPy9fk5r3cilavylxUd1sAsM9Y2JUQojwQ4WQBAG6QOU1lxP/HOV
	 h7saSn1Te43Im4olTQed6xk6Q6Y49cloz0gOYMquLMyB5fRToDemCJQatjAbiK8bly
	 w+RRZQ71b9Sk5sqYzUUD0Vo6aP9jk+7f7heXofyRK62PIWfIyK6HnXD4Zv0ORNP1Cj
	 a+M+Xf4OfOGvt/9zXpnrAj3lmYnQiEUGqaKUmnfAGkqO9PbhmgE3qhNmu99FdB7lGX
	 7skGg85U1ZSuw==
Message-ID: <sashiko-outbox-253928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/8] sched/numa: Share sampled accesses between the
 threads of a process
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Mel Gorman" <mgorman@suse.de>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Valentin Schneider" <vschneid@redhat.com>, "Zi
 Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Kefeng
 Wang" <wangkefeng.wang@huawei.com>, linux-mm@kvack.org
In-Reply-To: <20261206-feat-numab-series-v1-8-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <20261206-feat-numab-series-v1-8-2af21ad24718@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:40:49 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 5ix3mm9mi489awy9o1uidycmd87kiza6
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 850318000C
X-HE-Tag: 1796643652-505054
X-HE-Meta: U2FsdGVkX1+r0aJWGb+HOVkV1NOora3flX0R9/rcZRTQm83U16En1po26p2/pDyzpXIgqdQ4QBbz50hp9bNqPH2wb3KI1EkmHY28v20WK6br4PZnzMyHT5N8VhaxLbfz3AxPkr2ImE9FwAyDHzzxe5pvUkkUiK/bZhO8EzhtMoVljg1zJHGIa0UXYhUhVjfDszDOR4O0ej308CwIpuHMKS/1wnV6eLw1eNXtBubyHhDyWWBFnhXKVO/yW53Tqk0QXFCQWDaTuVu/CG2gDPQYg2rWgEYRhu9ge0Kw1mhcCJexPw102ocnel/bPog30e6bMPJlp+5iThKfa9VR9l/BjQkg1CwEQ8aRqPelAODR56le4r3ZDyvnRTgd9wiOmAIafiY2jo+XZudynS/6Kgk2Dr0vZccQw93eIJKq6uFkDwFtWLNlxBAiQUVNZh3nCjgC5tEcjOvHvegER2DsCxDE12294tRFWVcxZOWwtpM+m5tfTMJuzX2MKtkSZ8f8hQ3Ixc7PM4qac1Xev0jsqfwQf4HBPFM/JdLPNspZoqw0/yYICRSl5xJOjC4szgysrUvKKComYiTHhELfgTtHGHWDU+X59Q4uOKIYyALS4DvuQ4s2zIS6ws9IaqNaWo+d7CkA5z+hO5C9TsFCjIjULReDpu0nocuY5YHI729XRPWOusM12n1FuxhZFtx3+/FQmhHlWrTh7QPxPWzIKRXgP5wXSU1Eei8oyGDyrjJ90XRRfPob5V0chv9NLfo/MK3LrzDEi6YAXtTGmlFvyqS145+hp9AyCPIcvfXIRWnzxy68ndmNu7Nibiripi7VUpDhq3P5eM5N9RVdzELHlc46Glc55c8VceuQ9N+eg+GDlHSD9ipbBwWZvhbSSwE6+iGd6mTJnf5fo8Y5U1Nyiyd9YKxHksZpZYDfaiUGlMCncBRWP6LoRwEBNdumjOjr/H52tDgXaQNmZkOgURvbZfvGsV2
 P0Kis0wY
 uxc9OG29w7qSnCIvjjfyv9W5EseO+CHw2qXEeU9S9aIVgoIlJ71+jbewR/YVlSRyjBLBeNyEaME0t50em4bHlPCeV/ZY4tOUTqGZikrgdUIQAVxkPrjS9bEk/yhiL0/2rA69izrpr1YnV5s2yVslBtOBb6G32Rs3FfQiACr4QYiTrXXXiY/tJIKDQ0I/98gugWnQ6Ii7WSk9ZujIZ0jKZF/R1DWzzIDrdVKIXLNPLQMIBZPsLs1fGk5qE9cT5r3NwjQnYIBWVaiAJB2Sj4xjbQ9WSeZ2+h/Fw5pejqsQk/xQouRTBxjt26eSvzVSeLZ5X8GIAbD6Jj3ah5xwzy5IN6TlhVYRn8gtESHfHobBAAvzxsjF+zrpx2i+gPCrdfcWr3n9nA+rJSHO2NH9Z4/byg2PiVLBLOdnoE8QY05EFbRwsEu5ccsVutMlvKISQkkoUqDiK5P5HAVLOIFFr3ZKQ0YFHKIZUFEoO4Cs7AqNykD83d6379YgUIpsTFJD4DWHozo4XR5aZ8djaMAIbj+DpuYcy8b1mo5UrDS8eznJwb/26t1i0UDLBGxHebAkafLwt1kPLpFMc9Mjn7C8tQ1WNxnq+PmbihdPK3M2/miz+eFa1Wkaq6+47ZXahCpDsNMs+N95xFh3U4S/yTQxdYoYSJnzLo0UH5+AYgTNxtK+W+ntCpUAD75uN+pVQGFCW2JamRrZVT5AzvpIhW1rnnRTBLYjnHsg18RnNlFNFkNHZdpMuD2U8QbXG26i7PdJ9s4JyKt1iSlN0mi8DrIoDY/124QAR5x29nBzybx4F
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] sched/numa: first scan samples dropped in
  task_numa_fold_samples()
- [Medium] sched/numa: unconditional persistent sample arrays in
  task_numa_work()
- [Medium] sched/numa: missing ordering and load-order race in
  task_numa_fold_samples()
- [Medium] mm: per-PTE atomic RMW under ptl in numa_sample_pmd_entry()
- [Low] sched/numa: unmarked concurrent accesses to numa_sample_seq
- [Low] sched/numa: non-atomic increment of mm->numa_sample_seq in
  task_numa_work()
- [Low] sched/numa: 32-bit overflow and zero-max edge case in
  task_numa_fold_samples()
- [Low] sched/numa: unprotected read of signal->nr_threads in
  task_numa_fold_samples()
- [Low] sched/numa: numa_sample_seq not reset on fork() and execve()
--

commit d6370d2628fc9e0af9e87188691513b7d5a55396
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

sched/numa: Share sampled accesses between the threads of a process

This commit moves per-node accessed-bit sample counts into mm_struct and
has each thread fold an equal share of unseen samples into its own NUMA
fault statistics, waking sibling threads via a per-mm sequence counter.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 515775a8db6ee..4809c06c4de6e 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> @@ -4316,6 +4320,81 @@ static bool vma_is_accessed(struct mm_struct *mm, =
struct vm_area_struct *vma)

[ ... ]

> +static void task_numa_fold_samples(struct task_struct *p, struct mm_stru=
ct *mm)
> +{
> +	unsigned long scan =3D READ_ONCE(sysctl_numa_balancing_scan_size);
> +	atomic_long_t *pages =3D READ_ONCE(mm->numa_sample_pages);
> +	unsigned long *seen =3D p->numa_sample_seen;
> +	int nr_threads =3D get_nr_threads(p);

[Severity: Low]
Can the unlocked read of p->signal->nr_threads in get_nr_threads() race
with concurrent thread creation or exit?

get_nr_threads() performs a plain load without READ_ONCE(), which
triggers KCSAN warnings against copy_process() and __exit_signal().  If
the compiler reloads signal->nr_threads between the division and
seen[nid] +=3D delta * nr_threads when a new thread is created, seen[nid]
can overshoot cur and underflow cur - seen[nid] on the next fold.

Reading p->signal->nr_threads with READ_ONCE() avoids both the data
race and the reload hazard.

> +	unsigned long cur, delta, max;
> +	int nid;
> +
> +	p->numa_sample_seq =3D READ_ONCE(mm->numa_sample_seq);
> +	if (!pages)
> +		return;

[Severity: Medium]
Can loading mm->numa_sample_pages before mm->numa_sample_seq and
advancing p->numa_sample_seq before the early returns cause a sibling
thread to miss newly sampled scans?

CPU0 (scanner)                    CPU1 (sibling)
task_numa_work()                  task_numa_fold_samples()
                                    pages =3D READ_ONCE(mm->numa_sample_pag=
es)
                                      /* sees NULL */
  mm_numa_sample_pages(mm)
  numa_sample_range(...)
  mm->numa_sample_seq =3D 1
                                    p->numa_sample_seq =3D 1
                                    if (!pages) return;  <-- skips scan 1

Because p->numa_sample_seq now matches mm->numa_sample_seq,
task_tick_numa() will not wake CPU1 for scan 1, and an OOM return on
the kcalloc() for seen has the same effect.

On weakly-ordered architectures, task_numa_work() also updates
node_pages[nid] with unordered atomics and publishes mm->numa_sample_seq
with WRITE_ONCE(), while task_numa_fold_samples() reads both without an
acquire barrier, so a sibling can observe the new sequence number with
stale pre-scan counts.  Publishing mm->numa_sample_seq with release
semantics, pairing it with an acquire load before reading
mm->numa_sample_pages and pages[nid], and updating p->numa_sample_seq
only after pages and seen are ready closes both races.

> +
> +	if (!seen) {
> +		seen =3D kcalloc(nr_node_ids, sizeof(*seen),
> +			       GFP_KERNEL | __GFP_NOWARN);
> +		if (!seen)
> +			return;
> +
> +		/* Start from now, do not claim what was sampled earlier. */
> +		for (nid =3D 0; nid < nr_node_ids; nid++)
> +			seen[nid] =3D atomic_long_read(&pages[nid]);
> +		p->numa_sample_seen =3D seen;
> +		return;
> +	}

[Severity: Medium]
Does this drop the entire first accessed-bit scan for both the scanning
thread and all pre-existing sibling threads?

On scan 1, mm->numa_sample_pages is still NULL during the entry call to
task_numa_fold_samples(), so p->numa_sample_seen stays NULL until after
numa_sample_range() has cleared the accessed bits and added the counts
to mm->numa_sample_pages.  The post-scan call then enters the !seen
branch, snapshots those post-scan counts into seen[], and returns
without calling task_numa_fault(); sibling threads woken by the
sequence bump do the same, delaying NUMA placement and numa_mem_stuck
detection by at least another scan period.

Distinguishing threads whose baseline is zero from newly cloned threads
that should snapshot mm->numa_sample_pages at creation avoids
discarding the first scan.

> +
> +	/*
> +	 * One scan samples at most its virtual budget. A thread that has not
> +	 * folded for longer gets no more than that and drops the rest, so a
> +	 * long sleep cannot swamp its statistics or overflow task_numa_fault().
> +	 */
> +	max =3D min_t(unsigned long, INT_MAX, MB_TO_PAGES(scan) * 8);
> +
> +	for (nid =3D 0; nid < nr_node_ids; nid++) {
> +		cur =3D atomic_long_read(&pages[nid]);
> +		delta =3D (cur - seen[nid]) / nr_threads;
> +		if (!delta)
> +			continue;
> +		if (delta > max) {
> +			seen[nid] =3D cur;
> +			delta =3D max;
> +		} else {
> +			/* Keep the remainder for the next fold */
> +			seen[nid] +=3D delta * nr_threads;
> +		}
> +
> +		task_numa_fault(-1 & LAST_CPUPID_MASK, nid, delta, TNF_UNMOVABLE |
> +				(nid =3D=3D task_node(p) ? TNF_FAULT_LOCAL : 0));
> +	}

[Severity: Low]
Can MB_TO_PAGES(scan) * 8 overflow on 32-bit kernels before min_t()
clamps it to INT_MAX?

sysctl_numa_balancing_scan_size is an unconstrained u32 in debugfs
(scan_size_mb), so on 32-bit architectures with CONFIG_NUMA_BALANCING
values >=3D 2^21 wrap in unsigned long.  When scan_size_mb is 0 or wraps
to 0, max becomes 0 and the loop discards seen[nid] =3D cur and calls
task_numa_fault() with 0 pages.  Computing the bound in u64 and
skipping when max is zero avoids both issues.

[ ... ]

> @@ -4394,13 +4475,10 @@ static void task_numa_work(struct callback_head *=
work)
>  	if (!pages)
>  		return;
> =20
> -	node_pages =3D kcalloc(nr_node_ids, sizeof(*node_pages),
> -			     GFP_KERNEL | __GFP_NOWARN);
> +	node_pages =3D mm_numa_sample_pages(mm);
> =20
> -	if (!mmap_read_trylock(mm)) {
> -		kfree(node_pages);
> +	if (!mmap_read_trylock(mm))
>  		return;
> -	}

[Severity: Medium]
Should mm_numa_sample_pages() wait until a scan actually encounters
pinned, hugetlb, or DAX mappings?

Allocating mm->numa_sample_pages unconditionally here attaches a
persistent per-node array to every scanned mm even when the process has
only ordinary migratable memory.  Once mm->numa_sample_pages is
non-NULL, every thread in that process also allocates a persistent
p->numa_sample_seen array and runs the per-node fold loop twice per
scan even though mm->numa_sample_seq never changes.

Allocating mm->numa_sample_pages lazily when a sampleable VMA or
MMF_HAS_PINNED is seen, and skipping task_numa_fold_samples() when
mm->numa_sample_seq has not changed, avoids this memory and CPU
overhead for normal workloads.

[ ... ]

> @@ -4590,17 +4670,11 @@ static void task_numa_work(struct callback_head *=
work)
>  		reset_ptenuma_scan(p);
>  	mmap_read_unlock(mm);
> =20
> -	/* Account the sampled accesses as faults on the nodes of the pages. */
> -	if (node_pages) {
> -		for (nid =3D 0; nid < nr_node_ids; nid++) {
> -			if (!node_pages[nid])
> -				continue;
> -			task_numa_fault(-1 & LAST_CPUPID_MASK, nid,
> -					node_pages[nid], TNF_UNMOVABLE |
> -					(nid =3D=3D task_node(p) ? TNF_FAULT_LOCAL : 0));
> -		}
> -		kfree(node_pages);
> -	}
> +	/* Have the other threads of the process fold the new samples in. */
> +	if (sampled)
> +		WRITE_ONCE(mm->numa_sample_seq,
> +			   READ_ONCE(mm->numa_sample_seq) + 1);
> +	task_numa_fold_samples(p, mm);

[Severity: Low]
Can concurrent scanners lose an increment on mm->numa_sample_seq?

task_numa_work() only holds mmap_read_trylock(mm) and can be preempted
past mm->numa_next_scan, allowing a second thread in the same mm to
scan concurrently and reach this non-atomic read-modify-write at the
same time.  If a sibling folds after the first write and the second
write stores the same sequence value, the sibling misses the
notification for the second scan.  Making mm->numa_sample_seq an
atomic_t avoids lost increments.

[ ... ]

> @@ -4633,6 +4707,8 @@ void init_numa_balancing(u64 clone_flags, struct ta=
sk_struct *p)
>  	/* Protect against double add, see task_tick_numa and task_numa_work */
>  	p->numa_work.next		=3D &p->numa_work;
>  	p->numa_faults			=3D NULL;
> +	p->numa_sample_seen		=3D NULL;
> +	p->numa_sample_seq		=3D mm ? mm->numa_sample_seq : 0;

[Severity: Low]
Should p->numa_sample_seq be reset to 0 on non-CLONE_VM fork() and on
execve()?

init_numa_balancing() runs in sched_fork() before copy_mm(), so p->mm
still points to the parent's mm when !(clone_flags & CLONE_VM), and
dup_mm() -> mm_init() then initializes the child's new
mm->numa_sample_seq to 0.  Similarly, task_numa_free() frees
p->numa_sample_seen on execve() without resetting p->numa_sample_seq to
0 for the new mm.

The stale non-zero sequence number either triggers a spurious
task_numa_work() wakeup or collides with a later scan count if worker
threads advance the new mm's sequence before the main thread ticks.
Gating the copy on (clone_flags & CLONE_VM) here and clearing
p->numa_sample_seq in task_numa_free() keeps the sequence in sync.

[ ... ]

> @@ -4689,7 +4765,8 @@ static void task_tick_numa(struct rq *rq, struct ta=
sk_struct *curr)
>  			curr->numa_scan_period =3D task_scan_start(curr);
>  		curr->node_stamp +=3D period;
> =20
> -		if (!time_before(jiffies, curr->mm->numa_next_scan))
> +		if (!time_before(jiffies, curr->mm->numa_next_scan) ||
> +		    curr->numa_sample_seq !=3D READ_ONCE(curr->mm->numa_sample_seq))
>  			task_work_add(curr, work, TWA_RESUME);

[Severity: Low]
Are these plain accesses to numa_sample_seq safe from KCSAN data races?

Under CONFIG_NO_HZ_FULL, sched_tick_remote() can invoke
task_tick_numa() from a remote CPU while curr is executing
task_numa_fold_samples(), racing this plain read of
curr->numa_sample_seq against the plain write to p->numa_sample_seq.
init_numa_balancing() also performs a plain read of mm->numa_sample_seq
concurrently with WRITE_ONCE() updates from sibling threads in
task_numa_work().

Using WRITE_ONCE() for p->numa_sample_seq in task_numa_fold_samples()
and READ_ONCE() for curr->numa_sample_seq here and mm->numa_sample_seq
in init_numa_balancing() silences these data races.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index f4bb2a980072e..12db0d179b299 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c

[ ... ]

> @@ -998,7 +999,7 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned=
 long addr,
>  		young =3D ptep_test_and_clear_young(vma, addr, pte);
>  		young |=3D mmu_notifier_test_young(walk->mm, addr);
>  		if (young) {
> -			sw->node_pages[folio_nid(folio)]++;
> +			atomic_long_inc(&sw->node_pages[folio_nid(folio)]);
>  			sw->nr_young++;
>  		}
>  	}

[Severity: Medium]
Will executing an atomic_long_inc() on the shared mm->numa_sample_pages
array for every young 4 KiB PTE extend ptl hold times and bounce that
cacheline across sockets?

On 2-8 node systems, mm->numa_sample_pages fits in a single cacheline
that sibling threads on remote nodes read in task_numa_fold_samples()
while the scanner performs up to 512 locked atomic RMWs per PMD under
ptl (and likewise under pmd_trans_huge_lock() and huge_pte_lock()).
Accumulating counts in a scan-local array or run-length accumulator and
flushing them with atomic_long_add() after dropping the page-table lock
avoids per-PTE atomics and mid-scan cacheline contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-feat-numab=
-series-v1-0-2af21ad24718@linux.dev?part=3D8

