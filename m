Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20611606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dx4dIAFJ
Received: by kanga.kvack.org (Postfix)
	id AE4126B05D0; Thu, 17 Dec 2026 02:55:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A94606B05D1; Thu, 17 Dec 2026 02:55:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D1BB6B05D2; Thu, 17 Dec 2026 02:55:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7ED5D6B05D0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:55:25 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6FBEC40227
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:55:24 +0000 (UTC)
X-FDA: 85552714968.24.88C9E8C
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2B30710000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:55:21 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Dx4dIAFJ;
	spf=pass (imf05.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.226 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797494122;
	b=S0NYi5GMl31emoxB6yQHVJup/3bqIN3uiUw2Eu6Xx56MAblqxonsxPrYJ85YskL1yzR+MY
	EKwuvDIdZ9ogb+JL/o1nSCkq5/yyeWObS1hIfIz94uGO5nNeDqHMnGezn1JXYWLaU+fh0A
	3N522dA/5rz3HRPo1MC70YmfR2MlnzA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797494122;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sSxn0Qs4MPR4R0AeIagk6i4nYb4cnzNXnxOD/Oujp5c=;
	b=TXusm6LIwyXQSQrSa2zeOfubgGDZS/52Ygo+5bPc+wlZm2r8tlVZ3HPgy5j2TAWILIfYbx
	171qRNPBuKKNQGT3+nooS03svBYnSBgMhGHYa7dQMiENc3vbdwWJcZo0xXZyFCgzM0kFCm
	dGXO2OEPDlGY7Qq+Mr3nSGTbTXGz+3c=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Dx4dIAFJ;
	spf=pass (imf05.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.226 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2m+k4/KVNfqT92Wt8LqVmfjACsV+dFfoFZMdm3ZwI+M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797494120; v=1; x=1798098920;
 b=Dx4dIAFJGL+f8Yt1rS6WwneOV2tKJp7bonuaId3iUmqv57HLiGTeEXpk8MzA7Amnwu6aWaqG
 QWCWcoXuDpznpLCoBTS0bi6vN7UIGEeBa+kga9C4DWqv0hbL/8zXdEV/e3Gt2yS0z4SIseBNN0S
 DPe3ZtWjjReNso0lZ8EJs5p4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 97a9cc899d2b8fd8;
	Thu, 17 Dec 2026 07:55:15 +0000
X-Mizu-Trace-ID: 97a9cc899d2b8fd8
X-Migadu-Flow: FLOW_OUT
Message-ID: <b3f96316-d571-4e17-a5ee-2365d222c135@linux.dev>
Date: Thu, 17 Dec 2026 15:55:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kexec@lists.infradead.org, Hongfu Li <lihongfu@kylinos.cn>,
 media-ci@linuxtv.org
Subject: Re: [PATCH 1/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
To: sashiko-reviews@lists.linux.dev, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie <airlied@redhat.com>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-1-124d43ed4e63@kylinos.cn>
 <sashiko-outbox-272768@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <sashiko-outbox-272768@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2B30710000A
X-Rspam-User:
X-Stat-Signature: hswq17n9jo91af9ihnn4yj399mkfh865
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797494121-495579
X-HE-Meta: U2FsdGVkX1+/dbCOIkDyGWA2ahR+XaK7ziu+znhVHkv7XCuqb0eNjBwxtJGWdg18iLwt0RTMjILE9a08qrUtW9AuJWAOihA0X1G+WB6jB1ixWro8N9MEcFg/BHNKfvZEFoOdIv88U5dL16ULcs/fJHiraDL8b6L4CpvR8G1wTv7rRJTiSGRJFa0BdugkNE28xH0VCvBCedM54BFYpWTln07kdPC7TCwx7kqWHKtuASf4MVXc2AUW93M9c1Sq1MEOKehpbqWTT3iowVb5J8ETaToBiZpHyXmdTo2Tzuwo3v5RmqABU7PUEPB2AGgk9zMVfSyRUTEkp49gVLffJSZVSMqxPYHq8Khm5PCTjvkEW6pJaPIGQm3OcPPtW5hZ0qLNuTJRpnxZvISF54NVimn4RhIpy5NvA64bRT7cH5j+WxFrlu82WjMPO0lZeM3gSxbXl4z2p697DG5z5s8n0olEyy3l1uzFXKH+1GEnbWF7HX6D3T9r5kc9jvLjSKNe1v64ZuDpCjY3YwSDjV+prZUPvdq9Se3zpcmegpfVd9yUdK8qxRCHVIQgMbPyL+GbTVsn5HvfIACd85EP6PcFbz9VwMnBKeoj6iSHFnLjrDWkX0zhMFg8Je5e1pRJuwkXk3b57pntCigCCEl4bIU1UtZObq3DUurf1zxSzrNCb5FlD6zrifI8bILbloFz9M41Tzfh8H8Noi000ZOoPcmx5VEZLv3tMCuwyTQvQDSplzaSTbwezh3/cQ1K/+7lbTXd1vBp/TeK/vnKOepxuPsuoCCNDaxd8odvger+j7otwT5JqBZEIj6/A2jFlBtIfwl42RCaVFXk5SYgC+5nmHpIp6uBgGcXqEQkU1DMLgJGmMVS+aQ3aai3iDoKeiXafdq9CoRMahSh1oOX1/poH2Fz7fD7LnTbdjpmcj8bpQ3voCw3ZIMvgRGk5jXOQbt1GlsidBIfTtBZBRJXm+HodLgO0oU
 dzY6mU8R
 bVyxqCnBBr1Q+V57ncoLpobKfumHe/wTvvYP6LlY/k9E5Qa4p+trGGG7N8mJo+gd3Z9reOWSZ8Gxl21gmrXeQwvbqNccJtragiJt1FRrGBVW4nj2h6Q2NUuATUnQy0JpAgja2qN+oCNtGTm/eNpw6UvFZ+S/86JQPZHYJ8IVJt2FZwbgydTAtM4A/dXQAXqy1COPbgKSE5eTq7QjzklQDoJMo54RgZ0K4DlerVuslZ3aoEjagHhhQBZld+07FBCTeddHcw14I35aqDnj029ke/gFKdoImO1d/37ndI/BF4wye1ZX+h6rkIIQ/WGS0dDZDuvSjjv7qwJEy0jZc8wi8phM/ZKELSSlw15Kdug5kMFwRiNClhkNMi6z9KWh95VgRT+JKkgJl0FF1CxoydHezbFT4P5dCHk5jg/t6d5CBMG8H9yAEcSx8/qqW86m931XOSCf/ES6JA9Bsfh1BHx+0R5puUz4e77uTRYomRrOqGi9UxYq6qtaoDytujlnvLcGm34geZA3Qw62PbPwURFCFlQxVNhRQ8H/iPkNB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/16/26 18:37, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] iommufd: exited source_mm in pin_memfd_pages() breaks or
>    bypasses cgroups
> --
>
> commit 4b7f48a1559f9d97d9f8ce4e6ddae05c0bf28d0a
> Author: Hongfu Li <lihongfu@kylinos.cn>
>
> iommufd: charge memfd folios to the mapping owner's cgroups
>
> This commit threads an mm_struct pointer through memfd_pin_folios(),
> memfd_alloc_folio(), hugetlb_reserve_pages(), and
> alloc_hugetlb_folio_reserve() so iommufd can charge hugetlb memfd
> allocations to pages->source_mm rather than current->mm.
>
>> diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
>> index fcdbde007a9ab..2ecf30917823e 100644
>> --- a/drivers/iommu/iommufd/pages.c
>> +++ b/drivers/iommu/iommufd/pages.c
> [ ... ]
>> @@ -838,8 +839,8 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
>>   	 * we can compute npages pinned, and avoid looping over folios here
>>   	 * if upages == NULL.
>>   	 */
>> -	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
>> -				   nfolios, &offset);
>> +	nfolios = memfd_pin_folios(user->file, pages->source_mm, start, end,
>> +				   user->ufolios, nfolios, &offset);
>>   	if (nfolios <= 0)
>>   		return nfolios;
> [Severity: High]
> Can pin_memfd_pages() pass an exited pages->source_mm here and either fail
> pinning with -ENOMEM or charge root_mem_cgroup instead of the confined
> cgroup?
>
> iopt_alloc_pages() only holds mmgrab() on pages->source_mm, and
> pfn_reader_user_pin() skips mmget_not_zero(pages->source_mm) when user->file
> is set.  If a confined child maps an unpopulated memfd and exits,
> mm_update_next_owner() clears pages->source_mm->owner to NULL.
>
> On later pinning, get_mem_cgroup_from_mm() sees a non-NULL mm with a NULL
> owner and charges root_mem_cgroup instead of falling back to current->mm,
> bypassing memory.max.  With CONFIG_CGROUP_HUGETLB and CONFIG_MEMCG enabled,
> hugetlb_cgroup_from_mm() returns NULL and fails pinning with -ENOMEM.
>
> The later commit "mm/hugetlb_cgroup: fall back to root when the mm has no
> owner" avoids the -ENOMEM by charging root_h_cgroup, which leaves the
> root_mem_cgroup bypass unfixed and extends the same bypass to
> hugetlb.<size>.max and hugetlb.<size>.rsvd.max.

The analysis is correct, and I will fix this in v2.

-- 
Best regards,
Hongfu


