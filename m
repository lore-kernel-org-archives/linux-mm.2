Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80A03606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 10:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNIP3PNe
Received: by kanga.kvack.org (Postfix)
	id 3FCAD6B00EF; Sat, 26 Dec 2026 05:05:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3ACB86B05B0; Sat, 26 Dec 2026 05:05:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C36D6B05B2; Sat, 26 Dec 2026 05:05:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F46C6B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 05:05:46 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 827F6140240
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 10:05:45 +0000 (UTC)
X-FDA: 85585702650.17.BCDD955
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id E9F1F1C000A
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 10:05:43 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fNIP3PNe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798279544;
	b=QszeD3ivLj3njd3ulh45TiNvR+z3Poe2BHW3hN7FNtBcojxaJSeZMasK4XJKlKOtSHRmeO
	qtJ5aa0PC/121lt4ieB0KVpuFWeME9Ojeoleq8wrgyds0df17PUhz83eAUerZfe3jqWHZ5
	TCQNoPK+1xaS2U5strfE20sNeUHCeDk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798279544;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5FbI/PHg+Da5BG/rNaWzDMSsjXs+oYYZSqS1SVxkGmw=;
	b=g0MXiDUPwRzF8roQ/9NguqLEX5CjKET+cEQlWoM0/HOitclS87ph+yWX9HPBK6iGjNWCwD
	ZaSBlv46xX3uZmmtK4JTMAyJUY0///U0aeRjjjmbutvg3wTol7ZS+fC8u/Kr2z6dcwvjKi
	dj5w5MfyueCpK0PLQfXKEO88Hcs1hUA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fNIP3PNe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 37041605D2;
	Sat, 26 Dec 2026 10:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1051F000D9;
	Sat, 26 Dec 2026 10:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798279542;
	bh=5FbI/PHg+Da5BG/rNaWzDMSsjXs+oYYZSqS1SVxkGmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fNIP3PNe7148suRz97PolPBkJ6yw5VPJE4y8cSBV08ENFdjlOY5uo2Mf0roJco5yq
	 7CSllfoD4j5lcLMyPLvPQ4H7JQvuspsr3TLbrjT2/ZpxKxy0jVumVHMessg11tpnUa
	 ckqk8oAPMue62NFGDw2XHioTW/affABMMAxQGK9HR5wdzKuHwmvg4hWTD9MTfQdNJ5
	 wxnu8YfzqkpG7MwsPjjgiSmjxNCSPJkIGwtnuCiI+y1g5JJ565MZGe69ptZhi/el7V
	 MzNG43pQwNIPCFznFAQ+ri8F4BxhrMVZ5rcSBH4DHV6yGFpCoyWjNDp/mC4MRTwXhF
	 c8wIACKJ4666A==
