Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB597606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2vIiFZ0
Received: by kanga.kvack.org (Postfix)
	id CA8826B05B8; Mon,  7 Dec 2026 17:11:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C7FC56B05B9; Mon,  7 Dec 2026 17:11:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B950E6B05BA; Mon,  7 Dec 2026 17:11:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8A1266B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:11:00 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7BB60A87AD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:10:58 +0000 (UTC)
X-FDA: 85518582996.14.311DFBB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id B99D7C0016
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:10:56 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G2vIiFZ0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796681456;
	b=dMdRotwbmSoAK6Jqj0hEhO7njHHbRL8SD9Y781MRwoGjHRTbvQgPyRPM9s2ZJzw3VkhF31
	31uvNd4XYKXCUb6linBWbDn+eCNTteaq5VLpxBcWcAaHF9+bMvmk/r+1RnM5fDKZDFXDO4
	YRCZDZ4u5RLgk1E9kpK/OIF4Fit1ChI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796681456;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ViYrKdvk7vrjl/SvyJK1odpSpI+eQ/FYCQ2/S/bp/pQ=;
	b=A+EKgpgQ1M2cPCmRNZIz8UyRt21XRFwRl6wNKY2cna+Ji6iQ4OBencO2DMw8NFDRgV6Ave
	eABcWcBFnMyvtxvLYcgJixIfp03HmwyueC+b8rAwlIYh1b1ob4CN5PFECHSnXqEGevccLH
	C6Nr8Gq9srYk91QnC3E9stEuHwnmtvk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G2vIiFZ0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C3F5A41AAE;
	Mon,  7 Dec 2026 22:10:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23E6B1F00A11;
	Mon,  7 Dec 2026 22:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681455;
	bh=ViYrKdvk7vrjl/SvyJK1odpSpI+eQ/FYCQ2/S/bp/pQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G2vIiFZ0/CN8Q8cEgUu/GbOC8NuanRQ1qrFTKnyhqrZWhgFs5hDFJkiFCCZTp+OEW
	 0HnzLdOSj4zp2eZltpTWxUAYCM5FKeaCY4SotCMqHorbKtm8GiU3Ffml/p2PP0M3KD
	 SHSkKSCq6C/XhQNVvcc30ZdlnMyiWaXL6JO5V5Jhc1fbgVSGTOUN3pifFJqfRPZk8U
	 9eNwWEHDG8e+EYd2lxgZp+TKAxp/We4xpSU2GO59heFl1c0GTcXLy89+s8w5YAzGwx
	 sBEbFa419iLw52tVu7rD1RSjFsEGB/8mDWl9wkgsfN5GsM6sDAwXSU1XniBJXQOe6X
	 HKQM33Zkq9Z+g==
Date: Mon, 7 Dec 2026 22:10:53 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, 
	kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com, 
	baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, 
	hannes@cmpxchg.org, chengming.zhou@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
