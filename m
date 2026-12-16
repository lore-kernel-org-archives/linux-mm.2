Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C392B606A689
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 18:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KOcZaoTX
Received: by kanga.kvack.org (Postfix)
	id B33E46B05CC; Wed, 16 Dec 2026 13:07:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE52E6B05CD; Wed, 16 Dec 2026 13:07:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D3D06B05CE; Wed, 16 Dec 2026 13:07:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EAEA36B05CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:07:50 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 70D96160AE7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:07:50 +0000 (UTC)
X-FDA: 85550629500.17.B30E0C3
Received: from mta1.migadu.com (out-252.mta1.migadu.com [95.215.58.252])
	by imf01.hostedemail.com (Postfix) with ESMTP id 70B714000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:07:46 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KOcZaoTX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.252 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797444468;
	b=KswIRu7eYGFowMyEjUdnMc22JB+Etnx0ZRI3DmSrNYDofsVZpoPGtAS5I74hxn49jPKAh0
	07GEozlkkrrOpn9vUj+vptCxsDdRhxoaJgmJLkC9deo9onIbT1jwi15nWjK1/OZcaJVZ2a
	x3OjKimQca/YvaueaBCTHtDShiv2FAw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797444468;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yLTnAUtSpXMzQdgNqL6ppaF+sDu6zlPyHX8MFPWylNs=;
	b=bM476LVWeclUkYf/pmu5eA1pLz1UoZFBgqtRgMINb8p7ANARR1v0UIqVG38Pva1aq36Kwq
	v8xkpHoDc/6bcgficZF5tQJkDHc87vydHtVPiWvZzMJJacDZxo+sz20JrIVw9fbUD9mikr
	yH3pn/C1u+KA+Q79UXiC3xfw0o7eKSM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KOcZaoTX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.252 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=DpFDTE34fwgOHSn7F/NQK4PUSxu0d9SG9VPtPNXvNes=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797444463; v=1; x=1798049263;
 b=KOcZaoTXjeq8Y4rvzAHQkg2bYbHtww1450+v/xvvJ7fiKeaST46tEJTHU40YFEoHCgNFyU/y
 lmDYgzdN6E/V3xcJl/zKIUjbbBcNDeGgFESVUQL0mzvwcxtNPUMWr3DaFTIm7pJhgidjItaG9kw
 lsDFR67dbWEdj4vRnaXyrF14=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4333eb7bca931d25;
	Wed, 16 Dec 2026 18:07:42 +0000
