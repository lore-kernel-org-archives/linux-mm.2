Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3ECF606A68D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 14:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFKEtmII
Received: by kanga.kvack.org (Postfix)
	id 8B8D26B05C4; Fri, 18 Dec 2026 09:34:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 890B26B05C5; Fri, 18 Dec 2026 09:34:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A6676B05C6; Fri, 18 Dec 2026 09:34:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5395E6B05C4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:34:33 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B952212074D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:34:32 +0000 (UTC)
X-FDA: 85557349584.15.0F2970C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 12D96C0005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:34:30 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JFKEtmII;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797604471;
	b=C3azzyAT7wN6PhI3/gZTq1c0rrkuI2IYYt3g5Ww1lhV57RCXBudS+v0QcmUPif8oVBwTzr
	Z250QzUUgfg3Ik71t1To3QiTJRfGrl9M4RvTtfU07hEjzbHNjmWd/nobGkquywWakSqW7B
	3WxqzxEt+tlxbl0z1Xgs8RRQrjwIuZU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797604471;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eS3uadrCRfSSg8mD2OA6p7lMrcHQvf5ERPmgWXaKr3U=;
	b=8B/Z39ByJWqonqq0Jnpbi03AfUUmQM8D6Uj8YddCS6NtVoEUmLReN1Dy00XB1vkojjFVAT
	+0AFNgPE9Woogsv1bHx1i9ngFx6YtbMa00/yzpHu7gpn1iyfAfotuKxXilr1KtQCPh1DC8
	lyZsvznn1sE8jlFBIOJ2K9J6Wxg9Ko0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JFKEtmII;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57D1041688;
	Fri, 18 Dec 2026 14:34:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11D01F000DB;
	Fri, 18 Dec 2026 14:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604469;
	bh=eS3uadrCRfSSg8mD2OA6p7lMrcHQvf5ERPmgWXaKr3U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JFKEtmIIutCZvl9wbiHQLhRt6IkPuvyCwl0gq8Tgth8INWF0dLBHthNcmwsVOpTlr
	 vPLXCV386qQb73R0hsiycz16cWhJeezcm0zaTdTY1nML2cekpUD6wrgxhWVpTgh3ZF
	 SXlJlI8IgU7vcN4ydwOrqUfMQ7pwpHI/6wzeJioSmHF4N+5XbPtUI/ZOWnMqP2Cw7C
	 KWQLMfEumqs5ZCGHP/12jXVogUCFcPi7ascvO6qke7DpM7Msj68yHOHAmJ06qPlrgk
	 3CH7RVcxjk9dNaCnAyK1fzX9TGloWMPSe9DZDz76AlFpHLo+Brg0qZo8sAHJRzVcxp
	 tk9W2bZZsErQQ==
Date: Fri, 18 Dec 2026 14:34:18 +0000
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
Subject: Re: [PATCH v2 2/5] mm/vma: return distinct error codes from
 vma_start_read()
Message-ID: <ayVAhBV89BlkkKf1@gremlin>
References: <20261217155756.3506853-1-surenb@google.com>
 <20261217155756.3506853-3-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217155756.3506853-3-surenb@google.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 12D96C0005
