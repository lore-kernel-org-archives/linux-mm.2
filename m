Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F26D606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2rKpGAr
Received: by kanga.kvack.org (Postfix)
	id CC50A6B05E5; Fri,  4 Dec 2026 08:02:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9A7D6B05E6; Fri,  4 Dec 2026 08:02:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B89706B05E7; Fri,  4 Dec 2026 08:02:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 93FC36B05E5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:02:06 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 207411203CC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:02:06 +0000 (UTC)
X-FDA: 85506313452.07.89FA004
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 4119C40007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:02:04 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c2rKpGAr;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389324;
	b=BoOM4LluiHjTjcczauyd6EvE6tYT0bdBIFJiQUvgHq/vmM/sCxtd/RvWfLiIRToS/llxJg
	rF7z0X1P9gAUmxdjzRHBxNx+s80FcwrG2Dx3v+Mo4aBBXk48769Ua8Y+NEJeJ2Zvp1d9sK
	UIKer7XuUZ6oeTptKF+sdbAPL8g/FD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eqzOF040bBoDF388Yns7C2JKH2vToCCddYj2revtCrI=;
	b=4AzYUKxlyj6zPjXXtPXN5p7rlCU9b+OcNNL5NF1YMd5VPZn/Ui/OoN22pewUTCZn1fltmZ
	XVs4HK/amninKEwGPU0JhHsyI1AV4MK5FO3ndZkh+bqXlgk5TSo6VUZbDqFV61gf5aOV32
	0BRR1CeZqcckEieZXf+IEXDwJrSGOLE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c2rKpGAr;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6667E411F8;
	Fri,  4 Dec 2026 13:02:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710811F000CE;
	Fri,  4 Dec 2026 13:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389323;
	bh=eqzOF040bBoDF388Yns7C2JKH2vToCCddYj2revtCrI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=c2rKpGArp6DqO5awIxog6QkurcTlZYt6VNkvRcqZ+SiactRqW7pGGWGbTHBT8790R
	 dILMOhQ77LdR+qJN/ezWNOsFeXDgWYMtrQUsvU5FiwYByc05f0e3qpQL2j1ygRJIhA
	 Ys7fgA/5xrc1DU9Zpwuqqdthcxm3trfB/hjzkmlq/Y/Hk8vYH6liI5dshYldUFyW+V
	 TvKjOIYj8KnmPQwLECGNoEq1Kpym/aujOvMz0AnK26vkTH4hnmEx8j/K22g7w7Ro3h
	 Hyq0mY8ZsDiehwD/nTMPhI+iOK+2wdeHA3kwIiY2/jRVEJNh0ST2Zp36vU8m+9MEQz
	 nY6kvJASP8U9A==
Message-ID: <03bdc019-a952-43d9-94e3-1a31d746e765@kernel.org>
Date: Fri, 4 Dec 2026 14:01:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 26/31] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>,
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>,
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
 James Bottomley <James.Bottomley@hansenpartnership.com>,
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
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-26-9aad65727632@kernel.org>
 <axK5PqxT4KRUbpG8@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axK5PqxT4KRUbpG8@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4119C40007
