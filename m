Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2CEA606A6A7
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Itm047+L
Received: by kanga.kvack.org (Postfix)
	id BDB956B05B3; Thu, 17 Dec 2026 03:36:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8C716B05B8; Thu, 17 Dec 2026 03:36:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7A236B05BA; Thu, 17 Dec 2026 03:36:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 844CA6B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:36:47 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 178BB14025E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:36:47 +0000 (UTC)
X-FDA: 85552819254.14.1C74EF4
Received: from mta0.migadu.com (out-24.mta0.migadu.com [91.218.175.24])
	by imf13.hostedemail.com (Postfix) with ESMTP id EC6272000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:36:44 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Itm047+L;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.24 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797496605;
	b=cqT/eqN0yniqoMPFMDX3tTUVnQuhChHKt9NKPbWpEQeDjEMFIQDTM1WeJzQtkjToqKrGsm
	FjPiaKDS5kJroy9XKq3ViLCiTvFhMbQTHWus5lqfoHmL+ii6el85+r2HS7T4E1trETT89Q
	Q+KFfPBqILp6sbtWe9DVRCtSbaGePhg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797496605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1szom4HNSdyonqVgIEDLfbfge4cjB8kF6xrIBxEakLM=;
	b=ptMekI1kg3QzsrCU2CZ82IbpY50J9RABZJya2xLFNDnrCc63vE2ER/P7dwed/mYgdYudHq
	cr+Qj43covmibJCX/IKdEr2vYYDJ1HVZV0PmR3LhuGKD21sJSie/cESHeNcKiSubCd4P8a
	6eK/FOZFJkAfl7HzsDnI2TeDoEW03YU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Itm047+L;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.24 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2RwVXaopR7/k8saT4jR3bgIycgfEo4c7OFGzdnzvRRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797496603; v=1; x=1798101403;
 b=Itm047+LipPEmGmMO+pl9FXPz0OuRf016Lrr5C1u7TVPmTKpp4DleVu6daggRsUriDoQIsoQ
 Wpii4/2bVZlivfDG6jEs/ONnewv6LdxyDu8V66czkhOEFgNTWYugIeaypi/eOkwFG5b3ud+etIK
 lT1qTIc6JFGAF8HKlx9gYG/w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c80744b3b917c86b;
	Thu, 17 Dec 2026 08:36:42 +0000
