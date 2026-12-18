Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75DCE606A693
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 15:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K628+5N/
Received: by kanga.kvack.org (Postfix)
	id 508426B05CD; Fri, 18 Dec 2026 10:23:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 491E46B05D0; Fri, 18 Dec 2026 10:23:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 332096B05D1; Fri, 18 Dec 2026 10:23:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AE0C96B05CD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:23:48 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 949E0A854B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:23:46 +0000 (UTC)
X-FDA: 85557473652.01.67CABCB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id D1FBF20016
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:23:44 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="K628+5N/";
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797607425;
	b=lxOMZ12Uy8qAVUDB00mNIxRdagB1DvhZvNNQyg0c93taWfrL7CGcRGzDX2mM/CIIDCjmPk
	d9YOewXckbmbqRQmc8CxtcyL45AmsZRkkGXY4a9TizHGRTMERFE4T+NFmtS5kCApxL5dJh
	p2k1eV1r6fPYXjCKciqtzDqzbz832JA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797607425;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/pEwvoVNdKkRdQz8yN4vHxdkfGRLhO/FPam0oFOqUBM=;
	b=0SPAmBWx1UFulgW6n+NN7FbMP8tt3JzEdhxRYGS98SWvQNCQeNuIn6wWDPlU20J2XgYW9B
	SmuINfVVTyqhgYqRqkz7RcnQQ/+RW2pU7V+CFw3fTTzBVlgyX8EuoYifb9D7V4Tln0h1Bh
	UNpdfsh9RfHJwbv0IsohKZ65CVBOXto=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="K628+5N/";
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 04CB2452D0;
	Fri, 18 Dec 2026 15:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A0A1F000DB;
	Fri, 18 Dec 2026 15:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607423;
	bh=/pEwvoVNdKkRdQz8yN4vHxdkfGRLhO/FPam0oFOqUBM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K628+5N/BfkRph/TG3d9tefKMiFXFPIuw6epCLen060JDBXKIhwu/LzfpcyPd6ayw
	 K9JZu4Fg7TZjrkVfO5E9IWCTvJkuHAI+kKwt3hXqlLERUjDaS4WUtWgxzANeoNaxQM
	 Zqy6muCu4vxhBGv4HU6kMxKfCweuseyFM9UdWRC5G3au7gSUKNNNJGi6PDKMTK48GP
	 OLpjnQEhjP18CqZWobUZn++/3OE2vTQvXq18kz77MPXxP6/lzfdeTUP0xwBVLBDpAm
	 1IYyflKBeI33M1EE0fjEgKM8iiZVzc7BmDez4y/DcVsJgaiwHZiYvip/UNgnQhlssN
	 GEjXKQ7xCfzig==
Date: Fri, 18 Dec 2026 15:23:32 +0000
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
Subject: Re: [PATCH v2 5/5] mm/vma: add struct vma_read_context for VMA lock
 or mmap_lock readers
Message-ID: <ayVLthKiEZcEBF3D@gremlin>
References: <20261217155756.3506853-1-surenb@google.com>
 <20261217155756.3506853-6-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217155756.3506853-6-surenb@google.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D1FBF20016
