Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDD9E606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndtQ492H
Received: by kanga.kvack.org (Postfix)
	id C07F76B05B1; Mon, 14 Dec 2026 07:09:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB8A46B05B2; Mon, 14 Dec 2026 07:09:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA6886B05B3; Mon, 14 Dec 2026 07:09:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 72E9B6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:09:30 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E0FF0140348
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:09:29 +0000 (UTC)
X-FDA: 85542468858.22.9AA4AF9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 406A9100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:09:28 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ndtQ492H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797250168;
	b=MiQ07alD1Gvui+hVljNMr3RYwB3Av+GzWZNoS9FrIYY5RHf3vf+cuRdKBzHE/gPUNiDaDz
	xDon6F/shzg5juVqviIKhXxtU4WLJqXZ6OGPrtlJ6DaVZhu6esUrHyuPlzeO21ABQ80e5o
	FueLPOHlf1pHWOpO+GgWZT6LddYwyhI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797250168;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+I68jmznKhv0IIqOzf1poEn/LkgbSwF5A5IysNA6sqQ=;
	b=orDcKpW5KZpyK+XLj2Lny0yRESVb87S/6gLSATQDxt7JDNY/zOGyB58v3YIGdYy7TlaBDc
	YCeVXeqtsn7j7+NsdaUOi1VGv1NdMrQHTM614WlBX+riJLq/o56X9EYDdhA82BeXpY123J
	cC0cvEfwnjSK8fU8D5N1+y5kyBzWvWU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ndtQ492H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ABB4F601C2;
	Mon, 14 Dec 2026 12:09:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30DB51F00936;
	Mon, 14 Dec 2026 12:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250167;
	bh=+I68jmznKhv0IIqOzf1poEn/LkgbSwF5A5IysNA6sqQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ndtQ492HUpKEY2Vb/D0PZw5FssQu+467mlz81gH9ppUZbB05kVS5CZ2h3l+GEwwH5
	 /tAX5JSgH5yamPMFWLIjPDSpSxJ6HR/yntIH/hzpr8TTdNk1uOYlTVzUseamnmdemW
	 ubByywNKWw+Y6kh2xZrXGttlTZcVtjq+prnJtFPVnm54WTj+A7eEylw1q+zr4FMm42
	 elTGzYCgrpjxttemyRji+UkiZ8Vex95wWuc9RgybnXarlbNcOwV0H6R7ohms5AB+yH
	 48qqfp6j428HhaY4Bxk2FDgC7s7lDyiHtRdeqsFOWhWga4Dtvgq9sHkRnpttWG4Ygz
	 AOnOrfgw0MFnA==
Date: Mon, 14 Dec 2026 12:09:18 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, linux-mm@kvack.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com, 
	mhocko@suse.com, jannh@google.com, pfalcato@suse.de, shakeel.butt@linux.dev, 
	oleg@redhat.com, kees@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org, 
	ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <ax_cRK_2PqWFFfrs@gremlin>
