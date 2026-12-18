Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE84F606A684
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 15:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4sCk3gs
Received: by kanga.kvack.org (Postfix)
	id 021936B05CA; Fri, 18 Dec 2026 10:04:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3C1B6B05CC; Fri, 18 Dec 2026 10:04:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2A9F6B05CD; Fri, 18 Dec 2026 10:04:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 62AD86B05CA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:04:42 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C7E6D1607AE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:04:41 +0000 (UTC)
X-FDA: 85557425562.08.7AC7D18
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id E71814000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:04:39 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K4sCk3gs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797606280;
	b=gl0xBRywY3de2iMU1dT+aDHkJsIGFqSUrm4/oCqfeu/Z92R845kHVtEOoSCM0ShSZnEWu9
	jNG3AEUXuAPyOjq9Zg7R4efBQ3OCPaAQiOf8szUgWdAs1alec18BMZNWbf6WlMc4JrS9x6
	Furb1mPLj4fEbA4ZJGF3kpcUKx/cJD4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797606280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9cjaWD0D8hq4usasfUo5WOdDuXC3e7A2VPN534YHlhg=;
	b=QOf4Nti+Oao4BeKhXiQl9Q7yojdG6Yo/aLGvwW9VI7OJhxjkxWZmhB4ZaEn33mxdNMGVrY
	jj1bu36pcLLpSxi77NQCMyUrSAZSYGzeEw4jreWpoUvUqsW1Pkh/EclT/hI+WLtcbA7KGs
	fxGavCi0R+cw+nSbcis+0guSm7HLj80=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K4sCk3gs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5CCDE61D44;
	Fri, 18 Dec 2026 15:04:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BADBA1F000DB;
	Fri, 18 Dec 2026 15:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606279;
	bh=9cjaWD0D8hq4usasfUo5WOdDuXC3e7A2VPN534YHlhg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K4sCk3gsaC+fzKMw5qqr2RqpIb3RUY10aHnmQoowRFVzRQrcqzEiNvUZcis1nZ2dY
	 GSvhL72Tpe7kT5LnrlPgTzG5einA6q0iowhLoZ/dLk2GqRepsBwdHVQ6JEjnoM9sBL
	 CduiHePUb49I7Vuapv7LT4pNAsKfMF3GW7sD3vv4xqvcvGvF949qT3bMgklqigz7M0
	 /6QqYpyci3874Hc1ttdtW7a5IZMwwRDoC22rdIDDCylWofy0GIZ79Av0oZT0w2eaJT
	 tJpplKSxxkfYAIi5HzleeUZrL0dznYyDmeyicXTmmaYEkvAzU3q77WYLp3biT06n4R
	 29Q0asBt5MUfw==
Date: Fri, 18 Dec 2026 15:04:28 +0000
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
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org, Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: Re: [PATCH v2 4/5] mm/vma: add trylock_next_vma() for iterating
 without mmap_lock
Message-ID: <ayVIlRaV61GyU1o4@gremlin>
References: <20261217155756.3506853-1-surenb@google.com>
 <20261217155756.3506853-5-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217155756.3506853-5-surenb@google.com>
