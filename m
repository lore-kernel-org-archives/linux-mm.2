Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58E6C606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 14:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIdZjhDF
Received: by kanga.kvack.org (Postfix)
	id 1AC7E6B05C8; Fri, 18 Dec 2026 09:49:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15CC96B05C9; Fri, 18 Dec 2026 09:49:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 073236B05CA; Fri, 18 Dec 2026 09:49:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CEC416B05C8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:49:00 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AC421C081A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:48:56 +0000 (UTC)
X-FDA: 85557385872.29.EABA8BB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0089C1C0013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:48:54 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XIdZjhDF;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797605335;
	b=jPNwzDQoOjikDGvIJJPggZzU/bw+Oghyon8s4+Cmb+AVleMJj/EXdaTeAekzePrrxsvX6t
	x+4431gLSsNdvYxQeySjMR2RtLUuDCVtNbXmSGPxOBu0QLgcpTlfAzViB36XnzlPw7545q
	NcN9b/lLzt9LRyAZhN45atsxnUrAt4M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797605335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=skPaCWo09Mm8ZuVGy6yM55v+e4L5BFThzLRca0aDzPs=;
	b=6Q7LP8alGqH4TlspiHP/XBGtFxWkBG1fF6e+Cj3MrYxmMuQ3e7h1ubgg1E0JX5CKlMP2VI
	0cBPCYTbk5QK0t3PBhTAfP626BBtaLnOXdCqvvqgGWUk84bKzm/uoIvVwfZ2okhqVswYqs
	WzFbZ5xo/DkuWrE4bbciBOGf/UHcRQM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XIdZjhDF;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36B4443F20;
	Fri, 18 Dec 2026 14:48:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8351F000DB;
	Fri, 18 Dec 2026 14:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605334;
	bh=skPaCWo09Mm8ZuVGy6yM55v+e4L5BFThzLRca0aDzPs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XIdZjhDF0p3bb0G+MdgX/5YeWgUHDQ5iex48RQNbzB7R0Z83BwutIPMPyUxcQznAU
	 5lDOiWQ6cnEaBjkCuBoZdzQ587e7BUSJKx7vERzW2ziuC4UTlb9v+CLFcBhQ1Rf1pU
	 70fj2yHMmKjfthqR1nUB90VPWGLjArgGL49scRK6C+KW+9k3lAR1jYnjV96PKE3dU/
	 4WlzZ5mEy+5DpUHCDYVHRh+SueowgjU/ilJkGF7zzZwLAjRXie01Dg6HDy53WcRxni
	 shLVkQtys47VNPaogRWKi/6ohQsHWr9nj6tCEilAi8PMMFc1RAya/I4HCTfy2eoOwo
	 G6AbVwopRyw8g==
Date: Fri, 18 Dec 2026 14:48:42 +0000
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
Subject: Re: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA
 locking APIs
Message-ID: <ayVHNPdWoUnB2ebI@gremlin>
References: <20261217155756.3506853-1-surenb@google.com>
 <20261217155756.3506853-4-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217155756.3506853-4-surenb@google.com>
