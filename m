Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A39C606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2ikYd/R
Received: by kanga.kvack.org (Postfix)
	id 2B36B6B05B1; Thu,  3 Dec 2026 03:39:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2649F6B05B2; Thu,  3 Dec 2026 03:39:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 153EC6B05B3; Thu,  3 Dec 2026 03:39:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D94BF6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:39:10 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 22EBD405BB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:39:10 +0000 (UTC)
X-FDA: 85502022060.20.5DAE1AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 57095180004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:39:08 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="E2ikYd/R";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796287148;
	b=xwzzu0Gu6MXHb7/342b0dQQ1j6DK0tpSDuHOYIgevSSUQo5kJfiVTpXISaVKUdekAySUsQ
	/KHr7o7wozGyUYRGnxZze8vxv35LXR8ZF9KMT12ZNpO/NZrQSKcIvxQpZcO27vL8ugwMuY
	V7gEy5vJ8F4sJBmAm7QKXALv4EtOrsI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796287148;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P0E7PdWokuM1io6atba9E7SvcDabsHV9cO9TFMUOyew=;
	b=Yp9SHwAbdTDCKE+UIu4/1a1B7txUxnFcvuWCU5qm7uQ1ziNv/0yBhVplYy18NFoswuk9YN
	mvNrxwlPmFlTf81tixpI6BRMxrKveOezRToOy8FHc2zSyLwTCVlqhKrqcs/QKwmQMjguFN
	XNNltMKyzqwM15Nv4CgDmxn8+KSu8WM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="E2ikYd/R";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6594A600C8;
	Thu,  3 Dec 2026 08:39:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61D361F000C1;
	Thu,  3 Dec 2026 08:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287147;
	bh=P0E7PdWokuM1io6atba9E7SvcDabsHV9cO9TFMUOyew=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=E2ikYd/RlaPs6a0P15leVLDF5BSCWrI41O4JxT/Fj7jAWJ9ALwiFfV54VKF4tWHOD
	 ebOquuIzSUE3ywWBmUcivwlm755uKCV4DdIQK02WW8NuKTGGhkasqTetjaDGRKAgZP
	 jqqXsU4kQ4uYtICWwpJiKDBmwWf5yLkJxLWXIJRPbwWRza0zKSNi9OzW0IA78rYJ7r
	 pCIsXfrEztnTCl4t5AUkeIFW4czRIfI4kQtnxH3896puuGn3dW29li15xzyIXOL5qF
	 vgd3a4qiFTwqEpG4bj0hTzJrAqIwlVNkeJ7p2N+2hDZo7GzMuQT0gGVnGYX0Wr4KuG
	 BlS78fC6Wj7RA==
Message-ID: <58f4b1fc-1a99-4a30-b9b7-347475a2cf4e@kernel.org>
Date: Thu, 3 Dec 2026 09:39:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org
References: <20261202221938.32846-1-azpijr@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202221938.32846-1-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xoncjd931pp1pcwbakysqtii3mf48em4
X-Rspamd-Queue-Id: 57095180004
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796287148-368653
X-HE-Meta: U2FsdGVkX18XT9/xgqprWRtFBIwBAUuhQt04spjRWcoGNo1X2D6D8ufekclDxyzf90MgUA28Ip5SdhayWYeBUhKJEuGpaAsd9qV7vuIlk2pm9Hg6XaC4LpP6y0jyS2PYIojmZecjV/czei5yOtxQZYZII6HzyIFe4s9za7/SinsduDq+5cBxB0Th9bTz0rLNLMbezSgDoZC6CBzEuCrkWOGJx4LdphHWh5WkPQ1QDsV9EOd3g5pgsSPC/GIYQZ1YPnZmCRTzuZG9A7lShbWybZIzOh03oHGWotEs3aVLvmzTvojQJiGWOAOjJyNv7tw+cKBWsvio6yW1YQoKn3voIdYUfsZr6o+x0Nw7e7EaQo9AikG51pZX+gssE9wO4UEM5zdlHq3mFUeQxtmgpKyvIfRR7rbyO383RZG/BLiYQPloq6LBsopXG8en7r8SOGVuEam9dqX30R3kBj90ZnDKJMPx4qOGVqqu0sVSpZ0g94WKeg5wXazycTyWZTtYzCPOY3Ey8GKI+AzZBoHZ+JkqohIa/O0hYRPyx7aQtXM92ZBnlGCmpUKVy7PUXoDY5BPEKUcS2/zXahkKuO9W5qkWseJUgzx/P/DMuC7QB5yUGvtrCIrmH5ZsYzFcmSbghkovYmhkTIXD14lMcRs7ocxD6pSer2q5VGEpjEUQ36TKin3uKxzqEFkyTovrqSXjnZtzZYDUL9pxGP4zr1uoZzInLm7zSiqrJa9vt5eMPl09GOyBbyBMagD5TjZbdQ/JZIZotd/AfFWqLZv6JdUlfhJVq9SQGDXs6KMEQFB2b3z69/vOluuAf0GukheQPm8BLHfGE/4IJa6PHdGxXBZAX9Pcr9KY+8uoDku21XpZVn5PiEJ/9BcJJPEsrRmXfgSzI90ojnQ0VjXDrNquCh2Zd8WLOl50f+H5wKtdz2geW55m380q+eduTCwC1n+SxiaoQADClE9A5nKRM/1VXk7tgus
 jyGIpUP8
 tWiXbbOQGuMLCRBzgqW3REld0Lqo+2DTsubPFKbRSDUUGU0DUGG4eTQJek62pGr+gWXRmi9p04/nHbZW3g4ckukzrJnImN3zlU06/ARc7mTVdVp5Eqb5+saBdkqnDDn/RR59C6S/efXtGID3b/itl9Y4x0KeB+zWwaXSfZl2sBI0lUYcm59rjAcX84QLhZU7FanjoCWwpUPJhfodaCZLV70xAWUFgsRfPlil/tVTZhmJAOmawydQ0lVLzROpVgS3+H9SbX7E06F4nGEO6zmoomC1yaplspQsbBckboZe7Li+Kk9EDJCwJ69rC4BI9PKLt++3KCLvoyoOVA9fyHaTUCSCHdKumwRld2kZSUxsjKsU7YDbYw80EprZcU8JX23mO6sT15Py+E1ndOHCR8AWT0R1QqNtnG9KJ+Se1PAZ/AHHdf7PHb2DZjY7IRcB2fS55sTNhn75Yawn3UH//SEb+2QdOsDdIB2c2544SjrKvSOkFiCtS2ed1psJyq/9vty+reBRyNG5LJdfir2RXu2Gw16BCzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 23:19, Jose A. Perez de Azpillaga wrote:
