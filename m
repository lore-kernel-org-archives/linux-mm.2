Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BE2B606A336
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CamtXkD3
Received: by kanga.kvack.org (Postfix)
	id 0EB806B05B6; Wed,  9 Dec 2026 09:07:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C2B86B05B7; Wed,  9 Dec 2026 09:07:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1BF86B05B8; Wed,  9 Dec 2026 09:07:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CE5E16B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:07:40 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BED561203E6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:07:39 +0000 (UTC)
X-FDA: 85524622638.01.4047F77
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 01A4040003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:07:37 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CamtXkD3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796825258;
	b=vmu43KRUw/8stvrkq+CTK/cS+9faMX8h/DfqPilrgTpWoO50Q6IEC2B/9DEycGVLAqb1Xs
	da7dhryhSvp91GAOkrtxWN6IJyVEKynW/1bnL6qg6+YMLJamiLtQ+12GZmZsrq2Ns0aiUp
	3a3Gds0ThwMawRn7vkKfsSL3VvLEEIQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796825258;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XtPGzmhmBKfkNEbrB1FpgxkRRJGudbWEL14RTYqKvbw=;
	b=sCWKUav8ufX+kKL+VE00M0nMocw1MIGURE6w1O7kE8Jcbn2ySEaoPQD+RJh2TgcAnZFFtZ
	fcwZNAUhaXbNcLTBc0xmoU3BBc36xgMJUxyIiZX3fo7ZBbeP7ME/MSokWKdBwo3MPZ4P72
	cL/tTPb9MdTwv7H4Tcbv3dvUZginBUw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CamtXkD3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6DD5D623F9;
	Wed,  9 Dec 2026 14:07:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C83B1F00A14;
	Wed,  9 Dec 2026 14:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825257;
	bh=XtPGzmhmBKfkNEbrB1FpgxkRRJGudbWEL14RTYqKvbw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CamtXkD3pWIOxCiu3B4chhMMUavRrq80ycJyAMtIELqaYmUMBMXRqNfWHwg6eH+W+
	 TaJRKym0yUx4NHaeOc00U3Nfvr3pXZQglgtochkyOyrsxQ58N9+WUeO0H+PGffCiJe
	 s/RDD5QRrHBG/nXSz9nwa+QBw2+bpeksFVNqCO5Zln++/CbmCcjqWIQHa+3OW2/20F
	 hclU5nedfGTPkLpakoyG5taM9ZcvXYUawWGvjmGxee7zUsPsk6wwQ9wYH7HPVQk02w
	 08P2ADX9+9JFz2gVXWZJnBGhhYEqIR3DhgAomDGfysYTHDRW2eCuJTvehsP2ezUMW1
	 bpDXxdPMbT7gA==
Message-ID: <1c9debae-eb08-40d1-8201-c605feb86ac6@kernel.org>
Date: Wed, 9 Dec 2026 15:07:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 4/4] mm, hugetlb: prevent allocating hugetlb_cma folio
 when pinning
To: Muchun Song <muchun.song@linux.dev>
Cc: Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>,
 Oscar Salvador <osalvador@suse.de>, Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif
 <usamaarif642@gmail.com>, "Harry Yoo (Meta)" <harry@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Qi Zheng <qi.zheng@linux.dev>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
 <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: kney8jgzfc1ff39x6rmauy8qyrsapq9a
