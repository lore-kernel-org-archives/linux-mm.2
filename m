Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46DF6606A683
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDGggl0B
Received: by kanga.kvack.org (Postfix)
	id 6A94B6B05DB; Tue,  1 Dec 2026 10:01:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 680586B05E0; Tue,  1 Dec 2026 10:01:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 570596B05E2; Tue,  1 Dec 2026 10:01:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 332506B05DB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:01:59 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AF919A8C39
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:01:58 +0000 (UTC)
X-FDA: 85495729116.21.A8DA045
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id B9DFA20051
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:01:54 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FDGggl0B;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137314;
	b=P61SBl3pKWKKzuKoka43FPDksR7mCVCJli7zkevRrl5xf8qfAdeo84WS5EDguxd7ox+Hgz
	898ug7S2G+ikUaCHczarYDBlEkLzw3U++zFTLLVF64PPu0uVj29JrlHJGbyjCEsiVECE+g
	OY2B8Z2Bp8Bx0tQJyR5XcmoUJ/w1MME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kPRaPs8yMJ3HLluMcR5hxay1vOxz7H9qtXDkt8X4/6Y=;
	b=kxzi+4Eu/rV+efnDgArOQSlh60zJrLpWKTzN2qffAly4kd/R0FeMBl7dQOZ7so5CPlJMqd
	MicI35H3TctT/sw0BSL4SkhQ2yxTwt3UN2Jh6QyRsyBpp6IFT1eDkP+RpSQWyuvLmnk7H4
	gp3MCMTKBU70HvPOmEQwO8gpuLoaVog=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FDGggl0B;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BDF5620AA;
	Tue,  1 Dec 2026 15:01:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82B061F00897;
	Tue,  1 Dec 2026 15:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796137314;
	bh=kPRaPs8yMJ3HLluMcR5hxay1vOxz7H9qtXDkt8X4/6Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FDGggl0BkpkY8MIyF3SQ5/y6KTHKzR4iESp4IxjSU9EdKj61+SU9FJOKG3bco8IY9
	 oYDHbvjjweEFQ8dLZJMTe3K/2DYYH8Qj4CKrxMW99eW5M4Ty8AWE0lb1h8daqxdwg0
	 XSdhuwO5e1D8Ot6OGhWdj1TOenzeqffb1+UJJ+sbWnAggNl2vibbapuUEKKoLtmMP6
	 fIfchVgib0fxfZQE9B/TMRue3YA/JyPupOuTTvhxSQFUOO6ObXaqFZp61fWk5mqSIW
	 aeIXY8oksyknflsUkJbYhYel+hTGhrJa+/Y3HqeEy6WR5XQeAQ+a+NUUgLwWXGhgCt
	 v/taZr/p6HHmg==
