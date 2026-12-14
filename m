Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88BBE606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXSTDedL
Received: by kanga.kvack.org (Postfix)
	id 8F5B96B00EF; Mon, 14 Dec 2026 07:41:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A6536B05B1; Mon, 14 Dec 2026 07:41:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 794B96B05B2; Mon, 14 Dec 2026 07:41:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EC8CC6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:41:50 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E8E76A84FB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:41:48 +0000 (UTC)
X-FDA: 85542550296.22.767566B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4D5C51C0013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:41:47 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WXSTDedL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797252107;
	b=1zx+HR3jV3t8dwc9aq5SNNH2JyaOtZs9KkwqGVanXkCThTmRZy59BHct1lbhldJoveUFVu
	/MFlVouwSuZpcHBeIwRIwoG4YX69r9x4uGdKBWhlHkE0OO5uKrYMnpTFgpHwEDBwP/s8mI
	9Qyi7UbMi/Bdoz+aZJvXfR0hnnEHo7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797252107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MIUv2WSBPKEQ7SnQg4ie8P/TtmUhnGIr4u8XP6WbGHQ=;
	b=SEIoWSIJkl9DBumWCI4ker9+rj2gy+5oI0KECNBEZdbeW5x/WPPKWzQ8cYFln826qBngNK
	X+ua9oTQJhEUee43KvgHZDQeOgXCJP6T8J+Och3BobPWnjXdOZpIu6upybNkQz7n8YVBXa
	TEht6UjahGyRQMgDqwu3cJU4XG+JHbM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WXSTDedL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C597860234;
	Mon, 14 Dec 2026 12:41:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801B61F00936;
	Mon, 14 Dec 2026 12:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797252106;
	bh=MIUv2WSBPKEQ7SnQg4ie8P/TtmUhnGIr4u8XP6WbGHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WXSTDedLYjb5b2B8tVJFpCP3p0+Q7+0VHhx5Gx+LBYAShioasLZ1SywRJfSnz6doq
	 RoviTy8dBSNNw0ko5L6CagqrOt6qeZTWjO2W+rtZ5Sj+eUG9KNX5hDz8DQxfdILlmt
	 VVU6hV4qLRzcIYTViVEYtMpQtFlENHKfYFLNIOPRwroJ9BmZVaXGNeiS3eVn0r7Eql
	 18+QN29OKtDXVL1hxivDvEYg5geYW8wUGlnAHZiutMmGsagwovSuDWATrfOy6sIWow
	 j3YPMU2ABk/kbC09WVsBBcUbLO5PYNVlfm+b/nr+7yzfWg6vET1swqmRnEmrLju+ho
	 I56b6d6DI5Uqw==
Date: Mon, 14 Dec 2026 12:41:36 +0000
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
Subject: Re: [PATCH 1/4] mm/vma: do not drop the RCU read lock in
 vma_start_read()
Message-ID: <ax_iNXG7NLCezZ9v@gremlin>
References: <20261214022125.150073-1-surenb@google.com>
 <20261214022125.150073-2-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214022125.150073-2-surenb@google.com>
