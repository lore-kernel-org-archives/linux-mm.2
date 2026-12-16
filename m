Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7580606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 07:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jthAPHOB
Received: by kanga.kvack.org (Postfix)
	id 019E76B00EF; Wed, 16 Dec 2026 02:35:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1B936B05B1; Wed, 16 Dec 2026 02:35:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E321A6B05B3; Wed, 16 Dec 2026 02:35:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 737C56B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:35:56 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 047EB160EEB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:35:55 +0000 (UTC)
X-FDA: 85549037112.09.FD09BC1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4DD77C0007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:35:54 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jthAPHOB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797406554;
	b=kuQbBd35mws+5iLgsTu7+5Qjl7oYD2wjNcn07PhshBYiB0nUZ3rhXZO7SHfcsVMtAV2nGC
	ODN9efZbuEYXVjiDCyvPPzIK5T/eXagR3OK0E8+yz64E33QuNa/huRWQ1mfie02tNnQW/s
	bZH7I7VdW9kuad5OC37ATxeBvCXYMN8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797406554;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ntKXHdzgINh4BGig0FkiJmrCOZ5FBfY0ag3MD1D+JwU=;
	b=d8Op6rXy+VKpSJbVeLwdpxkrAPiT7TgZDvwwt3h0GE7v/4Cl7vNwF54EPTO1NJIjLQRQQr
	bEhem4T3w/ujihTYf225bxeWPFy0bRLmBd1BNgCxi2Mqp4KegrccV6lz1HDnX2KGkGuLxE
	B+58kcNnROV6VYq+6bjWPA93pp5uQGg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jthAPHOB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6741A42D9D;
	Wed, 16 Dec 2026 07:35:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3157D1F00936;
	Wed, 16 Dec 2026 07:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406553;
	bh=ntKXHdzgINh4BGig0FkiJmrCOZ5FBfY0ag3MD1D+JwU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jthAPHOB/EEaMX4R84ygxDHedAEjKrjfKLwddr7Nl0dBovAYwTu0FrP4Hu4oHhVkA
	 jQH53DSnHdMD/twhy9c3mJUOO8ar7Sd79S5sxMv3qOzHMKyPwEfzdNbS9lQKFJyTL3
	 x/CJdZOjrB7EBNrxtN7HXShkwPEz++YfJZnuCqCn2QOetEptNByUeqlXN9TY5pm+LE
	 N+AvR/UZOFbgSYAO6MVKs0M78H+es9RO0B0PFhOnFHsseK+DuA8lLGgfiMcepfnM7I
	 VDoHJfQlzwN5KpoDVq7huCQyQui5xMqGDDmZwNxvKIsvkH8TrMAJRu4sNvioi8EY2U
	 lWk0Z2prVFtow==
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
Subject: Re: [PATCH v11 23/23] swiotlb: Make rounded shared pool capacity
 allocatable
In-Reply-To: <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-24-aneesh.kumar@kernel.org>
 <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