References: <20261209214808.21440-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209214808.21440-1-mason@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: u1g64edazwqhqsrhizp6ppcho9ye5hns
X-Rspamd-Queue-Id: 406A9100012
X-HE-Tag: 1797250168-497586
X-HE-Meta: U2FsdGVkX1939CpEoe/WPNXCTYDLXdzlr1xMYo11eZ0cOSrfau0x4YAzlrS3Pq4aCE1QG7o5+XFdeBNY1yP8OI8fWNL3SEw5vkbuzvhPJqNTx2MpoaZYBAREgL3u1JYVvb6ZIy4C+/i5HhGRqOy8A6cJFikD7bL9ANXXw6jmTUsQAi6J8q9RZw0GrBmFseuGYeSU5Vyg8Bdh+CJImxMo7oF4C7/N2DpUW0RdqdaA6x1DIohx75psznG/E6dUZVTFpIfFyg7IOW2mejdb3rwhaqD4sqdpKz7Pybv7ZBpM+9MsrHxzIf4Vyfco6gnK0La6ZxyMpWQ+w8rvQ4lfjaXkgAx/UXdZzUVeoo6EndsGKJJhLXKv70WPnhP4GFoa1bJicO5JFr0CegrobyDCVfY72A2SpbpcnbxjwElCBNihL3rlyugKfwNYii+kNgSqUyHTYX/nq2utth1uYwPU2wsAnKgWJy8SAxuZhnMWGLCstSm70lOx4lxvn/tcy3y4Fpm+cG02YCDGZSrfQpTIuuRujNItrkUpqoULWtIdBi99QT7ojDrJpO3KEX9r8X9UPdRU7jexASbK4sKmUQg1J4v/pF2ZPa4pZRH3o0kzKYvL9k072CNl4Pvluwcdx9mTdXpiqDp11EtuzOA9hyAxI/qHFOlvMFGHe0DX5Ua7jNIjf6mJIRpRTVjnINsYgzVdz8k4+Lmf57dArdZTqRNWp7XD844aY5tOnug4YIT/JrQOb5PsKDd2IMGJHCnT8IL96dbJD1/K8x+eIojl/rqNfDIWDVZpxMsTRpMvDJpesFxnMk3+4ZW3oJA0J77+QRUmDhjGsqFc3u31bUm+GawdhngJnzswW7F8yIL6Gkoc5gQPU0Gv41Jjf32A3Ms/di6f3Z419jmlZYSE+Rg5LJcj3upYSI6D3/0p0eyuroDWKULJT4/Z5lceRnuJltD6vckr0deWUtB8eHIGImdA0wl0GIo
 8m+mP1ul
 Id8HojBBpkQGdnhsKgRWZjioVuSIu3J/cEXP5YoO6i8lAwHUPBijR9b/dkhVB9Z1eSVuKPlESgbuH/cRlBRvP7992a2bRMXhGbyEsvtnOL4itKCpnzvYVhSLMGqU3bx0LmDhhKJMzjJ25YF7/gR0bFcCWXODMv0RuXL9WGSKuaDMzd7aL4Hm78id3cJFj3Vm9ctZsJDmTvrRmI2aalInKdXBlXMk9ebMn8ztX6xIuJTcLOZELfZuwas0vntIecLIe90qf/kRfQNp357SPn8yifdTu6ioUBMUw/PqX3gHWlo3dxYD7Cimrtvh4YIdpl+2Ne70Z+kQt1JuFeZZiys2QznYHtxv98aXsMevJqjbfMpCg0pIwxHWF9O6eH+QAUY4aJv5RBwkF6cok82WTY3C8fYbBC3jtrcVy1RaRLAvkhiUN7cXVKQvvGenWPO3DrzPlCX8ytd+b1Mfdb7yY5ux6T9x/cdZv6lTJCsGHhWji5lGb7CMWapisb9psO7jw5HtYqUBLKc4P1T46hiD6oEBqj9nsTDw5dCN5DNMcavaa+mVI3q8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:00:14PM -0500, Chris Mason wrote:
> Once an mm_struct has more than 2^32 references, mmdrop() frees it
> while it's still in use.
>
> mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> Files like /proc/<pid>/mem hold a reference to the mm while open:
>
>     open 2^32 such files
>       proc_mem_open()
>         mmgrab()               /* mm_count wraps back to 1 */
>     close one of them
>       mem_release()
>         mmdrop()               /* mm_count drops to 0 */
>           __mmdrop()           /* frees the mm while it's in use */
>
> The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
>
> Fixes: 6d08f2c71397 ("proc: make sure mem_open() doesn't pin the target's memory")
> Signed-off-by: Chris Mason <mason@kernel.org>

