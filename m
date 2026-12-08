Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79EA4606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4aYcYBt
Received: by kanga.kvack.org (Postfix)
	id 15DB36B05B8; Tue,  8 Dec 2026 10:14:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1363B6B05BA; Tue,  8 Dec 2026 10:14:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0244E6B05BC; Tue,  8 Dec 2026 10:14:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BC7B26B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:14:19 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 41CDC160B6E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:14:19 +0000 (UTC)
X-FDA: 85521161838.20.7EBA1ED
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 73F5540010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:14:17 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T4aYcYBt;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742857;
	b=anuSkWMff17lr+FFSmzDrnnlfNkh1M+BoTJziYNt50GFxakdIrXXNwqXrXeeoOpCmbiEId
	dZ0/V3km9FGzDVGukwfxBDvEwo7MOIKd7rnsARIXFyIZlvGq1MUEcFI03ui/uTwzpI4I7H
	cKknicXVyOX3thVjlg5F/fLcgFNm6QI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742857;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kkVz8FwmOXTazN7QUDQKzOvutYeoz4kxPRwqXC+Z7SE=;
	b=03Z5Qhka6EvOHka3F9+8ODviqGrQzPE76rBcAq2WinWb9rd0rq7GKJHTrdQQ/b7wbTXWDU
	f+NF91fEKT2PJaKo5VTIJwvxB3i+IEBge3D1izR7OJcAEF30rMEkMwtnJnm2HXuEyqKdMK
	A0LLEG7tOhBUB1WqxDXuHYSf775wDzs=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T4aYcYBt;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C38E161EBA;
	Tue,  8 Dec 2026 15:14:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41AE11F00A04;
	Tue,  8 Dec 2026 15:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742856;
	bh=kkVz8FwmOXTazN7QUDQKzOvutYeoz4kxPRwqXC+Z7SE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=T4aYcYBtEZwRPF/lXhZi/CkEYzoLEDCbNYoXPo8aDgaMHPUlhSXGj3fN9THMljJwT
	 4KpMO9ypsSoOHAtF1wDpwL/3msgTuSFchu7ZrnYKk4CbC5lBHOc/oBZ8NTuAksH6p0
	 2a937/0Y6hNNFwI35YomTCWBuzTq0jiFrhIO09vYgwgsUyXwtQm/R7UF/rPLRkvyos
	 2X/OFmDhcmLrB2ZxzvZ32hsv/O3UXwDFD6U/YFzTq/P0bSUD6SlWEThsjJTHd+31N/
	 +Igr8RIrOlcZomWhVsFJoervBqT5BMpI9E7zMxKLRJVEzOdiO+KFDOhmJNOjZG5IMq
	 jN9EFH5tl3+9A==
Message-ID: <b1f33295-5840-43f2-8d61-e1f96ce8a683@kernel.org>
Date: Tue, 8 Dec 2026 16:13:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/31] mm/khugepaged: check the VMA before walking page
 tables when collapsing
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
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
 SJ Park <sj@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>, "Jose A. Perez de Azpillaga"
 <azpijr@gmail.com>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-7-9aad65727632@kernel.org>
 <axc-HI80tfXMs1uH@shutemov.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axc-HI80tfXMs1uH@shutemov.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 73F5540010
