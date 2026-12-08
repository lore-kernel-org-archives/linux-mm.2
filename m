Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5BAF606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daJwEUaV
Received: by kanga.kvack.org (Postfix)
	id 7D1566B00EF; Mon,  7 Dec 2026 21:58:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 783EA6B05BB; Mon,  7 Dec 2026 21:58:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64AD36B05BE; Mon,  7 Dec 2026 21:58:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BD9F56B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:58:56 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3F16E80B7F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:58:56 +0000 (UTC)
X-FDA: 85519308672.19.BDAF449
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8053FA0012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:58:54 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=daJwEUaV;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698734;
	b=U4sj3jY/IGautAukkzjLAO51rzCFQjroDLBHWMnZRvFukz21vacExt1EjLT9qxACYM3Q5A
	wf0iXulQiMtaogJKusE5mCtyWupySCEb5qjDjgp1/aaU8ped85YAgbNxh04VTYvU9QUiV/
	Ltd1bKKvHPatHFgAV4wjb8jxNPxHTyY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698734;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=seVShp1WB/fI4rVjD796OnhWKEW0pea75+QV0611unc=;
	b=OvS32sAZG8SCS4+Bc+OqN4BbMPnZzBJTgYc1Sh9D3zQROWGpY6isgciJ/1DIa9lM8F4iA5
	ELTyOx519slD5q2ykK6sHAjDQCKtAq/cph0cOGmMKnewIrz+HcORZXrbyefLMQi4VBc7gw
	ZR8qpFNZfYpEp6y5ovwkPRXVZsDZwqk=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=daJwEUaV;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39E0461F97;
	Tue,  8 Dec 2026 02:58:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42481F00936;
	Tue,  8 Dec 2026 02:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698732;
	bh=seVShp1WB/fI4rVjD796OnhWKEW0pea75+QV0611unc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=daJwEUaV/3oAMSkuxPLCXKO+Fz+/LF5BfjUbztFxYpFnuYEeHCixNRy2cGTuEE0Ia
	 MrBKxWWrkO/Nd7i7WAqc0hcgYn6OAYMwOozZ4z2OLwqiaQKpOjD17/xRurajFJtA6j
	 L5bEqB/GGyNMdCjqr+Ula4agqdcjTBLAz1VwL6RMHm8aRVt1lqGvShJ7vylVg3ZxFP
	 PO0x/fASxdKoaykc4UmqePNmBNe6ysQfUKG1BaNkoBhleHw6lXRr4lzAmS2JJJO18F
	 4FzDZpHcESaeBx9ij8F5zQjyHbjnJbE7UJobYqrpa7Oa46G8IzvSSXOSVrUdztEJk7
	 hUjjVJRc1kLGg==
Message-ID: <sashiko-outbox-255669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC mm/fs 1/1] mm, fs: Implement page cache pinning in fadvise
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabil S. Alramli" <dev@nalramli.com>, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, kees@kernel.org, akpm@linux-foundation.org, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org, shuah@kernel.org, oleg@redhat.com, elver@google.com, brauner@kernel.org, tglx@kernel.org
Cc: linux-mm@kvack.org, linux-perf-users@vger.kernel.org
In-Reply-To: <20261207025825.1253994-2-dev@nalramli.com>
References: <20261207025825.1253994-1-dev@nalramli.com>
 <20261207025825.1253994-2-dev@nalramli.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:58:50 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8053FA0012
