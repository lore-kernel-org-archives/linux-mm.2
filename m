Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 230C9606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP/3ePf3
Received: by kanga.kvack.org (Postfix)
	id 4FB356B05B2; Mon, 14 Dec 2026 08:33:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4AB7A6B05B4; Mon, 14 Dec 2026 08:33:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39A676B05B5; Mon, 14 Dec 2026 08:33:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 151BA6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:33:07 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9B83AA7D26
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:33:06 +0000 (UTC)
X-FDA: 85542679572.08.7228A84
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id EDC0340010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:33:04 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DP/3ePf3";
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797255185;
	b=YGgtGkxq9uma/YGW1xEdP+jRM0YQ+FEeajw8JoV1shLqGl/VQNxk4fbO4CXj4o/UYrrM+c
	LC/ATdQyE9UfwiiDvQqJTsrKoTAOsDpKBel3kZFOe5QP5maS8kujmk/zNUoOONXn5crsmd
	B/zTboisPs5KCu4basCmVpxT9GleDt0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797255185;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ksXidh+cIUAjkHZTbo88T4CcQ05FfbFoW5tyWlCJe+k=;
	b=vxZLhqsZ/jADyTVmXKvuq3CflP/KjHyb2SUd4EYAdEalRFOcRPImhjzPQ81yFWpZkfTC/H
	kCCR1JoFQ0MJyWRyvR+D7hgiDsmU8He1whg3J1ubQ5jGR9C1P5YxDmXDltcDGBXlamARvY
	jZoHmLQSwUIjqBiWY2h3DxVfmPTMKNk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DP/3ePf3";
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 774D762157;
	Mon, 14 Dec 2026 13:33:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 167571F01563;
	Mon, 14 Dec 2026 13:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255184;
	bh=ksXidh+cIUAjkHZTbo88T4CcQ05FfbFoW5tyWlCJe+k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DP/3ePf3mLykRvH7NtNHzTGwJTwAEAbetSDnbyS7fCXTDhqF1ZprYw+r/CITfFG5Z
	 FXcspFfgwdU+LkYCXKAbONSo6SxaslOS/dcMl5W13w0omrFKzk2UpBXY4hh/eArxu4
	 t3n6BLgAzS9JauXtiiYWUOZ3D4weu9MDWhlhRJhmlsTDzWKBX0K5yd+25JmkaEm2Gn
	 fED/a+U1vDu343aZhXW/RNg2wuY+aAiIaA3Y5Sa2ToLIraXJgnXtmssdlYMfSMkFyl
	 +GqkHrTKVbdp992w452aSdoVHydh51BpsoL6e53zHw3euOpx4q7QqXwjjcZk10jZls
	 e4l5ZCylD12hg==
Date: Mon, 14 Dec 2026 13:32:54 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev, 
	emil@etsalapatis.com, brauner@kernel.org, jack@suse.cz, adobriyan@gmail.com, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 4/4] mm/vma: add struct vma_read_ctx for VMA lock or
 mmap_lock readers
Message-ID: <ax_nj1cPvx4MHd2E@gremlin>
References: <20261214022125.150073-1-surenb@google.com>
 <20261214022125.150073-5-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214022125.150073-5-surenb@google.com>