X-Stat-Signature: bdyjatzojodnttpg936direbc9qo4jkp
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E71814000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797606279-815959
X-HE-Meta: U2FsdGVkX1+mrh/9jhww+2vdlQeGH0xJHhLK50H5zDCu5Qd1O/bQuuyP2TwP63I0smpiLw6sQImPa4m5xZxvz+0kBGSPsqnrGNs9ceIo8Rsa5CObavtMhmdhdYlLYjl5ujW7AvJynW7+/UlTyvxEc/TN6EILFjxGZi8hEBUxjxSVdF85j6TiaVH0lixf/HkE/2dGLGw6z2uPWRpKrcfxLC7Z6AjVIboljlwJB5aAHlFF12VAjfBZwptbso6/r2GFbWUnCn0OVO1MGgF/YaC/SS4r1Lr9o10SFecK7CGZ6RQqAMeedtHSJ8DRSW+fb64jAYfqrCAYc6GZxgy0IrjyL0WMPK4FXuOOXjnKpmk/ezfcJP0oRARN+tnA7CZLJI7OHRnZQqhh/sQPRHGTLes1HdeIfvuwQrsE+u5owDtlt0ah/Q+CoPJOGmlEgTjPsjGJ41Z2nfTyVXinElO7jSiCbNrhFzMSYG/4SY+ErQd7zMf4UZaYEfK8zZlrEgcZY6GO3nSiq/wfM3NMJImOjP7rJ9PQbUypGAVAkiC8Nv5uWMEv2kt2dA+Dp2XdMxFo6W+eICTXlDYUJ+DDjdzuVBBOMrBXUgjlRjP2pxjaQxuip4xXptyLcFFDfDuD+LMh3v0/rdfg1weIceS6fpMfQbR1ArS+jvFqf4sSmpC+FTM0g8ffhpBHxSHvhN6HsHDiHINIk/gaQ9FvZocsH03lDKDb+hHe09Zt8MXbtcm7TUFacJoZ4SxrYIkuCSZi12kb1xi2zQqQF0SWzS8mC82tmgF4Y+zK1pecvzW9VFfPdNH0zPzPjbwUM35iNlayEOxq1gEvCiM0Yn5Sn+tfj/0Cu0j/UYHamo74vKZvg0yO7iJLIomhI2zR+M6m0eLjy1dBl/a5NceSmlzz8M/T7EaTMARrze/P8BUMvY/dYSXZjttHkVa2o2GNXH6toUIv0n0UJgmjzWPY540U4u+7dLLp/5X
 n4pJrEFA
 Aau4p/cwIkwBn1mmBGlzPkQdBh6Ay/2ZT/QfKRzZxRm3azxfHoQRmuD0XxTWLWlCQtmAuzZaWobW3Hb+TKbS3vkoKgMv7uOw3LlJGKy3YSWf5hrmqKulE9RhbPxV+VsyZbYPSMkgzN+2KHgyDYT1KSzwQU6BGDPK0cb7VbWnA6ftrbmLNvL4w/W0e3Qk6D9n7d5LjnQbCAsCscBcdflbsmDRU7wegZDvIbFGRhs77tbD+s54o4WJI2INGlzCGGlsyU2VhVedF9yTYUxZdH4/yHJ5IK5EWxeG/TI4+Yxgg7tW/sFXbn9spfxS174h6Zu7qeLK8MQ4hqb5h5Hmp5YjFfPmQ72g5CU2c+8RvpqeUnbTYWXNOCd5FhYf8XgK5E/tW55HMAdLQFZNeiP3bh7nLoiXOGRoUffaSHWWJsQEMOS5+n/jazJt1sMHF0wsWteot0sui7zGCRMGhmXhdWxGUCiXlkX7X/XBhI3sfNAkZxEeBRuiwveLmdweSHSI9Bdi0Qkh3+eUg4xLmAJG3evEB1PVKpUKSOIEWLOvpr0nLBqWbsvoJzZjkkh5QcZjFrzGt2RR5vm2Na/SP+D/TnrANGpjq+p8Xa+wOKzUoDZCX2JhS5ES4eSwSqpY76Pw2ltHAOVkbGpyKoeTgJ1auDLADn+K7Iw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 07:57:55AM -0800, Suren Baghdasaryan wrote:
> The BPF task_vma iterator cannot use lock_next_vma() because it can
> be called from contexts which must not sleep and which might have
> interrupted a holder of the mmap lock, so it cannot fall back to that
> lock.
>
> bpf_iter_task_vma_find_next() therefore reimplements the lookup without
> the fallback, by walking the VMA tree under RCU, remembering the bounds of
> the VMA it found and then looking it up again by address with
> lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does not
> hold a lock on, has to step by PAGE_SIZE when those turn out to be stale,
> and has none of the checks lock_next_vma() performs to avoid missing
> VMAs when the address space is modified concurrently.
>
> Provide trylock_next_vma(), which is lock_next_vma() without
> the fallback. It never drops the RCU read lock. To avoid ERR_PTR()
> returns, have both trylock_next_vma() and lock_next_vma() return an int
> error code (0 on success) and pass the read-locked VMA back via an output