> shmem_swapin_folio() allocates the replacement for a swapcache folio in
> the wrong zone while holding the folio lock, usually with __GFP_FS.
> 
> The zone check doesn't need the lock, so allocate the replacement before
> locking the folio. The folio can't be split in the meantime, since we
> hold a reference to it.
> 
> If the allocation fails, shmem_replace_folio() still returns -ENOMEM
> after the swap entry checks.
> 
> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
> Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---
> Changes in v2:
> - return -ENOMEM from shmem_replace_folio(), after the swap entry checks
>   (Baolin)
> 
> v1: https://lore.kernel.org/20261201221305.93395-1-azpijr@gmail.com
> 
> Tested on x86_64 in QEMU.
> 
>  mm/shmem.c | 37 +++++++++++++++++++++++--------------
>  1 file changed, 23 insertions(+), 14 deletions(-)
> 
> diff --git a/mm/shmem.c b/mm/shmem.c
> index e06dadd2be2c..80e96ac11aac 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2369,30 +2369,33 @@ static bool shmem_should_replace_folio(struct folio *folio, gfp_t gfp)
>  	return folio_zonenum(folio) > gfp_zone(gfp);
>  }
>  
> -static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
> -				struct shmem_inode_info *info, pgoff_t index,
> -				struct vm_area_struct *vma)
> +static struct folio *shmem_alloc_replacement(struct folio *old, gfp_t gfp,
> +		struct shmem_inode_info *info, pgoff_t index,
> +		struct vm_area_struct *vma)
>  {
> -	struct swap_cluster_info *ci;
> -	struct folio *new, *old = *foliop;
> -	swp_entry_t entry = old->swap;
> -	int nr_pages = folio_nr_pages(old);
> -	int error = 0;
> -
>  	/*
>  	 * We have arrived here because our zones are constrained, so don't
>  	 * limit chance of success by further cpuset and node constraints.
>  	 */
>  	gfp &= ~GFP_CONSTRAINT_MASK;
>  #ifdef CONFIG_TRANSPARENT_HUGEPAGE
> -	if (nr_pages > 1) {
> +	if (folio_test_large(old)) {
>  		gfp_t huge_gfp = vma_thp_gfp_mask(vma);
>  
>  		gfp = thp_shmem_limit_gfp_mask(huge_gfp, gfp);
>  	}
>  #endif
>  
> -	new = shmem_alloc_folio(gfp, folio_order(old), info, index);
> +	return shmem_alloc_folio(gfp, folio_order(old), info, index);
> +}
> +
> +static int shmem_replace_folio(struct folio **foliop, struct folio *new)
> +{
> +	struct swap_cluster_info *ci;
> +	struct folio *old = *foliop;
> +	swp_entry_t entry = old->swap;
> +	int nr_pages = folio_nr_pages(old);
> +
>  	if (!new)
>  		return -ENOMEM;
>  
> @@ -2426,7 +2429,7 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
>  	 * cache.
>  	 */
>  	folio_put_refs(old, nr_pages + 1);
> -	return error;
> +	return 0;
>  }
>  
>  static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
> @@ -2545,7 +2548,7 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>  	swp_entry_t swap;
>  	softleaf_t index_entry;
>  	struct swap_info_struct *si;
> -	struct folio *folio = NULL;
> +	struct folio *folio = NULL, *new = NULL;
>  	int error, nr_pages, order;
>  	pgoff_t offset;
>  
> @@ -2636,6 +2639,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>  		index = round_down(index, nr_pages);
>  	}
>  
> +	if (shmem_should_replace_folio(folio, gfp))

Can we cache the result and reuse below?

Or even better, check for "new" below instead of shmem_should_replace_folio(). I
think that then nicely matches the "new = NULL;"

That means we would move the

	if (!new)
		return -ENOMEM;

out of shmem_replace_folio() here.

Is there something that would prevent that?

Would look cleaner to me.


-- 
Cheers,

David

