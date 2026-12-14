Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F41F606A68B
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3VWWavZ
Received: by kanga.kvack.org (Postfix)
	id 2FA646B05B5; Mon, 14 Dec 2026 07:55:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2AB046B05B6; Mon, 14 Dec 2026 07:55:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C07B6B05B7; Mon, 14 Dec 2026 07:55:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E12CA6B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:55:49 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2DBA040377
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:55:49 +0000 (UTC)
X-FDA: 85542585618.06.CC89523
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7F327C0007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:55:47 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j3VWWavZ;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797252947;
	b=XA0wdW2wP87+gEA/Y+1eXmotLNyjzXjlV5+o/rSRhFQWWsr3iNfasvAFMUF6ctqwF9+X8R
	MId2HMZ4JLmxRn6Cnh9PfEoHz1J37l8s+uNyGi7ZNMx4CIST1DS7Ce2iR/3Z0xPU+u19wz
	S0RRXr2lDppRxwffSF1DVVtdJfX7JQc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797252947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sa3AcaHxoNoGnUEL+Rf6PmeW6eIr9TbtFsJIPy8HuNs=;
	b=JoNYIecckV+dzwcoIhuZrx5CbzMmYd9WBWDSiyyN5fY6uqMInkZZztH8toX1oGDs9KjVbs
	wCyGmkgL9S1VlssxlOAQxWuhmgtBJZ5MjmKCnnhpmQt9eE4H3QS6VLMHWjqB82yA5glqQA
	b1K/nQUG1kElg0ySZ/mTio94oNMNbEk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j3VWWavZ;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E969C43AE3;
	Mon, 14 Dec 2026 12:55:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65EB1F00936;
	Mon, 14 Dec 2026 12:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797252945;
	bh=Sa3AcaHxoNoGnUEL+Rf6PmeW6eIr9TbtFsJIPy8HuNs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j3VWWavZBXeXXKMNMNLtPu85e39HBZfat81z6yJG4qPruC1MT/NVm5o79/usHpR4T
	 3tn3jt2clgCaP7Lm6cIAkKCYz3OXmxTz1fqCXVNmZRbrygeuUnYk30IIcYp2GuzEeb
	 fOsBIrLLw3L1St/GRd0ZNyRca6PVLW2KONMBnCB1jbzjwEp0z2XBf8QHzJJsRF+htV
	 LH06P57R7PnzyWDXUSg4lP2k157aWsmkdeaJa5XHhdWlWB1PcHhByS8GR43LsxkTWJ
	 YI0GDPP3ZXUj4cwtD8ImbvRjLj4tGNzdgNaD8dMYbHsPVpS/6nxhLeVS/o42DFsgmq
	 SynknWRwnAgEA==
Date: Mon, 14 Dec 2026 12:55:36 +0000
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
Subject: Re: [PATCH 3/4] mm/vma: add trylock_next_vma() for iterating without
 mmap_lock
Message-ID: <ax_k8ttX9QFZuWpX@gremlin>
References: <20261214022125.150073-1-surenb@google.com>
 <20261214022125.150073-4-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214022125.150073-4-surenb@google.com>