X-Mizu-Trace-ID: 4333eb7bca931d25
X-Migadu-Flow: FLOW_OUT
Message-ID: <46e59c49-9b97-4a82-934c-944022e82c00@linux.dev>
Date: Wed, 16 Dec 2026 10:07:36 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 3/4] uprobes: Replace dup_mmap_sem with
 per-file synchronization
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: alexei.starovoitov@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <20261216034126.786115-4-jp.kobryn@linux.dev>
 <sashiko-outbox-272025@kernel.org>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <sashiko-outbox-272025@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hp4i3xum3annafefisds4jpwx5kpdhea
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 70B714000F
X-HE-Tag: 1797444466-13288
X-HE-Meta: U2FsdGVkX19IK+TPRjDTMQ1dSP9g+NdOKQqKrT7Oek856+bd4vEEXeUvb9nUIjqi6dciv3VlxfwS+qs1LbI3pDQCyf/vVhQsS3cu6fQgZaHhWB1sWFa/zCBnphLC28d3UCfmv8xjs3J2oz1XfM/Zv9KA7wfdY1JWSCe+5SFforEWTTBfqg2FL41+QPyrfICXIhq/G1yRf06/BOVPBxpVIvdreRxPMSIhvKOecTRuufaKpWwc2E/1fttTgGvReNf9IauVDzT9Us6PKDcnTY0I/TJJlSYhya8VdafhodkHOCTcBm/lGYqFH32NSHZ8S6To9EFh7RESjoGs+iUTUadK2+tX6QZ9jKZTqe69brnJEpVDhXfv76sO6S87mKxcKJeKx2FiUwVJwVU8B9IfmMRzglhbnHmvlPPR4QlHkYuz0VLeVOO6RcDE54qfPxgWs7q6APQV+XGeYTK0KhR3/vm3r2Ev/mwxxlpMcY9gndojTua8u8PFBVF2PxquraChNhjnEVdsojNORUFwHRR0VyW5QwLjcFMd7BuF9YL7lTonCf5dX5AAirn8TiSQ+NWAdbFxI4oDwVbnQ4K6E09kkcZgbK7sdbBPijByOj1DOd/HZS+m35JmIjeCXSBYpv53rCceVrOV25f5bIkXSUBeGrtovBzBHlJp6WC1B3h4QBfbACdWREbuRFeHk0FRHUlHN5DRe6mIf7GrZDDXg3TyAh+cd8IF5EqcPD41syxqjhafYXGDNV+33kOum3qBaYH5Hc/EvlFHBHY+g/o5APFP6nUyk6w7n/8URqzDne2HtbXeUNF/naPnngJvj1+9n/F1VXwOoVajNhUyLzEaUgD6X7ea00+eKcdB4b/lfZViMtS9xb9aQ+f8yGfCzyECR00zeJvjRKl1g+at8alxufQwIdgVrv/lIpccvaBCT3w1tr1grqbIRls+56mlQIKLgXOcc7W3b/HVSsK2/XrAy/NjvW6
 ofp56uFz
 i+qv0HFzp3VQ/daR88QeZiWctIbSShcosF5PTz4etPPVwV07jOt1iQTY/3wKRfx4FwkIGwM3OhQZuuSmvV27629kOfgpH7ER3rsnhMGC7IdA2A8TORX5sbcwOd0A1GLLbuR+CgCMKIZncUWj4yHPdihpgAJsqWBgFoxKmJikzIVfjQNtXcmDir27lExLYzmuaWpPi/cdQatAMwbXLdWruEw4JYAHg2QVWg0ycWMJK6ObdEv1GP67rpJEBzOWXV7RBar8Pjl54nely2Y+t9TZ2Q41UGpIRYBuAl/CntbtQl/eLYmXAOCY6YVcgM4RNa8U9ubRYDa4D51LaZOg7TwJQ1Q6D/s11S27v3YtxCu24lFVTnosMN38Y4q1PgHB7Ib75Zl/ETCEvr2E5YzBcx123W3Hi+A04IBU/t455moD9GCp8EXdfJMtMJ2bGJ51i6LDFxlJZJbz21A23aTag+e0tLF8uoe3Zw3je8P2/SYZYNRn702nn3NDE0+ARa2OhMaGXlvBfkPcykuDfYwWvBb+iuD+ell6U6cINNwlGlKj+N90d41dub9btfAIBeqCHCmLGBk22Kb2a0VpCnJ/5gNXxtyCkKlLL6W9RTgHUStMPR/xzlwuTOWH25gap6UGm17T9H7QR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 8:00 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] uprobes: unguarded remove_breakpoint() in
