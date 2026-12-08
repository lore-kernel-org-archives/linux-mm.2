Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92CBF606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1IMmY+J
Received: by kanga.kvack.org (Postfix)
	id 8DE646B05B5; Tue,  8 Dec 2026 00:44:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88EEF6B05B7; Tue,  8 Dec 2026 00:44:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A4D16B05B8; Tue,  8 Dec 2026 00:44:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 532576B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:44:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C2E2C160B6C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:44:27 +0000 (UTC)
X-FDA: 85519725774.11.73F9392
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 135224000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:44:25 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j1IMmY+J;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796708666;
	b=Zr0se8KwX4dfdIeHAzaU/DFuEYR+hzZeRiCIHAU4KH2PN+i0b3heIQyhNZu1RooHqTCqZp
	HFDWpGcLK5G05QKTtPGkeXzKbzHR9DF6XZRWf/9HSzBVQ+j2i5mx0Xf0pDYm32oIuHD1sf
	cUOCmvtH72mNc4olgR5hmGklJr4wTZM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796708666;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xnBgXby9EdL9N8RcEzj70ofeKfpgcDXpcj8xi8Dt2PU=;
	b=TrRaKcmRIUq3b37v0f4sILMvz7J4/fBKtKrC9GuMHFKHKUp1W/dh9cn/P7wuvtcdPKxm7/
	QJLmkEj5EDzlllOE220tm94m7Ah0GjKt1f0kwwSmwIiUXQNpKU89Y3xYh/w48q30dQGFCn
	UEJ+g2JMqY8GrZRFfj7K22MD/xY8Rgo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j1IMmY+J;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E9EA61CDB;
	Tue,  8 Dec 2026 05:44:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D066B1F0092B;
	Tue,  8 Dec 2026 05:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708665;
	bh=xnBgXby9EdL9N8RcEzj70ofeKfpgcDXpcj8xi8Dt2PU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j1IMmY+JanUI3ryC4nR+LPjcDYQX5ThJX4BE7aYlIgwBEBmQYq89sFhkDMLFbDEcB
	 T85/mT0wlsdURdhgyQVY8CLCE/iR0bkQ+7Trs1wsDUKD8bZJWxKF0m7XEASF/O4JV3
	 ehuWEpSQYFMdOP2RZcF4Dj/Dfynrp2oOOmRGpJ1zBygy/0vKBDvxYvyR6eoN2wB47p
	 mnRHpwKCKnG3iGVd3QqTmHKJep1ahhVeZ6aQA6pCmM0uiagIUduVHfrsdh0msQxclW
	 am14ETfHqB0OBnp/fpnuQbpUlJBdaBWnH00EE4v2Lq1Elfkf0zF3PackGUmK+uBAYZ
	 DGGRWO/0zYwKw==
Message-ID: <sashiko-outbox-255824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v0 4/4] mm: Switch NUMA tiering balancing to use
 async promotion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bharata B Rao" <bharata@amd.com>, linux-mm@kvack.org
Cc: jic23@kernel.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, ying.huang@linux.alibaba.com, dave@stgolabs.net, yiannis@zptcorp.com, kinseyho@google.com, joshua.hahnjy@gmail.com, yuanchu@google.com, linyongting@bytedance.com
In-Reply-To: <20261207054318.416224-5-bharata@amd.com>
References: <20261207054318.416224-1-bharata@amd.com>
 <20261207054318.416224-5-bharata@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:44:24 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 135224000E