X-Stat-Signature: pzaehotxy8suik375xqarho6wozsw75w
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796698734-626177
X-HE-Meta: U2FsdGVkX1+TNAAwSvWOXwum6cIQxUH89JE97kWdrURD694sybWjvbfA4/atfEA/mO+KAj6WonWOkJtjHkKSpFtCVfkvMTEJnvzmctqsSHuCfKRxEFXIzc3UA9px5chgGNJhCFTzqNUZ6plbuK5iwDV8FSp/halqRiRKrIk+syMM3wEfh6/LBow6BFw/aei/fmeGPNa1VZCh1BbNaUYW9PqqrZqGslQP/EvNQd6rExT/A3JQrS1lY9wNpry3VNtKdF/6U0Om0fN0PZzZzEBs9QgIxUsrjH0TJB7ILBxEGZlTZzeLE4R9PkUHNwa3k1BInSL4J3WcwgMZyTBQwjtIBeyfraTONeje92PGZEiqLKWqYijJWLOuqG/7fWR/yybJhtACkZ0XzVEgjXSU0DxJJpe545hqcNFGzbjd4lzlPyVAPtCZ9Cyg7Dcq3bKZFy+6lX6JKhO0qT3ouEtypBg2exbaMtye73esk/BpVYp1o+pxYr8YUG179rF1F738xB7loc2R7j4Q81YjvNN/3mI1S9UrZzXCdbFr9RoDN0Ng3e3wNOoOOh8TxzhCjqWlLDwMQUxsNp2n3qNbmkuY7vatQHp9H8mHY8arRpvhr/mS6dyht/UIRK1ZplKEJMa7FK2qH1peJP24ilTfmwoDq9ETcpRvlJhsjTH6WgYEJgfFJlNwOMU23pPztAhvUreXrjBq/q7zGQ/ZrllGIThgI1kLIa+EY+z5Kh7e7MLHHdngV7yLuw3e1sDCMM4EsAqIcm+Izz8SDCN8UX8WX8C5jjPDsDv7QofU8YTU0gfj9CaeGqFA9qQXnFZ4pGBLZSjtmfUbfRqmX0OKBLqEYjNC56TI54Lup8hn2bmpmqxDzTcA7d3xKLYMpj2wRHiTuMWfud5qu2wHrIwQ7Igaja9yzVU3ep7uUaNY5ml4fWysHdte/qI1nulYURLwWAwzoBbuF4r+9GGQZ5I47G8pjbe1A7Y
 LJ2BiD3A
 MGIAX6mhCmm06KTkucpqNRSNxdtcVyU30zc0L8+5JyOscg3SiQ1LuLsNZCGo7k2HNu4PX/Qe1QgtVURyfqjPWCEZCN3Mbu+Sb5Oiys30m9AIwcwQ5SOqIm4cKQejNfGvVU2dKuFL1wA8RCxRjVqHIlH6TjARypaLSRbPBBBOAJTSwqhp1wpmGRtUpTW6HGGu/wEt7hN2QeDRW01+omo+hXFdQ/S04hqYr/cZJJXUOZ2bQM/dTb0+gtsDcLwbpygX+3DXaHdeTDTd/A8Ql8Yy0icSUzyZI8QwR3MtM4uXfV//si6O2OApnKkHOPz9BYa+KrpLVYC61fi6+JAk+LRqaeQb6o77pcKKVe8o5wzw3i87gzExK9ocMuy+zF8BAmqWa0ZuMTg+X/gfeEgT6bDa9jRgcCy1EqJ8qR7wf8Tk6ETA/jX67D+momKRLC26G54/sxyfbwSGePaFEVVgaYi2JA9gsGbrijj+4bpH45/Rd4yFQ8T/dCqEEsf3UeylC2PJc7FhKKbkzSYRsJ7FzSAZ2BwA9mF13GXaJklSaOSGwqXaLRa8hdhYCn2Q+jSzL7wOvwpnnAklrvjyNKiftRrVhwXojRVPE/ruZzUicbBSBc011gehUGT95XBOXNNsxJBizAmk5MJL5d0ZtYpnGPB0+y0/yZOPEmrnoSiLVzGoi9Nbc++majM7T2bUYnNR0wUGpePVatoBefHzmyRNTNox5wCgUZJXhAUPi0fqZBA034mfoXnoH1xREBA4qxHz9jL9lh86JG9+gbioOHBWsZ9EwaYYP9qcB/pVz+l/M2mjIdyLaKUL35weebJytbmSNHSGR0c5auzBEq1f7qeItoQtDL8nenaDVbhNO4AjgUNkB8ZZ7KFo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 35 potential
issues to consider:
- [Critical] xfs: POSIX_FADV_PIN bypasses XFS_IOLOCK_SHARED in
  xfs_file_fadvise()
- [Critical] mm: POSIX_FADV_PIN allows unprivileged RAM pinning and
  GFP_ATOMIC drain
- [Critical] mm: infinite loop in generic_fadvise() when io_pages and
  ra_pages are zero
- [Critical] mm: unclamped len =3D=3D 0 loop hangs kernel and wraps on
  32-bit in fadvise
- [Critical] sched: pinned_folios placed after thread in task_struct
  overlaps UML fp[]
- [High] mm: per-task pinned_folios breaks io_uring, multithreading,
  execve()
- [High] mm: POSIX_FADV_UNPIN leaks pins after truncate or hole punch
- [High] sched: O(N^2) scan under task_lock() in
  task_pinned_folios_remove()
- [High] sched: task_pinned_pages_free() stalls RCU and delays exit
  unpinning
- [High] fork: task_pinned_pages_free() takes task_lock() in RCU softirq
  teardown
- [High] mm: POSIX_FADV_PIN long-term pins movable and CMA folios
  without migration
- [High] mm: POSIX_FADV_UNPIN cannot unpin folios removed by truncation
  or hole-punch
- [High] mm, io_uring: per-task pinned_folios breaks cross-thread,
  execve, and io_uring
- [High] mm: generic_fadvise() over-pins and cross-unpins large folios
  page-by-page
- [High] mm, fork: O(N^2) linear scan under task_lock() during
  POSIX_FADV_UNPIN
- [Medium] sched: 1 KiB task_struct bloat and unconditional fork/exit
  overhead
- [Medium] mm: POSIX_FADV_PIN over-pins large folios once per base page
- [Medium] mm: POSIX_FADV_PIN readahead-before-pin and FOLL_PIN LRU
  reclaim churn
- [Medium] mm: generic_fadvise() silently swallows errors on
  POSIX_FADV_PIN
- [Medium] selftests/mm: missing _GNU_SOURCE breaks fadvise_pin.c build
  plus warnings
- [Medium] selftests/mm: fadvise_pin.c lacks kselftest harness and uses
  flaky oracle
- [Medium] selftests/mm: broken error handling, flaky assert, and
  missing kselftest setup