X-Stat-Signature: fkc59tqd8uzbq94jezeekeyjy6kxaa97
X-Rspam-User:
X-Rspamd-Queue-Id: 0089C1C0013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797605334-53643
X-HE-Meta: U2FsdGVkX199yihbaSOdqpzU6QC2vVsAlZUmyvhF1F9moIwezN1801vXCepqa+u3/AOhiKH6/v11jWG22xM9gxDlothLOmmdUGy5DYarAxW837cHt/iofaLKdQMV6XaGzmQ2OYAE6R2SHLWvgwyvh8iziQliIczCCLZDRNR/jQ6eCRQXKoJAuq6W/EsZYVTiNiMOneEfqKsMqYOU/2bjVC4o+tdVG7OX50vzgLQ9YPZ0PNDCaKveLMywP1vMgtRxw2vEexMQRul3dZan6346S6UxqH7cT10jOEDGuDoDBxINVvPXO5piNuL8d2JvibyeYos8qQzsNh87ZztnlppfrAhHFygq0m4oxtK713VN3yiSh3hjuZwXhai9i3PH2WtL8AV8FOdYv7LIY004gz+Sio+e5+EDouD8Lkkq2FgqLA1lcLHiyUOH9WVtUgKqPKZTr6HBWvlHukC9DvIobBaj84cLu3vxRFsc1OrGSSithtTuVTtKyUZTIL9lZ/lN8Mr9CxdX0FsLlPYyNWRVEbBFkzyvW1tIn45FmulbKk+vE+Ki20wtdDAkK31hS8uZ0ZJX+1hZqRCNiCB0zVoemoOx+O8bkJMY/jvmupYurMJ0WwGYxJ8vpGhRL2TZXVQKP9LKmVtl7QLmsXMkCD77mFkp3E/gaVbqXqKbw4hCT8P0pOBhkO+xOgZWSoy24LLP28gJ5sw67Bt8q8gkC2pjVoPaXh5bFShoQNALBvGVzzAuLs8GKxwNVGPrw8RAd9ykEA9fQml4l6+gzsHIrIMcw2vOZ5T93xP+83fkFvwKhIx/h/BhJr/u06FKX/7gqnzhwdhUUh1StjA+HX4plx3qdvbLXm/Rk2RqaE0RVdpj1U4vGA1cNblQjWe3zMMvHGfDnnHtqYoeSVEqByeNxsVt4O4N6FIPewbh3ShHtv1lIjgUT4m5hzRAMGvgBF5Qz3vBfWdN3Qip+rpG0Nw0Ja9+kyN
 C50UwF+D
 wtRJgJMHd6sOggr+y4EMIo+OUJVgEagCoFqAxOSnt9ZfM6cBa6s2ZyuPNnSapjdNfDOQ+6+wK5sBCmCtcx39KtEIkGkbxuofBUm5wIm9ueSjkjjAP/LyeU5MqnuM0IteDfgsblRdxJPl86xt7D2phF4x1hK8QKtw6gmWyxl1dBsN2CbfnH+JTZ8i54HKnCoXIi7HgTeSr1KI+VSh4U+g/1IzA469Toey9HN/hfHxjgzbKkx5sT25Q9+vafsBDjiFX+3LqplOZparnc8w9pDNGu2ymcdrMnZl50sCApY9JWAf9enNuORnqkoD0dZOPxDsqxhmLKsYHkknnmSRlmO5o3yBQjlBq/+S1Cz2OAbjsoMvtA/FR7w+KaGhQLJaiCJ0RKJOGoZd66M4wK6XO4KMRq4DevpEKeQ4AOTeq4xAwKntPoK02MsVCoRlbjO+/ER/NIXAXRLeZ1YPNIJj5q9ZvyXIOZixTABzSjAnQkyCPdmsGK35uxAPiZJRwTObFLlM8ybYI+Vq3kGixZOxG+1CwnhHLS1jpC7s/6w9/KMb6te05FWKTWix5f3U1VfOBJeXYE4g+GlYzBKXkLyF0NNb8cj5E/3jieysSxVPaid5bvMSCqfg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 07:57:54AM -0800, Suren Baghdasaryan wrote:
> Per-VMA locks are not used on !CONFIG_MMU: vma_mark_attached() and
> vma_start_write() are no-ops, so vma->vm_refcnt stays zero and
> vma->vm_lock_seq is never set. Several public VMA locking APIs do not
> handle !CONFIG_MMU explicitly:
>
> - vma_start_read_locked_nested() (and vma_start_read_locked()) attempts
>   to increment vma->vm_refcnt, which always fails on !CONFIG_MMU because
>   vm_refcnt is zero, rather than returning false up front.
>
> - vma_start_read_unlocked() falls back to taking mmap_read_lock(),
>   looking up the VMA, and calling vma_start_read_locked() only to always
>   return NULL on !CONFIG_MMU.
>
> - lock_next_vma() finds a VMA and calls vma_start_read(), which sees
>   vm_refcnt == 0 and returns -EAGAIN, causing lock_next_vma() to loop
>   indefinitely on !CONFIG_MMU.
>
> - vma_end_write_all() invokes __mm_reset_vma_seqcounts() on mm_lock_seq
>   wraparound even though vma->vm_lock_seq is never used on !CONFIG_MMU.
>
> Handle !CONFIG_MMU explicitly across these APIs:
>
> - Return false from vma_start_read_locked_nested() and NULL from
>   vma_start_read_unlocked() on !CONFIG_MMU.
> - Return ERR_PTR(-EOPNOTSUPP) from lock_next_vma() on !CONFIG_MMU.
> - Skip __mm_reset_vma_seqcounts() in vma_end_write_all() on !CONFIG_MMU.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