Ah nice, thanks :)

> parameter (updating lock_next_vma() callers in fs/proc/task_mmu.c).
> Where lock_next_vma() would take the mmap lock, trylock_next_vma()
> returns an error instead:
> - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
>   iterator left at that VMA so that the caller can skip it using the
>   new vma_rcu_iter_last_end();
> - -EAGAIN if the VMA tree changed during the lookup and it should be
>   repeated;
> - -EOPNOTSUPP if VMA locks are not available (!CONFIG_MMU).
>
> lock_next_vma() is now a wrapper around it which adds the mmap lock
> fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
> is now called before the RCU read lock is dropped when falling back,
> rather than after. This is safe, vma_start_read() does the same
> (calls vma_refcount_put()) on its own error paths.
>
> Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
> it cannot lock, but now takes the end of the skipped VMA from the VMA
> tree instead of from the unlocked VMA, and retries the lookup instead of
> returning a VMA when one might have been missed.
>
> Chuanhua Han timed the lookup and locking in bpf_iter_task_vma_find_next()
> before and after this patch with a debugfs benchmark over a task with
> one-page VMAs (the worst case), running both versions back to back in one
> kernel. On an Intel Core i7-14700 (turbo on, pinned to a P-core), median
> of 24 runs over 8 boots [min-max]:
>
>   VMAs   before               after                change
>   50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
>    5023   344 us [342-346]     199 us [197-200]    -42%
>     523    31 us [30-31]        17 us [17-18]      -45%
>
> With turbo off, the change is -41% to -44%. BPF task_vma selftests pass.

Very nice :)

>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> Tested-by: Chuanhua Han <hanchuanhua@xiaomi.com>

Thanks for doing this, and thanks for following up on the feedback! :)

Some nits below, with those addressed feel free to add:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  fs/proc/task_mmu.c        |  22 +++++----
>  include/linux/mmap_lock.h |  29 ++++++++---
>  kernel/bpf/task_iter.c    |  57 ++++++++++------------
>  mm/mmap_lock.c            | 100 ++++++++++++++++++++++++++++----------
>  4 files changed, 137 insertions(+), 71 deletions(-)
>
> diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> index c7394f80157e..023868625acd 100644
> --- a/fs/proc/task_mmu.c
> +++ b/fs/proc/task_mmu.c
> @@ -160,14 +160,17 @@ static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
>  {
>  	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
>  	struct vm_area_struct *vma;
> +	int err;
>
>  	if (lock_ctx->mmap_locked)
>  		return vma_next(&priv->iter);
>
>  	unlock_ctx_vma(lock_ctx);
> -	vma = lock_next_vma(&priv->rvmi, last_pos);
> -	if (!IS_ERR_OR_NULL(vma))
> -		lock_ctx->locked_vma = vma;
> +	err = lock_next_vma(&priv->rvmi, last_pos, &vma);
> +	if (err)
> +		return ERR_PTR(err);

Again be nice to eliminate here, but could be a follow-up :)