- [Low] uapi: non-POSIX PIN/UNPIN constants added to POSIX_FADV_*
  namespace
- [Low] sched: pinned_folios after thread_struct widens usercopy
  whitelist
- [Low] mm: unaligned offset overshoots readahead range in
  POSIX_FADV_PIN
- [Low] selftests/mm: strncpy() size underflow buffer overflow in
  fadvise_pin.c
- [Low] selftests/mm: divide-by-zero SIGFPE loop and runtime bugs in
  fadvise_pin.c
- [Low] selftests/mm: modulo-by-zero SIGFPE and infinite signal loop in
  fadvise_pin.c
- [Low] selftests/mm: strncpy() size underflow buffer overflow in
  fadvise_pin.c
- [Low] selftests/mm: infinite goto main_1 loop on clock_gettime() error
- [Low] selftests/mm: use-after-free freeing thread args without joining
  workers
- [Low] selftests/mm: wrong struct size in calloc() for
  th_args_mem_allocator
- [Low] selftests/mm: 32-bit timeout overflow and 100% CPU busy-wait in
  fadvise_pin.c
- [Low] selftests/mm: concurrent lseek() offset race on dup()ed fds in
  fadvise_pin.c
- [Low] selftests/mm: async-signal-unsafe LOG() and thread-unsafe
  gmtime() race
--

commit 187577595e5b028986a57858a11527c6137b4505
Author: Nabil S. Alramli <dev@nalramli.com>

mm, fs: Implement page cache pinning in fadvise

This commit adds POSIX_FADV_PIN and POSIX_FADV_UNPIN advice values to
fadvise() to load pages into the page cache via POSIX_FADV_WILLNEED and
pin their folios with FOLL_PIN, tracking pinned folios in a per-task hash
table on struct task_struct.

> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index e4f6323d78555..77c6dee889275 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h

[ ... ]