X-Rspamd-Server: rspam03
X-Stat-Signature: c6iypfdongawyaq5mak6eed3wdepkfyy
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796708665-552284
X-HE-Meta: U2FsdGVkX1/a9V1uBEze2b9PkAiR3F+saCXVlx7SuDxb22uqdY9GgWyJASrRqKqHT7LIJ9OawPNsm+pme66yf/VKA1eX4C0EdgiVmCT1D4LS0fLZVcUK1U9O8yzffjJsKkTSLRr7x6x92DovJX+/LZzr3T6P5Ne1ib6hmb8ll8Temw/6voHGjoDyWWGCZLXtKdmIOP0KTWdzMJ9bDh5Il+SpY07WEff1mPS+PObcuZvyc3KCVX+5AAQMj0n7f7lYpbGWUdYZNOkk25MyYR2ZQ1NJQOnj+kAEeI4iqWeLvqsyTjfe1xUWGuIS9XhTyoaeQ2TSu9oXIgffXLJu/9/SK2D4irErogDHbbXkTqgnb56lGfdE73cyU3Y2IHnGwFQLfHaSd1AYRq05t9k+Biqqep1PO3XGTPFaWgNTtXOfAYu3SbBlXMHey6hHq3PpHxrxH68w93ElbKQd4Vrfn9wMZG/S8AFpBFd1V9FKIrltPUkQ/jOTpMsqLaMww0K6Cp2bSs+Z38Gqb7pOqZk3JfraO/xuH7favaMunN1rZZwvO0ThL81igZSJbJmr23I5MqEY3jJKJgPnvQoW0KYS2GMIYpS3MRpHfJGsn7PhK6secdtCn9Zf3swyxEc+Z0nl5w8AGo17RG1wgNH+iywMYc0XixWZ9KWS5a6ULxwsuveg8KXTB0bnDSIYHB/02d0ivaVXpJco/o0fFQlZa+CsnVO2YlaeQBnA8uzhlhhPoRAFu9MpwN34f6tFpjCXngrpjDRtpH3YdmDOMEiZPeqMvPuWriixyYgjr1xUhC16Nfd+hDE3m7ildY0j3UspZWu2G7W7UUdNNAdw8G4l2Tyez/KhsvQC9V8iJfc5nU02xCepuYbHJF50sWI7D17tB1/ITITu4L6FMQ+pcCYCszftALNc0XTRFX0dnjSwigtS0QWZ9WMLUu8Asd5fcZTZt/b5hN38AybJZxUkvzcfNUAzHnO
 CiZjL5ZB
 Ko6uXnluadD2qlYIKofGCu1XzE5FJtd7381irNqz0mOS6aMu51XFDJUuW8srxaCbZWwtibQHR+2veFFVi+CrYUdsR5jQaSzbYhscEU5X7g2RgapZyXE2puObPjLnplANYGunWEfaGKj+mgpZHO1dAUQHftbmyIR7zExO7X9fS9CD9CyuIiknRVjplaXDr2KyCx8IalyHpKbvNt67Zk8sh118l+q0iXhQXKnI1jOrqODfxFlmYg+IWDiDTlSvOH0zqQOqnAQZd05u3voC+y5KeZKYEV8Dr5jWBrOYc93rZl489HYlLH326R5n47kzpyd8ojCS1LjEbulJ0fzbJ761px9yCFVU4TxvMPI0aoVdOffkTBl2czcUtLaUt5QoPE1Csusa+QXSMTjq7IY/iWBOWH86KMKf2yD9pt38gjmMhIx8cvBJfJ2Jg/j+IsNRMtNTI0CVAdt1r1DgUqMuR99DG9DL2rzXVOTSVRPxkEwQUKcMlMKcV5AoLz8Zvsrd7O5Uy99VouWPlAdMdcpWVKFmusJSBJ99AfaY46NBN899jy4T0PKNsaGRtHoxmSqiXeBsfzoO9KmEcNaZPdE1ISRzZHcAclHRPLB6JBFn3vXlXWpbj5xJ+WRidyRGhu4WWNiIoO/atnrLZF89rR6pfiBEN6oJ/FkJUXW8PVHE4tJOmAy6BdGh0WoJgUsjqB8YrL69kOAdGaVfB3hm36otXZK40oDB6wo2OUsEBaV3RSXGLwsFiP7HDPOqDjNHCHhgZ6LA+LOrSvB1GgFKT5wCdHzs6kZ+Xsh6Dlj2FCB43qKZWUBRhmSiS1Ut+CcegYcxEGnSc6eG0T4E84HXm3U++djO7TW+BXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] mm: async promotion via kmigrated bypasses faulting task
  cpuset.mems
- [Medium] mm: unpinned PFN handoff to pghot allows PFN reuse to violate
  mempolicy
- [Medium] mm: racy batch->memcg key and RCU-only memcg check in async
  promotion
- [Medium] mm: async promotion delays kswapd wakeup and drops hot
  batches near high_wmark