Message-ID: <axcuvMMSzb7Y8y_-@google.com>
References: <20261207210723.703678-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207210723.703678-1-usama.arif@linux.dev>
X-Stat-Signature: kwfxbjx9hkob8ekzt489p1ipf1swznud
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B99D7C0016
X-HE-Tag: 1796681456-423415
X-HE-Meta: U2FsdGVkX19YqcBi7gEjPYGHB+yCBIQ/T8PvC1HUcbj22T5wRe5xCyUBqkcG/Nyq1Yp82k78XqawnsuZP6vQ31hiKPo4C8vP143QQW+m7z7YN6CSN+H3kYpC+EqPLB+1Y4j6GsCl6U0brDVliAf4GuPySIT40RdWBOy2lO5N+R3AwVY+qoBsk5UK0l/VN195vbX9JSiv5WkqkjZPyFaKTayidl3aU4yifQShwOuQ8cKIagIh2anD7wg6k62nrHC9qrl0FsPe9nJS4uETj//BRUDl//yPUGqiVX9eXbSq6OqRWY7HSyXxXPQg9204Btq42NdogkdjaU9NMC9dKqvm0ZlkfVD3xRn/U7i8VdqnbErTEUmHoSy2BSha+dMHo3y8WgxzeRwZwgXU0ZpQ/vl2KqrpPKKESSeCvUhSO0B628dlmWxc+gTLPOEBxs1Let2qmuMtpWgxynFCA3DZjZY0BI+yGR8XyiQ5nqFyoS3hwFFyQ2yprGDF7NKW+b5bltsYYYOqK1VcOKZbcyBcF6zUFN7ZZ5h36XerIr0e61BUvZaBvteWDweH7FxwKeqb4tVDGFtnS2x8b1tnhVDZoQvtRad65CUpyyM1QjFF95yhPKzsby/RHiQGkuSpl8K5/Mb9dzhAPxfY8LqI0n2RP12sl2Fp5JhYR0ZAmv3E6IyNhywE0SGBOL/n7hiMems2uiYqobPToAsfjbrBfxFGr+uXQqzoToJbq1oQ9Em5joLfrp9HWikE5zvE4o4qu7Ye4Iw7k3YEteUV7JId0r0h06l6pY2ejnbaqXZpWxNNN+8kkzFukfEDaYrZm2cpycbq92x7pH5Ps3QR9OEcnP4p8wr4ev6gaQNxdi3B1/EVepQyXMjoQ+vhNUNYqLSg5EZK2tfmsiux5wwYovDnEwUChu2oy1E74133yIfsA/f8uxpELlsPvUgyYufb7fNYx50P9yxmECnV4j/VIzd0vaQQX6H
 oIubDppe
 ME8zeaS8Hd20vgOOczxSXL69m6dCk5kdZgSanVm0raD6r7mcjngIn1jEy0hyLmQTFDMEIrP4T6d+us3Mj7V/xSBPB+nI0IQbq/xQQLOZaVis2v4v/Ulx6UD0j+M0KOKCdT7gQvkHg7cJ9f2Gi8HA7tZgnhhSKPvTjgBSZRL6oOQjN2silkTMuoMazxqCnhy8raO/YIlTYzv/zY7KUE/YYYa1S9W3ItjS5lHpW3aJxpObOKeB8Bx/lR9Cvx2bWFId3O9Rqc1b8SmedxDLIWMIC9rUh7O7ub+7ygqV/w7UFR7u7JuObik3wlKEjzBgnpCA/7OW9ZXFcNOXofa5KOrUAPi+E8gAxYuog7/fCkl/ssDLi3TT3XJiCHzJ/zdp96nTTIutFhv0hCtbu/iJ1UIipip1rWwuyuiWTKvlDktO7vPgJCei1scXHHfKAsed9iGJfJQqt+4xNqjXTVm/3yuTYbSstjJxs6xWvnOxGThFQjlkcLI2VHP9BGB+orTPm98C/T0D6gxx3se2xsDg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:07:23PM -0800, Usama Arif wrote:
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
> 
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all 512 of its slots are free, and the
> zswap xarray needs a node for every 64-slot range with an entry.
> Preferring free clusters spreads long-lived entries across the device,
> so the metadata grows with the device size rather than with the amount
> of swapped memory.
> 
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap tables
> alone.
> 
> Let's treat zswap like a synchronous device and fill nonfull clusters
> first when it is enabled. Discard devices keep spreading their writes.
> The cost is that pages zswap still sends to the device, on a rejected
> store or on writeback, may merge less well.
> 
> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> entries, free-first ends up with all 384 clusters populated; with this
> patch, 129 are, against the 122 needed.
> 
> zswap_is_enabled() can change at runtime, so evaluate the policy once
> per allocation attempt. Otherwise, a toggle between the two checks in
> cluster_alloc_swap_entry() could skip the free list entirely.

No SoB? :)

I assume that with vswap we can get rid of such hacks/workarounds
because the virtual and physical swap spaces are different?

> ---
>  mm/swapfile.c | 21 +++++++++++++++------
>  1 file changed, 15 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa82208620a..76cae521135cee 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
>  
>  /*
>   * Prefer a new cluster over a nonfull one if the device needs discard, to
> - * spread out the writes, or if it is not synchronous, to keep the slots
> - * of a swapout batch contiguous so that its writes can be merged.
> + * spread out the writes, or if swapout writes directly to an asynchronous
> + * backing device, to keep the slots of a swapout batch contiguous so that its
> + * writes can be merged.  When zswap is enabled, swapout stores pages in memory
> + * rather than submitting contiguous device writes, so reuse nonfull clusters
> + * first to avoid fragmenting swap tables and zswap XArray nodes across the
> + * entire swapfile.
>   */
>  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
>  {
> -	return (si->flags & SWP_PAGE_DISCARD) ||
> -	       !(si->flags & SWP_SYNCHRONOUS_IO);
> +	if (si->flags & SWP_PAGE_DISCARD)
> +		return true;
> +	if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> +		return false;
> +	return true;
>  }
>  
>  /* Try use a new cluster for current CPU and allocate from it. */
> @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>  	struct swap_cluster_info *ci;
>  	unsigned int order = likely(folio) ? folio_order(folio) : 0;
>  	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
> +	bool prefer_free;
>  
>  	/*
>  	 * Swapfile is not block device so unable
> @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>  	}
>  
>  new_cluster:
> -	if (swap_prefer_free_cluster(si)) {
> +	prefer_free = swap_prefer_free_cluster(si);
> +	if (prefer_free) {
>  		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>  		if (found)
>  			goto done;
> @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>  			goto done;
>  	}
>  
> -	if (!swap_prefer_free_cluster(si)) {
> +	if (!prefer_free) {
>  		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>  		if (found)
>  			goto done;
> -- 
> 2.53.1-Meta
> 