> @@ -1690,6 +1695,10 @@ struct task_struct {
>  	/* CPU-specific state of this task: */
>  	struct thread_struct		thread;
> =20
> +#define TASK_PINNED_FOLIOS_HASH_SIZE 64
> +	/* type of list is struct task_pinned_node */
> +	struct list_head pinned_folios[TASK_PINNED_FOLIOS_HASH_SIZE];
> +
>  	/*
>  	 * New fields for task_struct should be added above here, so that
>  	 * they are included in the randomized portion of task_struct.

[Severity: Critical]
Does placing pinned_folios[] after struct thread_struct thread overlap
ARCH=3Dum's trailing flexible array?

On ARCH=3Dum, struct thread_struct ends with struct pt_regs regs, which wra=
ps
struct uml_pt_regs ending in unsigned long fp[].  Every UML FP save path
(such as copy_thread() -> get_safe_registers() and userspace() ->
get_fp_registers()) writes host_fp_size bytes into regs.fp, immediately
overwriting pinned_folios[].  When any task exits, task_pinned_pages_free()
walks those overwritten list heads and crashes the kernel, and unprivileged
users can overwrite pinned_folios[] with forged pointers via
copy_sc_from_user() on sigreturn.  Moving pinned_folios before thread avoids
overlapping the flexible array.

[Severity: Medium]
Is it necessary to embed a 64-bucket list_head array directly in every
struct task_struct?

This adds 1024 bytes (16 cachelines on 64-bit) of unswappable slab memory to
every task in the system, initializes all 64 list heads on every
dup_task_struct(), and acquires task_lock() to scan all 64 buckets in
__put_task_struct() even for tasks that never use fadvise().  A lazily
allocated pointer would avoid this overhead.  In addition,
task_pinned_folios_insert() and task_pinned_folios_remove() are exported
with non-GPL EXPORT_SYMBOL despite having no modular callers.

[Severity: Low]
Does placing pinned_folios[] after thread expose kernel pointers to the
CONFIG_HARDENED_USERCOPY whitelist?

On architectures without CONFIG_HAVE_ARCH_THREAD_STRUCT_WHITELIST,
arch_thread_struct_whitelist() whitelists everything from
offsetof(struct task_struct, thread) to arch_task_struct_size, which now
includes the 1 KiB of list_head pointers in pinned_folios[].

> diff --git a/include/uapi/linux/fadvise.h b/include/uapi/linux/fadvise.h
> index 0862b87434c2b..5727757032dc5 100644
> --- a/include/uapi/linux/fadvise.h
> +++ b/include/uapi/linux/fadvise.h
> @@ -19,4 +19,7 @@
>  #define POSIX_FADV_NOREUSE	5 /* Data will be accessed once.  */
>  #endif
> =20
> +#define POSIX_FADV_PIN		8 /* Pin these pages.  */
> +#define POSIX_FADV_UNPIN	9 /* Unpin these pages.  */
> +
>  #endif	/* FADVISE_H_INCLUDED */

[Severity: Low]
Should these Linux-specific extensions use a non-POSIX prefix (similar to
MADV_* vs POSIX_MADV_*) instead of POSIX_FADV_*?  Adding non-standard
constants into the POSIX_FADV_* namespace risks macro name and numeric
collisions with future POSIX revisions.

> diff --git a/kernel/fork.c b/kernel/fork.c
> index e9e52fa81c9d1..71b866ecbf9d3 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c

[ ... ]

> +int task_pinned_folios_remove(struct task_struct *tsk, struct folio *fol=
io)
> +{
> +	void *ptr =3D folio;
> +	u32 pos =3D jhash(&ptr, sizeof(ptr), 0) % TASK_PINNED_FOLIOS_HASH_SIZE;
> +	struct task_pinned_node *p =3D NULL;
> +	int ret =3D -ENOENT;
> +
> +	task_lock(tsk);
> +
> +	list_for_each_entry(p, &tsk->pinned_folios[pos], node) {
> +		if (p->folio =3D=3D folio) {
> +			list_del(&p->node);
> +			kfree(p);
> +			ret =3D 0;
> +			break;
> +		}
> +	}
> +
> +	task_unlock(tsk);
> +
> +	return ret;
> +}

[Severity: High]
Can unpinning a large range or many duplicate pins trigger soft lockups
under task_lock()?

task_pinned_folios_insert() prepends unbounded duplicate nodes LIFO into a
fixed 64-bucket table, so forward-order POSIX_FADV_UNPIN walks to the tail
of the bucket under the non-preemptible task_lock(tsk) spinlock on every
page.  For large files or repeated pins of the same folio, this results in
O(N^2) pointer chasing with preemption disabled, stalling the CPU and
blocking concurrent OOM killer or /proc callers of task_lock().

[ ... ]

> +static inline void task_pinned_pages_free(struct task_struct *tsk)
> +{
> +	struct task_pinned_node *tmp =3D NULL;
> +	struct task_pinned_node *p =3D NULL;
> +	size_t i =3D 0;
> +
> +	task_lock(tsk);
> +
> +	for (i =3D 0; i < TASK_PINNED_FOLIOS_HASH_SIZE; i++) {
> +		list_for_each_entry_safe(p, tmp, &tsk->pinned_folios[i], node) {
> +			unpin_user_folio(p->folio, 1);
> +			list_del(&p->node);
> +			kfree(p);
> +		}
> +	}
> +
> +	task_unlock(tsk);
> +}
> +
>  void __put_task_struct(struct task_struct *tsk)
>  {
>  	WARN_ON(!tsk->exit_state);
> @@ -778,6 +841,7 @@ void __put_task_struct(struct task_struct *tsk)
>  	delayacct_tsk_free(tsk);
>  	put_signal_struct(tsk->signal);
>  	sched_core_free(tsk);
> +	task_pinned_pages_free(tsk);
>  	free_task(tsk);
>  }

[Severity: High]
Can calling task_pinned_pages_free() from __put_task_struct() stall RCU
callbacks and defeat OOM recovery?

put_task_struct() defers __put_task_struct() to __put_task_struct_rcu_cb(),
which executes in RCU softirq context on !CONFIG_PREEMPT_RT kernels.
Holding task_lock() across an unbounded loop of unpin_user_folio() and
kfree() blocks preemption and can stall RCU callbacks on that CPU.  In
addition, delaying unpinning until __put_task_struct() instead of do_exit()
leaves pinned folios unreclaimable while an exited or OOM-killed process
remains an unreaped zombie or has an open /proc/<pid> or pidfd reference.

[Severity: High]
Does taking task_lock(tsk) inside task_pinned_pages_free() trigger a
lockdep softirq-safety violation on every task teardown?

task_pinned_folios_insert() and other callers acquire task_lock()
(tsk->alloc_lock) in process context with softirqs enabled, whereas
__put_task_struct_rcu_cb() runs in RCU_SOFTIRQ on !CONFIG_PREEMPT_RT:

task_pinned_folios_insert()
  task_lock(tsk)                /* SOFTIRQ-ON-W on alloc_lock */
  <softirq: RCU_SOFTIRQ>
    __put_task_struct_rcu_cb()
      __put_task_struct()
        task_pinned_pages_free()
          task_lock(tsk)        <-- IN-SOFTIRQ-W on same lock class

Under CONFIG_PROVE_LOCKING this reports an inconsistent lock state, and
holding alloc_lock across unpin_user_folio() -> __folio_put() also risks
lock-ordering inversions with lruvec and zone locks.  Cleaning up pinned
folios in process context during do_exit() avoids both problems.

[Severity: High]
Does tying pinned_folios to struct task_struct and only releasing them in
__put_task_struct() break multithreaded programs, execve(), and io_uring?

If thread A pins a file and thread B in the same process calls
POSIX_FADV_UNPIN, task_pinned_folios_remove() searches thread B's empty
table and returns -ENOENT while generic_fadvise() silently returns 0,
leaking thread A's pins.  Because execve() never clears
current->pinned_folios, pins also survive into the newly exec'd program
(including setuid binaries) with no way to unpin them.  Finally,
io_fadvise_force_async() in io_uring/advise.c forces POSIX_FADV_PIN and
POSIX_FADV_UNPIN onto arbitrary io-wq worker threads, binding pins to a
transient worker's task_struct where subsequent unpins cannot find them.

> diff --git a/mm/fadvise.c b/mm/fadvise.c
> index b63fe21416ff2..3d582e0dbcb91 100644
> --- a/mm/fadvise.c
> +++ b/mm/fadvise.c

[ ... ]

> +	case POSIX_FADV_PIN:
> +		start_index =3D offset >> PAGE_SHIFT;
> +		end_index =3D endbyte >> PAGE_SHIFT;
> +		nrpages =3D end_index - start_index + 1;
> +
> +		nrpages_max =3D max_t(unsigned long, bdi->io_pages,
> +							file->f_ra.ra_pages);
> +		nrpages_max =3D min_t(unsigned long, nrpages, nrpages_max);
> +
> +		for (i =3D 0; i < nrpages; i +=3D nrpages_max) {
> +			unsigned long nrpages_to_ra =3D min_t(unsigned long,
> +							    nrpages - i,
> +							    nrpages_max);
> +			generic_fadvise(file, offset + i * PAGE_SIZE,
> +					nrpages_to_ra * PAGE_SIZE,
> +					POSIX_FADV_WILLNEED);
> +		}

[Severity: Critical]
Does passing len =3D=3D 0 (until EOF) hang the kernel in an uninterruptible
loop?

When len =3D=3D 0, endbyte is set to LLONG_MAX.  Neither POSIX_FADV_PIN nor
POSIX_FADV_UNPIN clamps end_index to i_size_read(inode), uses sparse XArray
iteration, calls cond_resched(), or checks fatal_signal_pending(), so on
64-bit kernels nrpages is 2^51 and any unprivileged user calling
posix_fadvise(fd, 0, 0, POSIX_FADV_PIN) hangs a CPU indefinitely.  On
32-bit kernels, end_index - start_index + 1 wraps to 0 when start_index =3D=
=3D 0
(silently doing nothing), i +=3D nrpages_max wraps size_t i into an infinite
loop when offset =3D=3D PAGE_SIZE and len =3D=3D 0, and offset + i * PAGE_S=
IZE can
overflow loff_t.

[Severity: Critical]
Can nrpages_max evaluate to 0 here and cause an infinite loop?

Filesystems with a dedicated non-noop BDI such as UBIFS
(ubifs_fill_super()), vboxsf, and uncached 9p explicitly set both
bdi->io_pages and bdi->ra_pages to 0.  On any file on those filesystems,
nrpages_max is 0 while nrpages >=3D 1, so i +=3D nrpages_max never advances=
 and
the loop spins forever in kernel mode.

[Severity: Critical]
Does recursing directly into generic_fadvise(..., POSIX_FADV_WILLNEED)
bypass filesystem locking in file->f_op->fadvise?

In fs/xfs/xfs_file.c:xfs_file_fadvise(), XFS only acquires XFS_IOLOCK_SHARED
when advice =3D=3D POSIX_FADV_WILLNEED:

fs/xfs/xfs_file.c:xfs_file_fadvise() {
    ...
	if (advice =3D=3D POSIX_FADV_WILLNEED) {
		lockflags =3D XFS_IOLOCK_SHARED;
		xfs_ilock(ip, lockflags);
	}
	ret =3D generic_fadvise(file, start, end, advice);
    ...
}

Calling POSIX_FADV_PIN on an XFS file skips XFS_IOLOCK_SHARED while
populating and pinning page-cache folios, so racing with
fallocate(FALLOC_FL_PUNCH_HOLE) or truncate() can expose stale disk data or
corrupt the filesystem.  Similarly, f2fs_file_fadvise() only calls
f2fs_precache_extents() for POSIX_FADV_WILLNEED and misses extent
precaching for POSIX_FADV_PIN.

[Severity: Low]
Does passing an unaligned offset overshoot the readahead range by one page?

Because offset + i * PAGE_SIZE retains the sub-page offset while
nrpages_to_ra * PAGE_SIZE is page-rounded, a call such as offset =3D 4095 a=
nd
len =3D 2 (nrpages =3D 2) passes offset =3D 4095 and len =3D 8192 to
POSIX_FADV_WILLNEED, reading ahead 3 pages instead of 2.  Passing
(loff_t)(start_index + i) << PAGE_SHIFT avoids the extra page.

[Severity: Medium]
Can running asynchronous POSIX_FADV_WILLNEED across the entire range before
pinning let early chunks get evicted under memory pressure?

On large ranges under memory pressure, folios populated in earlier
readahead chunks can be reclaimed before the second loop reaches them.
Also, because FOLL_PIN leaves folios on the regular file LRUs rather than
the unevictable LRU, shrink_folio_list() repeatedly isolates, locks, and
re-activates these permanently pinned folios under reclaim pressure.

> +		for (i =3D 0; i < nrpages; i++) {
> +			struct folio *folio =3D filemap_get_entry(
> +				mapping, start_index + i);
> +			if (folio && !xa_is_value(folio)) {
> +				if (!try_grab_folio(folio, 1, FOLL_PIN)) {
> +					if (task_pinned_folios_insert(current, folio))
> +						unpin_user_folio(folio, 1);
> +				}
> +
> +				folio_put(folio);
> +			}
> +		}

[Severity: Critical]
Does this allow any unprivileged user to pin arbitrary physical RAM out of
reclaim without CAP_IPC_LOCK, RLIMIT_MEMLOCK, or pinned_vm accounting?

Because shrink_folio_list() skips folios with folio_maybe_dma_pinned(), an
unprivileged process can permanently lock arbitrary RAM (including shared
read-only system libraries) and trigger unrecoverable system-wide OOM, or
repeatedly pin one shared page to drive its refcount to
FOLIO_REF_COUNT_LIMIT and cause -ENOMEM for other users.  In addition,
task_pinned_folios_insert() allocates unbounded duplicate tracking nodes
with unaccounted GFP_ATOMIC in sleepable syscall context, draining
emergency atomic reserves and bypassing memcg limits, and errors from
try_grab_folio() or insertion are silently ignored.

[Severity: High]
Does taking FOLL_PIN directly on page-cache folios violate the long-term
pinning invariant for ZONE_MOVABLE and MIGRATE_CMA?

Regular page-cache folios are allocated with movable GFP flags and
frequently reside in ZONE_MOVABLE or CMA regions.  Because POSIX_FADV_PIN
holds pins indefinitely across syscalls without checking
folio_is_longterm_pinnable() or migrating folios (as memfd_pin_folios()
does via check_and_migrate_movable_folios()), this permanently blocks CMA
allocations, memory offlining, and compaction, while also polluting
NR_FOLL_PIN_* DMA-pin counters.

[Severity: Medium]
Does incrementing i by 1 instead of folio_nr_pages(folio) over-pin large
folios?

filemap_get_entry() returns the same multi-page struct folio * for every
subpage index within a large folio.  Stepping i by 1 calls
try_grab_folio() and task_pinned_folios_insert() up to 512 times for a
single 2 MiB folio, inserting 512 duplicate nodes into the same hash bucket.

[Severity: High]
Can page-by-page iteration on large folios allow POSIX_FADV_UNPIN on an
unpinned subpage to remove another subpage's pin?

Because both POSIX_FADV_PIN and POSIX_FADV_UNPIN step i by 1 and track only
the struct folio * pointer, pinning page 0 of a large folio and later
unpinning page 1 (which was never pinned) retrieves the same struct folio *
and removes page 0's pin, in addition to the up to 512x duplicate FOLL_PIN
and GFP_ATOMIC slab amplification per 2 MiB folio.

[Severity: Medium]
Should errors from the recursive POSIX_FADV_WILLNEED call,
try_grab_folio(), and task_pinned_folios_insert() be returned to userspace?

Right now, if kmalloc_obj(..., GFP_ATOMIC) fails with -ENOMEM under memory
pressure or try_grab_folio() fails, generic_fadvise() ignores the error and
returns 0 with the range only partially pinned or unpinned.

[Severity: High]
Does recording pins on current->pinned_folios break io_uring
IORING_OP_FADVISE, multithreaded processes, and execve()?

In io_uring/advise.c, io_fadvise_force_async() returns true for the default
branch (which includes POSIX_FADV_PIN and POSIX_FADV_UNPIN), so io_uring
dispatches them to arbitrary io-wq worker threads.  Pins attach to a
worker's task_struct, causing later POSIX_FADV_UNPIN calls from the
submitting task or another worker to silently fail with -ENOENT while
worker exit drops user pins prematurely.  Similarly, sibling threads cannot
unpin each other's folios, and execve() leaks pinned folios into the new
executable image.

> +	case POSIX_FADV_UNPIN:
> +		start_index =3D offset >> PAGE_SHIFT;
> +		end_index =3D endbyte >> PAGE_SHIFT;
> +		nrpages =3D end_index - start_index + 1;
> +
> +		for (i =3D 0; i < nrpages; i++) {
> +			struct folio *folio =3D filemap_get_entry(
> +				mapping, start_index + i);
> +
> +			if (folio && !xa_is_value(folio)) {
> +				if (!task_pinned_folios_remove(current, folio))
> +					unpin_user_folio(folio, 1);
> +
> +				folio_put(folio);
> +			}
> +		}

[Severity: High]
Does POSIX_FADV_UNPIN permanently leak folio pins and task_pinned_node
allocations if the file is truncated or hole-punched while pinned?

POSIX_FADV_UNPIN only looks up folios via filemap_get_entry().  If the
range is truncated, hole-punched, or invalidated, the pinned folio is
removed from mapping->i_pages while FOLL_PIN keeps it alive, so
POSIX_FADV_UNPIN sees NULL or a replacement folio, silently returns 0, and
leaves the original folio pinned until task destruction.  Errors from
task_pinned_folios_remove() are also silently discarded.

[Severity: High]
Can POSIX_FADV_UNPIN ever release a folio after truncate_inode_folio()
evicts it from mapping->i_pages?

truncate_inode_folio() calls filemap_remove_folio(folio) unconditionally on
ftruncate() or FALLOC_FL_PUNCH_HOLE, detaching the pinned folio from the
page cache while FOLL_PIN keeps it allocated in RAM.  Because
current->pinned_folios stores only the raw struct folio * and
POSIX_FADV_UNPIN relies exclusively on filemap_get_entry(), the orphaned
pin and slab node cannot be found or freed until __put_task_struct().

[Severity: High]
Can this loop cause soft lockups on non-preemptible kernels by doing O(N^2)
linear scans under task_lock() without cond_resched()?

Every iteration calls task_pinned_folios_remove(), which takes
spin_lock(&tsk->alloc_lock) and linearly scans one of the 64 buckets.  With
hundreds of thousands of pinned pages (or large folios / duplicates
colliding in one bucket), this runs O(N^2 / 64) to O(N^2) list walks under
task_lock() with no preemption points.

> diff --git a/tools/testing/selftests/mm/fadvise_pin.c b/tools/testing/sel=
ftests/mm/fadvise_pin.c
> new file mode 100644
> index 0000000000000..20158d69e8cd3
> --- /dev/null
> +++ b/tools/testing/selftests/mm/fadvise_pin.c

[ ... ]

> +#define LOG(level, fmt, ...) \
> +	do { \
> +		struct timespec ts =3D {0}; \
> +		char _time_str[24] =3D ""; \
> +		\
> +		(void)clock_gettime(CLOCK_REALTIME, &ts); \
> +		strftime(_time_str, sizeof(_time_str), "%Y-%m-%d %H:%M:%S", \
> +			gmtime(&ts.tv_sec)); \
> +		fprintf(stderr, "%5s %s.%03ld %16s:%-4d - " fmt "\n", \
> +			#level, _time_str, ts.tv_nsec / 1000000L, __FILE__, __LINE__, \
> +			##__VA_ARGS__); \
> +	} while (0)

[Severity: Low]
Is LOG() safe to call from multiple worker threads and from
signal_handler()?

gmtime() writes to a shared static struct tm buffer (use gmtime_r()
instead), and signal_handler() invokes LOG(), which calls non-async-signal-
safe functions (gmtime(), strftime(), fprintf()) that can deadlock on
internal libc locks if SIGINT or SIGTERM arrives during logging.

[ ... ]

> +	while (global_args.is_running) {
> +		buf_value++;
> +		memset(buf, buf_value, global_args.pagesize);
> +		buf_pos =3D ((size_t)random() % (global_args.io_buf_pages - buf_pages)=
) *
> +			  global_args.pagesize;

[Severity: Low]
Can this divide by zero when --io-buffer-size is smaller than 2 * pagesize?

main() clamps io_buf_len to pagesize (making io_buf_pages =3D=3D 1), so both
writer() and reader() evaluate modulo (1 - 1) and raise SIGFPE.  Because
main() registers signal_handler() for SIGFPE (which ignores SIGFPE and
returns), the CPU re-executes the faulting division in an infinite loop.

[ ... ]

> +	signal(SIGINT, signal_handler);
> +	signal(SIGFPE, signal_handler);
> +	signal(SIGTERM, signal_handler);

[Severity: Low]
Was SIGFPE intended to be SIGPIPE here?

signal_handler() handles SIGPIPE rather than SIGFPE, so catching SIGFPE
causes an infinite fault loop if writer() or reader() hits modulo-by-zero
with --io-buffer-size <=3D pagesize (and main() also divides by num_threads
without checking num_threads > 0).  There are also a few other runtime bugs
in main(): clock_gettime() failure inside main_1: jumps back to main_1: in
an infinite loop, th_args_mem_allocator is allocated with
sizeof(struct thread_args) instead of sizeof(*th_args_mem_allocator), and
posix_fadvise()/pthread_create() errors log errno instead of the returned
rc.

[ ... ]

> +			case 4:
> +				strncpy(global_args.fpath_reg, optarg,
> +					sizeof(global_args.fpath_reg) - strlen(optarg));
> +				break;

[Severity: Low]
Does subtracting strlen(optarg) from sizeof(global_args.fpath_reg) underflow
size_t when optarg is longer than PATH_MAX?

That causes strncpy() to overflow global_args in BSS, and inputs longer than
PATH_MAX / 2 are truncated without a NUL terminator.  The same applies to
case 5 below; bounding the copy to sizeof(dst) - 1 avoids both bugs.

> +			case 5:
> +				strncpy(global_args.fpath_fadv, optarg,
> +					sizeof(global_args.fpath_fadv) - strlen(optarg));
> +				break;

[Severity: Low]
Can this strncpy() similarly underflow size_t and overflow global_args in
BSS when --fpath-fadv exceeds PATH_MAX, or truncate valid paths longer than
PATH_MAX / 2 without NUL-terminating?

[ ... ]

> +	if (global_args.consume_len) {
> +		th_args_mem_allocator =3D calloc(
> +			num_threads, sizeof(struct thread_args));

[Severity: Low]
Should this use sizeof(*th_args_mem_allocator) instead of
sizeof(struct thread_args)?  Using struct thread_args over-allocates
th_args_mem_allocator by roughly 500x.

[ ... ]

> +		for (i =3D 0; i < num_threads; i++) {
> +			rc =3D pthread_create(&th_mem_allocator[i],
> +				NULL, mem_allocator, &th_args_mem_allocator[i]);
> +			if (rc !=3D 0) {
> +				LOG(ERROR, "Failed in pthread_create, error %d:'%s'",
> +				    errno, strerror(errno));
> +				goto main_1;
> +			}
> +		}

[Severity: Low]
Can jumping to main_1 on a partial pthread_create() failure cause a
use-after-free?

main_1 frees th_args_mem_allocator, its buffers, and th_args_reg/fadv
without joining already-running mem_allocator or initial_writer threads.
Similarly, on pthread_clockjoin_np() timeouts, main() calls
pthread_cancel() without pthread_join() before closing fds and freeing
thread argument structs.

[ ... ]

> +		for (i =3D 0; i < num_threads; i++) {
> +			rc =3D pthread_clockjoin_np(th_mem_allocator[i], NULL,
> +						  CLOCK_MONOTONIC, &ts_timeout);

[Severity: Medium]
Does fadvise_pin.c fail to compile without #define _GNU_SOURCE?

pthread_clockjoin_np() is a GNU extension and tools/testing/selftests/mm/
Makefile does not pass -D_GNU_SOURCE, causing an implicit-function-
declaration error on GCC 14+ and Clang 16+.  Under -Wall, ts_100ms and
ts_1s also trigger unused-const-variable warnings, and printing uint64_t
with %12lu (instead of PRIu64) and off_t with %zu produces format
mismatches on 32-bit targets.

[ ... ]

> +		for (i =3D 0; i < num_threads; i++) {
> +			th_args_reg[i].writer_fd =3D dup(th_args_reg[i].main_fd);

[Severity: Low]
Do writer() and reader() race on a shared file offset because writer_fd and
reader_fd are created with dup()?

dup() shares the underlying open file description, so concurrent
lseek()+write() in writer() and lseek()+read() in reader() clobber each
other's file offset and skew the I/O counts.  Using pread()/pwrite() avoids
the race.

[ ... ]

> +			rc =3D posix_fadvise(th_args_fadv[i].writer_fd, 0,
> +					   global_args.io_buf_len, POSIX_FADV_PIN);
> +			if (rc)
> +				LOG(ERROR, "Failed in posix_fadvise(%d), error %d:%s\n",
> +				    th_args_fadv[i].writer_fd, errno, strerror(errno));

[Severity: Medium]
Should posix_fadvise() failures log rc instead of errno and fail the test?

Both posix_fadvise() and pthread_create() return positive error numbers in
rc without setting errno, and posix_fadvise() errors are currently ignored.
In addition, fatal errors jumping to main_1 return 0 if --reader-disable is
set, the default run asserts a racy throughput comparison with zero memory
pressure, the test does not use kselftest.h reporting, and adding
fadvise_pin only to TEST_GEN_FILES in tools/testing/selftests/mm/Makefile
means make run_tests never executes it.

[ ... ]

> +	while (global_args.is_running) {
> +		long time_diff =3D 0L;
> +		struct timespec ts_cur =3D {0};
> +
> +		if (clock_gettime(CLOCK_MONOTONIC, &ts_cur) !=3D 0) {
> +			LOG(WARN, "clock_gettime() failed, error %d:'%s'",
> +			    errno, strerror(errno));
> +			continue;
> +		}
> +
> +		time_diff =3D 1000000000L * (ts_timeout.tv_sec - ts_cur.tv_sec) +
> +			    ts_timeout.tv_nsec - ts_cur.tv_nsec;
> +
> +		if (time_diff <=3D 0L) {
> +			LOG(INFO, "The timeout period has elapsed");
> +			break;
> +		}
> +	}

[Severity: Low]
Does this tight busy-wait loop burn 100% CPU while benchmarking, and
overflow 32-bit long for timeout_s >=3D 2?

Using clock_nanosleep() avoids spinning a CPU core during the measurement
window, and using int64_t/long long avoids signed 32-bit overflow when
multiplying seconds by 1000000000L.

> +main_1:
> +
> +	global_args.is_running =3D UINT8_C(0);
> +
> +	nanosleep(&ts_100us, NULL);
> +
> +	if (clock_gettime(CLOCK_MONOTONIC, &ts_timeout) !=3D 0) {
> +		LOG(ERROR, "clock_gettime() failed, error %d:'%s'",
> +		    errno, strerror(errno));
> +		goto main_1;
> +	}

[Severity: Low]
Does jumping back to main_1 from inside main_1 create an infinite loop if
clock_gettime() fails?

[ ... ]

> +	if (!global_args.reader_disable)
> +		assert(reader_fadv_ops_total > reader_reg_ops_total);
> +
> +	return 0;

[Severity: Medium]
Should this selftest report results via kselftest.h and verify page-cache
pinning deterministically?

Right now it uses bare assert() and return 0 instead of ksft_print_header(),
ksft_test_result_*(), and ksft_finished() (and returns 0 on setup errors
when --reader-disable is set).  Under default arguments (consume_len =3D=3D=
 0,
io_buf_len =3D=3D 2 * pagesize), there is no memory pressure so both file s=
ets
stay in page cache, making reader_fadv_ops_total > reader_reg_ops_total a
flaky scheduling race rather than a check of page-cache pinning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207025825.1253=
994-1-dev@nalramli.com?part=3D1