X-Rspamd-Server: rspam03
X-Stat-Signature: b1kpphz8wwtfu9n31zcr3mnsqda83kkj
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797604470-974830
X-HE-Meta: U2FsdGVkX1/mjBCDm1lj2yEi6hfMavDR+XfVxFiBf3Ldi+n2Hft92UC4C5UfrA5hC465sTQAYEVGDUJkVTv6+LbVbp4gmTzmvlyrgShcl66LugDOlg6pErIKD8X+xOkxniIeF4Vrb/F4ipyN8IOO9aylXtGgje3NiyxSyPJ2EHuP7cIjAGmTvrOnLzbKXTSUiz9r3WONAYAJ/OUaPjRC+xyIxzALoSlzlxG66yZEkpwhW7/89TtInvKBCsVrHYSM397kbtK7P5UeC0wE3WDyfVDj5kMgNUsIJeHmj28kPlCWjvOMtf8hGjyxZJJjfSMsPdeJyqxm4YWU7+VJ9NleACi5aKPhx5dB+w/SDJHQRLgmU1WJjn5AeACUEoFeJFwdEtoSIIDtWKkuTYfXF2Go7o2AVnAxhs8SrntLdw0mG5LnZN9dShQ/Fp2y22BexMgul60sfYvmfOIA+0bKI79IF+ag2RCf2f6G7UbqclFcvdHy0mTJBlcGuI5Wg8BuuAvYAZpAqyY4wffjeKP4aFyozlONe8vxDvNGQUz8LFkPCx8rlmIa1RUwcYBOcxyItKoILv2zos753OYneMT/av/ln9REMSehzoi/+uYRc9ynhayOF3NsziCH3t526LKEzAYrkLlBzj4WdA+Uhglkf6G2x8da73VDAEsXT1mfHL0m1+KzaDBb4Ga9D19Yg/5Ee1uKhTSq+4XiUtrSaNL9Ugfd4j5y5EvhVw2N/ft/QKllKim2aZi+Aoyjyk98KB/PWmymIImwz8vCuYeQfP8Hwcb4ekzEgED6v+vAALw2vNaerH1K5g+vPQH5HqRdWHcl4mk71EqKkEkhvNaajEuHjMHIqZgZr6CkKT6EtyBQYTxDVXTx0Rs/MBXgUa3U2u8LYhXCqWYE15YqER3UA27epPXt8mXjI9mdAyVZeY6PeNPq8OK7TZ6HjSC1y7MiN9yMeVRA5QvIVEyQbUri1u1c2yb
 ykOIAHp6
 efYUzyJGPDIcrZXtEZweiI4pSqJoBQlcd7NDrK9/vxWW38+44wgXCd6d7wTFw78HR0Hkhtm+wjNye+k/LGyDKU240ebi2FfrJOXsdqoCSkrCkWLwgQjZaKInRJABSfDI1ad9wykX2OKgH18ShMIjSFktXjekD1VpqurDXz+WF11pnnHfFzRjcsLqZeiYOOuBeHm6xyfizUkZ0R9q0+pNiGcT0u563wyx008am4ojn48V1lnTNr69+Ay2RgMXOiSnb4g7ypy4a91leIO5NqvhDL6odSvf14cey08N3tKus66mvFETfneY2dNzxstoiWk3aIFH3tU5at8e8qMLld7F9VhEVL02VSSM18RZfcncLMFd6zl8Tt1OmuBC5qWjkOD+8HVP9ikQ8dAQH6qZ+ZBMRGER1Nz5X/CK/eaTwY5m3roP2nhE+D4MAw+/mBzSq8n4yev4U4Oj3mUwDyFkqN3aMpsjxf7tNrcpETD7YaMqmoSWllwXo63bDP/qFV1Du3IywFOrO/LbwoMmG1EfgRp8xN4XFIFL2aM4lux9bci5TzJtHSODRZUhDR0q9WL2rBSDaHr7N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 07:57:53AM -0800, Suren Baghdasaryan wrote:
> vma_start_read() takes a VMA pointer and returns that same pointer on
> success, while reporting failure in two ways: ERR_PTR(-EAGAIN) if the VMA
> got detached, in which case the lookup should be repeated, and NULL for
> everything else. The latter lumps together a write-locked VMA, which is
> worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
> which is not going to go away by retrying.
>
> Change vma_start_read() to return an int instead of a VMA pointer: 0 on
> success and a distinct negative error code for each failure:
>
>   -EAGAIN     the VMA got detached, repeat the lookup;
>   -EBUSY      the VMA is, or appears to be, write-locked;
>   -EOVERFLOW  the VMA has too many readers.
>
> Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() too
> and update its users in fs/proc/task_mmu.c accordingly.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Very nice and LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  Documentation/mm/process_addrs.rst |  8 +++--
>  fs/proc/task_mmu.c                 |  4 +--
>  include/linux/mmap_lock.h          | 19 ++++------
>  mm/mmap_lock.c                     | 56 ++++++++++++++++++++----------
>  4 files changed, 50 insertions(+), 37 deletions(-)
>
> diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
> index 04b649818cc1..e62924d0d437 100644
> --- a/Documentation/mm/process_addrs.rst
> +++ b/Documentation/mm/process_addrs.rst
> @@ -801,9 +801,11 @@ reference counter and sequence numbers belonging to the containing
>  :c:struct:`!struct mm_struct` and the VMA.
>
>  Read locks are acquired via :c:func:`!vma_start_read`, which is an optimistic
> -operation, i.e. it tries to acquire a read lock but returns false if it is
> -unable to do so. At the end of the read operation, :c:func:`!vma_end_read` is
> -called to release the VMA read lock.
> +operation, i.e. it tries to acquire a read lock, returning 0 on success or a
> +negative error code if it is unable to do so: ``-EAGAIN`` if the VMA got
> +detached and the lookup should be repeated, ``-EBUSY`` if the VMA is
> +write-locked, or ``-EOVERFLOW`` if there are too many readers. At the end of the
> +read operation, :c:func:`!vma_end_read` is called to release the VMA read lock.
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
> index e2651ebfd689..785ebd909c18 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -217,13 +217,19 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
>   * using mmap_lock. The function should never yield false unlocked result.
>   * False locked result is possible if vma gets reused and attached to a
>   * different mm before we lock it.
> - * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
> - * detached.
> + *
> + * Returns 0 on success (the vma is now read-locked), otherwise one of:
> + *
> + * -EAGAIN    - The vma got detached from under us. The caller should repeat
> + *              the lookup, it will find a different vma or none at all.
> + * -EBUSY     - The vma is write-locked. The caller may wait for the writer
> + *              by taking the mmap lock.
> + * -EOVERFLOW - There are too many readers. The caller may use the mmap lock
> + *              instead.
>   *
>   * The RCU read lock must be held by the caller.
>   */
> -static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
> -					     struct vm_area_struct *vma)
> +static int vma_start_read(struct mm_struct *mm, struct vm_area_struct *vma)

