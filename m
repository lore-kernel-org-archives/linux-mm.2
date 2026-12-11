Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C7EC606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwfUFFy2
Received: by kanga.kvack.org (Postfix)
	id 9979A6B05B0; Fri, 11 Dec 2026 13:09:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 948A26B05B2; Fri, 11 Dec 2026 13:09:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 836DA6B05B3; Fri, 11 Dec 2026 13:09:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 53DE56B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:09:22 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D2661160B0F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:09:21 +0000 (UTC)
X-FDA: 85532489322.13.D2AE1AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id CA2B34000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:09:19 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NwfUFFy2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797012560;
	b=ybsEhz8O2nrGsSeRGycwyahlr1e13oBJrMIeOM2tbb/qLpgQA/qyhiX8d46JNQP29Snw3q
	4pNB/VQf0gSo43z/gF5cyeYGt/6LLsftvNq0HIJ4UP7KHqGNYwS4eYBUnLe1xb9Tbg314M
	5pAgBdO6gLKBnhOC0ItSOl7JA9GY9f4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797012560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WQad3TlVRh9n5k+iUers1HJmzGjgIII28WaBqtf66oI=;
	b=0Uq4sq9LhYtbCiA9ssFogHm63TrvZncVjHhG26atfUURGiq/XFApr8FlgGEK8UmC3PviCu
	uxibA093kLC42VH4FDCF/40xUDQkVKRE5ItaYM1YF3XD1SfZMZ9Wv8hOUJ2d3XgJ067p/L
	JU8N7YZdJAgudNO1bqarq7+OAkuRimw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NwfUFFy2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 02DC043A19;
	Fri, 11 Dec 2026 18:09:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FBCD1F01563;
	Fri, 11 Dec 2026 18:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012558;
	bh=WQad3TlVRh9n5k+iUers1HJmzGjgIII28WaBqtf66oI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NwfUFFy2jFC+ncBdZSj7wv6C/GynasAhsvt4KPx0EeMjOk5T1gm4Cr7QnoxHll1o5
	 HCT7YnQZ3Hb3xumO1P9kfTMmjRAb3F3+lTzR1TeG2F5i/2NOXeGpLRzkgEF2bGA0eX
	 KOt9r1zksfYvE++w6sooa02b5NJi5Ubju8dfHmct5FHWly6KktTmueqk8zn4QU2TRr
	 uIuU2tfMBinQ/jBm9rHhKpu1VO1K9GXjRw+FuGajJE18j/tEPZ1lfiUAZ7KrLu1pMb
	 vl35JmLmJ+oKombEwYgVe4gutN2pOyIBmffY6SBbuBbcqaKVPnr/EQg3tSctdB3x4H
	 vW2obdk/DO/vQ==
Message-ID: <f522d178-9d89-457c-961b-21c021c4e5bc@kernel.org>
Date: Fri, 11 Dec 2026 19:09:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
Content-Language: en-US
To: "Harry Yoo (Meta)" <harry@kernel.org>, kernel-team@meta.com
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>, stable@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>,
 Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: CA2B34000A