One small comment below about desired follow-up but LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  include/linux/mmap_lock.h | 21 +++++++++++++++------
>  mm/mmap_lock.c            |  9 +++++++--
>  2 files changed, 22 insertions(+), 8 deletions(-)
>
> diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> index e42f391a8ab7..8013e3d6dfa4 100644
> --- a/include/linux/mmap_lock.h
> +++ b/include/linux/mmap_lock.h
> @@ -244,15 +244,20 @@ static inline void vma_refcount_put(struct vm_area_struct *vma)
>   * This functionality is used to obtain vma read lock and drop the mmap read lock.
>   *
>   * VMA can't be detached while we are holding mmap lock, therefore in practice this
> - * function can fail only when there are so many readers that vm_refcnt overflows.
> - * The failure case is very unlikely and is already annotated as such internally.
> + * function can fail only on !CONFIG_MMU or when there are so many readers that
> + * vm_refcnt overflows. The failure case is very unlikely and is already annotated
> + * as such internally.
>   *
> - * Returns true if the vma is now read-locked, false on vm_refcnt overflow.
> + * Returns true if the vma is now read-locked, false on !CONFIG_MMU or vm_refcnt
> + * overflow.
>   */
>  static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int subclass)
>  {
>  	int oldcnt;
>
> +	if (!IS_ENABLED(CONFIG_MMU))
> +		return false;
> +
>  	mmap_assert_locked(vma->vm_mm);
>  	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
>  							      VM_REFCNT_LIMIT)))
> @@ -543,9 +548,10 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
>   * Locks next vma pointed by the iterator. Confirms the locked vma has not
>   * been modified and will retry under mmap_lock protection if modification
>   * was detected. Should be called from read RCU section.
> - * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if the
> - * process was interrupted or -EOVERFLOW if the VMA has too many readers, in
> - * which case the caller may fall back to using the mmap lock.
> + * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUPP on
> + * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if the VMA
> + * has too many readers, in which case the caller may fall back to using the
> + * mmap lock.
>   */
>  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  				     unsigned long from_addr);
> @@ -602,6 +608,9 @@ static inline void vma_end_write_all(struct mm_struct *mm)
>  	mmap_assert_write_locked(mm);
>  	mm_lock_seqcount_end(mm);
>
> +	if (!IS_ENABLED(CONFIG_MMU))
> +		return;
> +
>  	/*
>  	 * VMA seqcounts are not updated on unlock, so once the mm seqcount has
>  	 * wrapped, any VMA still carrying a sequence number from before the
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 785ebd909c18..af0f46fa7af3 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -386,14 +386,17 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>   * looked up, if a stronger guarantee is required, take an mmap_lock.
>   *
>   * Return: If a VMA exists which spans @address, return that VMA, read-locked.
> - * If no VMA is mapped there or, very unlikely, a reference count overflow
> - * occurred, return NULL.
> + * If no VMA is mapped there, VMA locks are unavailable (!CONFIG_MMU), or, very
> + * unlikely, a reference count overflow occurred, return NULL.
>   */
>  struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
>  					       unsigned long address)
>  {
>  	struct vm_area_struct *vma;
>
> +	if (!IS_ENABLED(CONFIG_MMU))
> +		return NULL;
> +
>  	/* Fast path: return stable VMA covering 'address': */
>  	vma = lock_vma_under_rcu(mm, address);
>  	if (vma)
> @@ -467,6 +470,8 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	int err;
>
>  	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> +	if (!IS_ENABLED(CONFIG_MMU))
> +		return ERR_PTR(-EOPNOTSUPP);

Again, would be nice to eliminate these things, but can be a follow up :)

>  retry:
>  	/* Only trust the iterator's position if the tree cannot have changed. */
>  	if (vma_rcu_iter_maybe_changed(rvmi)) {
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

--
Cheers, Lorenzo