X-Stat-Signature: 57esjurip1ffwj8rz563wnwsyq1nadi6
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7F327C0007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797252947-65285
X-HE-Meta: U2FsdGVkX19wfyIwjjYckIL0I/pZjDDiYfc5HFa202NsFZZ03sM3oLePoiuJ8vcMYZCWcFR89lsJcm6zMm3I9LjWLN9PTVYPCZM96UOvTirrToDq8ydOd5igEifbg6vl00cI3fT2NUZ0TAPho864DGHT3kMbPzjrFpfQjtYF9V4uo+HBRCFkh9p4o22G3fHaXcqXWpAju1MiRLGyup0fzWpTLAfSrBb/3BdE41eXU+H9kdoSxPdZF/ntvvLpAixUHJOWTb2TIHXHPyk5N4M6sdq7s4RyC+p8UK5TtCg557sd93qFP75T+z/M7XRAWiJxmI/Qw2+J6eZNmQiZNk9nMpu2xSkFXfxeTvmicqy9NFZ0i7qM4BBnY/6wZMikovvQzgcx3P4A2O90xJIj+dfNWlzK7zR43m/FEorxO3yQVdFoZhUr8/pcLpG24/cRiZDjFWip7KFKRRbpKJGSua1LA9yXcIbVygmJwgqWFSGyRtupCEHuInWtsh+ZeFjKI5WCTCnwVkjEB6eCcYCEqjuLS9dhu1Axd79DU0/s+nKUwOGtjxKU1VGFJUUjvspyv/KjrE75nHC33yILrYVWb54eTD4I345k4FmwwfFDrn8fgW9xFvydvuJJnhOD0ly20fU3RHo05hNFsoE6XqSJpq6J2G3QpJFFM8JpcCn7ypdcvVT/xYxeOvp0eN44bt1HrryoMXpwl29aU5ZR07lc7F5AHvT/3jqD5olVBkhzZA//HdnXGKMcFc3eNhRA1Vf2Ro3/RmVuSaS1gRDZP/w3Z7t1glcBtzfdroKwhkQIRgwbUzq0A6QpegTHeIkw7M2BDzki3MB3SS/RrIduaGOex9dq/CY50pfAXFQ6NAUqctkaPukFzsf54Xr4iDJNbLhGBnH8K2+cOU4H9lF36tRZZHWyasPrJpZj/aqwefA8/WhM5MpodXoRMwHkOnsadpgPqjS/1DGZG11oclYtzqqJsbW
 uuZ7ux9a
 PkwNfQvLV3smm+tdQaUrLbH0WNV4xAlPYrZAnQUd7L6U+xqSSU9o2QVYmaamHtHfsb6h7TMY/knlfixjbxH7P6k6cvwkM5Vtj2AUl0mkbeWt6q1o5XgIs4eN+1mYhpB27IBGqrzDBz0E1yGTfiN27mZYp+r6h+BqiY28MxIpRqnVpMQHe6dEkwrRv3OGRE9S6XHi9AOUfWha4FyqVknTWk1i3R6vi+D4/r8qRXn6IY3+Z3zVdl0l2M4zQvF811PPGLVvTFv0VnL/i+YSYOFTbk6RbdqSFxeXSW7qNXvDXkF5luiPVC6ZkRUMJ4ipb1PDX+T9FDYJqeXF7t9TcN3LdL1BqAaoDqw7nibVIe3kHjd93cYiHWE+YHY/YT3erdtMz+IlZiCJ2BLlXNhCVtaw1x7zNXlZ2yeqmSn9h8bgnx3Y93tY270uINzD39kyNHalH/oyoK0M8D40A+/TACXPhnz5GIh3X0Zv+uLsfwvGmchuB0oA0sl55th68BoKpldlZX5phwHYYRiZvQ8ckfZP6CXKVBWEmwfCIHrc4mVyQWbKN5W0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:21:24PM -0800, Suren Baghdasaryan wrote:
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
> the fallback. It never drops the RCU read lock. Where lock_next_vma()
> would take the mmap lock it returns an error instead:
> - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
>   iterator left at that VMA so that the caller can skip it using the
>   new vma_rcu_iter_last_end();
> - -EAGAIN if the VMA tree changed during the lookup and it should be
>   repeated.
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
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---
>  include/linux/mmap_lock.h | 12 ++++++++
>  kernel/bpf/task_iter.c    | 55 ++++++++++++++-------------------
>  mm/mmap_lock.c            | 65 +++++++++++++++++++++++++++++++--------
>  3 files changed, 87 insertions(+), 45 deletions(-)
>
> diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> index e42f391a8ab7..cd5cf930c457 100644
> --- a/include/linux/mmap_lock.h
> +++ b/include/linux/mmap_lock.h
> @@ -549,6 +549,18 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
>   */
>  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  				     unsigned long from_addr);
> +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> +					unsigned long from_addr);
> +
> +/*
> + * The end of the range occupied by the VMA the iterator looked at last. Meant
> + * for skipping a VMA which trylock_next_vma() could not lock.
> + */

Should be a kdoc if we're exposing this as part of the API.