X-Stat-Signature: f9pgny56zjuondojrqsj7iubmruqhc5p
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797012559-436422
X-HE-Meta: U2FsdGVkX18YHcrO2paL1VyblqQzfBGUI4HSbh1cr92Dr1BKpw6ivDa6pQFNpY+2HiJziszf2ek1bdrTMnZQE4SpObNf3PAG0UtVufVsoxnwwUWCdQRxzWg8+ISHGHQp3GM7VE0/qpxN0HEnT4sJjoN/Sm7kUIHj9q80wmS1dPh3apZef2AtbzmJ9SdWuElCiJc0NpoD0U2OXnlY+lIevquq8OFUBhjNnTO+GOw+pSlYcVMt0e13MmZze5pId+U9pMgtOBEKWOAwYQbT8BcUg5B8SBEGxVtLb8DaeTB2rlfUnz/bBLRIt13xSt/322+Vg72/9YrtK0gu1EX8svxkZQUkc21GkiV0fpDQkEh99r3aGQH9CkOvAdxGiEUQukTIBbxueqN+npE+0OAtykC1kaFBUig/ynqyonKSNpLd0DDBOJLAkTg26oMXdp/sfyipZGOWYdcTZR/VPH2QECSSOKSOr042T3r21NmhKxWOB2EGzGixkfViThr7QOfsyQLcfEW0ognwJXfU904ULLRcoYbWGzwfAHjlIfbBx2b1MD43Cmg/RtksHQrtQR71NR/5zQHBsCh+SKqqIBs8zStRwIinn8b4BxYoMKZZijOHnJ/cvaaHmiwX2OJzLvFNwfY3TowEnG+RJD9GsYg0peIyqyApwZ3+3m/Lj6zWzSTvjQtvqN1oVi9fw6HQtM00+gT0UF7Gu518e0zbVuPHQVagvC17LSaaxUZp2DP8WFrW4P3QZLmX3BjPm7DBXmskFBsUAUVypb31+vw8UjcwVHgC0DKiIWQzf9jEEzG5W2QnjI3//yhW/5XWgGXpgNUs3KS6sJiUAdSQJ++kk+M06lFzPdgIyeNnIl+RkWh3vJ2LVjbuIAyujsJ3GYxx+YWxPMNVbFt/ZmLGBMSsO/Cm+woZlmJcaqgFOe6AKE8x6hl6xQzPRuokfWFarjcj0xAJpOdndMFjNWoj22zqp2NdmR8
 lMSJbkou
 UU+Qjn1yryAQcx0zLM3U/hLmcAN/gBMP1gUqGFeDMIOgLkobAjTvNlGUzkVBPHVA9qMVw8q097zAsFZ22U880RFfP/4hAst7pM4pusTOpteIUO3MEMMRCrCQcYTjKmhVU6jUzA5C1OK/LrI/uh0hZPUBFMuNeSE9WxwbLxqMTXGEOCsVMMi0MLR8W2vn9LbX65unhlaE0yYcJ88wqjSPEJGoN+F7ubsC2t1OwPFZx762dAqLHLREvQDKCPyTVgChLjC9WbB57qeM4Z8qK/xL0c/HJmPOM90+EVAk8i6MugeLVE251aOcAJtU3mnVlZvRUOndW304B7X03BDLr1EHvMb0YSOpmKKec6U+xgF7Du98I5EzHOGY2Qo2HDdJN45/wslSHlAe8ZHcOgzpVs9L7C8HbMoODwp4y/rrdxHge49bM7DjIbGqKnpZpySHOc8lrCbB8HURQtV6YQIri35/ICzRIZXgfW1eTg9K89k5viPtKJ2VnCSWG4vCggsNxiVH6c5Yuc/SjEZ3P2WgBYdjW2CNOY6BbCZy7DE9WMQkScat8VDkOTipnYENNC6OHRdC2XfklNQVxqQqLs3qsgxV1MJ9uQoAiMiXrib84BSdR3xUqxQLZ13XLP1JlceLpUBtY0Ep4kEsfWbBmMTMISe7lYDBBgtoi+ZWUr1Q19DoafxsyMMJDT7hIGLeJEoVUuio6wYMCtCtNBL3Oq4z/BfxisAgNTQXFYHq3gPuU/JyOAQgd3e8i9exQRA9Rt1CpI8UNJGtUPRkRGMyErroPsdX5qwa1q0R50drq/zS0yvz+0oNP8Xo/QfhyqG4TZ47VbIki6OejXts3MJdMNoTA1mYGu/VAPQfovD/sn9/Qyp3fA2lw8IjrtbaJcSj2HoIbsgiTcGolYnCsC4Nwjp8oUPUw8Cp/Xyfh/5RwzUluTPtZwpnsExP6cmwLfxXwOA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 18:03, Harry Yoo (Meta) wrote:
> From: Sang-Heon Jeon <ekffu200098@gmail.com>
> 
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> So copy only the requested size instead, like krealloc() already does.
> 
> Cc: stable@vger.kernel.org
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
> [ harry: use page_size() instead of ksize() for large kmalloc. ]
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

> ---
> Changes in v2:
> - use page_size() instead of ksize() for large kmalloc.
> - Link to v1: https://patch.msgid.link/20261201165256.1286791-4-ekffu200098@gmail.com
> 
> To: Vlastimil Babka <vbabka@kernel.org>
> To: Harry Yoo <harry@kernel.org>
> To: Sang-Heon Jeon <ekffu200098@gmail.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: Hao Li <hao.li@linux.dev>
> To: Christoph Lameter <cl@gentwo.org>
> To: David Rientjes <rientjes@google.com>
> To: Roman Gushchin <roman.gushchin@linux.dev>
> To: Michal Hocko <mhocko@suse.com>
> To: Danilo Krummrich <dakr@kernel.org>
> Cc: kernel-team@meta.com
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  mm/slub.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index d4a5985e8356..e27a3f00a295 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
>  		if (!n)
>  			return NULL;
>  
> -		if (p) {
> +		if (!ZERO_OR_NULL_PTR(p)) {
> +			struct page *page = virt_to_page(p);
> +			struct slab *slab = virt_to_slab(p);
> +			size_t old_size;
> +
> +			if (!slab)
> +				old_size = page_size(page);
> +			else
> +				old_size = get_orig_size(slab->slab_cache, (void *)p);
> +
>  			/* We already know that `p` is not a vmalloc address. */
>  			kasan_disable_current();
> -			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> +			memcpy(n, kasan_reset_tag(p), min(size, old_size));
>  			kasan_enable_current();
>  
>  			kfree(p);
> 
> ---
> base-commit: 4eee01b1742414277e0b4ff1049f2402bdddfd54
> change-id: 20261211-krealloc-fix-f41f4f290c0f
> 
> Best regards,
> --  
> Cheers,
> Harry / Hyeonggon
> 


