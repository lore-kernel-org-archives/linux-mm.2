Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDB3B606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 08:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsaWfFcg
Received: by kanga.kvack.org (Postfix)
	id B800B6B00EF; Thu, 24 Dec 2026 03:39:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B30416B05B0; Thu, 24 Dec 2026 03:39:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A21FB6B05B2; Thu, 24 Dec 2026 03:39:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 77BB16B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:39:10 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EE9CF1606B4
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:39:09 +0000 (UTC)
X-FDA: 85578226818.16.6196141
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 51F4D180012
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:39:08 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QsaWfFcg;
	spf=pass (imf24.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798101548;
	b=KjhpOqRD+2r5gY0Nb79OeWZl5LDGF+42KMHL8TM00SXk76m74euP8P622nMn6FDSDm8xod
	wYU2GV1aMSvXgjh6KhqGs1VdJ04apLyZ7Kp7tmn1tWPJzYBZNQD5nMhryAURfHlj1EESVe
	8q/857HVYG1VPFw69GbWoRKM/i/8wh4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798101548;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kgkf5YMfM1as9R1fRiS+3a4JtuuBI00TDJbI8jjmE0s=;
	b=rlj6UY5t8ckPQMZCoBucQE1CdmjBMnWm2nPVBV8m6FJ1tA3nt0erw8+vVYwcGTGIYST97r
	km9ysvuUVOiWCcwz2udNBkA+j/dZGyOlOBuhOs2nEUSjESqV23Vun6CHqVkB2U3Exk8XJe
	bCRD7OuWvf94sT48QSQqJRs6SJmmhtk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QsaWfFcg;
	spf=pass (imf24.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5122D40B8B;
	Thu, 24 Dec 2026 08:39:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4881F000D9;
	Thu, 24 Dec 2026 08:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101547;
	bh=kgkf5YMfM1as9R1fRiS+3a4JtuuBI00TDJbI8jjmE0s=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=QsaWfFcgYcl5y8187nZUkiVg3t0YM8nen6yPQ5vK9L3LLCeee20Gj5IAXbNCZdtmH
	 dSWAb898vAKa1+2oWKpb0aUZjt4PKNH3uf5cUqjvO1dlT/rPlbUtxKZC2tG39aQ29c
	 +PjowSNePfILCIR8GYO7+I+Evf8pJv4pDXo5c20jQ2R+BH1grL1G7ZZiIPn6G67nkD
	 /SupwUr0k+8QdV9YTrzjoQQ+BsDYXDCueYjTQ31unFSAxGFPLPq7lpjgOxQhsyqOIb
	 i8rNgqfvlypMbScaUS1Ysc7RgIn4EUZk2HAc15/+1YO1Umc1b8bc7Yig0UAsa71t5+
	 vUHbMT0NJv0wA==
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
In-Reply-To: <69043123-0cfb-422f-9452-54e1ab3545b7@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-24-aneesh.kumar@kernel.org>
 <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
 <yq5ah5gdk794.fsf@kernel.org>
 <69043123-0cfb-422f-9452-54e1ab3545b7@amd.com>
Date: Thu, 24 Dec 2026 14:08:52 +0530
Message-ID: <yq5ah5g33wf7.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: skw1cwiqwciszyakn15ue6tb43749a3n
X-Rspam-User:
X-Rspamd-Queue-Id: 51F4D180012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798101548-513002
X-HE-Meta: U2FsdGVkX1+yOme3D++YUPJcca8n3QO51kfXCF3zw4BVpz2cd77P9OXGgAJpL3MTpGYjJ9x+DREZ4VgJQ7rTTUoc3Q7P6XDrEl0dDhi72MWavj74hVb/GMTpnAifBptxkPCDrJYlAe64h8eirlcmaeSKr7BebxCeE4AYrKOyLbwEzRfkNjR70plEkGPSB3j/Hj2WRqK2SimCZszMmd0oQPxp/wxJsGm+m3p0aCgy9ettW9HvIfka1e7XaezTGS4+eDis3slBAQubJgPVE/fsCO/2QEloK2G7WQRQQom2XnlBONslDvFHBGcjjVM5Yv7P7A3noYeanEVho2eToIZMUo84eY/SOY/Wk3Hft1EHfdLR5Hy761RAfEcCYLElurbtdj5JBRaynhpZVLE94GkqHnQgJZ+zFoxJEt2RgbsRoJR41ssl1tdAzkfAE9j6eie8x/0QhUqVUPqfcqLbo4zF+7wrLvmoYHdBSwg//cEJSmTG3T5nXm92EiYIj0kC9EmY0kLJTqBrNU/blXGnmDMtY3KN8W8jCoJgOQvxRGZcbG4Adp77To+2jMN0+liVmdngHB5gIe1Kyu4uhrgt/3Q2VRKtRTtFbOzUhaTPkVWwMrQHAGSJ4M9EztAU9Gugj7Hu8mi/prjj0rOEKew/4WZA8VzcmlVtnVYtMl7mYYPq21ew+BvpTo/+op3QQIGtjylGh0XsfZaXhoq7uHy3Ebd1kd2nEBh95q42Uvko4yd47imMba8pkCpodz3c1rOH+AjIL6eiSh/rouSOk77Z/BC7sgS1gzC7tdUHdPEnfcIi6MBDuiXtrwcfogEX6titpDHdBb16MUbPZa/PSUusFYtL12KiSptMX183kkNd+TZWJkptcB8dWZ5IPveSYAomZHBiZEP5bnb+X4I4L9PAsHhqIY1oegplrzJzC1K99/ovLcO3gHTk9v1Lrz722du4TC3sve0bRwb53YSl2hCgMVV
 UOfwhOtw
 +8DBhc/olPpjwnOUpTiyPBVkHUcASUyHvGkPtITE6RxOC/QhKTxTJu+vHtR2Cg3fv0AF6/3E8x8wUI/d7xhRJXaEn2Pu/bwP4bR69JAcGavPabJg4dhxijsQMHtGf+by+DtUny+EVjsfsSFgLAgkMJcX8YsE5l4VjCTwAtYff6MZlbI3hB2gTuvxXOUzhkPvsvvvnngy4DfkqMk89V/fww5mg5f4rns6FVomvbltItw8hQFNQvJ0gjIgAJuQJTL7I0Ql2Uy9KvK/HXQBMz/Q122s/QC8BnFEJib3LqrnAHJqhKgmD4kgmU6v9SyRkQdT7JyLaouqK5WNm7VTtVc0fPtis+mbLTDt+m0eyrjwbE15wWkhOuaQLrbsPqXfcBCXrI+3q9kgEFoq867RjBuoh5KJ/qp0HZAtQmxBovrVPv41CCB+FLBDmo7CwecegMHu2VlCwYJ8945z0ZC0M/MgTMipRbA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 16/12/26 18:35, Aneesh Kumar K.V wrote:
>> Alexey Kardashevskiy <aik@amd.com> writes:
>> 
>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>> 
>>   [ ... 117 lines skipped ... ]
>> 
>>>> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>>>    		swiotlb_adjust_nareas(num_possible_cpus());
>>>>    
>>>>    	nslabs = default_nslabs;
>>>> -	nareas = limit_nareas(default_nareas, nslabs);
>>>> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
>>>> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
>>>> +					     remap)) == NULL) {
>>>>    		if (nslabs <= IO_TLB_MIN_SLABS)
>>>>    			return;
>>>>    		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>>>
>>>
>>> The loop is trying to allocate 2 times fewer memory on every iteration
>>> but swiotlb_memblock_alloc() bumps the nslabs to the granule size if
>>> the requested memory for nslabs is smaller than
>>> cc_shared_granule_size()). Hardly possible in the real life I suppose
>>> (although I am considering making cc_shared_granule_size() return 2MB
>>> on AMD) but confusing, do I miss something?
>>>
>> 
>> 
>> No, you are correct. Once the request becomes smaller than the sharing
>> granule, reducing it further does not necessarily reduce the backing
>> allocation.
>> 
>> In the series, rounding to cc_shared_granule_size() is internal to the
>> allocation APIs. Callers retain their requested sizes and existing
>> fallback policies. After a successful allocation, callers that can use
>> the additional capacity obtain the actual size with
>> cc_shared_alloc_size().
>> 
>> The dma-buf system heap is the other example. alloc_largest_available()
>> tries the existing candidate orders even when rounding produces the same
>> backing size. Those attempts are still useful because the final fallback
>> allows reclaim and does not set __GFP_NORETRY.
>> 
>> Other examples are atomic_pool_expand(), which reduces the requested
>> order, and the SWIOTLB allocation loops, which retain their
>> IO_TLB_MIN_SLABS limits. swiotlb_init_late() also bases remap retries on
>> the requested order rather than the rounded allocation size.
>
>
> May be make IO_TLB_MIN_SLABS = max(IO_TLB_MIN_SLABS, cc_shared_granule_size()) ? thanks,
>

The intent, as mentioned in my earlier reply, is to keep rounding to
cc_shared_granule_size() inside the allocation APIs. Callers retain
their requested sizes and existing fallback policies. After a successful
allocation, callers that can use the additional capacity obtain the
actual size through cc_shared_alloc_size(). Allocating more than the
requested size is an implementation detail;

Using a granule-aware minimum would avoid some repeated attempts, as you
suggest. I would prefer to keep that as a separate optimization rather
than make callers depend on the rounding policy as part of this series.

-aneesh