X-Stat-Signature: 8mhp858krwhf375qqyb6ukoxffdwdrdw
X-Rspam-User:
X-Rspamd-Queue-Id: EDC0340010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797255184-267792
X-HE-Meta: U2FsdGVkX18o/4IFHgRzEgtkMU37mugELcCUcS5xPEXEN7VRdbqH36UUmNgAcvww8px2U7+f8L6nwnTbq0u3ooqFkRVFpH16dwLkvg3PmIMjhvpfb2vhN/OwMKgFwVM1HDhIRCDwiAq84AglCOgv1xRjt1amxx9QDRTWG4p/zBLQXbQppRXbvs/64PBpDeAc1eckK6A+Pin4ZQIOhPqseTy11dKQtw4Ymqwt8oOV3eMeI5VqDpRv4V6U2J1U+cOLtnhgxFl6BhpbKzeETKdMFLVYfu1LogfwVgysxk1FcbrIyzAsalichi32mNrrqcPSS2I3Nox423DsYkIPs0i2Z7a55gVcGoKt9TPCfGYcUgvasDqeksrPXDuReBLZkjd1R9LXvIHf03ueoWt87tWf3+rujkajMgC4vVnp9Bxz4pCxsg9v2ydJoD61H6ncAsagef5H44CrG9CMszQX1AtiocqNfEilPLI5BV8cRXdCVckV/QJ5GO+MoQsfmPtFm1Ov/hqFZYMPgFP8AERIqWf0LRBAsYTK+XFGLyxp5Rdf/5xbYXF7tyxoNuFo5IWp1Vx1K93VzIl8CCIuKoYeBpmfTrqvNQ1nxhqN8CDVH/PQUi2Dz1hScNhUi4HsxMf9JRFfgDyU/W627hD6eOFrRNiqae3kf7qF2Fk9g4/gDZcIkxXFWWggBEWDVulojGuIgfkBodUitK2HoAbCqyLt21TVtHoM6NCwrm3K+kQBDeYCeuxKbUoEuLOTCMVQggINEbUkHoELHqen0Bnm7+3zLrUbEy/QpEoVmH291P5eFklRFR2pXeqGMqJEO7vDld59o3Yz1ZAntZYFvHMlPx9mxrswqh5o4+JfNI9RBcq0xqJDB0EvdfdBsJwBqXWeEFcMxW/rgUilDy7+qnfsT80hqAYlb198ddic4Sa6jaJD3hpdpO+4nnD9CdXJo2xMV5gE6ulq5ZmOAWOqGKu4ulnQufi
 kUSYSljN
 jpb7LaQcgM5aG/YoU1Wz/qGObKBcQe/4Co7mL7/ymP7Usx84wdtoNGzjGg6fyGTPR74PolgF+zJkuH2Z/03qyLiLQCi36ap/eUpOVx7w/s+B1y0m9dvmup6V90isdKn5xBkboY+DYg9ffYh0bwZqVsD6VJj6/fb0hBRdJD9+aFkVeBRIojz8fxukiYEr6oQ+uyvdFOrVVzOBH7tJ2U1jXOIUyxHS2s1ywm21GivTv8Tu9ELXTQd3WIUz6wCpiV9RyWsArkuo9z5oTRflKSyRRI+ixCQxrAaYCaq/KWfetd30a3EmmFUar9Zyv1t7JQSnYXtBMv21se9/JmJeE39iva0dWXwwmzSmAlhuImZcHHTSPpECobBocJQZwzEZLzzUQph2pC2AlA7W1FgQXBCy+ttgRdCpjfKdg6tiPEHvmAgVXWVGRz+UPHJcLUj9XPeouyFr/aez4/eqr0LblQCPEkE/h/EN2cVkqRgKgAZMFkS2Eh/O5kXT8e15uCGfmX+wyRWXwamrHEJnPDVD+N4Lps3QDEcl+vSIf56qHDrJhZ64Y1CjAjThbXVhFdCvAXNc536vNfugaBddI+pHOjt4xOOkJN5CYudZX7xYS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:21:25PM -0800, Suren Baghdasaryan wrote:
> Some readers prefer the VMA read lock but have to be able to operate
> under the mmap read lock instead, and so need to remember which of the
> two they ended up with in order to release the right one. Each of them
> has grown its own structure and helpers for that:
>
> - fs/proc/task_mmu.c has struct proc_maps_locking_ctx, consisting of the
>   mm, the read-locked VMA and a flag telling whether the mmap lock is
>   held, along with unlock_ctx_vma() and unlock_ctx_mm() and four copies
>   of the if/else picking between them.
>
> - The BPF stack map build ID code has struct stack_map_vma_lock with
>   stack_map_lock_vma() and stack_map_unlock_vma(), which open-code
>   vma_start_read_unlocked() with the mmap lock trylocked rather than
>   locked in the slow path, as the BPF program might be running in a
>   context which already holds it.
>
> Add struct vma_read_ctx and new VMA locking APIs:
>
> - vma_read_ctx_trylock(), which finds the VMA at an address and
>   read-locks it, using the mmap read lock to get past a writer only if
>   it can be taken without waiting. If the VMA cannot be read-locked even
>   then, because of !CONFIG_MMU or because it has too many readers, the
>   mmap read lock is left held instead.
>
> - vma_read_ctx_unlock(), which releases whatever is held.

Doesn't uffd also use this? Or does it do it in such a bizarre-o way that
it couldn't be mapped on to?