X-Rspam-User:
X-Stat-Signature: xc6oxnm81qo9x99beruku8r1wfd7t1aa
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796742857-744813
X-HE-Meta: U2FsdGVkX1+gFDROuPOOU+GEvIKvkqaxqeI1A4CV/a/4CHpe8G6LjgKa8/sc0fKCSUB+ZLug3KO75E9kboXottKoqfHTuYReO1E0hrfE9ZZaldsnFQLFfKnRgPG3g2KLuYy/nuhfztNAivSTSucs68cw0CVm6NBLSlHywzRC9foKCc4D+qEaizUuowFwIPwifkr2B1tNs2oi65LwNT33jHk2qFAl8QnUj06ggpVxtOYQuwv+V2PQxF6aD7hMR7ZaYpX900widb5jjE3bvQhNJYl17Cg10wSYiSl4644rI+jc5iIvWOAQfkSUb3H5WOStSwaQ4HnojT3OoJeFbIsRCU0J4rI/th8wmXx/66t8XlBGL9O1DUv0VJkkmXuqUlRHA0MnBS4gD/a4wkWimno3+eGerOFod7NEneHFcdtxfDWi67ktaT0tphIm1Fj09/DhAUSxOs34UJAxk+YTa8qGFFcONV9PJOmbG6yQEIPGy13KV/qadkiYYE6SWYQikIFBm3Am7K75KtaOy+tx1WgZJJSRXaDwGglNgpQbvMxscNYeuHKgGHOo4uGKm6pi62uF/+3Wq/0s6NldcJXbw420v6nGQDiLRK0UR8NZXiDzJ/39KAewNRebJSr6vGjhDXMsjgDTMPSC2jY/u0P8Rw+V1yURwjzokpUnDmzkjMaO08HCf8KqgMDOPiM7bfJVgFdFxRM/Pto0g9FqyFiwc0aP8wiA7FtgIg1CKZA3HdXGFz+GhH8tz7RNNWnBOA9tpvaN0A/N+hwDpFxxshL6MUEffgKgqJ/eEGjEP1h15VhL+ZjmB2O2qUWVr8juczj7pJ3xF/2KxCp91QEbn2g95KB+/Sb8yZaIVpDlRd40Uu77iZZ0IYCN7GqhygskuUpd50IOWKEV6gkbPpzXAk7crw2W3PVHTlOzPjZeu5ksJcx0Mrj39OjdxGOHxKre4vKAH4pBhqFsSj8kk0MI5X/X4nh
 93XjS5hf
 nDvV66da95dVyQvmKTG/gDFof8fpcYecs0DQTCb97NQ3wL+Xs7rk8Ieioc/XKbHfx86CDwISLymH69wtWt6lOkC3MRd4qAr9BfLeeBw0zNfHryEbpDs1SEyUN8ZLykJI7erhWjfdfO9ILZDp1MpK2wfgVpcfLd8k+eLqphXApoP4kNqF0RSchiKjelMKVmOfKqISQIYTo43jJqdl2aoXZTQMYi817nyjnpiMSg289TTH6cfZsftrw3+L3rZSXChe61FuEtUBHzdSjN829rNndsSN6xNJyJjaZBdAMxxkJxDdjHEtNnZz22DE7kz0kQnecwuiSQ8NcIyJnwKjatJ/EFS4HYMMR0szGUbzS8GW+RZ7wBA1vm9JWCGoa8C9SXbUYj1dI3EqQL0D60T4HXLb80vM4DqWnewxKs4J8Www2YZM0HvMXGCxO3ImeglzGLiA98j2Qiw8PJaKTA+PIErtx0QLDoybx2VTuYUYYKhJ+r8CK7mO72InoybsxA3olJ2yctXXEeLxpjBpIZkuAmMIJCvSr/kTxX4sVLDvjSDrsMS2Fz+8TpvdsXGE8LA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 00:18, Kiryl Shutsemau (Meta) wrote:
> On Fri, Dec 04, 2026 at 01:49:58PM +0100, David Hildenbrand (Arm) wrote:
>> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
>> through find_pmd_or_thp_or_none() before verifying that the VMA is still
>> as expected.
>>
>> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
>> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
>> a pointer to a PMD table.
>>
>> Consequently, we can end up interpreting the memory mapped by a PUD leaf
>> as a PMD table.
>>
>> Let's fix it by performing the thp_vma_allowable_order() check before
>> the page table walk.
>>
>> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
>> by rejecting any pgd/p4d/pud leaves.
>>
>> This has high urgency, as unprivileged users can trigger it, although
>> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
>> in most setups.
> 
> The patch looks okay, but high urgency gives me a pause. Maybe I miss
> something?
> 
> As far as I can see, the bogus walk ends with a single read:
> 
>   try_collapse_pte_mapped_thp()
>     find_pmd_or_thp_or_none()
>       mm_find_pmd()
>         pmd_offset()            /* __va() of the PUD leaf + pmd_index() */
>       check_pmd_state()
>         pmdp_get_lockless()     /* the only access */
>     thp_vma_allowable_order()   /* rejects hugetlb/DAX/PFNMAP */
> 
> For hugetlb and DAX the leaf points to memory in the direct mapping, so
> it reads 8 bytes of user data. At worst MADV_COLLAPSE returns 0 instead
> of -EINVAL, if the data looks like a huge PMD.
> 
> PFNMAP looks worse: vfio-pci can map a BAR with PUDs, and __va() of an
> MMIO address is not in the direct mapping, so I would expect an oops.
> But that needs access to a VFIO device.
> 
> Am I missing a path where it goes beyond the read?

Yeah, I think you're right. I default to "High" on anything that looks like a UAF.
I'll change it to medium.

-- 
Cheers,

David