Nice :)

>  {
>  	unsigned int vma_seq;
>  	unsigned int mm_seq;
> @@ -241,7 +247,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	vma_seq = READ_ONCE(vma->vm_lock_seq);
>  	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
>  	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
> -		return NULL;
> +		return -EBUSY;
>
>  	/*
>  	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
> @@ -253,8 +259,14 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	 */
>  	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
>  							      VM_REFCNT_LIMIT))) {
> -		/* return EAGAIN if vma got detached from under us */
> -		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
> +		/* The vma got detached from under us. */
> +		if (!oldcnt)
> +			return -EAGAIN;
> +		/* A writer is excluding readers. */
> +		if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
> +			return -EBUSY;
> +		/* Too many readers. */
> +		return -EOVERFLOW;
>  	}
>
>  	__vma_lockdep_acquire_read(vma);
> @@ -284,10 +296,10 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
>  	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
>  		vma_refcount_put(vma);
> -		return NULL;
> +		return -EBUSY;
>  	}
>
> -	return vma;
> +	return 0;
>  err_unstable:
>  	/*
>  	 * If vma got attached to another mm from under us, that mm is not
> @@ -301,7 +313,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	vma_refcount_put(vma);
>  	mmdrop_async(other_mm);
>
> -	return NULL;
> +	return -EBUSY;
>  }
>
>  /*
> @@ -314,6 +326,7 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  {
>  	MA_STATE(mas, &mm->mm_mt, address, address);
>  	struct vm_area_struct *vma;
> +	int err;
>
>  	if (!IS_ENABLED(CONFIG_MMU))
>  		return NULL;
> @@ -322,19 +335,22 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  	rcu_read_lock();
>  	vma = mas_walk(&mas);
>  	if (vma)
> -		vma = vma_start_read(mm, vma);
> +		err = vma_start_read(mm, vma);
>  	rcu_read_unlock();
>
> -	if (IS_ERR_OR_NULL(vma)) {
> +	if (!vma)
> +		goto inval;
> +
> +	if (err) {
>  		/* Check if the VMA got isolated after we found it */
> -		if (PTR_ERR(vma) == -EAGAIN) {
> +		if (err == -EAGAIN) {

So much nicer :)

>  			count_vm_vma_lock_event(VMA_LOCK_MISS);
>  			/* The area was replaced with another one */
>  			mas_set(&mas, address);
>  			goto retry;
>  		}
>
> -		/* No VMA at this address, or we failed to lock it */
> +		/* Failed to lock the VMA */
>  		goto inval;
>  	}
>
> @@ -410,7 +426,7 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
>  	if (vma) {
>  		/* Very unlikely vma->vm_refcnt overflow case */
>  		if (unlikely(!vma_start_read_locked(vma)))
> -			vma = ERR_PTR(-EAGAIN);
> +			vma = ERR_PTR(-EOVERFLOW);

It's be nice to fix up this function too but maybe can be a follow-up.

>  	}
>
>  	mmap_read_unlock(mm);
> @@ -448,6 +464,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	struct mm_struct *mm = rvmi->mm;
>  	struct vma_iterator *vmi = rvmi->vmi;
>  	struct vm_area_struct *vma;
> +	int err;
>
>  	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
>  retry:
> @@ -465,19 +482,20 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  		goto fallback;
>  	}
>
> -	vma = vma_start_read(mm, vma);
> -	if (IS_ERR_OR_NULL(vma)) {
> +	err = vma_start_read(mm, vma);
> +	if (err) {
>  		/*
>  		 * Retry immediately if the vma gets detached from under us.
>  		 * Infinite loop should not happen because the vma we find will
>  		 * have to be constantly knocked out from under us.
>  		 */
> -		if (PTR_ERR(vma) == -EAGAIN) {
> +		if (err == -EAGAIN) {
>  			/* reset to search from the last address */
>  			vma_iter_set(vmi, from_addr);
>  			goto retry;
>  		}
>
> +		vma = NULL;
>  		goto fallback;
>  	}
>
> @@ -499,7 +517,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>
>  fallback:
>  	rcu_read_unlock();
> -	if (!IS_ERR_OR_NULL(vma))
> +	if (vma)
>  		vma_end_read(vma);

All very nice :)

>  	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
>  	rcu_read_lock();
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

--
Cheers, Lorenzo

