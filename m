Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D554F606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 04:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XefKiE24
Received: by kanga.kvack.org (Postfix)
	id 9DDF26B05B2; Tue, 15 Dec 2026 23:00:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98F1F6B05B3; Tue, 15 Dec 2026 23:00:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A4126B05B4; Tue, 15 Dec 2026 23:00:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4FE156B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:00:38 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id ACF0BC08B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:00:37 +0000 (UTC)
X-FDA: 85548494514.07.7C2D1DB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id E04E720016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:00:35 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XefKiE24;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797393636;
	b=QUKCA/Ed/Hq2m9ODxejGBDHMlybKQivn8tHZfGzI6XQztWaS65WZ66jSGlcqfk7YvPfAWI
	emqU/8OAfFc2rU/7RMs7x8RMYo170/RRcPjjtHu9MoQcpqRRYVr2TXIgrVOLj4T836LAv+
	4R4WH/TDG6MfZdRm6lqWcM/ZVdlD0Aw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797393636;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OLlmXObTzfkxKG6xcFnI/lHOyXDJD3KQPCnqip/Z0wI=;
	b=ZTHvloeKaf71QNVDppePQTsyDC+Ym+bCdkN8pTfz7K1zlHbLECawx+cqbG00MxLcglbFkA
	vwerBVNC7nqrv4m3RFcg5EMDUBuUbjl4oifxLm8d+YyNRKhNsGafwg4LNk14IpMXcfxa8x
	QUYgFrYg/e1uZCM54pCtlcsQMSbDHw4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XefKiE24;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C19EF43439;
	Wed, 16 Dec 2026 04:00:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3C61F00936;
	Wed, 16 Dec 2026 04:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393634;
	bh=OLlmXObTzfkxKG6xcFnI/lHOyXDJD3KQPCnqip/Z0wI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XefKiE24FzGVTm9uGt8D0dDqmsUJNy2DqCu4efm1PGWR/SL3X6moQvIjGDThzpaoK
	 FAliLPYIowJlnLJUjpT+Cp82K0PmOlYWbDPkuAgPMp+P/R/M2o913w1/bml0FlCJyx
	 OuMf/2nk1O4PRJ6QHA82jJpA7dRRC2OVCI5a1igmOIH7Np1VVLLrPLInrdnxgNHqvQ
	 p+qJE3amtU6neBRa0F6F6K69IXBBl3/E7Cx6uId/xUqfVj+UJ0DKz7OkrfjJtI8c7u
	 7yrUYbFx4/YJ9SSNAfj9A4xefeAxqxQ2EPR+w5hlOmhbVO1SA9SKJoegTGxjfsRld0
	 cNTwbLtTnCfag==
