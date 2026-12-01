Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8FF9606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Exp76Uqx
Received: by kanga.kvack.org (Postfix)
	id E7CC36B05B3; Tue,  1 Dec 2026 04:55:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E54896B05B4; Tue,  1 Dec 2026 04:55:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1C6A6B05B5; Tue,  1 Dec 2026 04:55:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A9A5B6B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:55:06 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 51AC0A0E0A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:55:06 +0000 (UTC)
X-FDA: 85494955812.15.F97AD6F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 823B780011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:55:04 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Exp76Uqx;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796118904;
	b=CvlEWXb4yDsXSPrBIiHyrg8Eurw93VZeXKEYimI+vRF/OwsBSNOKJjCfXSYQPQBV9VvMDf
	YMEjMMdqg3VGLkuImJCRXa3ZRSL5gd5fN4UQ2yYe/fEXa5zsWaVRN89T7w5Ao3vDJh0wCK
	c7BeLF409TC1JaHagSGUAlin4YY6Arc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796118904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b4R7TgnN5CKx9x8KepkfP4K+tfNfw0n9igJ5ghLsqVM=;
	b=MoVfKS6fWWYI2gDFYEpUVjJk6ODucRdKVTLumMHQ1UfZnk8mxd1RosMMnWAVb6RZGqQm3X
	HQVFzlKqGUYh51r5iYFE+3EH2mx7bALRg8mBO3RnEEwbLK84ClspKOFJ0dmpPJUoSlX4w6
	Ff4Ajz/pQ5dmNDcQNH4ZGOc+4JeJp54=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Exp76Uqx;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3AD561CFD;
	Tue,  1 Dec 2026 09:55:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA64C1F000C1;
	Tue,  1 Dec 2026 09:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118903;
	bh=b4R7TgnN5CKx9x8KepkfP4K+tfNfw0n9igJ5ghLsqVM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Exp76UqxWDO2V1ZHLIbCQCQpp632f5ImNTTBMblgSYGMntaR3wdCNhByUUDXuEGFK
	 5WmXH+mcNnqDyqhgL7B4uT+0d1w6wuldAewX3mbe2WxSxOi6FdoEMhjHrEXyjCAfK6
	 bXH79bcm6H7NvxB3TylP/zvJpAy1/w8hKDNxUzljMWlvbgzuO7Pd4BpG9m87KvoUnx
	 lHPk8uI0O5XN2Vl2AmYCSIki0MTziJQwX8snXKAe6qsfWH6T6+BzQrb1fjajEgMzBq
	 DlCwqPKE42z3RMRn0cPu1XgVXJQo5OkgYppgSWdNb0e2MbmU4V7yG4rgsqO1Q70hzW
	 ifelfVHZ4QvHg==