X-Stat-Signature: c8e4nkfne4nrcdquyc7e5nafqrgw54xs
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797607424-192288
X-HE-Meta: U2FsdGVkX183NHU6irP+hCCzmXxW5CXEM0Coo1KMjFmaWbnDXgKjVpMNIBGoi/DDsyBBZ4FvHIEGWyIxcdRvfpkh9sdoeJYLT2FZhc82xuK6/XJv3RAU+tP9CfgKhoKa6miH1y0sqrBbXKX9GZX/rdkRGdVUKJix8Q/BgTaMzfcOdq6YCYSbnFPkJM518WTmDTcFrAO5v3OvXzXd4g2r95OFKevk3M0ITp9Pl6QknTkNZqcKvx/5vXmLVOLAQX2nfQHSOclZnznhdH5tc90vF6HOhJ1CTvtBIh9UQFKjZ5OP76RsnhCZ+QbePBGA8WelfQHnEZVM6MzOej6M6hG8t4OX/KA7Yq2bzL3OBx+hBrJ2o1YkbrilJzoHlvKWfy9fN6RdQZTDNBu7KNGvbMy4VNkfBcEOSOJnysFH3B8+vYc0qgRCxmQCd95cjY0xre87GHIvgypgt3RrJB3/54kdAERDpnLL01a/U6BtWN2+cbnQeX74IH0WdYJnKAckaFgFnHYXz+e34FAB+xVfs1f/3PGmqD1aVyhbBE/sl3iVpABipw26YS9wHmBYkQQUz0K9OV8MvWR0uAIK8PJDYtMRbtH6FHJ0F8/FBLBSjRGmV6JxKS0kknaTPsrj23LBBugK+cPoDRN3pRJDTobj5/fHB4nzSRI0vTgMdwGjJXProk7/r+ngJS8v6e1vssr3ewNQHYirLLE3ATEMvV01dwzLqbWoaGv6h6x1w3r7THOnHXolzMfLCA9pZLJF9UMHzP2/NjzSyPkzSnzuWv5t9cTXSveKcLdY2ZUUbCgS0LctffLvWa67NAaWmpacF85iH6x7vLiWx/CJspNAzvK1cKruaql/5kHmDUn2WLkCOK8zxyUE4jCHb3BQXcqzEqf36hSDTj+9r1Z58vSZo841Bkvlnrvvv3Y0lK/g1XAOKmy0eFR80d2keZSZsl5XJCykPXEPFgVQa0a4vqJtGDCsing
 YX9MdHLD
 ooCqeH7n8DUeqEFZbLqI8r/P0ZWz7EjlfULMuV5SAjY05vc0f89HzStTGkP9dKq8z3+lSIRzmiAlUO0rcl7npnYYHuKCCVIVsM1btKbV3iu0mlbBMcPxVpTQa3i+MPpmDBh1Oj74aM56GEEKhneeDrRGdDks/hAlW7TsTucMu3UK5gmrZfAdE4RQOSwRh3urUmDiqgVPcaAiEorUYPRLHBgXSJVH4ML0lA6jUoIfjq3C7qWjqobSfX06/uyQLVv9QhSwZ7UFP0HHWaQ2fTa2OcPe27xQ33NYlw4cSGp099Ynz3jJMdTpzO7Qa3JqsZM6kbJ15KxpDmI1+MlxSr2qWFvUzq0P9Fl6g1dG5cOgk1U6vIHQzEGmbbkVP84nA683NkFrmlfAQDaml+IBMJdJdf+tZTnpwbmh8lslqHGvEaybnV67qbGgwSjr9KClBl1aCYMy9q6VTODUomTrCZCSV93B5Q7l9g4TFSdf/IP3BFda2xmLLZa1vLwvR7XN46oMCQtOugDabiaAsHk8hjDLJnAPpL4OftBZUIfLD+IsYs6FIBFTo5ApE0z7A0FjHZRjLxeQeGwiel0WU7m2bI2QxPbr0qyPqBbQVIYtw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 07:57:56AM -0800, Suren Baghdasaryan wrote:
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
> Add struct vma_read_context (with mutually exclusive locked_vma and
> mmap_locked state) and new VMA locking APIs:
>
> - vma_read_context_init(), which initialises a context for an mm.
>
> - vma_read_context_is_mmap_locked(), which reports whether the context
>   holds the mmap read lock.
>
> - vma_read_context_trylock(), which finds the VMA at an address and
>   read-locks it, using the mmap read lock to get past a writer only if
>   it can be taken without waiting. If the VMA cannot be read-locked even
>   then, because of !CONFIG_MMU or because it has too many readers, the
>   mmap read lock is left held instead.
>
> - vma_read_context_lock_next() and vma_read_context_mmap_lock(), which
>   support iterating VMAs under the context and falling back to the mmap
>   read lock.
>
> - vma_read_context_unlock(), which releases whichever lock is held.
>
> Use the new API in both places. The stack map code loses its private
> locking helpers. As a side effect it now resolves the build ID under
> the mmap lock in the very unlikely case of vm_refcnt overflow, where
> it used to give up. procfs drops its private locking context and helpers
> and uses the new context API throughout.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

In general nice, but I think we can do even better :) see below.