X-Stat-Signature: tai56qsocjotouy618newkqky4i6us9g
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4D5C51C0013
X-Rspamd-Server: rspam07
X-HE-Tag: 1797252107-561492
X-HE-Meta: U2FsdGVkX1//d5DBf6x7DADDxZOjqzm1UoOeaU9BYOdeG8N4ze/v/ak+DcWqiU2tk3qZbmMiMYclZcAAukxSltmxNHxqYONP/xq0OI0DrAfXL8Bseru1eueS3n2GzywVKTxmc+ZfT6qezyjzgO0s/HKCwzH98KWd+WR3z2HmJIABlHmjvFXk6u1YNxphfX3CGAL8Beo0gJtIWMffumpejAD7xMraLZ0Pe25Q2ELchCgNiH5cFfBOcM9TmsFo+ensVzcVxNAYiekZqM3sLYe9a1GpC1D3rHm3vGOz+Au1DWCJMzS9kVTKlLxpVrGlhwxRpYREPhiM13OPfilNO5WE0xTu59UgOWwNH3UYhUpndjuIItj3KCPvW4x33+4s57x3RNdJggkCUZ1rxtueLsqVLge17EOCejk2/tUGEB5w9/MRmGAdTbhAqD2PppZFv950/5uS03liw01AJP7GogQiuaeB++ZZwj8fRBpJB7NgSU3b0DW2XjD/0VAqI2RISFufxcfDtwhIzqX/3LG3TwYPPhOdTKHimGkjjZdqCWnX7uIF9kGdJkKpTMsDo0yeooiLfw7mFhhHc4ArJxBt7jNFncmbTNt2mrlCmnM5NcmgihPH5RoT2gT3CJwNtS8IobxYIBU1NRvj+xpmeeUFsSliyLQelwn6l4BmE43Ai+5jZTIBWIQHiVkTWNbEsMHZH+3TQsKaMoZlWeCtsYvZvjDtN3uI3K1DXMRDUDWoclvTCk+N1x9T/Ki0+WcZzQCe3w5LWtxzLHN///j9jWvqFcwsOhsAQPagEV2z4fl/qS4tWHZp6I5r3TWUslkBWT5205/OtZ7SKf3xeOsnFQDVn0VWLzIdJbXWm6EylXNDryfHLEkX/rZw8lf//Q3K+7OM/73WQDSEEnUhPnkWt5WEClbR3HXq5iBzbpa97G5GDACfl+C/uHl3t+uwRhYGAJu4AzUY1gUbhBIQQj9bXTD4UIh
 yZKkhSW+
 dW1jeuZx2Ge/ROeiR86Uuy6oQFUrd2gchFedugf9vrr9gpuEnKKiv7VTL+xodkw3rWwbL5YCgt/u6w07irSpvzvvavNwn5FGqHsLSUPJRfD6PfrIIxZdEFu/RdUjq85rF/7edFV2QJv9LSe2D73k0RJ7n+C0aP4PYa4rKMnn+fC1s3n14M4yGyEvmOBWiBflXe7l5O46ZT/8H+o7Y2uxxmD9dtYoWf4rimwsGPqjnYVszIPFM2fUHsOQNR73plpy1P3l/xBJDTRHpnrVqDJTdsFQUqvABLR6weIclyigrR4GzNPvRamWpdDS3oBYUzOUF7T6EEKodE7gWq6N4pl0OesZSpCSQWYlEbhpv3yy8K1evpW68g306+yL3hMZixy97qsbyOx78yWpweqN4FqevqXpk08cjDUv2jg2mYYPutDFXzbJoAU1/gvG+JiTpCpdjvPh6R5ix4W4uS0kGn/81Otj+K2hY2dBks4QXVGiJrHulGHMLXD5fi5XDZuvtQo4FcawwxtI8icR/k3i8/LSU+WxT5NsYL4w0kJ4p1k7TNqVwk0ONKtgTOcZwVYcODYpxL4hYH0GFXsLtr8SY/5ENPE564O3vkJtaYQmE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:21:22PM -0800, Suren Baghdasaryan wrote:
> vma_start_read() must be called with the RCU read lock held, but it
> releases that lock if it fails to lock the VMA. Callers therefore
> have to track whether they are still inside an RCU read-side critical
> section depending on the return value, and the two callers compensate
> in different ways: lock_vma_under_rcu() drops the RCU lock only on
> success, while lock_next_vma() has to re-acquire it before retrying a
> detached VMA.
>
> The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
> vma_start_read() to drop RCU lock on failure") because mmdrop() had to be
> called outside of the RCU read-side critical section. In the current
> code, the mm is dropped via mmdrop_async(), so this is no longer needed.
>
> Make vma_start_read() always keep the RCU read lock locked. This makes
> the locking simpler. Simplify its users.
>
> No functional change intended.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

