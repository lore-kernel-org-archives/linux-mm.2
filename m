Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39F97606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 10:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvGzpg+V
Received: by kanga.kvack.org (Postfix)
	id 2C3B86B00EF; Thu, 24 Dec 2026 05:00:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29ABD6B05B0; Thu, 24 Dec 2026 05:00:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B0A86B05B2; Thu, 24 Dec 2026 05:00:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AA9D96B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 05:00:39 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1F0511C3E80
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:00:39 +0000 (UTC)
X-FDA: 85578432198.27.77B06FA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6A5471C0013
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:00:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YvGzpg+V;
	spf=pass (imf21.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798106437;
	b=jpXA1LcF1f6UToDuFyJpt5/HON+b60GGWfR9bC1e7pNlX4eedlZ+WmbcHHvNCZ4fnJhWFT
	gTKhsY1NHJUdeSXeCSqswQtiw8MM10komdoCW97OEC0nEEyzB0bVXLRzuxM4qwvMoWc/aA
	QZaYpwOawev6mAJCtkEx1zLQ5XaHXc0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798106437;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8fyOEZ9teaDOqxGKgNrqLadvyE5gE7741Jht0aTiCXU=;
	b=02dIV0II4BzxiDQLopRb68mRw92Tq10U0OKDP/Xe9kO+Ge3UADYCK4I0DtM5nwmxcYQvE0
	6iZx3szhdaWoq8sXfIj2/jRHo2xWOZMILejasnn2eY19WcBF/AbWQWIvcPZgmB5H1FLM3T
	sF4ffRiyMclTh9UtI1Dd2jP8c50X9YY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YvGzpg+V;
	spf=pass (imf21.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BD02943FCC;
	Thu, 24 Dec 2026 10:00:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45DF1F000D9;
	Thu, 24 Dec 2026 10:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106435;
	bh=8fyOEZ9teaDOqxGKgNrqLadvyE5gE7741Jht0aTiCXU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=YvGzpg+VH4WTRRoOtCNlsQY0inpzGeBnPDahYifvtAGEDhD/pNU4vu1YO5syuyYOX
	 Sg3Rda2iEpO3VvzDgZNS7PRq+F8wqv7/9s2PJRCnNunMtWum0iM4XEfT5yVam8Z6KN
	 CkduP+KJcvenZ/CsKbQf1TmSEl/nJw4n6BIPNL52jxpwsOfBjf5aqiwgx3nqcK6SkK
	 00UdcrFlB8g3iisVaYvAeZlFiZ/zq50fJlRgFeN1YR02WcveN/ItjrozEtE3ZJxvHo
	 +u45WViZQAzfj3ccD7KTYN0K1ADtNkvg8wsr+wytko7cMQIB4YlcY10+vEqhdXmvbS
	 SWvJiaaAR5rqg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the
 CoCo sharing granule
In-Reply-To: <b02e82b2-24aa-42a4-8491-a35e7975b115@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org> <yq5ald5pk82x.fsf@kernel.org>
 <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
 <yq5a1p7gjsga.fsf@kernel.org>
 <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
 <yq5ajykz3wzg.fsf@kernel.org>
 <b02e82b2-24aa-42a4-8491-a35e7975b115@amd.com>
Date: Thu, 24 Dec 2026 15:30:21 +0530
Message-ID: <yq5abj6b3sne.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6A5471C0013
X-Rspam-User:
X-Stat-Signature: u4zy7af6o5zatywmibt9m4bjy81dhfda
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798106437-281461
X-HE-Meta: U2FsdGVkX18ExrfGX5EJpqjzPcTy90LWsxLWCu3nZ8a0IRGwyaTNeucIWY4sjgER9xWIWzdgMNXbxfuvd9H2esDiwe4SFd6GCPsmRz6lrnRLDJJk4S/tFauyamGrRIEyLxwCkwqQqwbsNa6w3RYguDg2z0/o90mq8m93Eq23REumlPntstd3KGyLlFWwFz39wYpmuqLhDqyDvU3sblyYvbv4v0I1Maw2T+E43nuCJ6rkoKk+wJsyPR39q0qcXwtpIWxvUetWAnCrHUpESFCOsc7JphSnGJRr7o57DguQQ6BS3QbXhFnlkiJeUojJLLZhmEyAIkCi+d3GhL/pofivlRqqB2YVbN6RXAyTGINAzvQ3WxUylgXjrDDjrFmJdhxnJ8hK3xYspzhGb/RgmtAPABlc6vc5mPUbAHFs8QY3umxy44fA5hQLTnqsVd5eMZOIDNYv0eXzZcbbQIu5QQnyy76SeeLBKZx5Oq/yqdPTY3zeqEKcKZu190pzWeo8yZO/O6i5WAdtEv+Ex5ifPs43+au2li0GWrw1tTMjIHfrqYCzG/mPoJShxFOIsD9iTbs2oEvBjfRZdnr46iu9HKcMakMbV7hE+8gjiGG0qWsoUejYFjqpZvn5qi6xyDoaF7zevovCPrwingwUBN7BNuJFTBSV7UZU8GgqgBAv9g1tub2Ulg9CS0Lop4+OjFm8z+ZTmp2Xzj00Jf+tdzEP1vE49Lm/MIHlmS62qyqcq2SqKg0etS7hI9VjE6tzF0tspptjOCU/k3fW0CJQhh7tEV2iRpnGGx1EQ5w8KF2pZGbBKJ0C6osgaP0D6QgEUKriD3g+C5Af6RSmNgpZcdUt1rbtFUhQ8DMTttky+/lATQEBAPqrRV/Smc67FUsnvqgS+smPiyb9lQp9VelmWdyYmVBbFQh53UU8ZJAFgS16Oc9Gfve1S8n4XfeMEkKsJC4HwOgdutrjlz3xx0usnUaYozd
 Sio+4bZA
 zOe71i1A3WaHb3WR44EycFuL7aueurCJhhYyNc5NlLOMF4B7ig5iA2Id5wtKchsTQ0bR7kYSk/D2Y6c6FkVbiF96PZk69Opmlvb+NgFA8TvKUjOFNmc9DlrJOXuQAPpLCzNou853j1uQQDxlUWhLZ9BPV6m90zaa+SdGfYPUejI9UgR8kEsln4y3sCd+jQDtTiDoODKA8CakQFFyfnN6nphNfautOdQDbYT1PSrNNeGhOONRd5NgPWGFf6jwLKe254NgqZr52M87Ggy6CiqesJzgyVsdlHa45C1rOO/pWg/y6Jh8ZsbqH0dZ9UQYvRGcqu4ydjPtGSZ5LLYEO6B6W7n6RfS1eLRcPbzCR56N1uBN27E/hLWgFLtZ2l9+dP+RukEV8NR/FZ5jbpu5eUwhse1F8xPZdmpZnUemr1j7MGeWiQsAamjJsO0c2ytROrJCmbhtUFjwWGP2pOnYjJXYMySTfPMG+Ux6qy66gT1GKaAUHiq4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 24/12/26 19:26, Aneesh Kumar K.V wrote:
>> Alexey Kardashevskiy <aik@amd.com> writes:
>> 
>>> On 17/12/26 18:07, Aneesh Kumar K.V wrote:
>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>
>>>>> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>>>>>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>>>>>>
>>>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>>>
>>>>>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>>>>
>>>>    [ ... 141 lines skipped ... ]
>>>>
>>>>>
>>>>> Back to my patch, I thought since we say "SWIOTLB is always shared",
>>>>> enforcing it right away would be easier to follow.
>>>>>
>>>>
>>>> We currently use shared SWIOTLB memory in CoCo guests, but we track that
>>>> explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
>>>> follow that field rather than assume that every SWIOTLB allocation is
>>>> shared.
>>>
>>> sure but returning modified attrs from an allocator is just weird imho
>>> - the caller asked one thing and got something else. thanks,
>>>
>> 
>> Another option is to reject allocations from a decrypted swiotlb pool
>> when the device's allocation request requires private memory, instead of
>> changing the requested attributes to match the pool.
>> 
>> The pool's cc_shared state would then have to match the allocation
>> request; otherwise, the allocation would fail. We do this already.
>> 
>> struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
>> ...
>> 	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
>> 		return NULL;
>
> That's worse. I am doing only semi-legit thing:
>
> ===
> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 53119065ab630..fb1898cdd9c12 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c
> @@ -506,6 +506,7 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>                  return;
>
>          io_tlb_default_mem.force_bounce = swiotlb_force_bounce;
> +       io_tlb_default_mem.for_alloc = true;
> ===
>
> it is not so unimaginable config...

I don't follow you here. If we want to allow an allocation request
without __DMA_ATTR_ALLOC_CC_SHARED to use a shared SWIOTLB pool, we need
to account for the returned memory being shared when constructing the
DMA address and CPU mappings.

My patch updates the local allocation attributes to reflect that.
Otherwise, we need to reject the allocation. I am not sure what other
option you are suggesting.

-aneesh