Date: Wed, 16 Dec 2026 13:05:35 +0530
Message-ID: <yq5ah5gdk794.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4DD77C0007
X-Stat-Signature: cs6qhoebty7hxtpd43i5er9d18z3yyia
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797406554-843131
X-HE-Meta: U2FsdGVkX1+/op0C/J38h5kjg2450Q4w83gUYpPgwSL4m5chf4qFLUTMf/lV8w+bctfjKJcrCH0gKEkcI+K/VVHN86Zivd3RaOkJ9lsLbAGsXovSMEDJ5z4s0R2+fS/QucCU+wVRx8DgP2E93nvsElE2fLocVar+BsxnHtEoKzcCRcr/9OKdecDVCNXcjPplZM4AeN0J2nABkF2c6FNnxLKFq0qbt64YgIZ+LTgqMkMuBI4QjHPgdpoScaxTOTbqDTYer5pimJ9c51MrbP0vqJM07ueixqOPCw9uHFKUKWEDstkNu0481fMRvGOgsQw0JsXWu9ylWI8O620IVFYHDQVRKJ/FNvVpKmBchAXTJZNanej2Ts7Y6J/9zxWlhyUtOVLj4mHLZ/gOx3+7VFLUYwjFZM79JLnrcqVmL7yxCLYnZn4gSyJzweJi8AtWVy8bx2n7G7+/xAreAsxZIo9LNvMFYUvY0NMS5CYfYlRYIsfLtXNrmewceZhSpvfVr34sQR5iRnhLuhbXyqoWChZo7/ElR2InkO2T1q5RAjZ5YQX148i2c2OWaThvj62zqq3QhL/t1etkGDvyuHX3WW4dD3C76gMhxnsqA0v5YcqomqbrndyHakLP3ci5tIoFb/v6Z3t5nMsEB6mcll5Mw+nM0irRny+kDhiTkZnqm4FNFTLk7jcQnJiIgk/KWOBR7okf2VE/YjkNuca5geygTI6etSBVPK/v9p6uDQ/QJ6s1eBwT5OEzebY4T+K9+aaMsKqOqlzaL2EvwDNaWMhjWct4aMqDHVFGLwEqfz6UwX0fAqOHq5du100Wm6CZ9IgQXYIEm0KFegQIUmBXpIbXAdkjHE7hWt9myHSDRghgr0PK61Ubzqv8O2bF8UBFSbINrismgjqoSMxo7vB2h4zmnz8XWRD7/K2xN6wpVLuQOymrWAvVTBYR01yliPpBtU4tClWQl7jtOK0Fps97up24WVB
 2B+ZNO6m
 phsdOx4vFiEu6YWiJ1af4rcV/kiLsJdOs7S08fMqg5sRjonmNz1+dQYXaQCtUP2+gLeQpFveShIYLZXK3cVa0QuBAqjhoOtYm7GqpbsHKRJFDZB0BM1pymporGFAI0Ydj5GZO27sUVZo9Ml7BgzwpnV0v+xWlrxnrAsgeBu9k9Cij8n+8qTxVEhdpDdPTF+T8OTlqLnSznWGNAKJjm/IRaI/bryi9uL9coTXjsoA71I9aay+FVbHT/Pkx8hewxeqqMHRonKbnKfZGIIovGBefVuZcuDrx7ubH2EcESbfPlIdjjUhWaNe4SKwx2OzTs8vZRlFuZlCNy0x1YLB0ira7UmJFhejyOj8/qz7ENQrXeKSvTBMKcbWtCcHAdkOKh+VctvpunywNGh0zjnh6vxmZV1n4WJnFXB3DQPA2cYgrE7aG81Z7bFhgv8PIjOHBM8DbaLdD5d6zoPMS9Li9+ZBpZ+YNnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:

 [ ... 117 lines skipped ... ] 

>> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>   		swiotlb_adjust_nareas(num_possible_cpus());
>>   
>>   	nslabs = default_nslabs;
>> -	nareas = limit_nareas(default_nareas, nslabs);
>> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
>> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
>> +					     remap)) == NULL) {
>>   		if (nslabs <= IO_TLB_MIN_SLABS)
>>   			return;
>>   		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>
>
> The loop is trying to allocate 2 times fewer memory on every iteration
> but swiotlb_memblock_alloc() bumps the nslabs to the granule size if
> the requested memory for nslabs is smaller than
> cc_shared_granule_size()). Hardly possible in the real life I suppose
> (although I am considering making cc_shared_granule_size() return 2MB
> on AMD) but confusing, do I miss something?
>


No, you are correct. Once the request becomes smaller than the sharing
granule, reducing it further does not necessarily reduce the backing
allocation.

In the series, rounding to cc_shared_granule_size() is internal to the
allocation APIs. Callers retain their requested sizes and existing
fallback policies. After a successful allocation, callers that can use
the additional capacity obtain the actual size with
cc_shared_alloc_size().

The dma-buf system heap is the other example. alloc_largest_available()
tries the existing candidate orders even when rounding produces the same
backing size. Those attempts are still useful because the final fallback
allows reclaim and does not set __GFP_NORETRY.

Other examples are atomic_pool_expand(), which reduces the requested
order, and the SWIOTLB allocation loops, which retain their
IO_TLB_MIN_SLABS limits. swiotlb_init_late() also bases remap retries on
the requested order rather than the rounded allocation size.

So these loops still make progress through their requested sizes or
allocation policies. However, as you point out, some attempts can
request the same backing size after rounding.

-aneesh

