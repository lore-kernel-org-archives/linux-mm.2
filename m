Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FF4F606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFik3PjL
Received: by kanga.kvack.org (Postfix)
	id 383E06B05B5; Thu, 17 Dec 2026 03:05:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3318E6B05B7; Thu, 17 Dec 2026 03:05:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D37B6B05B9; Thu, 17 Dec 2026 03:05:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DE1C36B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:05:38 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 35F3940238
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:05:38 +0000 (UTC)
X-FDA: 85552740756.06.3E48843
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 46BB1A0010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:05:36 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NFik3PjL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797494736;
	b=RzoiQBn5gl26bRfoDWtgWNAmknzHD1l5RvR8SKdwtb7XG+aiuAQOVJfU9/rMTtM+x+uGTM
	b2goKkr78GY1BkY2VVmbwbX3CECaeynq7LyXxROaVdn/V7M5egWnCbUWs0r20ZTZ0noQpw
	6Lv1vDMS19/g84sqt5aVVVGFM+fF5T4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797494736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EejMzVjLo4nQQ1Ic6WkclS5iYEu0hytZLjWyfbNLrMM=;
	b=bWPvdwqQ8fuCWM5R/PNHLZcYZbev8wAJJvrTVdc2ek1wElnjJE2K9yPy1C78O27NyzwNBA
	kcEwTfVhbErwLbhDvsks/gTeJ1FyC0WwKFHsusG8nlSOLfS8nrtqU319kOg64AfpxP/RAL
	ER69l7MsQK3Iohdaq1fv6JenbBtu+yo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NFik3PjL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83933432F6;
	Thu, 17 Dec 2026 08:05:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531AA1F00936;
	Thu, 17 Dec 2026 08:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494735;
	bh=EejMzVjLo4nQQ1Ic6WkclS5iYEu0hytZLjWyfbNLrMM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NFik3PjL9v2v7VTxZhFyiFvjNLDJXJDDGgbMcz/98EvfW7Q27cuts3Jml2kF/fGdu
	 AvuJ0zGsE/E3zLAEYIqSzIHlE+tn3FBsNTGf9tIdfSFMrdTp6hUHXBpmDcMN2APyuE
	 XCg/3ENKDT6Ym47RXkNPeLOqTYXT4gyCsDra5wbW71LRqoAB6sq8Ljo3iLCVaG5Bwk
	 vjanqvwwnGq+KOvLlWiaTxh6Gn8kYWTyJn0MUx46kAAvyOuoM0U/NKyAR/vavWDWr8
	 gY3aWFGnGGSfU7q4Hl8yoyPoOQ5QWq4b6BKRKuPsti/Gy8wF9//1Igx4gx7qXHaGBh
	 fzTnwtV27SB7A==
Message-ID: <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
Date: Thu, 17 Dec 2026 09:05:19 +0100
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
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, iommu@lists.linux.dev, linux-mm@kvack.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 46BB1A0010
X-Stat-Signature: mcw397esanp4wyauwe4eegrjamdbxfjo
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797494736-635445
X-HE-Meta: U2FsdGVkX18Y5130CTfgRUkAHIxVcVf65K2UF5m+K0Oga+OYH51vE0bv54Ckw+qD23Z1F9P6Vzns1RP7Q4mqal3iavlSBeApzwpod2B1VX2EbAV+1HoOhcgM0gM24W/fqwb9yk/t734EytDnQ4IfOCE4jrZeHD110i/by16CmRTU8NUyknruGvVRGjwlfmlcTsUXAORwhGPCsxZeR3YY1zpWtfzielKrax2MgTJ2Er5xcYCGWQFO7zHsukP3vNuduRIDvLAtemynGUAB/6Hf1fxG4QjTRqzwlqXVVpGf+ErvWPj9mKOwpmU9kUyaaJrVO93TgE+YDG6BY1/TgXZcSPAU/vv0OMPUtdLtotab3iki6X9Z7W7VzgU7H5XkSNF6dgQYK4PJ6mlXJBC03zGsKDk22pYD4abrDzBiuLELyZ4XvElb25GHCMTDM+YK/Mf7xWOJ+26Gd1vu3n80+qLod+JuaKPzHVF+DR2xHQnHluUh7RRn6GFDxnAXnluoO+jhIuNCijQFQ/9b/kB0uX3HEGpWinZbb7944oX/xXzVc/hwmTsDhuJe+Y72doPHcTsKD9Q5bpCqu14euZ9wxIyZH4OXQxcClYUZeAQ4moOE/76AgI50W3EEGoGrftYWlsPMvXaRIdwxtyCde90vFGXHRRactaYq63LvDwq1KqzcrDFVtZvm5LQuL2DupXQXUTfEfZiKxp9ssPm8waQHAHsw0eDw4i9soeeL8r3eWrjZgVn12QoPIMBe0DOsB0klwoZgMqlWoO+J6v3qC9hcQ92nBdsWc5K0g51wr0XR607jKDQ+FKVeRnl9cs0xNP8Bs6Zn3SGnO4F6J/ZbXCpZEk0+/hrQj4UvKoFVWRWwrE9JNbBKymJfoGHRgUpMn10ISG7aNWfkMukDMylK84418UYKvkVNChqkBOUNxOTGx1IUGh6hveR9SdUAhjR0abkufbQwWtGFoSZ2S4gANxy2/Ey
 c7DyQllJ
 pcFabHm2ly7XsLpnunebrXV2tfm2p0cY6vCZSSZZ5nTqxymhFnjGEgj5YKIt+U4eZhmSc9uHbfaqwVLqhpt25MIHGc6WbJHjBPYORS3FA0lAQ98gk0ky6LjHtdu/UJ238P6hM6uIuUIng4VxliEVALi/Z5f0AaFr0jT1++CnIabUDG5+Cm8gg52Bus5WRiA5xXl/5yHdrcsm+cMdo9AXwWmBTFWu3AEGOZFxry/Has/RrJZv92PSw9Urz+3RNDoZOiiyKdoQ9EdqaFGcRdW9sBNPZCu6et2UekAubgGOVsy8RgGIlGhmWlT/Trp35HTFHvv8KKaH0b8AO6u8SUrLbZYsiX2xgMX3AM2niiZ8rogmSqqgZUtamwDn8U9rgb1AdznscZ946iY2zuq2izCjlpJR1gNb/ML34GFXikVRYtL3aFom6+2AosA7w3UYfZCiNr0qJYOp4apeg+q7YJ/JG3yTT96krwh0RFNO1/McvI0HZzmU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 11:29, Hongfu Li wrote:
> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
> IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
> devices, such as an mdev, has no such domain, so the first access can come
> from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
> worker.
> 
> memfd_alloc_folio() then allocates the missing folios, and the hugetlb
> reservation and folio charges resolve their target cgroups from
> current->mm. For a kernel thread current->mm is NULL, so the memcg charge
> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
> hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
> process confined to a hugetlb or memory cgroup can then bypass
> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
> 
> The series makes the folio charges use the mm that owns the mapping:

Is that only a hugetlb problem or also an ordinary memfd->shmem problem?

Charging to the owner is just like what we do during ordinary GUP, right?

-- 
Cheers,

David