> +
> +	lock_ctx->locked_vma = vma;
>
>  	return vma;
>  }
> @@ -522,6 +525,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
>  	struct vm_area_struct *vma;
>  	struct vma_iterator vmi;
>  	struct vma_rcu_iter rvmi;
> +	int err;
>
>  	if (lock_ctx->mmap_locked)
>  		return find_vma(mm, addr);
> @@ -530,25 +534,23 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
>  	unlock_ctx_vma(lock_ctx);
>  	rcu_read_lock();
>  	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
> -	vma = lock_next_vma(&rvmi, addr);
> +	err = lock_next_vma(&rvmi, addr, &vma);
>  	rcu_read_unlock();
>
> -	if (!vma)
> -		return NULL;
> -
> -	if (!IS_ERR(vma)) {
> +	if (!err) {
>  		lock_ctx->locked_vma = vma;
>  		return vma;
>  	}
>
> -	if (PTR_ERR(vma) == -EOVERFLOW) {
> +	if (err == -EOVERFLOW) {

So much nicer here + above :)

>  		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
>  		mmap_read_lock(mm);
>  		vma = find_vma(mm, addr);
>  		lock_ctx->mmap_locked = true;
> +		return vma;
>  	}
>
> -	return vma;
> +	return ERR_PTR(err);
>  }
>
>  static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *lock_ctx,
> diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> index 8013e3d6dfa4..bd08f0924735 100644
> --- a/include/linux/mmap_lock.h
> +++ b/include/linux/mmap_lock.h
> @@ -548,13 +548,30 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
>   * Locks next vma pointed by the iterator. Confirms the locked vma has not
>   * been modified and will retry under mmap_lock protection if modification
>   * was detected. Should be called from read RCU section.
> - * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUPP on
> - * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if the VMA
> - * has too many readers, in which case the caller may fall back to using the
> - * mmap lock.
> + * On success returns 0 and sets *locked_vma to the read-locked VMA, or NULL if
> + * there are no more VMAs. On failure sets *locked_vma to NULL and returns
> + * -EOPNOTSUPP on !CONFIG_MMU, -EINTR if the process was interrupted, or
> + * -EOVERFLOW if the VMA has too many readers, in which case the caller may
> + * fall back to using the mmap lock.
>   */
> -struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> -				     unsigned long from_addr);
> +int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
> +		  struct vm_area_struct **locked_vma);
> +int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
> +		     struct vm_area_struct **locked_vma);

2 tabs please