> ---
>  Documentation/mm/process_addrs.rst |  10 +++
>  fs/proc/internal.h                 |   8 +-
>  fs/proc/task_mmu.c                 | 132 ++++++++++-------------------
>  include/linux/mmap_lock.h          | 116 +++++++++++++++++++++++++
>  kernel/bpf/stackmap.c              |  80 +++--------------
>  mm/mmap_lock.c                     |  62 ++++++++++++++
>  6 files changed, 247 insertions(+), 161 deletions(-)
>
> diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
> index e62924d0d437..54e52e17ceb6 100644
> --- a/Documentation/mm/process_addrs.rst
> +++ b/Documentation/mm/process_addrs.rst
> @@ -779,6 +779,16 @@ VMA read locks increment :c:member:`!vma.vm_refcnt` reference counter for their
>  duration and the caller of :c:func:`!lock_vma_under_rcu` must drop it via
>  :c:func:`!vma_end_read`.
>
> +Readers which have to be able to operate under the mmap read lock instead, for
> +example because VMA locks are not available on the kernel configuration at
> +hand, can use a :c:struct:`!struct vma_read_context`, initialised via
> +:c:func:`!vma_read_context_init`. :c:func:`!vma_read_context_trylock`
> +stabilises the VMA at an address with a VMA read lock if possible and with the
> +mmap read lock otherwise, never waiting for the latter;
> +:c:func:`!vma_read_context_lock_next` and
> +:c:func:`!vma_read_context_mmap_lock` support VMA iteration; and
> +:c:func:`!vma_read_context_unlock` releases whichever lock was taken.
> +
>  VMA **write** locks are acquired via :c:func:`!vma_start_write` in instances where a
>  VMA is about to be modified, unlike :c:func:`!vma_start_read` the lock is always
>  acquired. An mmap write lock **must** be held for the duration of the VMA write
> diff --git a/fs/proc/internal.h b/fs/proc/internal.h
> index 9af1f63258b7..22a79b9547ca 100644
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
> +	struct vma_read_context lock_ctx;
>  #ifdef CONFIG_NUMA
>  	struct mempolicy *task_mempolicy;
>  #endif
> diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> index 023868625acd..fc1a8cfb5776 100644
> --- a/fs/proc/task_mmu.c
> +++ b/fs/proc/task_mmu.c
> @@ -135,59 +135,35 @@ static void release_task_mempolicy(struct proc_maps_private *priv)
>  }
>  #endif
>
> -static void unlock_ctx_mm(struct proc_maps_locking_ctx *lock_ctx)
> -{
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
> -	lock_ctx->mmap_locked = false;
> -}
> -
>  static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
>  					   loff_t last_pos)
>  {
> -	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
> -	struct vm_area_struct *vma;
> +	struct vma_read_context *lock_ctx = &priv->lock_ctx;
>  	int err;
>
> -	if (lock_ctx->mmap_locked)
> +	if (vma_read_context_is_mmap_locked(lock_ctx))
>  		return vma_next(&priv->iter);
>
> -	unlock_ctx_vma(lock_ctx);
> -	err = lock_next_vma(&priv->rvmi, last_pos, &vma);
> +	vma_read_context_unlock(lock_ctx);
> +	err = vma_read_context_lock_next(lock_ctx, &priv->rvmi, last_pos);
>  	if (err)
>  		return ERR_PTR(err);
>
> -	lock_ctx->locked_vma = vma;
> -
> -	return vma;
> +	return lock_ctx->locked_vma;
>  }
>
>  static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
>  		loff_t pos)
>  {
> -	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
> +	struct vma_read_context *lock_ctx = &priv->lock_ctx;
>
> -	if (lock_ctx->mmap_locked)
> +	if (vma_read_context_is_mmap_locked(lock_ctx))
>  		return false;
>
>  	rcu_read_unlock();
> -	mmap_read_lock(lock_ctx->mm);
> +	vma_read_context_mmap_lock(lock_ctx);
>  	/* Reinitialize the iterator after taking mmap_lock */
>  	vma_iter_set(&priv->iter, pos);
> -	lock_ctx->mmap_locked = true;
>
>  	return true;
>  }
> @@ -195,7 +171,7 @@ static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
>  #if defined(CONFIG_PROC_PAGE_MONITOR) || defined(CONFIG_NUMA)
>  static void drop_rcu(struct proc_maps_private *priv)
>  {
> -	if (priv->lock_ctx.mmap_locked)
> +	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
>  		return;
>
>  	rcu_read_unlock();
> @@ -203,7 +179,7 @@ static void drop_rcu(struct proc_maps_private *priv)
>
>  static void reacquire_rcu(struct proc_maps_private *priv)
>  {
> -	if (priv->lock_ctx.mmap_locked)
> +	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
>  		return;
>
>  	rcu_read_lock();
> @@ -245,7 +221,6 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
>  static void *m_start(struct seq_file *m, loff_t *ppos)
>  {
>  	struct proc_maps_private *priv = m->private;
> -	struct proc_maps_locking_ctx *lock_ctx;
>  	struct vm_area_struct *vma;
>  	loff_t last_addr = *ppos;
>  	struct mm_struct *mm;
> @@ -258,8 +233,7 @@ static void *m_start(struct seq_file *m, loff_t *ppos)
>  	if (!priv->task)
>  		return ERR_PTR(-ESRCH);
>
> -	lock_ctx = &priv->lock_ctx;
> -	mm = lock_ctx->mm;
> +	mm = priv->lock_ctx.mm;
>  	if (!mm || !mmget_not_zero(mm)) {
>  		put_task_struct(priv->task);
>  		priv->task = NULL;
> @@ -267,7 +241,6 @@ static void *m_start(struct seq_file *m, loff_t *ppos)
>  	}
>
>  	rcu_read_lock();
> -	reset_lock_ctx(lock_ctx);
>  	/*
>  	 * Reset current position if last_addr was set before
>  	 * and it's not a sentinel.
> @@ -320,12 +293,9 @@ static void m_stop(struct seq_file *m, void *v)
>  		return;
>
>  	release_task_mempolicy(priv);
> -	if (priv->lock_ctx.mmap_locked) {
> -		unlock_ctx_mm(&priv->lock_ctx);
> -	} else {
> -		unlock_ctx_vma(&priv->lock_ctx);
> +	if (!vma_read_context_is_mmap_locked(&priv->lock_ctx))
>  		rcu_read_unlock();
> -	}
> +	vma_read_context_unlock(&priv->lock_ctx);
>  	mmput(mm);
>  	put_task_struct(priv->task);
>  	priv->task = NULL;
> @@ -335,18 +305,18 @@ static int proc_maps_open(struct inode *inode, struct file *file,
>  			const struct seq_operations *ops, int psize)
>  {
>  	struct proc_maps_private *priv = __seq_open_private(file, ops, psize);
> +	struct mm_struct *mm;
>
>  	if (!priv)
>  		return -ENOMEM;
>
>  	priv->inode = inode;
> -	priv->lock_ctx.mm = proc_mem_open(inode, PTRACE_MODE_READ);
> -	if (IS_ERR(priv->lock_ctx.mm)) {
> -		int err = PTR_ERR(priv->lock_ctx.mm);
> -
> +	mm = proc_mem_open(inode, PTRACE_MODE_READ);
> +	if (IS_ERR(mm)) {
>  		seq_release_private(inode, file);
> -		return err;
> +		return PTR_ERR(mm);
>  	}
> +	vma_read_context_init(&priv->lock_ctx, mm);
>
>  	return 0;
>  }
> @@ -518,42 +488,37 @@ static int pid_maps_open(struct inode *inode, struct file *file)
>  		PROCMAP_QUERY_VMA_FLAGS				\
>  )
>
> -static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ctx *lock_ctx,
> +static struct vm_area_struct *query_vma_find_by_addr(struct vma_read_context *lock_ctx,
>  						     unsigned long addr)
>  {
>  	struct mm_struct *mm = lock_ctx->mm;
> -	struct vm_area_struct *vma;
>  	struct vma_iterator vmi;
>  	struct vma_rcu_iter rvmi;
>  	int err;
>
> -	if (lock_ctx->mmap_locked)
> +	if (vma_read_context_is_mmap_locked(lock_ctx))
>  		return find_vma(mm, addr);
>
>  	/* Unlock previously locked VMA and find the next one under RCU */
> -	unlock_ctx_vma(lock_ctx);
> +	vma_read_context_unlock(lock_ctx);
>  	rcu_read_lock();
>  	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
> -	err = lock_next_vma(&rvmi, addr, &vma);
> +	err = vma_read_context_lock_next(lock_ctx, &rvmi, addr);
>  	rcu_read_unlock();
>
> -	if (!err) {
> -		lock_ctx->locked_vma = vma;
> -		return vma;
> -	}
> +	if (!err)
> +		return lock_ctx->locked_vma;
>
>  	if (err == -EOVERFLOW) {
>  		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
> -		mmap_read_lock(mm);
> -		vma = find_vma(mm, addr);
> -		lock_ctx->mmap_locked = true;
> -		return vma;
> +		vma_read_context_mmap_lock(lock_ctx);
> +		return find_vma(mm, addr);
>  	}
>
>  	return ERR_PTR(err);
>  }
>
> -static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *lock_ctx,
> +static struct vm_area_struct *query_matching_vma(struct vma_read_context *lock_ctx,
>  						 unsigned long addr, u32 flags)
>  {
>  	struct vm_area_struct *vma;
> @@ -605,7 +570,7 @@ static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *l
>
>  static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
>  {
> -	struct proc_maps_locking_ctx lock_ctx = { .mm = mm };
> +	struct vma_read_context lock_ctx;
>  	struct procmap_query karg;
>  	struct vm_area_struct *vma;
>  	struct file *vm_file = NULL;
> @@ -638,7 +603,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
>  	if (!mm || !mmget_not_zero(mm))
>  		return -ESRCH;
>
> -	reset_lock_ctx(&lock_ctx);
> +	vma_read_context_init(&lock_ctx, mm);
>  	vma = query_matching_vma(&lock_ctx, karg.query_addr, karg.query_flags);
>  	if (IS_ERR(vma)) {
>  		err = PTR_ERR(vma);
> @@ -712,10 +677,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
>  		vm_file = get_file(vma->vm_file);
>
>  	/* unlock vma or mmap_lock, and put mm_struct before copying data to user */
> -	if (lock_ctx.mmap_locked)
> -		unlock_ctx_mm(&lock_ctx);
> -	else
> -		unlock_ctx_vma(&lock_ctx);
> +	vma_read_context_unlock(&lock_ctx);
>  	mmput(mm);
>
>  	if (karg.build_id_size) {
> @@ -756,10 +718,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
>  	return 0;
>
>  out:
> -	if (lock_ctx.mmap_locked)
> -		unlock_ctx_mm(&lock_ctx);
> -	else
> -		unlock_ctx_vma(&lock_ctx);
> +	vma_read_context_unlock(&lock_ctx);
>  	mmput(mm);
>  out_file:
>  	if (vm_file)
> @@ -1259,7 +1218,7 @@ static const struct mm_walk_ops smaps_shmem_walk_vma_lock_ops = {
>  static const struct mm_walk_ops *
>  get_smaps_walk_ops(struct proc_maps_private *priv)
>  {
> -	if (priv->lock_ctx.mmap_locked)
> +	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
>  		return &smaps_walk_ops;
>  	return &smaps_walk_vma_lock_ops;
>  }
> @@ -1267,7 +1226,7 @@ get_smaps_walk_ops(struct proc_maps_private *priv)
>  static const struct mm_walk_ops *
>  get_smaps_shmem_walk_ops(struct proc_maps_private *priv)
>  {
> -	if (priv->lock_ctx.mmap_locked)
> +	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
>  		return  &smaps_shmem_walk_ops;
>  	return &smaps_shmem_walk_vma_lock_ops;
>  }
> @@ -1410,7 +1369,7 @@ static int show_smap(struct seq_file *m, void *v)
>  static int show_smaps_rollup(struct seq_file *m, void *v)
>  {
>  	struct proc_maps_private *priv = m->private;
> -	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
> +	struct vma_read_context *lock_ctx = &priv->lock_ctx;
>  	struct mm_struct *mm = lock_ctx->mm;
>  	struct mem_size_stats mss = {};
>  	unsigned long last_vma_end = 0;
> @@ -1430,7 +1389,6 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
>
>  	hold_task_mempolicy(priv);
>  	rcu_read_lock();
> -	reset_lock_ctx(lock_ctx);
>
>  	vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, 0);
>  	vma = proc_get_vma(m, &pos);
> @@ -1468,9 +1426,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
>  		 * To relieve pressure, check if it is indeed contended, then
>  		 * temporarily release it.
>  		 */
> -		if (lock_ctx->mmap_locked &&
> +		if (vma_read_context_is_mmap_locked(lock_ctx) &&
>  		    mmap_lock_is_contended(lock_ctx->mm)) {
> -			unlock_ctx_mm(lock_ctx);
> +			vma_read_context_unlock(lock_ctx);
>  			/*
>  			 * Even though we previously fell back to mmap lock,
>  			 * we try taking VMA lock for the next VMA, since it
> @@ -1478,7 +1436,6 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
>  			 * we will fall back to mmap lock again.
>  			 */
>  			rcu_read_lock();
> -			reset_lock_ctx(lock_ctx);
>  			/* Resume from the last position. */
>  			pos = last_vma_end;
>  			vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, pos);
> @@ -1494,12 +1451,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
>  	__show_smap(m, &mss, true);
>
>  out_unlock:
> -	if (lock_ctx->mmap_locked) {
> -		unlock_ctx_mm(lock_ctx);
> -	} else {
> -		unlock_ctx_vma(lock_ctx);
> +	if (!vma_read_context_is_mmap_locked(lock_ctx))
>  		rcu_read_unlock();
> -	}
> +	vma_read_context_unlock(lock_ctx);
>  	release_task_mempolicy(priv);
>  	mmput(mm);
>  out_put_task:
> @@ -1526,6 +1480,7 @@ static int smaps_rollup_open(struct inode *inode, struct file *file)
>  {
>  	int ret;
>  	struct proc_maps_private *priv;
> +	struct mm_struct *mm;
>
>  	priv = kzalloc_obj(*priv, GFP_KERNEL_ACCOUNT);
>  	if (!priv)
> @@ -1536,13 +1491,14 @@ static int smaps_rollup_open(struct inode *inode, struct file *file)
>  		goto out_free;
>
>  	priv->inode = inode;
> -	priv->lock_ctx.mm = proc_mem_open(inode, PTRACE_MODE_READ);
> -	if (IS_ERR_OR_NULL(priv->lock_ctx.mm)) {
> -		ret = priv->lock_ctx.mm ? PTR_ERR(priv->lock_ctx.mm) : -ESRCH;
> +	mm = proc_mem_open(inode, PTRACE_MODE_READ);
> +	if (IS_ERR_OR_NULL(mm)) {
> +		ret = mm ? PTR_ERR(mm) : -ESRCH;
>
>  		single_release(inode, file);
>  		goto out_free;
>  	}
> +	vma_read_context_init(&priv->lock_ctx, mm);
>
>  	return 0;
>
> @@ -3487,7 +3443,7 @@ static const struct mm_walk_ops show_numa_vma_lock_ops = {
>  static const struct mm_walk_ops *
>  get_show_numa_ops(struct proc_maps_private *priv)
>  {
> -	if (priv->lock_ctx.mmap_locked)
> +	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
>  		return &show_numa_ops;
>  	return &show_numa_vma_lock_ops;
>  }
> diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> index bd08f0924735..138483a1a323 100644
> --- a/include/linux/mmap_lock.h
> +++ b/include/linux/mmap_lock.h
> @@ -686,6 +686,122 @@ static inline void mmap_read_unlock(struct mm_struct *mm)
>  	up_read(&mm->mmap_lock);
>  }
>
> +/**
> + * struct vma_read_context - A VMA stabilised by whichever lock could be obtained.
> + * @mm: The address space the VMA belongs to. Set via vma_read_context_init().
> + * @locked_vma: The VMA which is read-locked, or NULL if no VMA read lock is
> + *              held. Mutually exclusive with @mmap_locked being true.
> + * @mmap_locked: Whether the mmap read lock is held. Mutually exclusive with
> + *               @locked_vma being non-NULL.
> + *
> + * For readers which want to use the VMA read lock, but have to be able to make
> + * do with the mmap read lock because VMA locks are not available (!CONFIG_MMU)
> + * or because the VMA could not be read-locked.
> + *
> + * A context must be initialised via vma_read_context_init() before use.
> + * vma_read_context_unlock() releases whichever lock is held.
> + */
> +struct vma_read_context {
> +	struct mm_struct *mm;
> +	/*
> +	 * @locked_vma and @mmap_locked are mutually exclusive: a context holds
> +	 * either a VMA read lock (locked_vma != NULL) or the mmap read lock
> +	 * (mmap_locked == true), never both.
> +	 */
> +	struct vm_area_struct *locked_vma;
> +	bool mmap_locked;
> +};
> +
> +/**
> + * vma_read_context_init() - Initialise a VMA read context.
> + * @context: The context to initialise.
> + * @mm: The address space the context operates on.
> + *
> + * Must only be called on an uninitialised or unlocked context.
> + */
> +static inline void vma_read_context_init(struct vma_read_context *context,
> +		struct mm_struct *mm)
> +{
> +	context->mm = mm;
> +	context->locked_vma = NULL;
> +	context->mmap_locked = false;
> +}
> +
> +/**
> + * vma_read_context_is_mmap_locked() - Check if a VMA read context holds the
> + * mmap read lock.
> + * @context: The context to check.
> + *
> + * Return: true if the mmap read lock is held, false otherwise.
> + */
> +static inline bool
> +vma_read_context_is_mmap_locked(const struct vma_read_context *context)
> +{
> +	return context->mmap_locked;
> +}
> +
> +/**
> + * vma_read_context_mmap_lock() - Acquire the mmap read lock for a VMA read
> + * context.
> + * @context: An unlocked VMA read context.
> + *
> + * Acquires the mmap read lock on @context->mm and records it in @context,
> + * to be released with vma_read_context_unlock().
> + */
> +static inline void vma_read_context_mmap_lock(struct vma_read_context *context)
> +{
> +	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
> +	mmap_read_lock(context->mm);
> +	context->mmap_locked = true;
> +}
> +
> +/**
> + * vma_read_context_lock_next() - Read-lock the next VMA into a VMA read
> + * context.
> + * @context: An unlocked VMA read context.
> + * @rvmi: The RCU VMA iterator, see vma_rcu_iter_init().
> + * @from_addr: The address to continue from, normally the end of the previously
> + *             returned VMA.
> + *
> + * Wrapper around lock_next_vma() that stores the read-locked VMA in
> + * @context->locked_vma on success (or NULL if there are no more VMAs).
> + *
> + * Context: The RCU read lock must be held.
> + * Return: 0 on success, -EOPNOTSUPP on !CONFIG_MMU, -EINTR if interrupted
> + * while waiting for the mmap lock, or -EOVERFLOW if the VMA has too many
> + * readers.
> + */
> +static inline int vma_read_context_lock_next(struct vma_read_context *context,
> +		struct vma_rcu_iter *rvmi, unsigned long from_addr)
> +{
> +	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
> +	VM_WARN_ON_ONCE(context->mm != rvmi->mm);
> +	return lock_next_vma(rvmi, from_addr, &context->locked_vma);
> +}
> +
> +struct vm_area_struct *
> +vma_read_context_trylock(struct vma_read_context *context,
> +		unsigned long address);
> +
> +/**
> + * vma_read_context_unlock() - Release the lock held by a VMA read context,
> + * if any.
> + * @context: The context to unlock.
> + *
> + * The VMA must not be used afterwards.
> + */
> +static inline void vma_read_context_unlock(struct vma_read_context *context)
> +{
> +	if (vma_read_context_is_mmap_locked(context)) {
> +		VM_WARN_ON_ONCE(context->locked_vma);
> +		mmap_read_unlock(context->mm);
> +		context->mmap_locked = false;
> +	} else if (context->locked_vma) {
> +		vma_end_read(context->locked_vma);
> +		context->locked_vma = NULL;
> +	}
> +}
> +
>  DEFINE_GUARD(mmap_read_lock, struct mm_struct *,
>  	     mmap_read_lock(_T), mmap_read_unlock(_T))
>  DEFINE_GUARD_COND(mmap_read_lock, _try, mmap_read_trylock(_T))
> diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
> index f25f5585e578..3bcc2856be51 100644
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
>  static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *id_offs,
>  						    u32 trace_nr)
>  {
> -	struct stack_map_vma_lock lock = { .mm = current->mm };
> +	struct vma_read_context lock;
>  	struct stack_map_build_id_cache cache = {};
>  	struct stack_map_cached_vma *res = &cache.resolved;
>  	unsigned long vm_pgoff, vm_start, vm_end;
> @@ -337,13 +276,22 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
>  	u64 offset;
>  	u64 ip;
>
> +	vma_read_context_init(&lock, current->mm);
> +
>  	for (u32 i = 0; i < trace_nr; i++) {
>  		ip = READ_ONCE(id_offs[i].ip);
>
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
> +		vma = vma_read_context_trylock(&lock, ip);
>  		if (!vma) {
>  			stack_map_build_id_set_ip(&id_offs[i]);
>  			continue;
> @@ -354,7 +302,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
>  		vm_end = vma->vm_end;
>
>  		if (vma_is_anonymous(vma) || !vma->vm_file) {
> -			stack_map_unlock_vma(&lock);
> +			vma_read_context_unlock(&lock);
>  			stack_map_build_id_set_ip(&id_offs[i]);
>  			stack_map_build_id_cache_set_unresolved(&cache, vm_start, vm_end);
>  			continue;
> @@ -368,7 +316,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
>  		 * of the same ELF binary): reuse its build_id without re-parsing.
>  		 */
>  		if (file == res->file) {
> -			stack_map_unlock_vma(&lock);
> +			vma_read_context_unlock(&lock);
>  			stack_map_build_id_set_valid(&id_offs[i], offset, res->build_id);
>  			res->vm_start = vm_start;
>  			res->vm_end = vm_end;
> @@ -377,7 +325,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
>  		}
>
>  		file = get_file(file);
> -		stack_map_unlock_vma(&lock);
> +		vma_read_context_unlock(&lock);
>
>  		/* build_id_parse_file() may block on filesystem reads */
>  		if (build_id_parse_file(file, id_offs[i].build_id, NULL)) {
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 84e2fcbfae9b..2091830b2b6f 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -412,6 +412,68 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
>  	return vma;
>  }
>
> +/**
> + * vma_read_context_trylock() - Find the VMA covering 'address' and stabilise
> + * it for reading, without waiting for the mmap lock.
> + * @context: An unlocked VMA read context initialised with
> + *           vma_read_context_init().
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
> + * Return: The VMA spanning @address, to be released with
> + * vma_read_context_unlock(), or NULL if there is none or it could not be
> + * locked, in which case no lock is held.
> + */
> +struct vm_area_struct *
> +vma_read_context_trylock(struct vma_read_context *context,
> +		unsigned long address)
> +{
> +	struct mm_struct *mm = context->mm;
> +	struct vm_area_struct *vma;
> +
> +	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
> +
> +	/* Fast path: the VMA read lock, without touching the mmap lock. */
> +	vma = lock_vma_under_rcu(mm, address);
> +	if (vma) {
> +		context->locked_vma = vma;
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
> +	if (vma_start_read_locked(vma)) {
> +		mmap_read_unlock(mm);
> +		context->locked_vma = vma;
> +	} else {
> +		context->mmap_locked = true;
> +	}
> +

This is so close to what vma_start_read_unlocked() does that it'd be nice to
avoid the duplication.

Unfortunately here you really need to know whether or not you are _relying_ on
the mmap lock for stabilisation to cover the rare case of reference count
overflow.

Since you already accept mmap read lock contention as a reason to fail, I think
that's a sensible thing to do.

Then this simplifies to 'vma_start_read_unlocked() but with a try lock' :)

And also you can just eliminate the mmap_locked stuff altogether, since you're
_never_ holding the mmap lock. And that should be performant also right?

So you could abstract vma_start_read_unlocked() like:

static struct vm_area_struct *__vma_start_read_unlocked(struct mm_struct *mm,
		unsigned long address, bool try_lock)
{
	struct vm_area_struct *vma;

	/* Fast path: return stable VMA covering 'address': */
	vma = lock_vma_under_rcu(mm, address);
	if (vma)
		return vma;

	/* Slow path: preclude VMA writers by temporarily getting mmap read lock. */
	if (try_lock && !mmap_read_trylock(mm))
		return NULL;
	else if (!try_lock)
		mmap_read_lock(mm);

	vma = vma_lookup(mm, address);
	if (vma && !vma_start_read_locked(vma))
		vma = NULL;
	/* No longer needed. */
	mmap_read_unlock(mm);
	return vma;
}

struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
		unsigned long address)
{
	return __vma_start_read_unlocked(mm, address, /*try_lock=*/false);
}

struct vm_area_struct *
vma_read_context_trylock(struct vma_read_context *context,
		unsigned long address)
{
	struct mm_struct *mm = context->mm;
	struct vm_area_struct *vma;

	VM_WARN_ON_ONCE(context->locked_vma);

	vma = __vma_start_read_unlocked(mm, address, /*try_lock=*/true);
	context->locked_vma = vma;
	return vma;
}


> +	return vma;
> +}
> +
>  static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
>  					 struct vma_iterator *vmi,
>  					 unsigned long from_addr,
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

--
Cheers, Lorenzo