Date: Sat, 26 Dec 2026 10:05:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>
Subject: Re: [PATCH 43/45] mm: use vma_lookup() in lock_vma_under_rcu()
Message-ID: <ay-RQtvBIgcEZwRM@gremlin>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-44-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222031645.121343-44-liam@infradead.org>
X-Stat-Signature: gdq6daz4w994sm3imjepi78pmfgzicnn
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E9F1F1C000A
X-HE-Tag: 1798279543-600032
X-HE-Meta: U2FsdGVkX18FZaxqOHAmRw0LQEVIF3OjR1cTWPJ5u0yiSVNJVuAXovAY0dzRPVgQq0szNnANqq38IqsZX2CcD1vx3lU0wVgSobme8IqcyGFplAfBCKwhQqYNtf/PArMNIkXxvPnKx976awq4GD9uFRDB3nK3h151rgcutDD0dCY3iaNybfIAMoCiSSfn8q88t3RDcvYUcBRqu4ugtqt/QGRoRTEkCLlCFDUlEEjdZfWtJhB+7jLVoH+0BJM++jG5FG3jwMcvcq2GRKrrlHAXY9lXIQNXgmSmd7N/vAmK55r6kvgPa6q6pjnAKQdM2/uh2pheQ7vsAw9TMihgyeELaIjWPQn+YJQX+yeQlxbNcTGJXYl5aAsjetmSSQ2ENCetCvipOsC67D0c9ifyJMlrG+LjFy1f7PdCKk6SEEwyyEy6SymtoPWBMLbQPtIPcF6cqMPVkTnIfQ2POnK9N5ObgXrhlKpoUadhZ1iROX0LnPHQL+3wNHq0kLvNFNfI6gyLkYey2Lwg1c0AvIVxUjn0rIwhY60LMx0IxqZ/RDG1A9ggn0fws3NJFa9rQ8HdiIqWYudEKAB12WTL7KK1deLqTTy3ts49C7/aCK+OYQpIyc3OxBK88QY5ROIkuVXDmf1WcBLx9FnQqUdQGFQXwTQSbsgH+29QhhMNfRqtMqPtU6ZY/qqfMCs3M/ekVSDVmMcPLaRF0ICRjpnzYthNBMT3qQ1vwK5ntfUoWimre/xcGnWoXqduNbRvkiu9Rvy23xLh9C5EN+fv0K2Lo2PSQWCV1yDbCVnaySaIAUlCFQdmoKicHgCfyo10ljSurMow+11j4n+MKD/5UPpni1BCxLhDWU2s4ImfmRPI/rJ6HILSBvU2acJMQalf8y7/o3Oz/eJKdqWRFzRgf25CsPAciEDBZRvMW2XVOzQcM+DmQLU2LW+AAqJ8OibvtgjpaXSWCi4AYetFpd9xYTk8YfjcS4r
 +39776WG
 4n31NYgbk2q8+CtQ16FRG8Ch1g6VR3Yipah0X1i4pNkaLzkmyVLGbLC5anC+5T/M3KT5IsfasgrTzT9GYGWKjRW74pCR9S2niFS2aNHuQb5hLdmq3IPMDZ37/hsxA45igzcCK/o3QsUeUnThyxXMrTm4KQLe60//lCBVdlu+op+y47lALlHPhtGBychytcbS7PEvBTQXPWYWCnErLMt5BvGNJiDIESZ01Sr9ubYhxPB0IJ5dUwLUZLii4Cjfw++30uzMsZzgF5DGYR3OwJnLt4Yu71zpQ3cmAvZTv0b8nyavo7gF79OpmBSJMlb2M2936s6gFhw7YRd3VWaIhUZInAm3p/4NYu04qSJ4fnYqLFbNZJoXxbrD8nkj2Prd6L6Ek2Da1DCvmxo1Kl4WTAhYVP4UyhTR9sqQxmTHH7sdiXW8gdvK6orme0ZwzuNuk0/bi40ySv1XagP2OkWfUJBj85MFx6JfhkRjpkD8mcV/MTzEoq//tas4jcxXiUeNfPEO9wvK+rliAUTurpOAL1BE6oUeRqBdpis9C2RmndaX73FMLR29guVB++viQ1kVvEGoHGJWFyz4KwjDtXO029u/lwpU0TnWiPniFueSt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:16:35PM -0500, Liam R. Howlett (Google) wrote:
> lock_vma_under_rcu() set up a local MA_STATE and called mas_walk() even
> though it only needs the VMA pointer.  Use vma_lookup() so it takes the
> lighter mtree_load() path without maintaining a maple state.
>
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

Happy holidays! And LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/mmap_lock.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index cadd85b304eaa..f989c5aa49dd2 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -322,14 +322,13 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  					  unsigned long address)
>  {
> -	MA_STATE(mas, &mm->mm_mt, address, address);
>  	struct vm_area_struct *vma;
>
>  	if (!IS_ENABLED(CONFIG_MMU))
>  		return NULL;
>  retry:
>  	rcu_read_lock();
> -	vma = mas_walk(&mas);
> +	vma = vma_lookup(mm, address);
>  	if (!vma) {
>  		rcu_read_unlock();
>  		goto inval;
> @@ -341,7 +340,6 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  		if (PTR_ERR(vma) == -EAGAIN) {
>  			count_vm_vma_lock_event(VMA_LOCK_MISS);
>  			/* The area was replaced with another one */
> -			mas_set(&mas, address);
>  			goto retry;
>  		}
>
> --
> 2.47.3
>

--
Cheers, Lorenzo