- [Medium] mm: kmigrated_walk_pfns() pins all cold subsection pages
  before checking phi[]
- [Medium] mm: single polling kmigrated thread serializes NUMA tiering
  promotion
--

commit 5f498b7cbcf80cd10bd269396ffb01169305fe26
Author: Bharata B Rao <bharata@amd.com>

mm: Switch NUMA tiering balancing to use async promotion

This commit changes do_huge_pmd_numa_page() and do_numa_page() to hand off
lower-tier NUMA hinting faults to pghot_request_promotion() for
asynchronous promotion by kmigrated instead of migrating synchronously in
fault context.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 75e8641bf9ff9..e7d141ba051fe 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c

[ ... ]

> @@ -2385,6 +2388,13 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *=
vmf)
>  					&last_cpupid);
>  	if (target_nid =3D=3D NUMA_NO_NODE)
>  		goto out_map;
> +
> +	if (folio_use_access_time(folio)) {
> +		pfn =3D folio_pfn(folio);
> +		promote =3D true;
> +		goto out_map;
> +	}
> +
>  	if (migrate_misplaced_folio_prepare(folio, vma, target_nid)) {
>  		flags |=3D TNF_MIGRATE_FAIL;
>  		goto out_map;

[Severity: High]
Can deferring promotion to kmigrated bypass the faulting task's cpuset.mems
confinement (here and in do_numa_page())?

When a task's cpuset.mems has two or more nodes (for example, nodes 0 and 2
while excluding top-tier node 1), task_numa_work() still scans it, and
numa_migrate_check() can return node 1 as target_nid without checking
cpuset_current_mems_allowed.  Previously, synchronous migration ran
alloc_misplaced_dst_folio() -> prepare_alloc_pages() in the faulting task's
context, which constrained the allocation to cpuset_current_mems_allowed.

Because kmigrated runs in the root cpuset with all online nodes allowed,
promote_misplaced_memcg_folios() will now allocate on target_nid and promote
the confined task's pages onto a disallowed top-tier node.  Checking
node_isset(target_nid, cpuset_current_mems_allowed) before setting promote
would preserve cpuset.mems enforcement.

[Severity: Medium]
Does skipping migrate_misplaced_folio_prepare() here (and in do_numa_page())
delay kswapd wakeup and cause hot promotion bursts to be dropped when
top-tier memory is near high_wmark?

Previously, migrate_misplaced_folio_prepare() called wakeup_kswapd()
immediately on a hinting fault when migrate_balanced_pgdat() failed, so
demotion started right away.  Now kswapd stays asleep for up to
kmigrated_sleep_ms until kmigrated_walk_pfns() runs, where
pghot_claim_promotion() clears PGHOT_MIGRATE_READY before
migrate_misplaced_folio_prepare() wakes kswapd and returns -EAGAIN,
discarding the entire queued burst while kswapd is still starting.

In addition, when top-tier free memory is just above high_wmark,
kmigrated_walk_pfns() checks migrate_balanced_pgdat() one folio at a time
while isolating up to kmigrated_batch_nr folios (up to 128 MB to 1 GB for
2 MB THPs), so alloc_misplaced_dst_folio() fails without reclaim and drops
the remaining batch.  Dirty file folios also now get marked in hot_map and
scanned before being rejected in migrate_misplaced_folio_prepare().

[Severity: Medium]
Will unconditionally diverting all lower-tier promotions into pghot create a
single-core throughput bottleneck and an idle-to-active polling delay?

kmigrated_run() creates only one kmigrated thread per lower-tier node, so
all scanning, isolation, unmapping, TLB invalidation, and page copying for
a lower-tier node are serialized onto one CPU instead of scaling across
faulting CPUs, and kmigrated_walk_pfns() flushes batches whenever target
nid or memcg changes.

Moreover, pghot_request_promotion() sets PGDAT_KMIGRATED_ACTIVATE without
calling wake_up(&pgdat->kmigrated_wait) (there is no wake_up caller for
kmigrated_wait), so an idle kmigrated always waits out the remainder of
kmigrated_sleep_ms before starting promotion and wakes periodically even
while idle.

[ ... ]