> +static inline unsigned long
> +vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
> +{
> +	return rvmi->vmi->mas.last + 1;
> +}
>
>  static inline void vma_assert_can_modify(struct vm_area_struct *vma)
>  {
> diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> index 2ee7b3b3c10b..202c715b7a2a 100644
> --- a/kernel/bpf/task_iter.c
> +++ b/kernel/bpf/task_iter.c
> @@ -944,48 +944,39 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
>  /*
>   * Find and lock the next VMA at or after data->next_addr.
>   *
> - * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
> - * containing a given address but cannot iterate. An RCU-protected
> - * maple tree walk with vma_next() (mas_find) is needed first to locate
> - * the next VMA's vm_start across any gap.
> + * This can be called from contexts which cannot sleep and which might have
> + * interrupted a holder of the mmap lock, so lock_next_vma() with its
> + * mmap lock fallback is not an option. Use trylock_next_vma() and deal
> + * with its failures here instead:

I think we don't need to talk about what function was considered and rejected,
that made more sense when BPF rolled its own, but now they'll be using an API we
provide I don't think it's really necessary.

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

Good to make that explicit!

>   */
>  static struct vm_area_struct *
>  bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
>  {
>  	struct vm_area_struct *vma;
> +	struct vma_rcu_iter rvmi;
>  	struct vma_iterator vmi;
> -	unsigned long start, end;
>
> -retry:
> +repeat:

Nit, but this feels like an unnecessary rename?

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
> +	vma = trylock_next_vma(&rvmi, data->next_addr);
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
> +	if (IS_ERR(vma)) {
> +		/* Skip the VMA if it can't be locked. */
> +		if (PTR_ERR(vma) != -EAGAIN)
> +			data->next_addr = vma_rcu_iter_last_end(&rvmi);
>
> -	if (unlikely(vma->vm_end <= data->next_addr)) {
> -		data->next_addr += PAGE_SIZE;
> -		vma_end_read(vma);
> -		goto retry;
> +		goto repeat;
>  	}
>
>  	return vma;
> @@ -1020,8 +1011,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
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
> index 83dda71b59c4..259fa11d96b0 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -456,8 +456,34 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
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
> + * Return: The read-locked VMA, NULL if there are no more VMAs, or
> + *

Unnecessary blank line? :)

> + * ERR_PTR(-EBUSY) if the next VMA is write-locked, or ERR_PTR(-EOVERFLOW) if it
> + * has too many readers. The iterator is left at that VMA, so the caller may
> + * skip it by continuing from vma_rcu_iter_last_end().
> + *
> + * ERR_PTR(-EAGAIN) if the address space changed during the lookup in a way
> + * which could have made it miss a VMA. The caller should repeat the call.
> + */

Yeah, again I really don't love ERR_PTR(), it's just begging for people to screw
it up.

I know lock_next_vma() already does this, and actually I'd love to see an
additional patch in the series address this for that too, but can we just have
this return an error code, and provide an output parameter?

Like:

	int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
			struct vm_area_struct **vma);

	int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
			struct vm_area_struct **vma);

> +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> +					unsigned long from_addr)
>  {
>  	struct mm_struct *mm = rvmi->mm;
>  	struct vma_iterator *vmi = rvmi->vmi;
> @@ -472,11 +498,11 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	}
>  	vma = vma_next(vmi);
>  	if (!vma) {
> -		/* No reason to fallback if nothing left in range. */
> +		/* We are done if there is nothing left in the range. */
>  		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
>  			return NULL;
>
> -		goto fallback;
> +		return ERR_PTR(-EAGAIN);
>  	}
>
>  	vma = vma_start_read(mm, vma);
> @@ -492,12 +518,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  			goto retry;
>  		}
>
> -		goto fallback;
> +		return vma;
>  	}
>
>  	/* Verify the vma is not behind the last search position. */
> -	if (unlikely(from_addr >= vma->vm_end))
> -		goto fallback;
> +	if (unlikely(from_addr >= vma->vm_end)) {
> +		vma_end_read(vma);
> +		return ERR_PTR(-EAGAIN);
> +	}
>
>  	/*
>  	 * vma can be ahead of the last search position but we need to verify
> @@ -506,16 +534,27 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	 * not be there.
>  	 */
>  	if (from_addr < vma->vm_start &&
> -	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
> -		goto fallback;
> +	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1)) {
> +		vma_end_read(vma);
> +		return ERR_PTR(-EAGAIN);
> +	}
>
>  	return vma;
> +}
> +
> +struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> +				     unsigned long from_addr)
> +{
> +	struct vma_iterator *vmi = rvmi->vmi;
> +	struct vm_area_struct *vma;
>
> -fallback:
> +	vma = trylock_next_vma(rvmi, from_addr);
> +	if (!IS_ERR(vma))
> +		return vma;
> +
> +	/* Wait for the writers to finish by taking the mmap lock. */
>  	rcu_read_unlock();
> -	if (!IS_ERR_OR_NULL(vma))
> -		vma_end_read(vma);
> -	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> +	vma = lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr);
>  	rcu_read_lock();
>  	/* Reinitialize the iterator after re-entering rcu read section */
>  	vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
> --
> 2.56.1.987.g2ec0ab4260-goog
>

--
Cheers, Lorenzo

