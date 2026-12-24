Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 394B3606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 08:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abVmyLdL
Received: by kanga.kvack.org (Postfix)
	id D384F6B05B2; Thu, 24 Dec 2026 03:27:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE9346B05B3; Thu, 24 Dec 2026 03:27:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD8A46B05B4; Thu, 24 Dec 2026 03:27:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A08C46B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:27:01 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 06123A8973
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:27:01 +0000 (UTC)
X-FDA: 85578196242.04.636C9C0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 6F2E5180013
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:26:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=abVmyLdL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798100819;
	b=dXHBfjZzT69Cblckn3INTxhaht+m9mGM70uWWlrAeJPBozGvDVXBRG8RRifxmnTL4HEN//
	2luuqvNbpO03ewv/OtrZxCdpDBSf4zIOrp1mCxhCKKQ3YP6eVouwn2BX5GqSdty/z95RPT
	2qWtLtc11zkNr5xJUemlxVq/Hds7Rkc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798100819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=REZidI2LU9Epm3ytDC3IWSZJEfopR6bRB4rDar2Hrk0=;
	b=Ni0yWcJshl758wODjzRCNIVEO+ExTODJ+7tl3OyrvVMh9/NYMmrs4ygEQ1/fcHRJiZnqW3
	suG6TLpkEUYC5SC7NUhDsGETBED/zGXv8qRfMSOYLFIX1XyILLpZjhpCrvUwWNu9U64fQ4
	lHniNqYwg24CeNwplJvyp4mwKqMojIs=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=abVmyLdL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A02F4600ED;
	Thu, 24 Dec 2026 08:26:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96261F000D9;
	Thu, 24 Dec 2026 08:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100818;
	bh=REZidI2LU9Epm3ytDC3IWSZJEfopR6bRB4rDar2Hrk0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=abVmyLdLwBKJHnNfRLuN7KemETvUf99WsPUFjke5EWD2f1pSHXPy7fg+ZYi+oOIaR
	 vUl6z5khUu/zcHnHts9rtIGAgS5sALKhmpxAG+2tC0OUIm3sLDiecquBgbdXhZ+nM1
	 b5Ak8IKYlRykN43kEEsXCfS6E0yPixv1+thqtv6RiG7UYH5Om0vciWRZUouPX5sKr5
	 GXpnyvpV+rWgk0buRnjNYDwFaU7M+ScD24qcf9sbHirN+oOLSz8IEkNDEVp79BjbQD
	 0qvXZTxvuUSLXS82Z2LDBBd8Jam4DGmOuSqhZc5tgBsI/H5WEGgiCAWfLGUNrMDhhY
	 xCfnt4xF+tVsw==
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
In-Reply-To: <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org> <yq5ald5pk82x.fsf@kernel.org>
 <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
 <yq5a1p7gjsga.fsf@kernel.org>
 <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
Date: Thu, 24 Dec 2026 13:56:43 +0530
Message-ID: <yq5ajykz3wzg.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: cyejnr174uuk55t1gdor3rygwwqmeums
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6F2E5180013
X-HE-Tag: 1798100819-8738
X-HE-Meta: U2FsdGVkX18PFe0VnyI51kNbQbKW0DDx5HvMXnX9JeULH24UjHhThBnehp5W3xp3GoBIYer8s2Oui6Y+q+FYSq1Fv9rEzcq5wXXnVUc00/PIyhlzqHgHi/waFGSf2B+y/XQwsRHIvPX6OTJ4DcdWixDGcxKl0vPDPpF8k3VrM60mJqJdv494r4Gy4ThD4BI/SXQD12najYXxflgaRs6Lxj3snqQLgpv70wV9pmPSMYjabuQbPAEBeY56OKZcP+K06J9GEhcDdDP+QTfL/wFOjK8KU/aL0H0bgMF8SW27Irkllma0vqxBSvo341bw4mP1SJhOJUNN/BTEtSMs7xBGyZ4zKFvz1ulviJxQzF+fy9Czx3BihpSVCS95ACgPTMHPPWCJRNxHEqFBtmeiHkvOThs99g3s0M68sssXTYGz/YoOG0cs8EqjkxjYvOzG4mTDAPFFjGtZC2MULy8V0kchw7z87y434bJjO4Z6p5zrMikgq07EKHCV/owYOUBh7udS2CGRf1/is1KK3hERWMUeO/g1s0aPqIIWCl7mN3oYxf94dq/bwcd+CHWZJjND/iCq1aWQep4kMlstQO14itZn1N32GZGsjs1OJfVvFTP9OWAyF7MiEYuJv5DBYEHTHGexK2HdcdFc43lxWCZbu4tLQ3UCXQ/AGEyUaCzToBb29GW+LztlW4vgaKDPcJjgzUTabxr2eu6eJezouC9kN3OU1xNq9gMVQAYxyPfeI6w6hAmYPfXOshkDC9QYS6lkGvyh9yV5bj9PdxM+nmCXRe7SU1g+03jdt2Az8jC9TliQlqYVr0M9M8S1GQftosVO/ZRAobO7Ufwjxo52X9kqc1qO5ReLj3mngofgQR6z7xRNZ32YTbKgeKCXnX8u5mJjJpZDkoOWkcow1JTG+5xz8befUbpmPUmYM8EKpghzURH5kAR5yOy6rArLTrX6zcnRf9fu6TQfLaNFdhGDYvKoGbT
 dvSFSBZe
 CUWNLoUM+CvrLM6hgV9r3DUBm4IKcvaojvm2DrEKAd+cpIjYvwdd/FgqKkhEF+ylKFHiHHVM+nUIdBB/1le10L6DfqWBiW+LmkPKHFesOssLPkla1zavHMIPdNa5UpwIy/5/8eGI06ekBd6vHZNPIjb6Bmxd0NuLOm6aaA4L0J9KlCeSZsQd6gzdGsZdG3P2AG8EbuQuvgh0/8YMjue3j2pDy80ApLSkdPNwceXFJlBay3xK8z3Jojg2cvO/IMlKYGOZlBllpB86sVLtmd1huhbuBNy88/9jwJ3G34amDIYzYYAv393GblP68UG8avak7NVuq9xbU9niHkqHpX43J5OlnHYlNhIHS72lW3V/qtMdXWZOwBDWzDRiYv9bMNXL7D0i4vostILl0uaDDsir5eseZJ4WPp9tM08r4CTnZbvQdjRYxkjow57l3EKxq6UZzST7R2KwFf/GxzeLEJUPA5J3grkAn/ZpIsICEiKqXAY13Khw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 17/12/26 18:07, Aneesh Kumar K.V wrote:
>> Alexey Kardashevskiy <aik@amd.com> writes:
>> 
>>> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>>>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>>>>
>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>
>>>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>> 
>>   [ ... 141 lines skipped ... ]
>> 
>>>
>>> Back to my patch, I thought since we say "SWIOTLB is always shared",
>>> enforcing it right away would be easier to follow.
>>>
>> 
>> We currently use shared SWIOTLB memory in CoCo guests, but we track that
>> explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
>> follow that field rather than assume that every SWIOTLB allocation is
>> shared.
>
> sure but returning modified attrs from an allocator is just weird imho
> - the caller asked one thing and got something else. thanks,
>

Another option is to reject allocations from a decrypted swiotlb pool
when the device's allocation request requires private memory, instead of
changing the requested attributes to match the pool.

The pool's cc_shared state would then have to match the allocation
request; otherwise, the allocation would fail. We do this already.

struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
...
	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
		return NULL;

-aneesh