>   uprobe_flush_pending_mm()
> - [High] uprobes: unaccounted GFP_KERNEL fixup amplification in
>   dup_mmap()
> - [Medium] uprobes: O(M) COW breaks for active probes in
>   uprobe_flush_pending_mm()
> - [Medium] uprobes: 13-bucket mutex contention in dup_mmap() via
>   uprobe_queue_fixup()
> - [Low] uprobes: bitwise OR of negative errnos in
>   register_for_each_vma()
> - [Low] uprobes: packed uprobes_fork_deferred in __read_mostly causes
>   false sharing
> - [Low] fork: dead if (!err) branch left in dup_mm() error path
> --
> 
> commit 3d961b2087af6c834d2768fa2e734a774962a0fb
> Author: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>
> 
> uprobes: Replace dup_mmap_sem with per-file synchronization
> 
> This commit removes the global dup_mmap_sem rwsem and replaces it with a
> per-mapping counter table and per-mm deferred fixup list to synchronize
> uprobe registration/unregistration with fork().
> 
>> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
>> index c47b1ee266d51..0cfc65242e1a4 100644
>> --- a/kernel/events/uprobes.c
>> +++ b/kernel/events/uprobes.c
>> @@ -51,7 +50,21 @@ static seqcount_rwlock_t uprobes_seqcount = SEQCNT_RWLOCK_ZERO(uprobes_seqcount,
>>  static struct mutex uprobes_mmap_mutex[UPROBES_HASH_SZ];
>>  #define uprobes_mmap_hash(v)	(&uprobes_mmap_mutex[((unsigned long)(v)) % UPROBES_HASH_SZ])
>>  
>> -DEFINE_STATIC_PERCPU_RWSEM(dup_mmap_sem);
>> +atomic_t uprobes_fork_deferred[1 << UPROBES_FORK_DEFERRED_BITS] __read_mostly;
> 
> [Severity: Low]
> Should uprobes_fork_deferred be kept out of __read_mostly and cacheline
> aligned?
> 
> Putting 256 mutable 4-byte counters in __read_mostly without alignment
> shares boundary cachelines with unrelated read-mostly globals and packs
> 16 buckets per 64-byte line.  During a uprobe toggle, atomic_inc() and
> atomic_dec() bounce those cachelines against concurrent fork() callers
> checking uprobes_fork_deferred_check() inside i_mmap_lock_write().

The thought was fork() being the frequent reader, while
register_for_each_vma() was the less frequent writer. I can add
alignment though so it won't share cachelines, and make sure
to comment as well.

> 
> [ ... ]
> 
>> +/* Queue the fixup in the associated mm-specific uprobes_state. */
>> +static int __queue_uprobe_fixup(struct uprobe *uprobe,
>> +		struct vm_area_struct *vma, unsigned long vaddr)
>> +{
>> +	struct uprobe_fixup *fixup;
>> +
>> +	mmap_assert_write_locked(vma->vm_mm);
>> +
>> +	fixup = kmalloc_obj(*fixup);
>> +	if (!fixup)
>> +		return -ENOMEM;
>> +
>> +	fixup->uprobe = get_uprobe(uprobe);
>> +	fixup->file = get_file(vma->vm_file);
>> +	fixup->vaddr = vaddr;
>> +	list_add_tail(&fixup->list,
>> +		&vma->vm_mm->uprobes_state.pending_fixups);
>> +
>> +	return 0;
>> +}
> 
> [Severity: High]
> Can an unprivileged user pin gigabytes of unaccounted kernel memory here
> during fork()?
> 
> kmalloc_obj(*fixup) uses GFP_KERNEL instead of GFP_KERNEL_ACCOUNT, so
> these allocations are not charged to the forking task's memory cgroup.
> If a shared library has many uprobes attached and a toggle is in flight,
> a task mapping that file up to vm.max_map_count times allocates one
> uprobe_fixup per (VMA, uprobe) pair in dup_mmap() -> uprobe_queue_fixup()
> with no deduplication and no fatal_signal_pending() check, holding all of
> them until uprobe_flush_pending_mm() runs.
> 
> With 65,530 VMAs and 1,000 uprobes, a single fork() pins around 4 GB of
> unaccounted slab memory, bypassing cgroup limits and risking host OOM.

Agreed. I'll pursue an alternative deferral mechanism that doesn't
involve allocation.

> 
> [ ... ]
> 
>> @@ -1312,7 +1363,9 @@ register_for_each_vma(struct uprobe *uprobe, struct uprobe_consumer *new)
>>  		    vaddr_to_offset(vma, info->vaddr) != uprobe->offset)
>>  			goto unlock;
>>  
>> -		if (is_register) {
>> +		if (mm->uprobes_state.in_fork) {
>> +			err |= __queue_uprobe_fixup(uprobe, vma, info->vaddr);
>> +		} else if (is_register) {
> 
> [Severity: Low]
> Can bitwise-ORing __queue_uprobe_fixup()'s return value into err corrupt
> the errno returned by register_for_each_vma()?
> 
> When is_register is false, the loop does not stop on the first error, so
> an -ENOMEM here ORed with an earlier failure such as -EFAULT produces an
> unrelated errno (-ECHILD) that propagates out of uprobe_apply().
> Preserving the first error instead of using |= avoids this.

Will fix.

> 
> [ ... ]
> 
>> +int uprobe_queue_fixup(struct vm_area_struct *vma)
>> +{
>> +	struct list_head candidate_uprobes;
>> +	struct uprobe *uprobe, *u;
>> +	struct inode *inode;
>> +	int ret = 0;
>> +
>> +	if (!valid_vma(vma, false))
>> +		return 0;
>> +
>> +	inode = file_inode(vma->vm_file);
>> +	if (!inode)
>> +		return 0;
>> +
>> +	mutex_lock(uprobes_mmap_hash(inode));
>> +	build_probe_list(inode, vma, vma->vm_start, vma->vm_end, &candidate_uprobes);
> 
> [Severity: Medium]
> Can acquiring uprobes_mmap_hash(inode) here stall fork() and the parent's
> mmap_lock behind unrelated uprobe_mmap() calls?
> 
> dup_mmap() calls uprobe_queue_fixup() while holding both oldmm->mmap_lock
> and mm->mmap_lock for write, even on a 1-in-256 hash collision for a file
> with no uprobes attached.  uprobes_mmap_mutex[] has only 13 buckets, and
> uprobe_mmap() holds the same bucket mutex across install_breakpoint()
> disk I/O and get_user_pages_remote().
> 
> While register_for_each_vma() is stalled on another process's busy
> mmap_lock, uprobes_fork_deferred stays non-zero, so concurrent forks can
> block on that mutex while holding oldmm->mmap_lock for write.

This should go away with a different deferral mechanism.

> 
> [ ... ]
> 
>> +/* Use after fork to drain pending fixups for given mm. */
>> +void uprobe_flush_pending_mm(struct mm_struct *mm)
>> +{
>> +	struct uprobes_state *state = &mm->uprobes_state;
>> +	struct list_head *fixup_list = &state->pending_fixups;
>> +	struct uprobe_fixup *fixup, *f;
>> +
>> +	mmap_write_lock(mm);
>> +
>> +	list_for_each_entry_safe(fixup, f, fixup_list, list) {
>> +		struct vm_area_struct *vma;
>> +
>> +		vma = find_vma(mm, fixup->vaddr);
>> +		if (!vma || (fixup->vaddr < vma->vm_start) || !valid_vma(vma, false))
>> +			goto loop_discard;
>> +		if (file_inode(vma->vm_file) != fixup->uprobe->inode)
>> +			goto loop_discard;
>> +		if (vaddr_to_offset(vma, fixup->vaddr) != fixup->uprobe->offset)
>> +			goto loop_discard;
>> +
>> +		if (filter_chain(fixup->uprobe, mm)) {
>> +			if (valid_vma(vma, true))
>> +				install_breakpoint(fixup->uprobe, vma, fixup->vaddr);
> 
> [Severity: Medium]
> Does calling install_breakpoint() on every queued fixup break COW for all
> already-installed uprobes in the forked child?
> 
> When uprobes_fork_deferred_check() hits (including on a hash collision),
> uprobe_queue_fixup() queues every uprobe overlapping the VMA.  During
> flush, install_breakpoint() -> uprobe_write() passes
> FOLL_WRITE | FOLL_SPLIT_PMD to get_user_pages_remote() before
> verify_opcode() checks whether the breakpoint is already present.
> 
> Because fork() cleared PageAnonExclusive on the shared probed pages, GUP
> forces a write fault and 4 KB page copy for every already-active probe in
> the child, duplicating anonymous RSS even though no opcode changes.

I'll have to add a check on the child's page to see if the breakpoint is
already installed. Then only call install_breakpoint() if not present.

> 
>> +		} else if (remove_breakpoint(fixup->uprobe, vma, fixup->vaddr) &&
>> +				!fatal_signal_pending(current)) {
>> +			uprobe_warn(current, "remove after fork, leaking uprobe");
>> +			get_uprobe(fixup->uprobe);
>> +		}
>> +
>> +loop_discard:
>> +		free_uprobe_fixup(fixup);
>> +	}
> 
> [Severity: High]
> Is it safe to call remove_breakpoint() here without checking
> MMF_HAS_UPROBES or synchronizing with prepare_uprobe()?
> 
> Because build_map_info() prepends VMAs LIFO and dup_mmap() inserts the
> child VMA after the parent, register_for_each_vma() can queue a fixup on
> the child before prepare_uprobe() has initialized uprobe->arch on the
> parent:
> 
> CPU0 (register_for_each_vma)        CPU1 (uprobe_flush_pending_mm)
> build_map_info()
> mmap_write_lock(newmm)
>   __queue_uprobe_fixup(...)
> mmap_write_unlock(newmm)
>                                     mmap_write_lock(newmm)
> mmap_write_lock(oldmm)                filter_chain() -> false
>   install_breakpoint()                remove_breakpoint()
>     prepare_uprobe()                    set_orig_insn()
>       copy_insn() -> arch.insn            reads arch.flags / arch.insn
>       arch_uprobe_analyze_insn()            <-- data race / reads 0x00
> 
> Without checking UPROBE_COPY_INSN (with smp_rmb()) and MMF_HAS_UPROBES,
> set_orig_insn() races with prepare_uprobe() and can pass zeroed or torn
> bytes to uprobe_write_opcode().  If the child page contains a ptrace or
> gdb breakpoint, verify_opcode() treats it as ours and overwrites it with
> 0x00 (or removes a debugger breakpoint in an mm that never had uprobes).
> 
> In addition, if remove_breakpoint() fails (for example from an SDT
> ref_ctr underflow on an mm without uprobes, or a truncated file),
> get_uprobe() permanently leaks the uprobe in uprobes_tree while
> free_uprobe_fixup() immediately calls fput(fixup->file), leaving a
> dangling uprobe->inode pointer once the file is closed.
> 
> Similarly, in register_for_each_vma(), the in_fork branch queues fixups
> without checking MMF_HAS_UPROBES on unregister, so an -ENOMEM there can
> cause uprobe_unregister_nosync() to leak the uprobe even when the child
> has no uprobes.

Good points. I'll add the check for MMF_HAS_UPROBES to avoid
interfering with non-uprobe breakpoints. Also on the removal path, I'll
call prepare_uprobe() before remove_breakpoint() to avoid the race with
register_for_each_vma().

> 
> [ ... ]
> 
>> diff --git a/kernel/fork.c b/kernel/fork.c
>> index 120a56756abcc..de8f997e7f74d 100644
>> --- a/kernel/fork.c
>> +++ b/kernel/fork.c
>> @@ -1566,8 +1566,6 @@ static struct mm_struct *dup_mm(struct task_struct *tsk,
>>  	mmput(mm);
>>  	if (!err)
>>  		return NULL;
>> -fail_uprobe:
>> -	uprobe_end_dup_mmap();
>>  fail_nomem:
>>  	return NULL;
>>  }
> 
> [Severity: Low]
> Can the "if (!err) return NULL;" check be removed now that the
> fail_uprobe label is gone?  Both branches immediately return NULL.
> 

Yes, will remove.

