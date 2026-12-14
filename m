Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C18F4606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDyHuFt3
Received: by kanga.kvack.org (Postfix)
	id A31456B05B1; Mon, 14 Dec 2026 07:43:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E22F6B05B2; Mon, 14 Dec 2026 07:43:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D11A6B05B3; Mon, 14 Dec 2026 07:43:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 11B6E6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:43:20 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9622AA87B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:43:19 +0000 (UTC)
X-FDA: 85542554118.08.9B17E42
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 028098000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:43:17 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aDyHuFt3;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797252198;
	b=XS/YkdNU8i0BK1IO3VPMJgdFz1PDoOTp9keF8zFo3ZOFoNOv83hNDsMTgCQ6rgzBcVqIrM
	Z0O/79xRRvdl6J1EdwpTdQpeH6q9LleOelTsG4d1Sa1e/IHrWK4QDGHsAHxmBerbrxaze/
	YWmGdr/BxnrN3QkeCfFI5nwTn2YKNcE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797252198;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G7IJBMIoCv6p3BrAPsf50+OB2UHz3OiNSURlo5YNK3U=;
	b=n+Q4QT64nRwyV/AZCGmt6aYZggQ6Lp3lfQXOoyaKVR/zIQMIVqpauOnLmdP8ZTui/DxqPr
	TUewOfhD77ExnFI1tCNjpiUiyIkcqavOXsSlC51UtDVPdlbFRrFzX+cZyMkJVkj849s6+k
	SfFuVfuT3itJRPVe0W8wTPkLTRqPPH4=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aDyHuFt3;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 74FFB60CBE;
	Mon, 14 Dec 2026 12:43:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FEF91F01563;
	Mon, 14 Dec 2026 12:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797252197;
	bh=G7IJBMIoCv6p3BrAPsf50+OB2UHz3OiNSURlo5YNK3U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aDyHuFt3za1zNxbSKqmG4/1BzJB+KGyaKwX0oHLC9/bxGGZkozxjKSSd7Mm34GuXs
	 LHtkoUbJiBslv2O3D4jIg5ULHCMqqPmUgxXErMGFEQFv/6Q/A6ofzqvmiQ/en5n7fm
	 5hZSKXmOtf+en8ky4BsitsYGpiUUio7WbRrsDJmJv85hgOOJYC4WkoTNrKT6+kpPyn
	 B+6DYb22XZXVlIUmeyNBwUJskCgQj6kc1wyx2jchyPFk5zXaY4ihDJStFzaqF4sDrq
	 SLkTRoLHLKAt8pArDs0W+xcR8xTKBu7D6rMdTWChSavSXQw8m7DmhxHNKDd7vT7Cxx
	 RKVRsxgBfLL/Q==
Date: Mon, 14 Dec 2026 12:43:07 +0000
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
Subject: Re: [PATCH 2/4] mm/vma: return distinct error codes from
 vma_start_read()
Message-ID: <ax_kE5jcHZkROhBt@gremlin>
References: <20261214022125.150073-1-surenb@google.com>
 <20261214022125.150073-3-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214022125.150073-3-surenb@google.com>
X-Stat-Signature: 79399zs9fmnmfd5kskkpysbzfzfbebwt
X-Rspam-User:
X-Rspamd-Queue-Id: 028098000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797252197-886549
X-HE-Meta: U2FsdGVkX19ED4zigphlULlwuP3DewgLnLocmB6sG/ftQBImjZkNVG0uQqjKjYVUUM8jhsPN4sdzSS6ImCsklRitjCFvUkX0HjVWxcUUgkM4BzX1+r1CwUx/mKfegnHojeFhU6WMolMad8hAZ696WUXEDxhihvp41RPMWj3d7+lYY97eC/yfQxglTvdVRMkAvyZlonq5+ugVJCe5k/aPmCGE5m0mhFULnUcFExPdmxaczQtthouXpJhc66JZ+Bxcl24vLUMk/OiNuRmBEQZWA6hq06ablbRlSi8v+qhyitEnVQAbcXjpIVzhbPANzKqkSjhr7fudPJLg+TUam/S0a2htQqjSlUGOMlLxsTQQtjbzYJoh75VxBT76Hn4hxCqJWgM7b1yQsXikFf9KkJL43DZWZk3vuuNVVqh9oi4v1bBW3SI44DCu2NxfC9qeK0dgf77KiHFELvYFUIHR/zBie0OnHaNeZcQacH6GjI2qlDvTPNx8WjmY1WMpBnfObXwWEAWcX6Z9nTCvtcMkzbPpCpSF+O5+nJMyvuwXJvMDeskrbSRS8ysWkzq583zJ0eFuFKZpxRWszFurgCMkVyanquWaWaOV0vQKVf2tYEKQQj7HcD7Ls0SbelvRSzovNN7tsOZFFcTV2DGRMAeCD/6WJfO+wVcUDBvbce+9FgUH6DSTWH1EQVgJPgHQ0b+/VEJQPiFhUTpph6kQDtN2JKRxq8Q/DqByKgp5ZcAdkBGb3e0/61MFT7eKjN+enqWVzK6+rJF7FkT9C7B+Aqcn9FvvRwkQJmslBLjMJVF6QjwBIvzUJP+A9B9lO/Z2JzeebOyaoR6JHFjb8L3kXQGQ5z+BQBk1rFrUlICXcYYQILKOtUNB3MomR+b13JGAQOklUZTXwzvL3hVwSsWlrfUk6xODlGf3H+f+J82zDR4J8OBrSF3Hho8YvD/NR1LzejbUlcDMydOK6oBS+KGUrQ4PCAi
 RawIjv50
 8XzgB4H9ad3ZljADLSzf9xXQrxhsVgNOImkfM/HDEzfOccZd6mcNr7/MXZV3a4Jt3jRhiJGJ7fo81oR7MsVqMLk4h0CWhOPM6cljfkY4/G3FJuXetoIjqM824QxmfHzIvrKcbmFADx3WDjfCwqlKZanhV9Fn1yNNB2UMp/eBB14A/Fx8mzIvkMCI6J83rjG/+3p2x18EMZQhJTfGAdG7/AaTKwKd91vb1ZcAhovZnVY+dW5zb2WWlE9ct/Xi18rH84NUQNtOn0UI9X3dySvpVzlk3E5IgerYVtYhYHKNRHln6swBkz66iqTrgg3PCjbO/Wk9UEIvwrJIn5cOWYqY6GOSXk2SnNOLSUtRYl0ZnuN7IS0SFhSj9y84wE8DbVBZHq61ZZeT/2kg7fyP5yBPxpbULmF5bGTI+Sxgm3yL0iA7rH22B43tkIl2cVQ6ET4alLIDxepKWd++z0p8CzKUQQJjxXeEUTNrQD3cWDmAYsXw/GzdVoahBHS8MIZjaR/rPGL4U54OONMIz/OSHJn4Mwt4F3fT/UyGoVZKwY+jq2ASvNo0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:21:23PM -0800, Suren Baghdasaryan wrote:
> vma_start_read() reports failure in two ways: ERR_PTR(-EAGAIN) if the VMA
> got detached, in which case the lookup should be repeated, and NULL for
> everything else. The latter lumps together a write-locked VMA, which is
> worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
> which is not going to go away by retrying.
>
> Give each failure its own error code and stop returning NULL from
> vma_start_read():
>
>   -EAGAIN     the VMA got detached, repeat the lookup;
>   -EBUSY      the VMA is, or appears to be, write-locked;
>   -EOVERFLOW  the VMA has too many readers.
>
> Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() too
> and update its users in fs/proc/task_mmu.c accordingly.

OK this is good but it doesn't go far enough :))

ERR_PTR() is a code smell IMO, it's really easy to screw up and dereference
these things, and since we're eliminating a NULL VMA return, can we please just
change the function signature to return an error code?

>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---
>  Documentation/mm/process_addrs.rst |  8 +++++---
>  fs/proc/task_mmu.c                 |  4 ++--
>  include/linux/mmap_lock.h          | 19 ++++++------------
>  mm/mmap_lock.c                     | 32 +++++++++++++++++++++---------
>  4 files changed, 36 insertions(+), 27 deletions(-)
>
> diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
> index 04b649818cc1..e2f00cf3f12c 100644
> --- a/Documentation/mm/process_addrs.rst
> +++ b/Documentation/mm/process_addrs.rst
> @@ -801,9 +801,11 @@ reference counter and sequence numbers belonging to the containing
>  :c:struct:`!struct mm_struct` and the VMA.
>
>  Read locks are acquired via :c:func:`!vma_start_read`, which is an optimistic
> -operation, i.e. it tries to acquire a read lock but returns false if it is
> -unable to do so. At the end of the read operation, :c:func:`!vma_end_read` is
> -called to release the VMA read lock.
> +operation, i.e. it tries to acquire a read lock but returns an error pointer if
> +it is unable to do so: ``-EAGAIN`` if the VMA got detached and the lookup should
> +be repeated, ``-EBUSY`` if the VMA is write-locked, or ``-EOVERFLOW`` if there
> +are too many readers. At the end of the read operation, :c:func:`!vma_end_read`
> +is called to release the VMA read lock.
>
>  Invoking :c:func:`!vma_start_read` requires that :c:func:`!rcu_read_lock` has
>  been called first, establishing that we are in an RCU critical section upon VMA
> diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> index 1a3e04c4fd78..c7394f80157e 100644
> --- a/fs/proc/task_mmu.c
> +++ b/fs/proc/task_mmu.c
> @@ -219,7 +219,7 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
>  	/* Store previous position to be able to restart if needed */
>  	priv->last_pos = *ppos;
>  	if (IS_ERR(vma)) {
> -		if (PTR_ERR(vma) == -EAGAIN && fallback_to_mmap_lock(priv, *ppos))
> +		if (PTR_ERR(vma) == -EOVERFLOW && fallback_to_mmap_lock(priv, *ppos))
>  			goto retry;
>
>  		/* Advance to avoid spurious buggy seq warning in dmesg */
> @@ -541,7 +541,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
>  		return vma;
>  	}
>
> -	if (PTR_ERR(vma) == -EAGAIN) {
> +	if (PTR_ERR(vma) == -EOVERFLOW) {
>  		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
>  		mmap_read_lock(mm);
>  		vma = find_vma(mm, addr);
> diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> index bada7a03ddf4..e42f391a8ab7 100644
> --- a/include/linux/mmap_lock.h
> +++ b/include/linux/mmap_lock.h
> @@ -246,6 +246,8 @@ static inline void vma_refcount_put(struct vm_area_struct *vma)
>   * VMA can't be detached while we are holding mmap lock, therefore in practice this
>   * function can fail only when there are so many readers that vm_refcnt overflows.
>   * The failure case is very unlikely and is already annotated as such internally.
> + *
> + * Returns true if the vma is now read-locked, false on vm_refcnt overflow.
>   */
>  static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int subclass)
>  {
> @@ -260,17 +262,7 @@ static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int
>  	return true;
>  }
>
> -/*
> - * Use only while holding mmap read lock which guarantees that vma lock is not
> - * contended (nobody can concurrently write-lock the vma). vma_start_read() need
> - * not be used in such cases, as the mmap lock already excludes VMA writers so
> - * its sequence number checks are redundant.
> - * This functionality is used to obtain vma read lock and drop the mmap read lock.
> - *
> - * VMA can't be detached while we are holding mmap lock, therefore in practice this
> - * function can fail only when there are so many readers that vm_refcnt overflows.
> - * The failure case is very unlikely and is already annotated as such internally.
> - */
> +/* See vma_start_read_locked_nested(). */
>  static inline bool vma_start_read_locked(struct vm_area_struct *vma)
>  {
>  	return vma_start_read_locked_nested(vma, 0);
> @@ -551,8 +543,9 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
>   * Locks next vma pointed by the iterator. Confirms the locked vma has not
>   * been modified and will retry under mmap_lock protection if modification
>   * was detected. Should be called from read RCU section.
> - * Returns either a valid locked VMA, NULL if no more VMAs or -EINTR if the
> - * process was interrupted.
> + * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if the
> + * process was interrupted or -EOVERFLOW if the VMA has too many readers, in
> + * which case the caller may fall back to using the mmap lock.
>   */
>  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  				     unsigned long from_addr);
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index e2651ebfd689..83dda71b59c4 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -217,8 +217,16 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
>   * using mmap_lock. The function should never yield false unlocked result.
>   * False locked result is possible if vma gets reused and attached to a
>   * different mm before we lock it.
> - * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
> - * detached.
> + *
> + * Returns the read-locked vma on success, otherwise one of:
> + *
> + * ERR_PTR(-EAGAIN)    - The vma got detached from under us. The caller should
> + *                       repeat the lookup, it will find a different vma or
> + *                       none at all.
> + * ERR_PTR(-EBUSY)     - The vma is write-locked. The caller may wait for the
> + *                       writer by taking the mmap lock.
> + * ERR_PTR(-EOVERFLOW) - There are too many readers. The caller may use the
> + *                       mmap lock instead.
>   *
>   * The RCU read lock must be held by the caller.
>   */
> @@ -241,7 +249,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	vma_seq = READ_ONCE(vma->vm_lock_seq);
>  	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
>  	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
> -		return NULL;
> +		return ERR_PTR(-EBUSY);
>
>  	/*
>  	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
> @@ -253,8 +261,14 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	 */
>  	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
>  							      VM_REFCNT_LIMIT))) {
> -		/* return EAGAIN if vma got detached from under us */
> -		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
> +		/* The vma got detached from under us. */
> +		if (!oldcnt)
> +			return ERR_PTR(-EAGAIN);
> +		/* A writer is excluding readers. */
> +		if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
> +			return ERR_PTR(-EBUSY);
> +		/* Too many readers. */
> +		return ERR_PTR(-EOVERFLOW);
>  	}
>
>  	__vma_lockdep_acquire_read(vma);
> @@ -284,7 +298,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
>  	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
>  		vma_refcount_put(vma);
> -		return NULL;
> +		return ERR_PTR(-EBUSY);
>  	}
>
>  	return vma;
> @@ -301,7 +315,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	vma_refcount_put(vma);
>  	mmdrop_async(other_mm);
>
> -	return NULL;
> +	return ERR_PTR(-EBUSY);
>  }
>
>  /*
> @@ -410,7 +424,7 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
>  	if (vma) {
>  		/* Very unlikely vma->vm_refcnt overflow case */
>  		if (unlikely(!vma_start_read_locked(vma)))
> -			vma = ERR_PTR(-EAGAIN);
> +			vma = ERR_PTR(-EOVERFLOW);
>  	}
>
>  	mmap_read_unlock(mm);
> @@ -466,7 +480,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	}
>
>  	vma = vma_start_read(mm, vma);
> -	if (IS_ERR_OR_NULL(vma)) {
> +	if (IS_ERR(vma)) {
>  		/*
>  		 * Retry immediately if the vma gets detached from under us.
>  		 * Infinite loop should not happen because the vma we find will
> --
> 2.56.1.987.g2ec0ab4260-goog
>

--
Cheers, Lorenzo