Message-ID: <fcaeaf27-b0b8-437b-a7e9-dcb31c37be63@kernel.org>
Date: Tue, 1 Dec 2026 10:54:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/32] mm/huge_memory: don't map huge PFN entries if the
 arch restricts PFNs
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-15-f66094116801@kernel.org>
 <4db79aac-b8bd-4dcc-ab19-9008eeb8fb74@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <4db79aac-b8bd-4dcc-ab19-9008eeb8fb74@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 823B780011
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: key9qn8as4yqacb9sh8qji4ftj57gd84
X-HE-Tag: 1796118904-868831
X-HE-Meta: U2FsdGVkX1+axfH/vqoiX6/4CF1P6ucetZVXp7JzBl3vJw9wKEfQRHvPRI/VLbUZbTdhPmXcFqBRe2mmbR1ZoewF3GDkm7YVSAANn2lDFLK/tiZeGFRrzR18HTzrfdHn2TZbdVwvXDeNs/rPJM80ig/NmjYRiOFN03ckvr97mmDfEujy2v+sARHifc0zjKghBaHhN/nr4u9keImEUn7YcH1bUL0xhNZN0xcjDJlb5FfQ7Ds9HxWHGfSknTlOkgnUsj0x/mxIGBlFH/rW+SZaoFkL/CCC4sCP34Omn2ABhtU397hSvRv4+XFnGbjYFMAbI0f0FjC1eZwtJP6jGHAB992bvIFR5Ii9an7P4c0LCZkOaFu1N3v0xCo6wDTE8JzhZi39MA/FfUsEjhNLYn0eC6JCbUt6qyXfhN35UH3Zd80j2jRJ17TDxwTU9HMBvVoStaggfP7w/2yEtEPuCxa3nB6maZJJn7iG71/JQvxK6X8857Huvgq6R/MAv8rq6ai3/9sH8lugaPCpJAYK7KY+BgGAXysLeUWzeGiw+XZ+V7pDWhXDyGGbn5TKfK78lrulisYqMXB/Np2kX6+/AkkJLxRddbj4eJn1P18qJznVUeN2Eqi9wFDKBH8V7GGQDJHHEaOEhYaJzhuhyCTA8terVrWqOtSVcie2t8uE+FtaOx10Z+8B/ZXpagOy+rc7fs0eRjlrz3HIQTKOmkrb3Q9sUM+Y9f6NZmxOk1pyeX3Apy1Bp9Uv9bw93vJFdOe/yU8slrHpa151q7urdKa02yUYygg10Ol5My822VuCCc4s0kbEE3a4BYrR7XvHL5XLm6O0IBaOySJZSFq9EYQ4yRbBN5k+0tPHdZ2NMrBpwMwYfbdfCSq6kwJ57aVItdzmRdO+BpKV8DCt+0iDumO3+IpgDw2bGbFp9SnZOy1lky7X7gBqeDn3fS9+ih5A8SP7aEx2emcLUA4BmKp5jA4X6iK
 VjH2WdNY
 deGJfgJaSiBWoiGFxIDwzyIXP7mBPKf5gSc5YFJrVaOMUw45RgniGt2lexphbE16KRfPqZCa43wDekmb94o2P18GJbGnBh9OCJq/3S7i31XYualUuLuCg6oxDqlihP2RpqOgpjynxCapBHIWMzydmzXJ6D/D8CplqPop4ULvCrR5ki0N73KjikcXrZlM1ogVOwFyOnAPuN4UVNAm4knfJrQpUuSpg+Mou9TvAyTWYh6Ty3nh1008gUt2IjWf+7X5KJKfs+Gz9ig82X/oVoODrjzHRPi/3m1x0BUkIKH5ptKjrIbzsdUc0hrPqscObDdiXHGVg0unUVD5SIcuRM6zDUlzYSgMtA4E7cXnTkv6bUbsXr21sn80Q8h2U5k5E/luo5xpeCEao6Ib7lSIJyNKYjFocXcPi3l7ZFxXDSFE70suor4ZOt7GBxNKtWNv4ItBwr9XLajCrKv98OQSNBJ9angkgta6aTNz3f9VsomDkmnCUhHdqCViGgrEMZG0Rsl7bld/N/3S+YRcdpFzqXAL1TbmierTbnB0x+XUugJ2w4RKnommKC4MWDRSIkJih9xYBIoBtFZ/rM3WFa8fbPmlLodtPvLWJCE4hLm5ZNwsoEL5v/qXOB86+VBYO7g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 21:41, Jose A. Perez de Azpillaga wrote:
> On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
>> change_huge_pmd() and change_huge_pud() temporarily invalidate huge
>> entries, for example during mprotect(). The invalidated entry is not
>> present, but still contains the PFN.
>>
>> On x86 with L1TF, we invert the PFN of a not-present entry, which for a
>> PFN at or above l1tf_pfn_limit() points into the lower half of the
>> physical address space, where RAM might be. That's why
>> pfn_modify_allowed() forbids such entries for unprivileged users. But
>> we never check it when mapping huge PFN entries.
>>
>> This was not a problem as long as only DAX used huge PFN mappings,
>> where all PFNs have a memory map. But vfio-pci now maps BARs, which can
>> be at or above the limit, with huge entries.
>>
>> Consequently, an unprivileged user with access to such a BAR can make us
>> temporarily create not-present entries that point at RAM, which is what
>> the L1TF mitigation is supposed to prevent.
>>
>> Let's fix it by not mapping huge PFN entries at all in
>> vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() if the architecture
>> restricts PFN modifications, and fall back to PTEs instead. We clear
>> PTEs instead of invalidating them when modifying them, and mprotect()
>> already checks for PROT_NONE PTEs.
>>
>> This only affects old CPUs that suffer from L1TF; not worth optimizing
>> for.
>>
>> This has low urgency, as it requires a CPU affected by L1TF and access
>> to a vfio-pci device.
>>
>> Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
>> Cc: stable@vger.kernel.org
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>> ---
>>  mm/huge_memory.c | 14 ++++++++++++++
>>  1 file changed, 14 insertions(+)
>>
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 0b4834f843c73..38b16333d3987 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -1732,6 +1732,13 @@ vm_fault_t vmf_insert_pfn_pmd(struct vm_fault *vmf, unsigned long pfn,
>>  	if (unlikely(is_huge_zero_pfn(pfn)))
>>  		return VM_FAULT_SIGBUS;
>>  
>> +	/*
>> +	 * Disallow huge mappings if we cannot reliably temporarily invalidate
>> +	 * them later.
>> +	 */
>> +	if (arch_has_pfn_modify_check())
>> +		return VM_FAULT_FALLBACK;
> 
> if I'm not wrong, that only checks the CPU, not the PFN, so
> drm_gem_shmem RAM pages lose the PMD mappings too. is that okay?

I'd say, people running on these old buggy CPUs should have other problems than
benefiting from huge PMD/PUD entries for somne odd things.

Not interested in adding more hacks to core-mm to make that work. :)

Long story short: I thing this is just fone.

-- 
Cheers,

David

