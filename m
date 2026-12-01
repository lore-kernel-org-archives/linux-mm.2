Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 148FF606A689
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TV6KGYix
Received: by kanga.kvack.org (Postfix)
	id 39F5A6B00EF; Tue,  1 Dec 2026 08:36:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34FB36B05B3; Tue,  1 Dec 2026 08:36:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2666A6B05B4; Tue,  1 Dec 2026 08:36:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F41786B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:36:09 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7C5B240E92
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:36:09 +0000 (UTC)
X-FDA: 85495512858.30.A29AC51
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id CF730100009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:36:07 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TV6KGYix;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796132167;
	b=darYyLZ9/68wzTZIG72tZrylQkdNwwnzIy5WoAhLzSAmND/udPGtLL0HH35k/l5gQB3oYs
	Lt3uOS/cCRvAfUi9uxMCwdeInSDHt0XiJIKTJOCu5N7DVrtfj7VoA/oK/HZe3Efx65SsXL
	DVHncg8cJnfAV1xm3D+5FKHP2zkXVnY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796132167;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rQfR7vpC9pV4yOhF9yGvTDzX6J78SuIeCTcDBof+DLY=;
	b=NoGj/rVPWBwcJht7g5MGu/ErjJCVyr8F/JchPTqUBRKweNVYQl+efDkYvxZiJ7jAW3eR+T
	F/YLpdScKBV4dGdbGNBpm1qOpRW8YS//4X457Z4VpxNBHjG/WhL7b73wkHgA4X6Z8sSU0L
	F63jRlC17VbYoe+iNyfU600reKdRLME=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TV6KGYix;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 447FF60F92;
	Tue,  1 Dec 2026 13:36:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46F11F00927;
	Tue,  1 Dec 2026 13:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132166;
	bh=rQfR7vpC9pV4yOhF9yGvTDzX6J78SuIeCTcDBof+DLY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TV6KGYixnSVbAfo4WjZdLtPayObnhLhzCKANb5VOIDu0j9666yNdV+/wX7c2SWbE4
	 qt9XW1hnx25jilv47ex37a6+397cJjt3HbAqABbshemvaN1ePerCdbpl3LBQqurXwM
	 LgQaEZNVA75CZHexoKG47jfNgeAax9iQiR6VshIn+upy8oC65YSfLRvc59lhDYLXhz
	 q+yftZFGYu32YR7PGNk7c8tYwXRWk9jpTqblw/keNtAOOLLnt/oC24TYEc1KLLtNrV
	 /LpHwlh+YKxOfGg5HCQms9o41VEtzHw39YdIZ82MphAcPjtnMUCuC7hcRWTjkbpXvN
	 +Sw9w4Kdeh1kA==
Date: Tue, 1 Dec 2026 13:36:02 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 RESEND] mm/secretmem: Keep locked memory accounting
 until inode eviction