> +
> +/**
> + * vma_rcu_iter_last_end() - End address of the VMA the iterator looked at last.
> + * @rvmi: The RCU VMA iterator.
> + *
> + * Meant for skipping a VMA which trylock_next_vma() could not lock.
> + *
> + * Return: The end of the range occupied by the last visited VMA.
> + */
> +static inline unsigned long
> +vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
> +{
> +	return rvmi->vmi->mas.last + 1;
> +}
>
>  static inline void vma_assert_can_modify(struct vm_area_struct *vma)
>  {
> diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> index 2ee7b3b3c10b..736d9b630fb5 100644
> --- a/kernel/bpf/task_iter.c
> +++ b/kernel/bpf/task_iter.c
> @@ -944,47 +944,44 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
>  /*
>   * Find and lock the next VMA at or after data->next_addr.
>   *
> - * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
> - * containing a given address but cannot iterate. An RCU-protected
> - * maple tree walk with vma_next() (mas_find) is needed first to locate
> - * the next VMA's vm_start across any gap.
> + * This can be called from contexts which cannot sleep and which might have
> + * interrupted a holder of the mmap lock, so use trylock_next_vma() and deal
> + * with its failures here:
>   *
> - * Between the RCU walk and the lock, the VMA may be removed, shrunk,
> - * or write-locked. On failure, advance past it using vm_end from the
> - * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall back
> - * to PAGE_SIZE advancement to guarantee forward progress.
> + * - If the address space changed under the lookup (-EAGAIN), look again. This
> + *   only repeats for as long as VMAs in the range keep changing.
> + *
> + * - If the VMA cannot be locked because it is write-locked or has too many
> + *   readers, we cannot wait for it, so skip it. The end of the VMA is taken
> + *   from the VMA tree rather than from the VMA itself, which is not stable
> + *   without the lock, and is always above next_addr, so this is guaranteed to
> + *   make forward progress.
> + *
> + * - If VMA locks are not supported (!CONFIG_MMU), stop iterating and return
> + *   NULL.
>   */
>  static struct vm_area_struct *
>  bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
>  {
>  	struct vm_area_struct *vma;
> +	struct vma_rcu_iter rvmi;
>  	struct vma_iterator vmi;
> -	unsigned long start, end;
> +	int err;
>
>  retry:
>  	rcu_read_lock();
> -	vma_iter_init(&vmi, data->mm, data->next_addr);
> -	vma = vma_next(&vmi);
> -	if (!vma) {
> -		rcu_read_unlock();
> -		return NULL;
> -	}
> -	start = vma->vm_start;
> -	end = vma->vm_end;
> +	vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
> +	err = trylock_next_vma(&rvmi, data->next_addr, &vma);

Nice :)

>  	rcu_read_unlock();
>
> -	vma = lock_vma_under_rcu(data->mm, start);
> -	if (!vma) {
> -		if (end <= data->next_addr)
> -			data->next_addr += PAGE_SIZE;
> -		else
> -			data->next_addr = end;
> -		goto retry;
> -	}
> +	if (err) {
> +		if (err == -EOPNOTSUPP)
> +			return NULL;

This can't be reached because bpf_iter_task_vma_new() already bails on nommu:

__bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
				      struct task_struct *task, u64 addr)
{
	...
	if (!IS_ENABLED(CONFIG_MMU)) {
		kit->data = NULL;
		return -EOPNOTSUPP;
	}
	...
}

> +
> +		/* Skip the VMA if it can't be locked. */
> +		if (err != -EAGAIN)
> +			data->next_addr = vma_rcu_iter_last_end(&rvmi);
>
> -	if (unlikely(vma->vm_end <= data->next_addr)) {
> -		data->next_addr += PAGE_SIZE;
> -		vma_end_read(vma);
>  		goto retry;
>  	}
>
> @@ -1020,8 +1017,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
>  	/*
>  	 * The verifier only trusts vm_mm and vm_file (see
>  	 * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a reference
> -	 * on vm_file; vm_mm is already correct because lock_vma_under_rcu()
> -	 * verifies vma->vm_mm == mm. All other pointers are untrusted by
> +	 * on vm_file; vm_mm is already correct because taking the VMA read
> +	 * lock verifies vma->vm_mm == mm. All other pointers are untrusted by
>  	 * the verifier and left as-is.
>  	 */
>  	if (snap->vm_file)
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index af0f46fa7af3..84e2fcbfae9b 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -412,16 +412,18 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
>  	return vma;
>  }
>
> -static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm,
> -							    struct vma_iterator *vmi,
> -							    unsigned long from_addr)
> +static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
> +					 struct vma_iterator *vmi,
> +					 unsigned long from_addr,
> +					 struct vm_area_struct **locked_vma)

Nitty I know, but still 2 tabs please :P

So:

static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
		struct vma_iterator *vmi, unsigned long from_addr,
		struct vm_area_struct **locked_vma)