Message-ID: <sashiko-outbox-272025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 3/4] uprobes: Replace dup_mmap_sem with
 per-file synchronization
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SlAgS29icnluIChDcm93ZFN0cmlrZSk=?= <jp.kobryn@linux.dev>, bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com, peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: alexei.starovoitov@gmail.com, eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org, hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org, x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com, andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com, linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216034126.786115-4-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <20261216034126.786115-4-jp.kobryn@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 04:00:31 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E04E720016
X-Stat-Signature: bodwko4j95nqamnmky8sm5u3ykjw8b7r
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797393635-96554
X-HE-Meta: U2FsdGVkX19l9L/p2lmgjChtF9iAVKk4c1K+9V30YxgB4Co45oq16a5WCvPD8WfNYrEav9eJ+sv1REoNknsYzqbFbBZB5HvObASD5selxCMXr8w89iXO60F37QX2ZjIA4PixLXyyBSZqyPg1tfqcU/3Fjo5BWC5AcCuNkb5Mq6Rn5MuJldyMbqyMxVrURTeJ0UzsckkGptvzRvKbamRZr9Qci9nfz3I5WsbaKUUb3sSgloaAg1j52ayH5PgOXIfWsNcEB48KzHh1oNgQy654Jn09iN+SKO0DKr5LALzZW6kzjN1OacXiGeHC7yCIiMZivbu58SyC4ZKJk4F5YfZdmivND3xKx3UDKHheRDsFbO1UQPTl8PGduyiswaEHPJ/Bqx/c8g9g3jI0bwvy3r31AjNBmKH9CyMvzWP1A7cYYiA7dh5e9g2jiN77V8/7e8+Zfmi1DrWVnb3S7UkMGc0OVtAg03r2Ztl0KsG5Wj4qOfxXHccLmvp5/m1EyBZbZTihxGCxm6Z7DXy6igjbTYjnX4PjlRvgupdIKESm0J8rFo4L6tph23EgJ8mZUvG7am6MCAjAEBmForjjhzjDcvqRjur1C4qEHHbKrR7BYWQ0XMX91Ejpj8yuAj6fj6EtJOtw0KUojKSHN/5aEMmXUOsLZfBXfNYn8kzxRuyspTeAQv0hq49hrQH04aGlngo8WtmErpjScrAZwrucM+Fbg8KVzMoEnTKtLml0HocGpDw+WcEw+SfsKf4uTuPScyRRQ8v/CNdZRp/Ip0X7aEvTh79vAWgyzDs+j8w560tbGFWpppGLccR0LIPgXoydjoUvzwIG8t37S4JHJ1UvNIrdbyY6DtFouhw3U34QbmfoT4+uCAb1icjTcpxoeYTzJR6Bw5mlsH7TS2jt6SBJnMtfNpHrbIy2Fdtfbp25l/hmWlBq58oNawGzgKpM1/4M/CMvn/lEakZxhL5J/BYKW+pWUnv
 bdzkFHjE
 am5byoJFVkUvSEvYrC7VzjNmqv8QUz5i63p2cG0IpA+U5BA9DXtdDwBlH/4Dk8kDIun5RAYmkQFsyUtC8aMDapQazDNoYzs97G6Dw5vsSf8VEmaD6Mimtv7MtouBHZcqOhfef8ipjT1PwiA+YMU1/0wa5XCNtCzZYzPNpqP0YG6AnEyiOPDZIPtxRnvYvgj6kzceoHsDUwsCJlC7OZ7tkQ0shePVxuAs1ENUkihuSmncyYY/Imkdaj882rB137QkJ/qeP/T1IuvtIVytufZ1T2pEfbXI2SMKB+by1lXapSOR5se5abynEpNuDimPkyi3wCftDmRtaCB0dsyWaQZ+pUYFjly70xIGPbmRh5x0oSyuVL+72W2MsgRH4iNTyVVV2VRh51D5roo/IF50HPAvi2SlPPzWldyKouLXed0AY5Bc5ksh8vFLFWxMtdb9V7pw5iz2FASoikvPiBlI81uu7YfZ2T0KIFDWvhuMl7rholR31TbK15DR59si1oeQ2IFUkjrZrOkY5CzSVQEQbjLSXInN/JR8bgD9pLaWb+bGwkBdexSLwOAfEW0Vv+uR+n6dsEb7LFPFiwYcFmsmxOKKW483lwPokg66BEemprnvn26YUzehsuphzOKqUbbNOmzU6oZQJt+/GPjrSsytKeN6+J4d2oc5OSTRuMVTiNBjYHUGKEAqr4OPx04D8pPTvxmAA1UgTGdUUwMxuVJacapwEKtJoTk/k5RbqIyZajbBt+o3uq2LCiZcHgru6sSegjvCoSAjpDITzxU3OPGuL2pCrtaLkZGYxd50DhiCHRv0CkE3KG/SfQGVzoPv/f9YUAgFLIzik0J/aEm1Yfl0q+4TgIZAyHNRobLnizSnLCxlI6yohB3Tsvlqa8yOAwsj3f/rh7CzF63FcAVZ0w4QnA05cfvEc8Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] uprobes: unguarded remove_breakpoint() in
  uprobe_flush_pending_mm()
- [High] uprobes: unaccounted GFP_KERNEL fixup amplification in
  dup_mmap()
- [Medium] uprobes: O(M) COW breaks for active probes in
  uprobe_flush_pending_mm()
- [Medium] uprobes: 13-bucket mutex contention in dup_mmap() via
  uprobe_queue_fixup()
- [Low] uprobes: bitwise OR of negative errnos in
  register_for_each_vma()
- [Low] uprobes: packed uprobes_fork_deferred in __read_mostly causes
  false sharing
- [Low] fork: dead if (!err) branch left in dup_mm() error path
--

commit 3d961b2087af6c834d2768fa2e734a774962a0fb
Author: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>

uprobes: Replace dup_mmap_sem with per-file synchronization

This commit removes the global dup_mmap_sem rwsem and replaces it with a
per-mapping counter table and per-mm deferred fixup list to synchronize
uprobe registration/unregistration with fork().

> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index c47b1ee266d51..0cfc65242e1a4 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -51,7 +50,21 @@ static seqcount_rwlock_t uprobes_seqcount =3D SEQCNT_R=
WLOCK_ZERO(uprobes_seqcount,
>  static struct mutex uprobes_mmap_mutex[UPROBES_HASH_SZ];
>  #define uprobes_mmap_hash(v)	(&uprobes_mmap_mutex[((unsigned long)(v)) %=
 UPROBES_HASH_SZ])