LGTM, so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/mmap_lock.c | 49 ++++++++++++++++++-------------------------------
>  1 file changed, 18 insertions(+), 31 deletions(-)
>
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index cadd85b304ea..e2651ebfd689 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -220,8 +220,7 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
>   * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
>   * detached.
>   *
> - * IMPORTANT: RCU lock must be held upon entering the function, but upon error
> - *            IT IS RELEASED. The caller must handle this correctly.
> + * The RCU read lock must be held by the caller.
>   */
>  static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  					     struct vm_area_struct *vma)
> @@ -241,10 +240,8 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	 */
>  	vma_seq = READ_ONCE(vma->vm_lock_seq);
>  	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
> -	if (vma_seqcount_is_write_locked(vma_seq, mm_seq)) {
> -		vma = NULL;
> -		goto err;
> -	}
> +	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
> +		return NULL;
>
>  	/*
>  	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
> @@ -257,8 +254,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
>  							      VM_REFCNT_LIMIT))) {
>  		/* return EAGAIN if vma got detached from under us */
> -		vma = oldcnt ? NULL : ERR_PTR(-EAGAIN);
> -		goto err;
> +		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
>  	}
>
>  	__vma_lockdep_acquire_read(vma);
> @@ -288,14 +284,9 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
>  	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
>  		vma_refcount_put(vma);
> -		vma = NULL;
> -		goto err;
> +		return NULL;
>  	}
>
> -	return vma;
> -err:
> -	rcu_read_unlock();
> -
>  	return vma;
>  err_unstable:
>  	/*
> @@ -309,7 +300,6 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	mmgrab(other_mm);
>  	vma_refcount_put(vma);
>  	mmdrop_async(other_mm);
> -	rcu_read_unlock();
>
>  	return NULL;
>  }
> @@ -328,14 +318,13 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  	if (!IS_ENABLED(CONFIG_MMU))
>  		return NULL;
>  retry:
> +	/* RCU is only required for the lookup and the lock attempt. */
>  	rcu_read_lock();
>  	vma = mas_walk(&mas);
> -	if (!vma) {
> -		rcu_read_unlock();
> -		goto inval;
> -	}
> +	if (vma)
> +		vma = vma_start_read(mm, vma);
> +	rcu_read_unlock();
>
> -	vma = vma_start_read(mm, vma);
>  	if (IS_ERR_OR_NULL(vma)) {
>  		/* Check if the VMA got isolated after we found it */
>  		if (PTR_ERR(vma) == -EAGAIN) {
> @@ -345,18 +334,18 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  			goto retry;
>  		}
>
> -		/* Failed to lock the VMA */
> +		/* No VMA at this address, or we failed to lock it */
>  		goto inval;
>  	}
> +
>  	/*
>  	 * At this point, we have a stable reference to a VMA: The VMA is
>  	 * locked and we know it hasn't already been isolated.
>  	 * From here on, we can access the VMA without worrying about which
>  	 * fields are accessible for RCU readers.
> +	 *
> +	 * Check if the vma we locked is the right one.
>  	 */
> -	rcu_read_unlock();
> -
> -	/* Check if the vma we locked is the right one. */
>  	if (unlikely(address < vma->vm_start || address >= vma->vm_end)) {
>  		vma_end_read(vma);
>  		goto inval;
> @@ -473,7 +462,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
>  			return NULL;
>
> -		rcu_read_unlock();
>  		goto fallback;
>  	}
>
> @@ -486,7 +474,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  		 */
>  		if (PTR_ERR(vma) == -EAGAIN) {
>  			/* reset to search from the last address */
> -			rcu_read_lock();
>  			vma_iter_set(vmi, from_addr);
>  			goto retry;
>  		}
> @@ -496,7 +483,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>
>  	/* Verify the vma is not behind the last search position. */
>  	if (unlikely(from_addr >= vma->vm_end))
> -		goto fallback_unlock;
> +		goto fallback;
>
>  	/*
>  	 * vma can be ahead of the last search position but we need to verify
> @@ -506,14 +493,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	 */
>  	if (from_addr < vma->vm_start &&
>  	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
> -		goto fallback_unlock;
> +		goto fallback;
>
>  	return vma;
>
> -fallback_unlock:
> -	rcu_read_unlock();
> -	vma_end_read(vma);
>  fallback:
> +	rcu_read_unlock();
> +	if (!IS_ERR_OR_NULL(vma))
> +		vma_end_read(vma);
>  	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
>  	rcu_read_lock();
>  	/* Reinitialize the iterator after re-entering rcu read section */
> --
> 2.56.1.987.g2ec0ab4260-goog
>

--
Cheers, Lorenzo