Message-ID: <aw7M4utOwkNBLBFX@gremlin>
References: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
X-Stat-Signature: 5muk1bo5cug8kb54e39c6oft1g1rtysi
X-Rspam-User:
X-Rspamd-Queue-Id: CF730100009
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796132167-300175
X-HE-Meta: U2FsdGVkX19PXiNx7/VQBn+Os/9Vj1lORJeOP6X9pTMZTg3NzSwkzjLskf6CkcEj5fHcA/vNmq+s87bBBttl8MhCnavYlyn4BqJTraHYSxnDDQo9DXutDa6o8MXQerBrdXThQfY5P0XSe7d00WFDk8CbHQ8Z0ezxyaR5ZYQzeqmDpjad9H6wl0Swn6XqcnSWHddFwrJsaoSSCxVMWhcqq5IewPOfDg9uHF54CVGyr866ke9sZuh9svnQrChclChleGdKLP3ndDao8ZXM/2YxQwRaJe8F4J0ruoiNdaXAO/EAJnwPWTzlB0o98pXabwLl+3Mcipbs4JDokdxHJ21v0MuWEiYD6fXcytF329UoVA0cOSrODorhSNwCX8UvsGUhTFLmoxzrNKX9TscewicQhls1Fydem7Vxl0qDNDKhLlEFt1sCU0pQqp6rsXAV7ck60kggDdc0DI5RAF34F+HqYew7FvG+3Gu3QN0bzxfb9thh8rLJ5aSNpsPZO5G1ATME1PvJ2z86627uPc6OSZmsj5OSAvOaWdoKSY/US6zNrf4v261kimJkTpWDocxIg6rhqi+TBgKTWNdzoYVaCxYL9VpgVsfj2mJCOrsQ6UGgvL86YyYzN8S+2n2L1lbfrBio6kt8KKqQEqO627WLRWFKRfKCO8XBxJY5vbg4Ud6b+wOlNeX9fqXEkg7A6s17W1H+nwyfBYzcSdFsjysk6ZGVxcEK50/K7oTfky9b/GmASINrSwflebzCOXFDVDRhaZNApZlfsGLNcS+UeAQkW3yy0UXpxxWJWXKqhIP/lJCUDzidbSId766v5kQdGRL4EgRc1+gU+oymwe+K9tAQPp0zDDCQ2VgHfX7/dNOQOXpKqkSO0o/v0P+7QEgCwryTJ4SrNNNlMOQviSR8v34HnK0qx+xy9+QrAEAiN4tVpoXhj70iV1I+Hq4tlaDbEZJHNgrkzvhAjaW8vRzF5RfMi29
 GfgjFMhZ
 oBErMn+iCF74Fj8S9KZQKJ40lcsKuotBKUnGz3aWxI1oSRChLVheebZ255o2KurX4Craaj2IzNHC7UAuXV+4LJ43fudOnCNoO7/hQxDBO06YrGtnhIzN6i3RnprL70y7IoCW7RqQriVVf1xRdbxA+l5MnkbxUr0OZfgeh3/95/2SdSOKP7S9Ly2eBA7ztfz9e0tan3zx+8gN/m3M/+SYwY9hor+S3GOBBe2TE8zyVR2O7pmCdi3zhxGSGt2pGqprCazk8BNkvUjqryP46WB4ZZw9/l8zWNbJ/HjivSAe9p71yf+8L4PmOr30yBJMNrVEGmKtlxR33UY0JkruLfYSld+o86MFFx/nwDxIPOimUpusb3FFiLhgljmEWR5LQQSHSOKqqniFGMRWIjI28ZqsGSZ40sySmX/fUBHFu9UMGhcXF6/LFzunb1t1ACgDFsOn3DEmH6hFG6T3t15atS3eUfzAGa8FG2Ljkn+4eONHsyGMlJP5TT4fp7ftr6e/dt228zM8u69+JAJg7UTyqMrndn5/hKsp3ClskZaA63UVFGc7LK2xouSjfuF9WzVUbd4/4VkJgFlDNT5Bn+KM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:20:21PM +0900, Baek Kyu, Kim wrote:
> A secretmem inode can outlive its original file. An O_PATH descriptor
> opened through /proc/self/fd keeps the inode and its unevictable folios
> alive after the mapping and original descriptor are closed. The file
> release path nevertheless drops the locked-memory charge, allowing the
> same user to reuse RLIMIT_MEMLOCK while those folios remain allocated.
>
> Move private-state and locked-memory accounting cleanup to inode eviction,
> after truncating the page cache. Keep secretmem_users active over the same
> lifetime so the hibernation guard covers retained secret pages.
>
> Initialize private state after creating the secure inode. The filesystem
> root and an inode evicted before state attachment have no private state,
> so skip private cleanup in those cases. Once state is attached, iput()
> handles file-creation failures and releases the user reference on eviction.
>
> Fixes: 97d34aa65c29 ("mm/secretmem: properly account locked pages")
> Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>