X-Mizu-Trace-ID: c80744b3b917c86b
X-Migadu-Flow: FLOW_OUT
Message-ID: <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
Date: Thu, 17 Dec 2026 16:36:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Gerd Hoffmann <kraxel@redhat.com>,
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
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie <airlied@redhat.com>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 5pxfzthkg8s9iytxweh8wxtnhz6nopbc
X-Rspamd-Queue-Id: EC6272000A
X-HE-Tag: 1797496604-531061
X-HE-Meta: U2FsdGVkX18JPg7R5xqTBCJEyKpAdDGH7RXjqGpkmbBq3sE4c+3EUzPR48KhnuQ5IENBdSB2Txzco4p/ajI50fEkKgl4RQNs6swLHb7hKAd9pXQAJklqURrk90XiUrgq9id7NpMWv3pXpZbN/g06TMEVEBLOOroPwKatsUAcZVzgU8UVvFoMS7Re6fdxi2EblNU3aJutWccqg8euxRfIG/nlLj+Yc0+Fwg7yRsDYPTGlArK2dd16o5q/eHAfkbAm5/h75MFR45tx6Rxa9BxJ/X9xX3dJ0wTG1p/wdbNOn7QCQQb7vmXBY37o820yXOksBoa5i38GW2MQArfQ6sLHZ6iQsHZ/+tYM/3ImhDu48Wy9b9dY9NUj5T+9sivhlj+uq6vipDfi9yabY1PV+xk6vLmrqL3t1s1EW5j3wfqj5qiLAj91qnb0XrGGgOHa7/PyT9acKuRUWgPrdAz5WILYrpI9DOSOQAcEjzxducCY2nh9LHdfliwRfmJptR+2Sz5Ic9m+xAexQRrcDYovhFc/Djmghrq43y2I066Tll37HjgWaSgVVQGNkVAWYd8z1WcyQ12bKJvA9G73Rg+BY5nI2IeZs3dT08A4+Vr97HHk3E4A7h2SUkjCR6HGVBOTEqSqBz/IifkSz4be6ZqST03UoQMydvsa1qrg02BXEnUKf1IHjtrlYJNnwLbhfmG97NSUuUndduYmg138UnlyjgBthhIvC5IDapm66s8Dq7iGg8nJP3MkixuTwvqlZvurvnJHPYBM7vEdjn9f+takZvFQVxoyC3PHldHSU2dX6P7TTmKQcq3Wmi4nKnl70uSP0T38r3bB5GP8GNkdPJLBr1EeJBI4JLaQfQXEOa1aBwgLTua7HwHdsiu4JoEUBikCWl2KTgv+4Nz4Bs/ka9P0GGOuK4nUWlBdk00vwAjpLMYMzTxV58bbmKA4ZpnDeL22JIL+J/fonSrRjMgDVs/egj7
 Cszje9fV
 VbUw43snDJgj3SwvcroKFO30T9juUY9dX4P4iVJcTTnBJ7fsWSfH5MeJd9X0qmUUEVEDHeLph98eOr+Hpil5QdEEJPtJQQ56puMOAaBZkdNsNcCmn7YqAyXIdfTPV8MaaJhp9Og27a8qav0ZrIvM1Y4bM2xqA+Grslaq6WTXWnWYSc8MwSe9WX049KeAvQ7o5LIzfYv020LCsUIKJ2jLfmlH6K7U3QSyB3B7XR28EGCMuvaGcxx67h5mvBEGS39/3tQwuXYqdr3l5ZXTPHZn8Md+WFdrQSu74tnx2YtGWvQpbL29RD8SWNxk1GGBgc43H2EIyf7vywxf/FXqbR5q7GqEiqPi67DAmcPRonk5DGM1yienWURSHHa4dP+REgoNAFx/IqtTuH8ADl0tkX87JJC7c3sIKzYrWeo3Kk8iORKVvSV63hy4YQ2UXbao77UBXjixeVfTgdrdAkbrQWt0fUkMG86HtyIvTgq5bGgjlE+jWmMxD8dLW2an18zNCP6Mc1HjfKJB2gmERBGU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/17/26 16:05, David Hildenbrand (Arm) 写道:
> On 12/15/26 11:29, Hongfu Li wrote:
>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>> IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
>> devices, such as an mdev, has no such domain, so the first access can come
>> from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
>> worker.
>>
>> memfd_alloc_folio() then allocates the missing folios, and the hugetlb
>> reservation and folio charges resolve their target cgroups from
>> current->mm. For a kernel thread current->mm is NULL, so the memcg charge
>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
>> hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
>> process confined to a hugetlb or memory cgroup can then bypass
>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>>
>> The series makes the folio charges use the mm that owns the mapping:
> Is that only a hugetlb problem or also an ordinary memfd->shmem problem?

It is also an ordinary shmem memfd problem. Patch 1 handles the hugetlb
case, and patch 2 handles the shmem memfd case.

> Charging to the owner is just like what we do during ordinary GUP, right?

Yes, charging to the owner is what ordinary GUP/faults do: when a
fault or GUP faults in a page for an mm, the charge is resolved from that
mm (vma->vm_mm / mm->owner), not from the task that triggers it.

The memfd folios are populated without going through a VMA fault, so the
series uses the mapping owner's mm recorded in iopt_pages->source_mm:
patch 1 passes it down for the hugetlb charge, and patch 2 sets the active
memcg to the memcg of its owner for the shmem charge.

-- 
Best regards,
Hongfu