> @@ -2416,6 +2426,19 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *=
vmf)
>  	update_mmu_cache_pmd(vma, vmf->address, vmf->pmd);
>  	spin_unlock(vmf->ptl);
> =20
> +	/*
> +	 * Account the fault on the top-tier target only if pghot accepted the
> +	 * request. Otherwise nid stays on the lower-tier source node, which
> +	 * task_numa_fault() ignores in tiering mode.
> +	 */
> +	if (promote && !pghot_request_promotion(pfn, target_nid))
> +		nid =3D target_nid;

[Severity: Medium]
Can passing an unpinned raw PFN to pghot_request_promotion() after dropping
vmf->ptl allow PFN reuse or a concurrent mbind() to violate MPOL_BIND or
single-node cpuset.mems placement (here and in do_numa_page())?

pghot_request_promotion() records the target nid in hot_map->phi[] by PFN
and drops its temporary folio reference, and page freeing does not clear
pending hot_map->phi[] entries:

CPU0 (Task A)                    CPU1 (Task B)        kmigrated
do_numa_page()
  pfn =3D folio_pfn(folio)
  pte_unmap_unlock()
  pghot_request_promotion(pfn,
                          nid)
munmap() -> frees pfn
                                 allocates pfn under
                                 MPOL_BIND (low tier)
                                                      kmigrated_walk_pfns()
                                                        claims stale pfn
                                                        migrates to nid
                                                          <-- policy bypass

Because kmigrated_walk_pfns() passes vma =3D=3D NULL to
migrate_misplaced_folio_prepare() without revalidating folio identity or
mempolicy, Task B's folio is promoted onto the stale target_nid in
violation of its NUMA binding.

[Severity: Medium]
Does feeding hinting faults into pghot expose two memcg reparenting races
in kmigrated_walk_pfns() and promote_misplaced_memcg_folios()?

First, kmigrated_walk_pfns() caches an uncounted struct mem_cgroup pointer
in batch->memcg across rcu_read_unlock() and cond_resched().  If that
cgroup is offlined while its folio sits in batch->folios, ABA slab reuse
can mix unrelated live memcgs into one batch:

kmigrated                        cgroup offline / alloc
kmigrated_walk_pfns()
  memcg =3D folio_memcg(folio1)    /* cgroup C */
  batch->memcg =3D memcg
  list_add(&folio1->lru, ...)
  cond_resched()
                                 __memcg_reparent_objcgs()
                                   WRITE_ONCE(objcg->memcg, parent)
                                 C freed after RCU grace period
                                 new cgroup C2 reuses C's address
  memcg =3D folio_memcg(folio2)    /* C2 =3D=3D batch->memcg */
  list_add(&folio2->lru, ...)      <-- mixes parent and C2 in batch

Second, promote_misplaced_memcg_folios() checks
VM_WARN_ON_ONCE(folio_memcg(f) !=3D folio_memcg(first)) under rcu_read_lock=
()
alone, without cgroup_mutex or lruvec->lru_lock.  Concurrent
__memcg_reparent_objcgs() updates iter->memcg one entry at a time, which
can fire spurious warnings (and panic under panic_on_warn) even without ABA
reuse, while ABA-mixed batches also misattribute NUMA_PAGE_MIGRATE and
PGPROMOTE_SUCCESS stats to the wrong cgroup.

[Severity: Medium]
Does activating kmigrated_walk_pfns() via pghot_request_promotion() pin
every cold page in a hot 2 MB subsection before checking hot_map->phi[]?

For each PFN in a hot subsection, kmigrated_walk_pfns() calls
folio_try_get() and folio_put() before pghot_claim_promotion() checks
PGHOT_MIGRATE_READY.  On sparse 4 KB workloads this adds up to 512x atomic
refcount round-trips per hot page and transiently elevates _refcount on
cold neighbors, which can cause speculative refcount-check failures in
concurrent COW, folio splitting, compaction, or reclaim.

Similarly, kmigrated_do_work() runs an unconditional atomic
test_and_clear_bit(PGHOT_SECTION_HOT_BIT, &hot_map->flags) on every cold
128 MB section on each pass instead of pre-checking with test_bit(),
dirtying every section's hot_map cacheline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207054318.4162=
24-1-bharata@amd.com?part=3D4