Message-ID: <5c6f0477-546b-470a-9ca0-0a99788bdd22@kernel.org>
Date: Tue, 1 Dec 2026 16:01:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 27/32] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
To: "Gregory Price (Meta)" <gourry@gourry.net>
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
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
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
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
 <179613701470.412063.16914787842119276918.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179613701470.412063.16914787842119276918.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: B9DFA20051
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 5qtwfnm9onwiarxn3jn6qbo5szmugfuu
X-HE-Tag: 1796137314-180784
X-HE-Meta: U2FsdGVkX191AGc0e8PPcUNT3Jd+mIodrxXr+k4A/PPBO98qq9b6dQfApXoYBYbLs4y82wCvvOnZssTt5jHdrcVqDM95OEKnp/Xqquwh4Y2L5sfbEkl+fINpLbtUVo0sCfsaVWvapQlpI/WrtyySWSDI0BOpCE42d1G/mGZL+bXzW1nRnhbMYyncE+Zz9CB6AXMkvXWzprdKdzJDc7fJe9Y+5/eXVmfxSDPt1Ey+cvw0rhiskPxDbej9l4ewhIPfxO5+TaAxri/PZYXDxB9+uZWD8jv5o82nQsDShkQECM4TKmiusosAGhaVayowFSfaXzYz1dUqqddAJYL60an1qzYyFHmvsdwqzKROWdZ3o4CtwRsgteDdYajKykRRGzNDCTq6sg5bN6/L2VIICtfcuezOAoAA2QUAB/fuTa/ZMF+FytJo/DnYYZfU4tpAw6e8x7EOCC4qQrUdKTiJbCe4SWoD+p1XNmAAjkPa6c7ZLCbucpypfJnZd/gqXCb3NewBFbcCVGZJ2O7W4e9IUdBdNf81RyE3UPRqtS/s2+fRQC67fd2KNYCf75NlDQpi+bEbzf/VgIdq19EPgyPaZx2UFrWAfdV9QGTCOvVGwmjye1Yd3DAxt13DieibIPIUDmH2+5pEgV72IQsf+6oRWtHBxgUt27JVZkF8nJ/pHb1kxKKfmgnLEX+Utm14rUYzQ2aYirsTa5Fl4O+a8kGM5d6XtU2TFBRXLMDODH5Eg8W/c4KR7uim0mVgR2prPS+JQQeCpPNSkJaG0Hc9LFQs7zMmBw5SRzLxo2q2V623Y8kIPBJQrXRfd5nFglfWyOOVk2DNmh+UOHmiai+/4evZclv1mUvRi8bb2s/Kboh/IricsFRh5Q9eyKhJqKDbbP8YwXK3hBAZdVmUOzNcCl2n6h/zJQXBhfHXMRBdXjOx/JMoEKwbo4xeVadIOVdeVopAQXLGt5ifSkKWaR2894fsyyu
 NiH5hc/h
 k8FP/s0PTL4PwpyjYVMd2Em/cStBRkqI3Ar6s7nwi1q5ubSLkF99aBDRKqlUfJnFhA/fGAdqLmYQfAlXBt9kaEYljHQA/hDMel3ksNpecs1WmbKMmXptxAEvKS0sDycuOnmIB/XxrLNbzbR6KGERfz45nTQGWh7/XCjQ31JF7r0dHB+iVFLC86R7vTH4w2SJLfUEAFzHiTyDBDju50nOS//j9a+ZF5K9r/M83SGUYwp3YAR1SczkcWiM3F3hwj83A0uqGpChnQT4itI3Lyuf+lmGWex8Qmq/rExtukb/Pxm4X4tODOKXJrHvaPQMx5t5iuWyqsWpyxo35pfE8XN12bGsH7JAngh2NtHtrnLYNIfSIr3SZ5QrokawitWbN2w5D3cCXu35wX4Tvn74pMp43yht1eKhmXRMsXmZ+4WX2vXx9jFi+emMhKJ5MuONUTqXp5Y9sD+4Jxb71KIpwt4NRJP/riRkKYRZCwIjmoHyczAha4cqdNglqAia5gEPLA41/yKLwNOZuYrwNc73QGh+35YoquGPy769TabheBdTO5PTIH1qWusb/1ly6FPvAFkPQgaW66V78QwY/cJsCKxs8uZBZfTa2Hmyls8vxt5V9HPWP4EOnEsQu8bpJEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 15:56, Gregory Price (Meta) wrote:
> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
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
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I could reproduce a stale KPF_KSM flag through some convoluted
> interactions with vmsplice, swap, and toggling ksm.  This patch
> does fix that.
> 
> In theory this could generate a UAF or the hang as suggested, but
> I couldn't find a way to reproduce that.
> 
> This otherwise does seem fine.  I am now a little worried that
> toggling KSM can generate some other degenerate race conditions
> that aren't otherwise covered (haven't looked at the other ksm
> patches yet).

I have another fix for something in KSM staged for the next round (it's only a
handful of patches for now, no need to be afraid ;) ).

-- 
Cheers,

David

