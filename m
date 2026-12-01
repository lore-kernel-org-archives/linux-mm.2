Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64A50606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvF+dFcS
Received: by kanga.kvack.org (Postfix)
	id 50EE06B05C9; Tue,  1 Dec 2026 06:58:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BF056B05CA; Tue,  1 Dec 2026 06:58:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 386CE6B05CB; Tue,  1 Dec 2026 06:58:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F38D56B05C9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:58:42 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2E712A8D8D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:42 +0000 (UTC)
X-FDA: 85495267284.12.0EE1FBC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5E1BCA000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:40 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GvF+dFcS;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126320;
	b=FLJDXfAihJbkmE08Wz75QnmHpbgg7yOyYRGu6wKkm5r5T3UbizrKstVlF1bzgFCWIdvS1F
	l/O1fCH3jk+apj3/AnZjP+b4fWGrIbjC7NJVTmMnVS3XfEFhVFlrymPJ9egt4D64L34PoS
	1RtFZalWU37pHU2UXqDPp8qC6negKuE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126320;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tnDfDkqH9JKPW11WA4LFOMswfq3bmoRUbD1mkJCYipQ=;
	b=QaQk68JrBTOVDzYgb3iBvDD9ZlLCdiOq5gVx4aJsTD/FQWJcY/GqNuHWKLYMDHKmKYeBVN
	jDCxF+KgNtQwKz0cwyecIxYn/xBjjvyUqXbVXkqjL1uu4bSMzJKYWnG5fDcsHuATxTW2EG
	u992J4lk8HKA9OkB6EAw7ao00XDKu0k=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GvF+dFcS;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7EF3B4195D;
	Tue,  1 Dec 2026 11:58:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91701F000C1;
	Tue,  1 Dec 2026 11:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126318;
	bh=tnDfDkqH9JKPW11WA4LFOMswfq3bmoRUbD1mkJCYipQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GvF+dFcSfWLjWLypru97wM+xihS7sTNLyW1ZDX9rn6Y1NxDmGanH0dGsZ18OrayY2
	 ZbVQe0v47Izp7Dnj4lC3/wvKrLqsPPZG9M3sDVdMigWBvjpib1M9SeAmFkmbMGsRug
	 9CPvlMNYVbh7AfbZlnjX4PwQMyKKnJXlQGljHTyEHR2TABquHpiR0uGjs8Qqi4fbj3
	 Xm24ohVK3aJCqxJFN40OHYhEKR7UqFmnhF4pmAqHVbOEGoGYDHtv/7ErcEIeUxdhhZ
	 Ch3vSdxdu6Kik+rb1HQVjbDtMdXcZ/Ih9FRDNT4vD1bJQFoUmu2Z45vQB2tuIhOMGq
	 gOxUvQBzUaJJg==
Message-ID: <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
Date: Tue, 1 Dec 2026 12:58:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>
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
 SJ Park <sj@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 5E1BCA000A