>  {
>  	struct vm_area_struct *vma;
>  	int ret;
>
> +	*locked_vma = NULL;
>  	ret = mmap_read_lock_killable(mm);
>  	if (ret)
> -		return ERR_PTR(ret);
> +		return ret;
>
>  	/* Lookup the vma at the last position again under mmap_read_lock */
>  	vma_iter_set(vmi, from_addr);
> @@ -429,12 +431,14 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
>  	if (vma) {
>  		/* Very unlikely vma->vm_refcnt overflow case */
>  		if (unlikely(!vma_start_read_locked(vma)))
> -			vma = ERR_PTR(-EOVERFLOW);
> +			ret = -EOVERFLOW;
> +		else
> +			*locked_vma = vma;
>  	}
>
>  	mmap_read_unlock(mm);
>
> -	return vma;
> +	return ret;
>  }
>
>  /* Is there no VMA in [start, last]? */
> @@ -461,8 +465,39 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
>  	       !vma_range_is_empty(rvmi->mm, from, to);
>  }
>
> -struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> -				     unsigned long from_addr)
> +/**
> + * trylock_next_vma() - Read-lock the next VMA without falling back to
> + * the mmap lock.
> + * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
> + * @from_addr: the address to continue from, normally the end of the previously
> + *             returned VMA
> + * @locked_vma: output pointer for the read-locked VMA, or NULL if there are no
> + *              more VMAs or on error
> + *
> + * Finds the first VMA which ends above @from_addr and read-locks it, confirming
> + * that no VMA between @from_addr and the returned one could have been missed
> + * due to concurrent modification of the address space.
> + *
> + * Never sleeps and never takes the mmap lock, so it is usable where
> + * lock_next_vma() is not. In exchange the caller has to deal with the
> + * cases which that function resolves by taking the mmap lock.
> + *
> + * Context: The RCU read lock must be held.
> + *
> + * Return:
> + * * %0 - On success; the read-locked VMA (or %NULL if there are no more VMAs)
> + *   is stored via @locked_vma.
> + * * %-EBUSY / %-EOVERFLOW - The next VMA is write-locked or has too many
> + *   readers; %NULL is stored via @locked_vma and the iterator is left at that
> + *   VMA, so the caller may skip it by continuing from vma_rcu_iter_last_end().
> + * * %-EAGAIN - The address space changed during the lookup in a way which
> + *   could have made it miss a VMA; %NULL is stored via @locked_vma and the
> + *   caller should repeat the call.
> + * * %-EOPNOTSUPP - VMA locks are not available (!CONFIG_MMU); %NULL is stored
> + *   via @locked_vma.
> + */
> +int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
> +		     struct vm_area_struct **locked_vma)
>  {
>  	struct mm_struct *mm = rvmi->mm;
>  	struct vma_iterator *vmi = rvmi->vmi;
> @@ -470,8 +505,9 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	int err;
>
>  	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> +	*locked_vma = NULL;
>  	if (!IS_ENABLED(CONFIG_MMU))
> -		return ERR_PTR(-EOPNOTSUPP);
> +		return -EOPNOTSUPP;
>  retry:
>  	/* Only trust the iterator's position if the tree cannot have changed. */
>  	if (vma_rcu_iter_maybe_changed(rvmi)) {
> @@ -480,11 +516,11 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	}
>  	vma = vma_next(vmi);
>  	if (!vma) {
> -		/* No reason to fallback if nothing left in range. */
> +		/* We are done if there is nothing left in the range. */
>  		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
> -			return NULL;
> +			return 0;
>
> -		goto fallback;
> +		return -EAGAIN;
>  	}
>
>  	err = vma_start_read(mm, vma);
> @@ -500,13 +536,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  			goto retry;
>  		}
>
> -		vma = NULL;
> -		goto fallback;
> +		return err;
>  	}
>
>  	/* Verify the vma is not behind the last search position. */
> -	if (unlikely(from_addr >= vma->vm_end))
> -		goto fallback;
> +	if (unlikely(from_addr >= vma->vm_end)) {
> +		vma_end_read(vma);
> +		return -EAGAIN;
> +	}
>
>  	/*
>  	 * vma can be ahead of the last search position but we need to verify
> @@ -515,21 +552,34 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	 * not be there.
>  	 */
>  	if (from_addr < vma->vm_start &&
> -	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
> -		goto fallback;
> +	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1)) {
> +		vma_end_read(vma);
> +		return -EAGAIN;
> +	}
>
> -	return vma;
> +	*locked_vma = vma;
> +	return 0;
> +}
>
> -fallback:
> +int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
> +		  struct vm_area_struct **locked_vma)
> +{
> +	struct vma_iterator *vmi = rvmi->vmi;
> +	int err;
> +
> +	err = trylock_next_vma(rvmi, from_addr, locked_vma);
> +	if (!err || err == -EOPNOTSUPP)
> +		return err;
> +
> +	/* Wait for the writers to finish by taking the mmap lock. */
>  	rcu_read_unlock();
> -	if (vma)
> -		vma_end_read(vma);
> -	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> +	err = lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr,
> +					    locked_vma);
>  	rcu_read_lock();
>  	/* Reinitialize the iterator after re-entering rcu read section */
> -	vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
> +	vma_iter_set(vmi, *locked_vma ? (*locked_vma)->vm_end : from_addr);
>
> -	return vma;
> +	return err;
>  }
>
>  /*
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

--
Cheers, Lorenzo