> =20
> -DEFINE_STATIC_PERCPU_RWSEM(dup_mmap_sem);
> +atomic_t uprobes_fork_deferred[1 << UPROBES_FORK_DEFERRED_BITS] __read_m=
ostly;

[Severity: Low]
Should uprobes_fork_deferred be kept out of __read_mostly and cacheline
aligned?

Putting 256 mutable 4-byte counters in __read_mostly without alignment
shares boundary cachelines with unrelated read-mostly globals and packs
16 buckets per 64-byte line.  During a uprobe toggle, atomic_inc() and
atomic_dec() bounce those cachelines against concurrent fork() callers
checking uprobes_fork_deferred_check() inside i_mmap_lock_write().

[ ... ]

> +/* Queue the fixup in the associated mm-specific uprobes_state. */
> +static int __queue_uprobe_fixup(struct uprobe *uprobe,
> +		struct vm_area_struct *vma, unsigned long vaddr)
> +{
> +	struct uprobe_fixup *fixup;
> +
> +	mmap_assert_write_locked(vma->vm_mm);
> +
> +	fixup =3D kmalloc_obj(*fixup);
> +	if (!fixup)
> +		return -ENOMEM;
> +
> +	fixup->uprobe =3D get_uprobe(uprobe);
> +	fixup->file =3D get_file(vma->vm_file);
> +	fixup->vaddr =3D vaddr;
> +	list_add_tail(&fixup->list,
> +		&vma->vm_mm->uprobes_state.pending_fixups);
> +
> +	return 0;
> +}

[Severity: High]
Can an unprivileged user pin gigabytes of unaccounted kernel memory here
during fork()?

kmalloc_obj(*fixup) uses GFP_KERNEL instead of GFP_KERNEL_ACCOUNT, so
these allocations are not charged to the forking task's memory cgroup.
If a shared library has many uprobes attached and a toggle is in flight,
a task mapping that file up to vm.max_map_count times allocates one
uprobe_fixup per (VMA, uprobe) pair in dup_mmap() -> uprobe_queue_fixup()
with no deduplication and no fatal_signal_pending() check, holding all of
them until uprobe_flush_pending_mm() runs.

With 65,530 VMAs and 1,000 uprobes, a single fork() pins around 4 GB of
unaccounted slab memory, bypassing cgroup limits and risking host OOM.

[ ... ]

> @@ -1312,7 +1363,9 @@ register_for_each_vma(struct uprobe *uprobe, struct=
 uprobe_consumer *new)