X-Stat-Signature: muazetmgg9g88rxa617ab5aknw5s5zc6
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796126320-568018
X-HE-Meta: U2FsdGVkX18mYX8u6lsmgvyIO6OI0IrHLnRiR0/M42XNg8mRQROpc/izmh2EwNbeyOCS1xJ8568C7ps6V8zs3KUdIrfQ/q0v4JTKWYB+CmBehNc6ldRDGVAXFq8rFJXfEUHF2HWOLgJC5cTRpz1Ufo9pBf1iEO0e1Z1aVz3z707yjXoRCXlTegfbz8tBlh4i1S3mTHP5OTbJNp9iAQirPMcPnR0zLAggSO98f861GbPIM0l9R+XVYededujuohFI8pgZrVYTwcmRWZ1+x0objFSKch/WH1qpuI1y44T1jiEd5IYfJh1jw5LUx3sUytaSenlgF3VvhnFErrBbnd3341zoSJpt1bhllTsAWVdoNUEBNwMMXmZPpzNCQux4zRy3MO4+xYf6XOP0CqqH02eSifEU6H2BkV29OL3cSPZxN963an7r6Ue4B9ZCbrv2SWFzn9SNcYPm/5DPh+ZlyY+MlM6mJu4/bjGorAxyvcU/ShcbZsKSoioKrk2vmUXxt2m1EMG0f11tfBHgciL6giTDEFOYfg1GjUDJx4RnEHu17BaIvKhdTHCoz+Hp6LxpUspI6HZ8sdrv4vz0EpegxdjFcY26oHb0bk+NJZBU4yW0nbTzE54LLAVnVd3FG0LILPibgN9GpTzZb7IpnbT32oGPE0sadqQBEMHOJMYudn2SimYqZSJNb3RU+KVyrXkQGOCWI+THRnJF7k5vgOE7/zyeN8G5IeOX5FeHe4FfWR7iMqb4M/TnsdzKCNO6f1Zba2tXCDgEhMUsjBMzCGRQpP1wkFU6p/kSBBu/Xa3okLCktkGb5M28CHATclRZ7WNxnofE2LxQ0keY90JBePHXL93LlWiYEk1zQaNkFsvkNGuRwpIyHdrxEQbFG//FMpxPrnyYVAR4hNHXRvzGHXdkoBf4EbSnBUunaqD3gcULpvNI0YQCY1eQEjcq78uAM4DzRyTEx/wM4M3ZX7RJocgh//f
 eEtoueL0
 pmuxyzdZ+wKgTluNGmly4Yy1osPSuT38bDaaICNpeymh2mV3bzwuiB9gRSwMl5YIPpTA7rvM1Zll0R46cr0aRPUzDP887HmeGlmcJoJyDPRI+DRZJhSF6xyYrVEtKefidYfSsU9ZW6rZI4io5b/y5wbX8x0Y6yT4Ef92U+aPgo6kIIIr8l+OwM3gLZTz8b5wc8bf/KoRADV7nSARa02vzr8U9eogQFPOwA44HQ3ds+FEgPRGjlWbt5iW+lmFFhruZQ2P+jeXrloXF0c/S9DMAgs7cK2T6VnVIiZqpaMIdWGajy/EETU/iD63+Svk2zpKDR7e8BA9wWudOgLC5KfUnJtdeddMXtEqvf0H0TeSQTALVhUxi2u21R4Vu3CtgPEDo61QuX8epbaxSMTp0vuI+08XLCMHH148MicQ/akFbdIf2jG3RUmy7+cLa9jGuzcm5/hvjJwoUSI/N5bS41NCm5tF45OnDwDTRBnwNl0xkwqUDy9f7+OBSTQ6kHdNfWEP/N2eI3xbeyPuTT9lA+aWELm+m0ap4EO/sNzOhi/SOrXAPk//HrbezvesnSNXNVMQjvpm/vqxCAQrHe7bbSFv0Wt7wcDg/0/h5gEaSaWS9d1aZqyU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 12:44, Vlastimil Babka (SUSE) wrote:
> On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> Gregory Price (Meta) wrote:
>>>
>>> Should we just blanket ignore mempolicy when spinning is not allowed?
>>> If another mempolicy gets added later we have moles to whack.
>>
>> Yes, that's what we get for merging half-baked things like kmalloc_nolock().
>>>
>>> I think then this just becomes a slub.c-only change where we ignore
>>> mempolicy is spinning isn't allowed and always prefer local.
>>>
>>> That also makes the behavior consistent - no-spin = no policy.
>>
>> I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
>> this?
> 
> I think it's fine. kmalloc_nolock() are usually bpf allocations from
> tracepoints/probes that do their own thing not related to the main code
> and its policies. Preferring local makes more sense for them anyway? And
> if they get remote allocations, the bpf programs will just be a bit slower?

Cool, could one of you take care of handling this in slab code then? Would be
appreciated :)

-- 
Cheers,

David