X-Rspam-User:
X-Stat-Signature: tawrfmyxa1e1o8icwfnoxdu93hbhp3st
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796389324-526136
X-HE-Meta: U2FsdGVkX18qGZeTrfxy/kuWYyTJIpV9QDG46Yzh//zSuMGaa0mG+yaRxwLN4hikH9VcVOaypoiWRAfPd21dVXpHQekQoWo1EzcLTj7u952ImH5FwO0qu3RFlDKiJbyOD+J76dpTtLyhPL/q2/hWj5sAgkCmnkldz7R42m1hHruJLBwzgt1aa+dIAKnpshycQngRMcx9TNgCYsQAFyVOug+FSSuYIR2/3WkC/ffh6/hw/FxxCN622u4R36AjtS77yBwoQJL+KU6AvLKxumjSzT50VBASpRsmvbJd8Yb5PfbVU+rxDi4y2+AlzdCOV4GpIk/CsUDt+trNBs1iY5Bnl4DJxF1Tasc/PKHtk24ypazGnXC9AKsiKblIJlN+O7nedxlLtjDqRQH3qemDr/XVWWFizjFbDTE0EvM3TZ5jVn9ndrzjJOHGqsjEc83Vc4+AAeH0L+AMELkZhsnQ6QmEF4kpD43F030ST4LeBF7/QuuiSp3b6kwTKS7Yu18GmEawAxcGXXXEQKPztkdfC2WQkcKYlV50+pRuOuVdpgwFUWbPC1T2SM2HzF/xV/OareR3VkZUADOaFl0lyv3/t2Ax58l7OQOPuJXyODft3tBVQoiuEWhiGkEbHc/2uGqWo98pxM/yXkhGC+e/wHosAwU80Ot1rx8jQxQkjOuztHbG3Sp51gJZX5Ahn16WfSd7I3j1PagDEsYNVdjaPlSeFICzN/jZzxVDyTQjZM4DZQfE9/O53dbkTtTkC6RGJYXUaOqC5Nq0h1d89KpfnWCLizgtYeQPXHHT+WbHQVWW5+e/0pbpgvIMWMzvQDROMMupVOEkMOZ/f+4/dVekyFWQfUgVlyVYpwlxS9pS1pxi72QmLzj7hqyQ7RvkYRB53XPAD9a1d5I3tyBmFxCyxko5Bmls5RNv8Tc9+oRQT57PieLHZ2WWB/CB0kaDuIhU5Ft1vsEwx4d/jF43LxlSH9Ne7uR
 alEeofIU
 aRrGF4hY6HbNJeMj/XzBPTPcog81n/HHfOWBfkj9I114JDnIZahtnufiTkD4ghNGuhoP9wGtmN6XoblLYteOag4EZMaVxPvAzCrusC81+gLoHEY6rRmYjX1oOk1Ky3Ufwvw2YCAx8/OJwojeaphh6ChQskGF8smHpDp2ycTsF0Aqi1iHV72SvX/GeoweAFi5f5uxIHIlsaE5bKxrQfirFyl+9buFV03gcsZ281Z4vu3sji08WjyaWgtvy8s2fVj2GVdXgkcR89VpC4WgOBO0ivzwf4ix/v/nfdaLeUS95mmLRfDHpxAWLSVA+yo4gSYC3zCKf+rjqMBs3sFdikY0N5R1hl3sIO1mIw1Spj1WyYd2R4e68OzdNkKsK4yJpy7Lq5SdVxNov6q0XFMPt2mwm3lwAuu8q1as3Enwl/4mzOvEhwdtPi55F2PdENqHCxpefXX/rih9Md3J+SNWjSbfN7o8jY6h7+rsaVRQ2Zn2ilscSpBJ3Q4Oc6OcvpbzUaxmSrVMw3bRIDGfzh9W5++eDiSKANbUwD3ucN4VXILB7F634JkMyS7eWjTE07IsTMYDx353m0X/uBkQawmPXfA3NQ6/L2fN+md53/afm8qQniDdt64/LnLabwAKtTDVwlKMVGCez6hH7jhSeRHVQcv+MPddbG/I3xcq1Yu0R/zVEwH3AOsGlgBJnGM5J8Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 14:00, Lorenzo Stoakes (ARM) wrote:
> On Fri, Dec 04, 2026 at 01:50:17PM +0100, David Hildenbrand (Arm) wrote:
>> From: Chris Mason <mason@kernel.org>
>>
>> So far we were under the assumption that only VM_MERGEABLE VMAs may
>> contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
>> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
>> rmap walks) relies on related properties: for example that a KSM folio
>> is always mapped at rmap_item->address, also in child processes.
>>
>> We ignored one scenario: when unmerging, break_ksm() skips swap entries.
>> If the KSM folio is still in the swap cache, swapping it in after
>> clearing VM_MERGEABLE will map the KSM folio in a VMA without
>> VM_MERGEABLE.
>>
>> Consequently, rmap walks can miss such folio mappings, resulting in
>> the KSM folio no longer being reclaimable or migratable.
>>
>> Worse, until ksmd notices that VM_MERGEABLE was cleared and drops the
>> rmap_item of the process, rmap walks still look for the KSM folio at the
>> old address. If the rmap_item belongs to the parent process instead,
>> that will never happen. If the process calls mremap() while the kernel
>> is migrating the KSM folio, mremap() moves the migration entry that
>> try_to_migrate() installed, and remove_migration_ptes() will not find it
>> at its new address. Once migration frees the source folio, the moved PTE
>> still holds a migration entry that refers to the freed, and possibly
>> already reused, folio: the next access through that PTE will hang, or
>> worse.
>>
>> Let's fix it by copying KSM folios during swap-in if the VMA lacks
>> VM_MERGEABLE, like we already do while KSM_RUN_UNMERGE is set.
>>
>> Note that mremap() in a VM_MERGEABLE VMA can similarly move a swap entry
>> of a KSM folio, as break_ksm() skips swap entries. But in that case,
>> rmap walks will find the KSM folio again once ksmd scanned the new
>> address, and we cannot end up with a stale migration entry, so we'll
>> leave that for another day.
>>
>> This has medium urgency, as an unprivileged process can trigger a
>> use-after-free if KSM is enabled.
>>
>> Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> [ david: code cleanups; clarify comment and description ]
>> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
>> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Oops send the tag while you were respinning I think, so:
> 
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks! :)

-- 
Cheers,

David