Seems-reasonable, and the VMA locks have taught me respect for overflows :)
so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> This is an AI generated fix, on top of v7.4-rc6.
>
>  arch/x86/kernel/tboot.c    | 2 +-
>  drivers/firmware/efi/efi.c | 2 +-
>  fs/proc/task_nommu.c       | 4 ++--
>  include/linux/mm_types.h   | 5 ++++-
>  include/linux/sched/mm.h   | 8 ++++----
>  kernel/fork.c              | 2 +-
>  mm/debug.c                 | 4 ++--
>  mm/init-mm.c               | 2 +-
>  mm/mmap_lock.c             | 2 +-
>  mm/mmu_notifier.c          | 4 ++--
>  10 files changed, 19 insertions(+), 16 deletions(-)
>
> diff --git a/arch/x86/kernel/tboot.c b/arch/x86/kernel/tboot.c
> index 46b8f1f16676e..f60bf3a606c70 100644
> --- a/arch/x86/kernel/tboot.c
> +++ b/arch/x86/kernel/tboot.c
> @@ -98,7 +98,7 @@ static struct mm_struct tboot_mm = {
>  	.mm_mt          = MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, tboot_mm.mmap_lock),
>  	.pgd            = swapper_pg_dir,
>  	.mm_users       = ATOMIC_INIT(2),
> -	.mm_count       = ATOMIC_INIT(1),
> +	.mm_count       = ATOMIC_LONG_INIT(1),
>  	.write_protect_seq = SEQCNT_ZERO(tboot_mm.write_protect_seq),
>  	MMAP_LOCK_INITIALIZER(init_mm)
>  	.page_table_lock =  __SPIN_LOCK_UNLOCKED(init_mm.page_table_lock),
> diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
> index 355d4cb0404e6..40c4df39a28be 100644
> --- a/drivers/firmware/efi/efi.c
> +++ b/drivers/firmware/efi/efi.c
> @@ -62,7 +62,7 @@ extern unsigned long primary_display_table;
>  struct mm_struct efi_mm = {
>  	.mm_mt			= MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, efi_mm.mmap_lock),
>  	.mm_users		= ATOMIC_INIT(2),
> -	.mm_count		= ATOMIC_INIT(1),
> +	.mm_count		= ATOMIC_LONG_INIT(1),
>  	.write_protect_seq      = SEQCNT_ZERO(efi_mm.write_protect_seq),
>  	MMAP_LOCK_INITIALIZER(efi_mm)
>  	.page_table_lock	= __SPIN_LOCK_UNLOCKED(efi_mm.page_table_lock),
> diff --git a/fs/proc/task_nommu.c b/fs/proc/task_nommu.c
> index d362919f4f688..6873040da5bac 100644
> --- a/fs/proc/task_nommu.c
> +++ b/fs/proc/task_nommu.c
> @@ -37,7 +37,7 @@ void task_mem(struct seq_file *m, struct mm_struct *mm)
>  			size = vma->vm_end - vma->vm_start;
>  		}
>
> -		if (atomic_read(&mm->mm_count) > 1 ||
> +		if (atomic_long_read(&mm->mm_count) > 1 ||
>  		    is_nommu_shared_mapping(vma->vm_flags)) {
>  			sbytes += size;
>  		} else {
> @@ -47,7 +47,7 @@ void task_mem(struct seq_file *m, struct mm_struct *mm)
>  		}
>  	}
>
> -	if (atomic_read(&mm->mm_count) > 1)
> +	if (atomic_long_read(&mm->mm_count) > 1)
>  		sbytes += kobjsize(mm);
>  	else
>  		bytes += kobjsize(mm);
> diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
> index 1ed35d258d2e3..8bed6e47bd1dc 100644
> --- a/include/linux/mm_types.h
> +++ b/include/linux/mm_types.h
> @@ -1224,8 +1224,11 @@ struct mm_struct {
>  			 *
>  			 * Use mmgrab()/mmdrop() to modify. When this drops to
>  			 * 0, the &struct mm_struct is freed.
> +			 *
> +			 * User space can take more references than fit in an
> +			 * int, for example by opening files in /proc/<pid>/.
>  			 */
> -			atomic_t mm_count;
> +			atomic_long_t mm_count;
>  		} ____cacheline_aligned_in_smp;
>
>  		struct maple_tree mm_mt;
> diff --git a/include/linux/sched/mm.h b/include/linux/sched/mm.h
> index d7c6a942aa7e0..2e5ca2b4d61b4 100644
> --- a/include/linux/sched/mm.h
> +++ b/include/linux/sched/mm.h
> @@ -34,7 +34,7 @@ extern struct mm_struct *mm_alloc(void);
>   */
>  static inline void mmgrab(struct mm_struct *mm)
>  {
> -	atomic_inc(&mm->mm_count);
> +	atomic_long_inc(&mm->mm_count);
>  }
>
>  static inline void smp_mb__after_mmgrab(void)
> @@ -47,11 +47,11 @@ extern void __mmdrop(struct mm_struct *mm);
>  static inline void mmdrop(struct mm_struct *mm)
>  {
>  	/*
> -	 * The implicit full barrier implied by atomic_dec_and_test() is
> +	 * The implicit full barrier implied by atomic_long_dec_and_test() is
>  	 * required by the membarrier system call before returning to
>  	 * user-space, after storing to rq->curr.
>  	 */
> -	if (unlikely(atomic_dec_and_test(&mm->mm_count)))
> +	if (unlikely(atomic_long_dec_and_test(&mm->mm_count)))
>  		__mmdrop(mm);
>  }
>
> @@ -74,7 +74,7 @@ static inline void __mmdrop_delayed(struct rcu_head *rhp)
>  static inline void mmdrop_sched(struct mm_struct *mm)
>  {
>  	/* Provides a full memory barrier. See mmdrop() */
> -	if (atomic_dec_and_test(&mm->mm_count))
> +	if (atomic_long_dec_and_test(&mm->mm_count))
>  		call_rcu(&mm->delayed_drop, __mmdrop_delayed);
>  }
>  #else
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 6d7ca36f26117..e49df08f2d133 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -1076,7 +1076,7 @@ static struct mm_struct *mm_init(struct mm_struct *mm, struct task_struct *p)
>  	mt_init_flags(&mm->mm_mt, MM_MT_FLAGS);
>  	mt_set_external_lock(&mm->mm_mt, &mm->mmap_lock);
>  	atomic_set(&mm->mm_users, 1);
> -	atomic_set(&mm->mm_count, 1);
> +	atomic_long_set(&mm->mm_count, 1);
>  	seqcount_init(&mm->write_protect_seq);
>  	mmap_init_lock(mm);
>  	INIT_LIST_HEAD(&mm->mmlist);
> diff --git a/mm/debug.c b/mm/debug.c
> index 655e6bcc0e8d9..d000878154fec 100644
> --- a/mm/debug.c
> +++ b/mm/debug.c
> @@ -172,7 +172,7 @@ void dump_mm(const struct mm_struct *mm)
>  {
>  	pr_emerg("mm %px task_size %lu\n"
>  		"mmap_base %lu mmap_legacy_base %lu\n"
> -		"pgd %px mm_users %d mm_count %d pgtables_bytes %lu map_count %d\n"
> +		"pgd %px mm_users %d mm_count %ld pgtables_bytes %lu map_count %d\n"
>  		"hiwater_rss %lx hiwater_vm %lx total_vm %lx locked_vm %lx\n"
>  		"pinned_vm %llx data_vm %lx exec_vm %lx stack_vm %lx\n"
>  		"start_code %lx end_code %lx start_data %lx end_data %lx\n"
> @@ -198,7 +198,7 @@ void dump_mm(const struct mm_struct *mm)
>  		mm, mm->task_size,
>  		mm->mmap_base, mm->mmap_legacy_base,
>  		mm->pgd, atomic_read(&mm->mm_users),
> -		atomic_read(&mm->mm_count),
> +		atomic_long_read(&mm->mm_count),
>  		mm_pgtables_bytes(mm),
>  		mm->map_count,
>  		mm->hiwater_rss, mm->hiwater_vm, mm->total_vm, mm->locked_vm,
> diff --git a/mm/init-mm.c b/mm/init-mm.c
> index a1bb2c2d0284a..c48d3b1b0af65 100644
> --- a/mm/init-mm.c
> +++ b/mm/init-mm.c
> @@ -33,7 +33,7 @@ struct mm_struct init_mm = {
>  	.mm_mt		= MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, init_mm.mmap_lock),
>  	.pgd		= swapper_pg_dir,
>  	.mm_users	= ATOMIC_INIT(2),
> -	.mm_count	= ATOMIC_INIT(1),
> +	.mm_count	= ATOMIC_LONG_INIT(1),
>  	.write_protect_seq = SEQCNT_ZERO(init_mm.write_protect_seq),
>  	MMAP_LOCK_INITIALIZER(init_mm)
>  	.page_table_lock =  __SPIN_LOCK_UNLOCKED(init_mm.page_table_lock),
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 9f2c66df0a896..e569dfa2f8f21 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -569,7 +569,7 @@ static void mmdrop_async_fn(struct work_struct *work)
>
>  void mmdrop_async(struct mm_struct *mm)
>  {
> -	if (unlikely(atomic_dec_and_test(&mm->mm_count))) {
> +	if (unlikely(atomic_long_dec_and_test(&mm->mm_count))) {
>  		INIT_WORK(&mm->async_put_work, mmdrop_async_fn);
>  		schedule_work(&mm->async_put_work);
>  	}
> diff --git a/mm/mmu_notifier.c b/mm/mmu_notifier.c
> index a7bae5de5fedc..dbd179630bc86 100644
> --- a/mm/mmu_notifier.c
> +++ b/mm/mmu_notifier.c
> @@ -852,7 +852,7 @@ void __mmu_notifier_subscriptions_destroy(struct mm_struct *mm)
>  void mmu_notifier_unregister(struct mmu_notifier *subscription,
>  			     struct mm_struct *mm)
>  {
> -	BUG_ON(atomic_read(&mm->mm_count) <= 0);
> +	BUG_ON(atomic_long_read(&mm->mm_count) <= 0);
>
>  	if (!hlist_unhashed(&subscription->hlist)) {
>  		/*
> @@ -885,7 +885,7 @@ void mmu_notifier_unregister(struct mmu_notifier *subscription,
>  	 */
>  	synchronize_srcu(&srcu);
>
> -	BUG_ON(atomic_read(&mm->mm_count) <= 0);
> +	BUG_ON(atomic_long_read(&mm->mm_count) <= 0);
>
>  	mmdrop(mm);
>  }
>
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

--
Cheers, Lorenzo

