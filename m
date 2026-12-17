Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3608F606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngsv71pJ
Received: by kanga.kvack.org (Postfix)
	id 3D3AB6B05B2; Thu, 17 Dec 2026 04:33:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AB2D6B05B3; Thu, 17 Dec 2026 04:33:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29AF46B05B4; Thu, 17 Dec 2026 04:33:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0995E6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:33:46 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 851FE80269
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:33:46 +0000 (UTC)
X-FDA: 85552962852.30.F515BC7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id C8803120005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:33:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ngsv71pJ;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797500024;
	b=SdJC6UlOv+HsWqe4Re1GBQ0g49HWto2Nch19XgLqX/gZg1otUPYI7aMQZHoenxGDPrvK8x
	mXt2f7PfHnH5b/QNurHBiC3kXOyX9wKp14bQpSufcyAuDsJqStIS7XP0Oaursr/TwaMjKI
	EusShbrg69P2KYLgQpS9K/Hfyo6QwSU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797500024;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XolXQiUowH4LijAMoq+GXYGfXi4naLkzbXI3+1cGb4c=;
	b=DDuPn8U3ia5qEMqr4e7TPUVs3J7Crd0Z0RVMKf0AVHvF64vziLXSt/UmP4f/GXJAJcAPvU
	+70EOmZ9R3llh2/9VPnVrr8mw07fpbTE3NEGsa/lv47L7jYXMA/7v1EjWF3C0GC3z2pDAC
	7O0WrWTKs0yeh+oQ7h+jx5p1x7H/KNE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ngsv71pJ;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DCCFD612B9;
	Thu, 17 Dec 2026 09:33:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A092C1F00936;
	Thu, 17 Dec 2026 09:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500023;
	bh=XolXQiUowH4LijAMoq+GXYGfXi4naLkzbXI3+1cGb4c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ngsv71pJxjjcy/8nzfObDu9kdpfXCxiCnBcWLFnAZz29FTrmR1WnrDQ9/s0A5jn6h
	 HBD9/33zAtqzgFP2fmnT4+ohUFP8FCvv9I3PCgWXaoyCakyFr7D9/iDceL1IzXkoO9
	 26r46qLBJH+YR/7lf3UGWNQ1Fhl3G7rF1zkakzldX9vx8NL05LYb8J5jqWMmeF6Lkb
	 1J18yXc3JyEMlJQTsMMTUMjuriYcMkGT1SeTxuRwYudl4TGE4q54IFRfXCJdYUIT6E
	 WNp2Ru87nBJObg+0RORbUZAMz3ZkB52QzrJ8Ugo2zSP8ORQmhfr0bYn+F93JT5p2N+
	 2KKlnn6+/P2mg==
Message-ID: <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org>
Date: Thu, 17 Dec 2026 10:33:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
To: Hongfu Li <hongfu.li@linux.dev>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie
 <airlied@redhat.com>, Ackerley Tng <ackerleytng@google.com>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, iommu@lists.linux.dev, linux-mm@kvack.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
 <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C8803120005