>  		    vaddr_to_offset(vma, info->vaddr) !=3D uprobe->offset)
>  			goto unlock;
> =20
> -		if (is_register) {
> +		if (mm->uprobes_state.in_fork) {
> +			err |=3D __queue_uprobe_fixup(uprobe, vma, info->vaddr);
> +		} else if (is_register) {

[Severity: Low]
Can bitwise-ORing __queue_uprobe_fixup()'s return value into err corrupt
the errno returned by register_for_each_vma()?

When is_register is false, the loop does not stop on the first error, so
an -ENOMEM here ORed with an earlier failure such as -EFAULT produces an
unrelated errno (-ECHILD) that propagates out of uprobe_apply().
Preserving the first error instead of using |=3D avoids this.

[ ... ]

> +int uprobe_queue_fixup(struct vm_area_struct *vma)
> +{
> +	struct list_head candidate_uprobes;
> +	struct uprobe *uprobe, *u;
> +	struct inode *inode;
> +	int ret =3D 0;
> +
> +	if (!valid_vma(vma, false))
> +		return 0;
> +
> +	inode =3D file_inode(vma->vm_file);
> +	if (!inode)
> +		return 0;
> +
> +	mutex_lock(uprobes_mmap_hash(inode));
> +	build_probe_list(inode, vma, vma->vm_start, vma->vm_end, &candidate_upr=
obes);

[Severity: Medium]
Can acquiring uprobes_mmap_hash(inode) here stall fork() and the parent's
mmap_lock behind unrelated uprobe_mmap() calls?

dup_mmap() calls uprobe_queue_fixup() while holding both oldmm->mmap_lock
and mm->mmap_lock for write, even on a 1-in-256 hash collision for a file
with no uprobes attached.  uprobes_mmap_mutex[] has only 13 buckets, and
uprobe_mmap() holds the same bucket mutex across install_breakpoint()
disk I/O and get_user_pages_remote().

While register_for_each_vma() is stalled on another process's busy
mmap_lock, uprobes_fork_deferred stays non-zero, so concurrent forks can
block on that mutex while holding oldmm->mmap_lock for write.

[ ... ]

> +/* Use after fork to drain pending fixups for given mm. */
> +void uprobe_flush_pending_mm(struct mm_struct *mm)
> +{
> +	struct uprobes_state *state =3D &mm->uprobes_state;
> +	struct list_head *fixup_list =3D &state->pending_fixups;
> +	struct uprobe_fixup *fixup, *f;
> +
> +	mmap_write_lock(mm);
> +
> +	list_for_each_entry_safe(fixup, f, fixup_list, list) {
> +		struct vm_area_struct *vma;
> +
> +		vma =3D find_vma(mm, fixup->vaddr);
> +		if (!vma || (fixup->vaddr < vma->vm_start) || !valid_vma(vma, false))
> +			goto loop_discard;
> +		if (file_inode(vma->vm_file) !=3D fixup->uprobe->inode)
> +			goto loop_discard;
> +		if (vaddr_to_offset(vma, fixup->vaddr) !=3D fixup->uprobe->offset)
> +			goto loop_discard;
> +
> +		if (filter_chain(fixup->uprobe, mm)) {
> +			if (valid_vma(vma, true))
> +				install_breakpoint(fixup->uprobe, vma, fixup->vaddr);

[Severity: Medium]
Does calling install_breakpoint() on every queued fixup break COW for all
already-installed uprobes in the forked child?

When uprobes_fork_deferred_check() hits (including on a hash collision),
uprobe_queue_fixup() queues every uprobe overlapping the VMA.  During
flush, install_breakpoint() -> uprobe_write() passes
FOLL_WRITE | FOLL_SPLIT_PMD to get_user_pages_remote() before
verify_opcode() checks whether the breakpoint is already present.

Because fork() cleared PageAnonExclusive on the shared probed pages, GUP
forces a write fault and 4 KB page copy for every already-active probe in
the child, duplicating anonymous RSS even though no opcode changes.

> +		} else if (remove_breakpoint(fixup->uprobe, vma, fixup->vaddr) &&
> +				!fatal_signal_pending(current)) {
> +			uprobe_warn(current, "remove after fork, leaking uprobe");
> +			get_uprobe(fixup->uprobe);
> +		}
> +
> +loop_discard:
> +		free_uprobe_fixup(fixup);
> +	}

[Severity: High]
Is it safe to call remove_breakpoint() here without checking
MMF_HAS_UPROBES or synchronizing with prepare_uprobe()?

Because build_map_info() prepends VMAs LIFO and dup_mmap() inserts the
child VMA after the parent, register_for_each_vma() can queue a fixup on
the child before prepare_uprobe() has initialized uprobe->arch on the
parent:

CPU0 (register_for_each_vma)        CPU1 (uprobe_flush_pending_mm)
build_map_info()
mmap_write_lock(newmm)
  __queue_uprobe_fixup(...)
mmap_write_unlock(newmm)
                                    mmap_write_lock(newmm)
mmap_write_lock(oldmm)                filter_chain() -> false
  install_breakpoint()                remove_breakpoint()
    prepare_uprobe()                    set_orig_insn()
      copy_insn() -> arch.insn            reads arch.flags / arch.insn
      arch_uprobe_analyze_insn()            <-- data race / reads 0x00

Without checking UPROBE_COPY_INSN (with smp_rmb()) and MMF_HAS_UPROBES,
set_orig_insn() races with prepare_uprobe() and can pass zeroed or torn
bytes to uprobe_write_opcode().  If the child page contains a ptrace or
gdb breakpoint, verify_opcode() treats it as ours and overwrites it with
0x00 (or removes a debugger breakpoint in an mm that never had uprobes).

In addition, if remove_breakpoint() fails (for example from an SDT
ref_ctr underflow on an mm without uprobes, or a truncated file),
get_uprobe() permanently leaks the uprobe in uprobes_tree while
free_uprobe_fixup() immediately calls fput(fixup->file), leaving a
dangling uprobe->inode pointer once the file is closed.

Similarly, in register_for_each_vma(), the in_fork branch queues fixups
without checking MMF_HAS_UPROBES on unregister, so an -ENOMEM there can
cause uprobe_unregister_nosync() to leak the uprobe even when the child
has no uprobes.

[ ... ]

> diff --git a/kernel/fork.c b/kernel/fork.c
> index 120a56756abcc..de8f997e7f74d 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -1566,8 +1566,6 @@ static struct mm_struct *dup_mm(struct task_struct =
*tsk,
>  	mmput(mm);
>  	if (!err)
>  		return NULL;
> -fail_uprobe:
> -	uprobe_end_dup_mmap();
>  fail_nomem:
>  	return NULL;
>  }

[Severity: Low]
Can the "if (!err) return NULL;" check be removed now that the
fail_uprobe label is gone?  Both branches immediately return NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216034126.7861=
15-1-jp.kobryn@linux.dev?part=3D3