Looks reasonable so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Resend: the previous v4 delivery wrapped the diff; no code changes.
>
> Link to previous v4: https://lore-kernel.gnuweeb.org/lkml/CAGDrb2WMTPt2Aj30TtUPyWn_VtUaaTmpmphERgdWLY-9zY80NA@mail.gmail.com/
>
> Changes in v4:
>   - Restore private-state allocation after secure inode creation.
>   - Explain why inode eviction can encounter a NULL private state.
>
> Link to v3: https://lore-kernel.gnuweeb.org/linux-mm/179586776810.146060.16432032400935006500.c113-v3@gmail.com/
>
> On arm64 QEMU/KVM, an 8 KiB RLIMIT_MEMLOCK allowed the original kernel
> to fault a third 4 KiB secretmem page while O_PATH retained two pages.
> This patch rejected that fault until the last O_PATH reference closed.
> Injected security-init, state-allocation, and file-allocation failures
> returned the expected errors and released attached state at inode eviction.
> The hibernation guard remained active while O_PATH retained the inode.
> W=1 used KCFLAGS=-Wno-error for unrelated GCC 16 warnings; secretmem.c
> had none. KASAN, lockdep, a full hibernation cycle, and long-running
> concurrency were not tested.
>
>  mm/secretmem.c | 30 +++++++++++++++++-------------
>  1 file changed, 17 insertions(+), 13 deletions(-)
>
> diff --git a/mm/secretmem.c b/mm/secretmem.c
> index b3f79ad56..706ef6e1b 100644
> --- a/mm/secretmem.c
> +++ b/mm/secretmem.c
> @@ -189,14 +189,7 @@ static void secretmem_destroy_inode_priv(struct inode *inode)
>  	free_uid(state->user);
>  	kfree(state);
>  	inode->i_private = NULL;
> -}
> -
> -static int secretmem_release(struct inode *inode, struct file *file)
> -{
>  	atomic_dec(&secretmem_users);
> -	secretmem_destroy_inode_priv(inode);
> -
> -	return 0;
>  }
>
>  static int secretmem_mmap_prepare(struct vm_area_desc *desc)
> @@ -216,7 +209,6 @@ bool vma_is_secretmem(struct vm_area_struct *vma)
>  }
>
>  static const struct file_operations secretmem_fops = {
> -	.release	= secretmem_release,
>  	.mmap_prepare	= secretmem_mmap_prepare,
>  };
>
> @@ -274,6 +266,7 @@ static int secretmem_init_inode_priv(struct inode *inode)
>
>  	state->user = get_uid(current_user());
>  	inode->i_private = state;
> +	atomic_inc(&secretmem_users);
>  	return 0;
>  }
>
> @@ -296,7 +289,7 @@ static struct file *secretmem_file_create(unsigned long flags)
>  				 O_RDWR | O_LARGEFILE, &secretmem_fops);
>  	if (IS_ERR(file)) {
>  		err = PTR_ERR(file);
> -		goto err_free_priv;
> +		goto err_free_inode;
>  	}
>
>  	mapping_set_gfp_mask(inode->i_mapping, GFP_USER);
> @@ -309,11 +302,7 @@ static struct file *secretmem_file_create(unsigned long flags)
>  	inode->i_mode |= S_IFREG;
>  	inode->i_size = 0;
>
> -	atomic_inc(&secretmem_users);
> -
>  	return file;
> -err_free_priv:
> -	secretmem_destroy_inode_priv(inode);
>  err_free_inode:
>  	iput(inode);
>  	return ERR_PTR(err);
> @@ -335,6 +324,20 @@ SYSCALL_DEFINE1(memfd_secret, unsigned int, flags)
>  	return FD_ADD(flags & O_CLOEXEC, secretmem_file_create(flags));
>  }
>
> +static void secretmem_evict_inode(struct inode *inode)
> +{
> +	truncate_inode_pages_final(&inode->i_data);
> +	clear_inode(inode);
> +	/* The root has no state; failed setup can call iput() before attachment. */
> +	if (inode->i_private)
> +		secretmem_destroy_inode_priv(inode);
> +}
> +
> +static const struct super_operations secretmem_super_ops = {
> +	.statfs		= simple_statfs,
> +	.evict_inode	= secretmem_evict_inode,
> +};
> +
>  static int secretmem_init_fs_context(struct fs_context *fc)
>  {
>  	struct pseudo_fs_context *ctx;
> @@ -342,6 +345,7 @@ static int secretmem_init_fs_context(struct fs_context *fc)
>  	ctx = init_pseudo(fc, SECRETMEM_MAGIC);
>  	if (!ctx)
>  		return -ENOMEM;
> +	ctx->ops = &secretmem_super_ops;
>
>  	return 0;
>  }
> --
> 2.55.0
>

--
Cheers, Lorenzo