>
> Use the new API in both places. The stack map code loses its private
> locking helpers. As a side effect it now resolves the build ID under
> the mmap lock in the very unlikely case of vm_refcnt overflow, where
> it used to give up. procfs keeps managing the context itself, as it
> iterates rather than looks up single addresses, but shares the
> structure and the unlock helper.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

In general, nice, but some detail stuff below.

> ---
>  Documentation/mm/process_addrs.rst |  7 +++
>  fs/proc/internal.h                 |  8 +--
>  fs/proc/task_mmu.c                 | 68 ++++++++------------------
>  include/linux/mmap_lock.h          | 41 ++++++++++++++++
>  kernel/bpf/stackmap.c              | 78 +++++-------------------------
>  mm/mmap_lock.c                     | 60 +++++++++++++++++++++++
>  6 files changed, 142 insertions(+), 120 deletions(-)
>
> diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
> index e2f00cf3f12c..66990eba66be 100644
> --- a/Documentation/mm/process_addrs.rst
> +++ b/Documentation/mm/process_addrs.rst
> @@ -779,6 +779,13 @@ VMA read locks increment :c:member:`!vma.vm_refcnt` reference counter for their
>  duration and the caller of :c:func:`!lock_vma_under_rcu` must drop it via
>  :c:func:`!vma_end_read`.
>
> +Readers which have to be able to operate under the mmap read lock instead, for
> +example because VMA locks are not available on the kernel configuration at
> +hand, can use a :c:struct:`!struct vma_read_ctx`.
> +:c:func:`!vma_read_ctx_trylock` stabilises the VMA at an address with a VMA
> +read lock if possible and with the mmap read lock otherwise, never waiting for
> +the latter, and :c:func:`!vma_read_ctx_unlock` releases whichever was taken.
> +
>  VMA **write** locks are acquired via :c:func:`!vma_start_write` in instances where a
>  VMA is about to be modified, unlike :c:func:`!vma_start_read` the lock is always
>  acquired. An mmap write lock **must** be held for the duration of the VMA write
> diff --git a/fs/proc/internal.h b/fs/proc/internal.h
> index 9af1f63258b7..8d98166e3ae3 100644
> --- a/fs/proc/internal.h
> +++ b/fs/proc/internal.h
> @@ -383,19 +383,13 @@ extern unsigned self_inum, thread_self_inum;
>   */
>  struct mem_size_stats;
>
> -struct proc_maps_locking_ctx {
> -	struct mm_struct *mm;
> -	bool mmap_locked;
> -	struct vm_area_struct *locked_vma;
> -};
> -
>  struct proc_maps_private {
>  	struct inode *inode;
>  	struct task_struct *task;
>  	struct vma_iterator iter;
>  	struct vma_rcu_iter rvmi;
>  	loff_t last_pos;
> -	struct proc_maps_locking_ctx lock_ctx;
> +	struct vma_read_ctx lock_ctx;
>  #ifdef CONFIG_NUMA
>  	struct mempolicy *task_mempolicy;
>  #endif
> diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> index c7394f80157e..c5c3e2e82fe0 100644
> --- a/fs/proc/task_mmu.c
> +++ b/fs/proc/task_mmu.c
> @@ -135,39 +135,25 @@ static void release_task_mempolicy(struct proc_maps_private *priv)
>  }
>  #endif
>
> -static void unlock_ctx_mm(struct proc_maps_locking_ctx *lock_ctx)
> +static void reset_lock_ctx(struct vma_read_ctx *lock_ctx)
>  {
> -	mmap_read_unlock(lock_ctx->mm);
> -	lock_ctx->mmap_locked = false;
> -}
> -
> -static void unlock_ctx_vma(struct proc_maps_locking_ctx *lock_ctx)
> -{
> -	if (lock_ctx->locked_vma) {
> -		vma_end_read(lock_ctx->locked_vma);
> -		lock_ctx->locked_vma = NULL;
> -	}
> -}
> -
> -static void reset_lock_ctx(struct proc_maps_locking_ctx *lock_ctx)
> -{
> -	lock_ctx->locked_vma = NULL;
> +	lock_ctx->vma = NULL;

Little nasty to be open-coding the reset like this, kind of introducing a
data structure to abstract things, then fiddling about within it.

Isn't it an invariant that if lock_ctx->vma then you have a read-locked
VMA?

It'd be better not to manually override that, and rather use helpers
wrapping the new context type.

>  	lock_ctx->mmap_locked = false;
>  }
>
>  static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
>  					   loff_t last_pos)
>  {
> -	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
> +	struct vma_read_ctx *lock_ctx = &priv->lock_ctx;
>  	struct vm_area_struct *vma;
>
>  	if (lock_ctx->mmap_locked)
>  		return vma_next(&priv->iter);
>
> -	unlock_ctx_vma(lock_ctx);
> +	vma_read_ctx_unlock(lock_ctx);
>  	vma = lock_next_vma(&priv->rvmi, last_pos);
>  	if (!IS_ERR_OR_NULL(vma))
> -		lock_ctx->locked_vma = vma;
> +		lock_ctx->vma = vma;

Hmm would be nicer to have a lock_next_vma() equivalent wrapper for the
vma_read_c[on]t[e]x[t] rather than open-coding here still?

>
>  	return vma;
>  }
> @@ -175,7 +161,7 @@ static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
>  static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
>  		loff_t pos)
>  {
> -	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
> +	struct vma_read_ctx *lock_ctx = &priv->lock_ctx;
>
>  	if (lock_ctx->mmap_locked)
>  		return false;
> @@ -205,7 +191,7 @@ static void reacquire_rcu(struct proc_maps_private *priv)
>
>  	rcu_read_lock();
>  	/* Reinitialize the iterator. */
> -	vma_iter_set(&priv->iter, priv->lock_ctx.locked_vma->vm_end);
> +	vma_iter_set(&priv->iter, priv->lock_ctx.vma->vm_end);
>  }
>  #endif
>
> @@ -242,7 +228,7 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
>  static void *m_start(struct seq_file *m, loff_t *ppos)
>  {
>  	struct proc_maps_private *priv = m->private;
> -	struct proc_maps_locking_ctx *lock_ctx;
> +	struct vma_read_ctx *lock_ctx;
>  	struct vm_area_struct *vma;
>  	loff_t last_addr = *ppos;
>  	struct mm_struct *mm;
> @@ -317,12 +303,9 @@ static void m_stop(struct seq_file *m, void *v)
>  		return;
>
>  	release_task_mempolicy(priv);
> -	if (priv->lock_ctx.mmap_locked) {
> -		unlock_ctx_mm(&priv->lock_ctx);
> -	} else {
> -		unlock_ctx_vma(&priv->lock_ctx);
> +	if (!priv->lock_ctx.mmap_locked)
>  		rcu_read_unlock();
> -	}
> +	vma_read_ctx_unlock(&priv->lock_ctx);
>  	mmput(mm);
>  	put_task_struct(priv->task);
>  	priv->task = NULL;
> @@ -515,7 +498,7 @@ static int pid_maps_open(struct inode *inode, struct file *file)
>  		PROCMAP_QUERY_VMA_FLAGS				\
>  )
>
> -static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ctx *lock_ctx,
> +static struct vm_area_struct *query_vma_find_by_addr(struct vma_read_ctx *lock_ctx,
>  						     unsigned long addr)
>  {
>  	struct mm_struct *mm = lock_ctx->mm;
> @@ -527,7 +510,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
>  		return find_vma(mm, addr);
>
>  	/* Unlock previously locked VMA and find the next one under RCU */
> -	unlock_ctx_vma(lock_ctx);
> +	vma_read_ctx_unlock(lock_ctx);
>  	rcu_read_lock();
>  	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
>  	vma = lock_next_vma(&rvmi, addr);
> @@ -537,7 +520,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
>  		return NULL;
>
>  	if (!IS_ERR(vma)) {
> -		lock_ctx->locked_vma = vma;
> +		lock_ctx->vma = vma;
>  		return vma;
>  	}
>
> @@ -551,7 +534,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
>  	return vma;
>  }
>
> -static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *lock_ctx,
> +static struct vm_area_struct *query_matching_vma(struct vma_read_ctx *lock_ctx,
>  						 unsigned long addr, u32 flags)
>  {
>  	struct vm_area_struct *vma;
> @@ -603,7 +586,7 @@ static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *l
>
>  static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
>  {
> -	struct proc_maps_locking_ctx lock_ctx = { .mm = mm };
> +	struct vma_read_ctx lock_ctx = { .mm = mm };
>  	struct procmap_query karg;
>  	struct vm_area_struct *vma;
>  	struct file *vm_file = NULL;
> @@ -710,10 +693,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
>  		vm_file = get_file(vma->vm_file);
>
>  	/* unlock vma or mmap_lock, and put mm_struct before copying data to user */
> -	if (lock_ctx.mmap_locked)
> -		unlock_ctx_mm(&lock_ctx);
> -	else
> -		unlock_ctx_vma(&lock_ctx);
> +	vma_read_ctx_unlock(&lock_ctx);
>  	mmput(mm);
>
>  	if (karg.build_id_size) {
> @@ -754,10 +734,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
>  	return 0;
>
>  out:
> -	if (lock_ctx.mmap_locked)
> -		unlock_ctx_mm(&lock_ctx);
> -	else
> -		unlock_ctx_vma(&lock_ctx);
> +	vma_read_ctx_unlock(&lock_ctx);
>  	mmput(mm);
>  out_file:
>  	if (vm_file)
> @@ -1408,7 +1385,7 @@ static int show_smap(struct seq_file *m, void *v)
>  static int show_smaps_rollup(struct seq_file *m, void *v)
>  {
>  	struct proc_maps_private *priv = m->private;
> -	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
> +	struct vma_read_ctx *lock_ctx = &priv->lock_ctx;
>  	struct mm_struct *mm = lock_ctx->mm;
>  	struct mem_size_stats mss = {};
>  	unsigned long last_vma_end = 0;
> @@ -1468,7 +1445,7 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
>  		 */
>  		if (lock_ctx->mmap_locked &&
>  		    mmap_lock_is_contended(lock_ctx->mm)) {
> -			unlock_ctx_mm(lock_ctx);
> +			vma_read_ctx_unlock(lock_ctx);
>  			/*
>  			 * Even though we previously fell back to mmap lock,
>  			 * we try taking VMA lock for the next VMA, since it
> @@ -1492,12 +1469,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
>  	__show_smap(m, &mss, true);
>
>  out_unlock:
> -	if (lock_ctx->mmap_locked) {
> -		unlock_ctx_mm(lock_ctx);
> -	} else {
> -		unlock_ctx_vma(lock_ctx);
> +	if (!lock_ctx->mmap_locked)
>  		rcu_read_unlock();
> -	}
> +	vma_read_ctx_unlock(lock_ctx);
>  	release_task_mempolicy(priv);
>  	mmput(mm);
>  out_put_task:
> diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> index cd5cf930c457..a59eabb9fcd8 100644
> --- a/include/linux/mmap_lock.h
> +++ b/include/linux/mmap_lock.h
> @@ -276,6 +276,29 @@ static inline void vma_end_read(struct vm_area_struct *vma)
>  	vma_refcount_put(vma);
>  }
>
> +/**
> + * struct vma_read_ctx - A VMA stabilised by whichever lock could be obtained.
> + * @mm: The address space the VMA belongs to. Set by the user.
> + * @vma: The VMA which is read-locked, or NULL if no VMA read lock is held.
> + * @mmap_locked: Whether the mmap read lock is held.
> + *
> + * For readers which want to use the VMA read lock, but have to be able to make
> + * do with the mmap read lock: because VMA locks are not available
> + * (!CONFIG_MMU), because the VMA could not be read-locked, or because they
> + * need to look at more than a single VMA at times.

I really hate that we continue to have to think about nommu...

> + *
> + * A context is unlocked if @vma is NULL and @mmap_locked is false, which is
> + * how it must start out. vma_read_ctx_unlock() releases whatever is held.
> + */
> +struct vma_read_ctx {

I hate to be picky (actually, wait, it's the kernel, so maybe not :P) but I
don't love this abbreviation, 'context' is not that many more words :)

So 'vma_read_context' I think is better here.

> +	struct mm_struct *mm;
> +	struct vm_area_struct *vma;

It'd be nice to call this something like locked_vma to indicate that, if
this field is populated, then that VMA is read-locked.

It'd be good to add a comment to locked_vma or mmap_locked to indicate that
they're mutually exclusive also.  non-NULL

> +	bool mmap_locked;
> +};
> +
> +struct vm_area_struct *vma_read_ctx_trylock(struct vma_read_ctx *ctx,
> +					    unsigned long address);

Nitty again, but we are generally trying to use 2-tab continuation lines in mm.

> +
>  static inline unsigned int __vma_raw_mm_seqnum(const struct vm_area_struct *vma)
>  {
>  	const struct mm_struct *mm = vma->vm_mm;
> @@ -672,6 +695,24 @@ static inline void mmap_read_unlock(struct mm_struct *mm)
>  	up_read(&mm->mmap_lock);
>  }
>
> +/**
> + * vma_read_ctx_unlock() - Release the lock held by a VMA read context, if any.
> + * @ctx: The context to unlock.
> + *
> + * The VMA must not be used afterwards.
> + */
> +static inline void vma_read_ctx_unlock(struct vma_read_ctx *ctx)
> +{
> +	if (ctx->vma) {
> +		vma_end_read(ctx->vma);
> +		ctx->vma = NULL;
> +	}
> +	if (ctx->mmap_locked) {
> +		mmap_read_unlock(ctx->mm);
> +		ctx->mmap_locked = false;
> +	}

Can it both be VMA locked _and_ mmap locked at the same time?

From looking at vma_read_ctx_trylock() it doesn't seem so?


static inline void vma_read_context_unlock(struct vma_read_context *context)
{
	if (vma_read_context_is_mmap_locked(context))

> +}
> +
>  DEFINE_GUARD(mmap_read_lock, struct mm_struct *,
>  	     mmap_read_lock(_T), mmap_read_unlock(_T))
>  DEFINE_GUARD_COND(mmap_read_lock, _try, mmap_read_trylock(_T))
> diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
> index f25f5585e578..15c8c31819ae 100644
> --- a/kernel/bpf/stackmap.c
> +++ b/kernel/bpf/stackmap.c
> @@ -264,71 +264,10 @@ static void stack_map_build_id_cache_set_unresolved(struct stack_map_build_id_ca
>  	};
>  }
>
> -struct stack_map_vma_lock {
> -	struct vm_area_struct *vma;
> -	struct mm_struct *mm;
> -};
> -
> -/*
> - * Acquire a stable read-side reference on the VMA covering @ip.
> - *
> - * On NOMMU configurations, returns with the mmap_lock held.  If the MMU
> - * is enabled, the per-VMA lock will be held instead.  The lock
> - * should be released with stack_map_unlock_vma() which will release the
> - * appropriate lock.  Once the lock is released, the VMA may be freed.
> - *
> - * Returns NULL on failure, in which case no lock is held.
> - */
> -static struct vm_area_struct *
> -stack_map_lock_vma(struct stack_map_vma_lock *lock, unsigned long ip)
> -{
> -	struct mm_struct *mm = lock->mm;
> -	struct vm_area_struct *vma;
> -
> -	vma = lock_vma_under_rcu(mm, ip);
> -	if (vma) {
> -		lock->vma = vma;
> -		return vma;
> -	}
> -
> -	/*
> -	 * Taking mmap_read_lock() is unsafe here, because the caller BPF
> -	 * program might already hold it, causing a deadlock.
> -	 */
> -	if (!mmap_read_trylock(mm))
> -		return NULL;
> -
> -	vma = vma_lookup(mm, ip);
> -	if (!vma) {
> -		mmap_read_unlock(mm);
> -		return NULL;
> -	}
> -
> -#ifdef CONFIG_MMU
> -	if (!vma_start_read_locked(vma)) {
> -		mmap_read_unlock(mm);
> -		return NULL;
> -	}
> -	mmap_read_unlock(mm);
> -#endif
> -	lock->vma = vma;
> -	return vma;
> -}
> -
> -static void stack_map_unlock_vma(struct stack_map_vma_lock *lock)
> -{
> -#ifdef CONFIG_MMU
> -	vma_end_read(lock->vma);
> -#else
> -	mmap_read_unlock(lock->mm);
> -#endif
> -	lock->vma = NULL;
> -}
> -

This amount of red is nice :)

>  static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *id_offs,
>  						    u32 trace_nr)
>  {
> -	struct stack_map_vma_lock lock = { .mm = current->mm };
> +	struct vma_read_ctx lock = { .mm = current->mm };
>  	struct stack_map_build_id_cache cache = {};
>  	struct stack_map_cached_vma *res = &cache.resolved;
>  	unsigned long vm_pgoff, vm_start, vm_end;
> @@ -343,7 +282,14 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
>  		if (!stack_map_build_id_set_from_cache(&cache, &id_offs[i], ip))
>  			continue;
>
> -		vma = stack_map_lock_vma(&lock, ip);
> +		/*
> +		 * Stabilise the VMA covering ip with the per-VMA lock, or with
> +		 * the mmap lock if that is not possible. Waiting for the mmap
> +		 * lock is unsafe here, because the caller BPF program might
> +		 * already hold it, causing a deadlock, so it is only trylocked.
> +		 * Once the lock is released, the VMA may be freed.
> +		 */
> +		vma = vma_read_ctx_trylock(&lock, ip);
>  		if (!vma) {
>  			stack_map_build_id_set_ip(&id_offs[i]);
>  			continue;
> @@ -354,7 +300,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
>  		vm_end = vma->vm_end;
>
>  		if (vma_is_anonymous(vma) || !vma->vm_file) {
> -			stack_map_unlock_vma(&lock);
> +			vma_read_ctx_unlock(&lock);
>  			stack_map_build_id_set_ip(&id_offs[i]);
>  			stack_map_build_id_cache_set_unresolved(&cache, vm_start, vm_end);
>  			continue;
> @@ -368,7 +314,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
>  		 * of the same ELF binary): reuse its build_id without re-parsing.
>  		 */
>  		if (file == res->file) {
> -			stack_map_unlock_vma(&lock);
> +			vma_read_ctx_unlock(&lock);
>  			stack_map_build_id_set_valid(&id_offs[i], offset, res->build_id);
>  			res->vm_start = vm_start;
>  			res->vm_end = vm_end;
> @@ -377,7 +323,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
>  		}
>
>  		file = get_file(file);
> -		stack_map_unlock_vma(&lock);
> +		vma_read_ctx_unlock(&lock);
>
>  		/* build_id_parse_file() may block on filesystem reads */
>  		if (build_id_parse_file(file, id_offs[i].build_id, NULL)) {
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 259fa11d96b0..373cd74b69dd 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -407,6 +407,66 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
>  	return vma;
>  }
>
> +/**
> + * vma_read_ctx_trylock() - Find the VMA covering 'address' and stabilise it for
> + * reading, without waiting for the mmap lock.
> + * @ctx: An unlocked VMA read context with &vma_read_ctx.mm set.
> + * @address: The address that the VMA should contain.
> + *
> + * Read-locks the VMA like vma_start_read_unlocked() does, except that:
> + *
> + * - If the VMA cannot be read-locked right away, the mmap read lock is only
> + *   used if it can be taken without waiting. This is for callers which must not
> + *   wait for the mmap lock, for example because they might be running in a
> + *   context which already holds it.
> + *
> + * - If the VMA cannot be read-locked at all, because VMA locks are not
> + *   available (!CONFIG_MMU) or because it has too many readers, the mmap read
> + *   lock is left held instead to keep the VMA stable.
> + *
> + * Return: The VMA spanning @address, to be released with vma_read_ctx_unlock(),
> + * or NULL if there is none or it could not be locked, in which case no lock is
> + * held.
> + */
> +struct vm_area_struct *vma_read_ctx_trylock(struct vma_read_ctx *ctx,
> +					    unsigned long address)

(2 tabs)

> +{
> +	struct mm_struct *mm = ctx->mm;
> +	struct vm_area_struct *vma;
> +
> +	VM_WARN_ON_ONCE(ctx->vma || ctx->mmap_locked);
> +
> +	/* Fast path: the VMA read lock, without touching the mmap lock. */
> +	vma = lock_vma_under_rcu(mm, address);
> +	if (vma) {
> +		ctx->vma = vma;
> +		return vma;
> +	}
> +
> +	if (!mmap_read_trylock(mm))
> +		return NULL;
> +
> +	vma = vma_lookup(mm, address);
> +	if (!vma) {
> +		mmap_read_unlock(mm);
> +		return NULL;
> +	}
> +
> +	/*
> +	 * Trade the mmap lock for the VMA read lock if we can. This cannot be
> +	 * done without VMA locks or if the VMA has too many readers, in which
> +	 * case the mmap lock is what keeps the VMA stable for the caller.
> +	 */
> +	if (IS_ENABLED(CONFIG_MMU) && vma_start_read_locked(vma)) {

Do we really have to check for nommu here? What does
vma_start_read_locked() do if the arch is nommu?

> +		mmap_read_unlock(mm);
> +		ctx->vma = vma;
> +	} else {
> +		ctx->mmap_locked = true;
> +	}
> +
> +	return vma;
> +}
> +
>  static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm,
>  							    struct vma_iterator *vmi,
>  							    unsigned long from_addr)
> --
> 2.56.1.987.g2ec0ab4260-goog
>

--
Cheers, Lorenzo