X-Rspamd-Queue-Id: 01A4040003
X-HE-Tag: 1796825257-269926
X-HE-Meta: U2FsdGVkX18rk9OerG1IeN2EzVivJZ6hpGAhrZ5fYGA434gI8yMyIVNP7ApJmfylCYPr7IM9Al6C2dF2xVH3PITdNTjSJiB9VG2Np/5DL82YcggMKRj+VFVgZqUZ2Iv1ko0QXGOcLznmwAvx05WcH3MSvWmwv3mv4wQgOzt96NRfd54U1dVFpIuTV1UE/9jHUCYuWTlBEzYwmlFjIcpY+BDDPmaGupWmkS2q7BdHdl6olT/xGYDI8xp5tr3gs+g2OHjqebEv9I2M9DirILKoDAhZ/ziMRsbjiRLLVGl/0TcXq3yjs49m8z9dnSMV0eVvxKYey8tJMfMZ4RoAIV6yp2piq24kKv9iU5LrtVHxwdSzxXS1B4Idn0Qr+YLccZPV8PRB/qSFSZphN/VobCGChu1/5y/C4GmVjo+4cMyoiFQWHn5vcl6NvRhQ8jGT+Zm0ph/VjKIIXF0nACUNW0C9qJzV+j1b3ZBjB4aWI4v2XaBfKjmW3NQswQpBtUTvDt3WqGjRzhl2YenM/bQsPZjWeMM2ZRJHmq4wWQE6X5oIVjkjg3+60sDeM6Y7nYpkc3vzCrk+8HQsTS0sJfrFOjG7X9+D98Do9IEVwkiUkGmH+NoCiPu+IdnWmkWxM5KoQeWvMB0wCp6gW7I7PWVOsrM42leTU5iGVcvofeynKApYOifZOXkWfriMJYpt5VZfxCnkExnSBKSoHXMWvGyzuj+1NIdx0GKGkMD0G0YaTUKXkR7F3G3fEGaait5+Z4Gr9tYfGmwAyltX45coEq0rUa/pA8MB7KTFpKGExbh2qrXiRSRste+v+DYJeU+w0KKM9CE/wx+A9H6in4pwAlWmHBAioa10JMQ5IPubcTt5G3JNfd/1NagtNB1PAO9MJyRe6hwRCTqkDZ+OKrSAsSXoxey4YTaLlLut3hXIPBeA0khVQhKZjq53bv2i3YEkUFz6y0Zd2y6b8gDJP/meLa6OuqJ
 hAdIgXMF
 Z78P1RyFzy/x3TtpZ9UDkCt1TDhFmGHkWgY/a4nNuje/zszIqr3bTTGJeidJCbLHJo5AQbtCpKeSCVgAK3aJdpN9DuNA9OoDztFX8T2Je77cOM+45vS3lsziWba9BT7DphyrTkHPU2RkVGnQvBSWgIAfdZYkKjzzybafBxbImvnuFTXZPokQ9lgJdlYbkTQgRzn84DXf/bXyFTYBwMg+jVqynBV95uju7Mi4VzxQLUeFULJUhUqTwi1gMa7vIpoZt4iU86kxnt5PirS3LL4YgSN1mlCLcHIxF91fAeN/TrfCx9Am2rsg/1jGwVUeqyM+M9GII8ls+Yepa8hoYkxaFcG/yhOdOn6eX8ojh5Z5oAXLNZXftiYcOt06LXc/lL7MPPsDBJhQ5pLRCa2xqs/S+sLs6h9/tW7AHs7OjnfE9P+1dzWMKND1lVNCaPCGCZLisw2paHB9d0aIbHCvipk/fcGeuChrchlr3rLI4uhXaP+/Dm+6Iu5qHDlIoDIlLuXQYgZQ+gmW6qd93TWbL5cEsjMUMJfNzsIERU0O/lfpmxDtGfwuCNgbGmUWXpYiws+WH1WSc0Ztwcort/M3zLGemLwFOMz1ud5shsp3Fx+MexKkMXYHPrNjk7D3A/+oO/saKRqcS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 07:40, Muchun Song wrote:
> 
> 
>> On Dec 9, 2026, at 02:12, Vlastimil Babka (SUSE) <vbabka@kernel.org> wrote:
>> 
>> A local LLM review of the fix for [1] flagged that with hugetlb_cma we
>> can also allocate a folio using hugetlb_cma_alloc_frozen_folio() when
>> pinning, but these folios are not pinnable.
> 
> Hi Vlastimil,
> 
> Actually, folios allocated from hugetlb_cma are pinnable, while those
> allocated from other cma regions (or MOVABLE zones) are not pinnable.

Ah looks like that's in linux-next since
https://lore.kernel.org/all/818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com/

Thanks, I did the review on top of page_alloc/for-next only and missed this.

>> 
>> Fix this by checking PF_MEMALLOC_PIN. If the fallback to non-CMA range
>> succeeds, the pin also succeeds instead of a previous -ENOMEM.
>> 
>> This however doesn't address the case when the folio was already mapped,
>> so the pin will still fail in these cases.
>> 
>> There is also a user visible effect where pins can now fail with
>> -EFAULT instead of -ENOMEM, when a non-CMA range can't be allocated or
>> hugetlb_cma_only is set.
>> 
>> Furthermore, in hugetlb_wp(), when the owner of a MAP_PRIVATE mapping
>> fails to allocate for COW, it calls unmap_ref_private() to unmap the
>> folio from child processes and then retries. The comment there notes
>> that a child may be killed if it later faults.
>> 
>> Before the patch, a pin-triggered COW in the owner allocated a CMA
>> folio, so that path was not taken. With the patch, when the allocation
>> fails, the children lose their mapping and the owner reuses the
>> original folio. The pin then succeeds only if that folio is itself
>> pinnable.
>> 
>> [1] https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
>> 
>> Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic hugepages")
>> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
>> ---
>> mm/hugetlb.c | 9 ++++++---
>> 1 file changed, 6 insertions(+), 3 deletions(-)
>> 
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index da5d04edf7c1..664bacc41d59 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
>> @@ -1364,9 +1364,12 @@ static struct folio *alloc_gigantic_frozen_folio(int order, gfp_t gfp_mask,
>> {
>> 	struct folio *folio;
>> 
>> -	folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
> 
> So the problem is in alloc_contig_frozen_pages_noprof not hugetlb_cma_alloc_frozen_folio.
> We should fix alloc_contig_frozen_pages_noprof. Something like:
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6..589ec20791a7 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -7614,6 +7614,8 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
>         bool skip_hugetlb = true;
>         bool skipped_hugetlb = false;
> 
> +       gfp_mask = current_gfp_context(gfp_mask);
> +
>  retry:
>         zonelist = node_zonelist(nid, gfp_mask);
>         zonelist_cookie = zonelist_iter_begin();
> 
> Muchun,
> Thanks.
> 
>> -	if (folio)
>> -		return folio;
>> +	/* CMA folios are not longterm pinnable */
>> +	if (!(current->flags & PF_MEMALLOC_PIN)) {
>> +		folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
>> +		if (folio)
>> +			return folio;
>> +	}
>> 
>> 	if (hugetlb_cma_exclusive_alloc())
>> 		return NULL;
>> 
>> -- 
>> 2.56.1
>> 
> 