X-Rspam-User:
X-Stat-Signature: jb7nn3riwq7xza137d6i8g3d4y91rdjp
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797500024-535062
X-HE-Meta: U2FsdGVkX19oRIBDckZoCYYXxL5NcPNqMCfRMNkyLumRvlCSSHdnHbcWAGs1EUlqvKRALt4Qd6yEI2YodvFYej7nZKrboEIaYR9JaXIE40DjQ8ahoU56pBIoXeTBeleNZLb1m4yDBFKePHX85kQlrUPIUhFBLaX6cfsaPTXq2y7osFba1uhk3b9JYRj6xLMFSGwHFFCyg36IljExNPN6MHRv2CvEyX/T4GxY6tyGN1WaQO/oNUw517eelT/MquUT0y87zTly/4QVG+4jhyBRtUKWd2QxflkG1EJTtrDoIp5qFmdbx+5Tqom1G20pDFLs+dkDnyhcIDEsPFcJJglqMUluY3LJgc6dOuqCxRubCX7Qr3PDQRrAJGjErIwo5S7fK7ExSYOk/iVBqqYk+7cGKgL7aqoWWfibi5EuOqTnE2DenrejjpPaAtMs4OjiWtrc4QLkQF3Ak0bFL2qlYfr+E3ZJd4/IsQDLzJCCKHWjLZfA5Q3vopPwWJTiLvbgp5SMOndKrjPsN04bOJEfSn2J7B5odYdRYggJcfohAd4YZz1opIQZBa7xvfw1LFfcgBJLXZta0p2pTBwCpGouCbnUDqjlr/vewVhTn49Sq4xJnq2q7ANmtY75G8BfT5tNlL/Mpo1T/k5mG79DPWt2pHdHSz+qyAbHyqNxnmORJuP8x+JHC9f0rcBXj0Q4Eue1bSwBa1S2yA4OUOiKtrYbWHjhtz99TML+t08RXn5q0VQcgqAQAYRRAV839i1GivgB9tnKRu0Cnq8Cfx9Rp9PHuKc3Q1caeX+H2E8Wm7M4LnTHePaeb7dtkzgqRlGK6qcI5BCisPP9WjIt9mK7ezL/eoFR1QQ3X3R7tKVtno7npv9L+XKn3oDOR+T9fV1pbY4fEf94yPGm14TSSTp31wbjYOGQktEnah6ZiDa/M/dN80GEAvgg1e5SascP5Nhl0SdPKHH8a+xmOXiqqeKDDZS6Ksv
 T548Udrb
 9yA5zAQ+Ee1ht6B8y9yfLatjEMRJIrzsYkPU6D0AatKwYJLZRoTFSbfG/TZIlY2cRW+4J6dcp7uB6H9xvkG8+nc/kwuxesP8WdRCm5ila2I5o78e1NMYfqfdNNBuL/q/deFHHDEGTgfsCEkHvBMYMrb+dWwywP4c/qJseI9oREI0Z+OcCZcKXwV0htkn6rrrSMDexlrGi0T2YQkQGI63LhZG2RxaLNiENhpZnVN9kASZeZRzibwAf34eGJyL+ggvKXFkwwdoJQkFcfUMP5zudRuSmUSBbtJi0/nJSSZqWndn/Io5rdXYaupOY9v+h/JS6O9SbdaPnKdTXWbtjx6El/tcnMEiD4/t43jcw0PGEILUpvx6KGW0McTbjtXY6Er6xpxHRVjy8HbLsr8FQHk6bkMFH/S9EqXoPHElLDCUaU+cZngvVKvt5fKHkFt67w/BNRe4chxkCFuAR8yXv4sQm8pDcHLEuGrYhKj5c3HPxvzjNq1UG87vVCkmJU4BsyXxbG1Ct
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 09:36, Hongfu Li wrote:
> 
> 在 12/17/26 16:05, David Hildenbrand (Arm) 写道:
>> On 12/15/26 11:29, Hongfu Li wrote:
>>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>>> IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
>>> devices, such as an mdev, has no such domain, so the first access can come
>>> from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
>>> worker.
>>>
>>> memfd_alloc_folio() then allocates the missing folios, and the hugetlb
>>> reservation and folio charges resolve their target cgroups from
>>> current->mm. For a kernel thread current->mm is NULL, so the memcg charge
>>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
>>> hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
>>> process confined to a hugetlb or memory cgroup can then bypass
>>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>>>
>>> The series makes the folio charges use the mm that owns the mapping:
>> Is that only a hugetlb problem or also an ordinary memfd->shmem problem?
> 
> It is also an ordinary shmem memfd problem. Patch 1 handles the hugetlb
> case, and patch 2 handles the shmem memfd case.

Ah, I missed that piece, thanks.

> 
>> Charging to the owner is just like what we do during ordinary GUP, right?
> 
> Yes, charging to the owner is what ordinary GUP/faults do: when a
> fault or GUP faults in a page for an mm, the charge is resolved from that
> mm (vma->vm_mm / mm->owner), not from the task that triggers it.
> 
> The memfd folios are populated without going through a VMA fault, so the
> series uses the mapping owner's mm recorded in iopt_pages->source_mm:
> patch 1 passes it down for the hugetlb charge, and patch 2 sets the active
> memcg to the memcg of its owner for the shmem charge.

Ok, so the general idea of not charging the caller makes sense to me.

... but passing in an MM to memfd_pin_folios for charging purposes? That looks a
bit odd to me. Why not pass in a memcg?

But I also wonder: shouldn't we have a different mechanism to set/remember who
the memcg of a memfd is?

I have the faint recollection that this was raised before by Ackerley regarding
guest_memfd. Let me CC him if he remembers what I have in mind.

-- 
Cheers,

David

