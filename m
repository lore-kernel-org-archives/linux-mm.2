Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 300AD606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnBPeeZ8
Received: by kanga.kvack.org (Postfix)
	id 4599C6B065B; Wed,  2 Dec 2026 10:36:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 433056B065C; Wed,  2 Dec 2026 10:36:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F9686B065D; Wed,  2 Dec 2026 10:36:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EACB66B065B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:36:41 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8A9C316037E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:36:41 +0000 (UTC)
X-FDA: 85499445402.30.DC6C4C8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id A9B5E100010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:36:39 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gnBPeeZ8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225799;
	b=WcbINaKlFi9VrS7kxyaxYNWyHzZ/Scj1p5DSg70IRgfLZHDKTha6Vf9nuvm/zYn3jO8x2L
	KAXDD9vVFBxr86Q6oJrZz/9p7u0pyvJsiqAZE0kRRtISMrUcnj7/NC1wXHFxk4DwCRpEno
	xAmqLIn9JCykicDmdyPVco8c5Ob5/LE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225799;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B9ZMSEp+RdpFOJ+xmk6kvDW7/udj/u2uvs+NK3xjl3c=;
	b=e33kbhj+zwqnfD+/WHH2/PQdESy4/66p77viXG5xDoAX2xrFJ/cpNyKQqkkSyQcG7Oq7Br
	xxYg7WLuQhzDh0vqqHflWCIDYS7ZTD8N5BPMYzcXKGwJ1kiqzHNvo5vzxwmiGTXSoydvEm
	OVshZkCHcSUn1QhhtaXvtBMavM+exfI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gnBPeeZ8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D7CAB444BD;
	Wed,  2 Dec 2026 15:36:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E991F0089F;
	Wed,  2 Dec 2026 15:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225798;
	bh=B9ZMSEp+RdpFOJ+xmk6kvDW7/udj/u2uvs+NK3xjl3c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gnBPeeZ8kFyWlX8aOKCDatKcLNAdPQ3uByqQYmRrx21mTsqQS9wN7QMxny7/n03M5
	 56L9poCfAfSX6TI3I1FaJcfVo7GfBjQo2SUftIksJldehn2Fab9YfbrRP3cAXhsw8n
	 ijTw/xQFTVpEifFODT/3xzJe9bBnz17lWK5Sri0yEn7cMSuPqVe6iuR4l3kJr3j2ME
	 Sddiw71so5x/1KIRMTVeCSl40kDosbhK5BAJuefIJjcYCiVygG1rLbsIo29p99ZL4g
	 BOkkT2EV2UBseHS698tIlyK2z46DAvXrHNeW6tynSjRUPaflDIS9j/0G+j9XaKMm07
	 JEnEpMWVFKmFg==
Message-ID: <2cb17db2-b6c7-4b42-9083-a92761507e87@kernel.org>
Date: Wed, 2 Dec 2026 16:36:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed nodes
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
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
 <179619090494.1767256.4287449844580326358.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179619090494.1767256.4287449844580326358.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bw7zs1hdpsefizqfxpqs4ypod7pnecn1
X-Rspam-User:
X-Rspamd-Queue-Id: A9B5E100010
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796225799-426762
X-HE-Meta: U2FsdGVkX1/3Ul8V8NTbtuiABa/le/u4NKtuvprM+fOjb72q8/yy7Z73Hkrq4HbwU3ehwALXSl1W817jK5jNu0N/yov+zmGwAiGL1ofgOZujw6MTaDbExnabFYVv0LESGRELDEqrXGb+n3lvXGkPQj4IAyzccZ+jezghn7mbx4HarI6h6tUZUDBU95P+o3n/8iNAdTQdaljZu2cT3g08GNHtzh5ArDNSRY7TlnqdSIAe1SnTwp+TS9tPAvl+NA2Xl4odc3TaBwl2mVARMnA6YiD/615BPAfPwM3gTNiHRcZmdAiz5Kw0sx2ya/0S9u3MMnuzjbNchJSdFy2raCLmEHm01lhk6465/FmwnWoccKfkB+8AyRZ59I+/uY2n+hnAXLS3qp4P/CqF77Aw3vwyotU49povEc1uATkogDta/UcCJK5mnB630oRWf0XcwzA4OnlEa/ilFtOeyIz3zGK/MH657niknLXKMWcZUN95R933xLHmqewSecKb862ftg0EHh0OGNMLN2PWOFFWoqJ+Uyc5PpWlZPBDlipnMwZ0ZZJJisH1iVr7mI0HW5pXjMt1FcmfhVHSVtP1IB2qUoGXTTXjD/+fIUbhxnrz1vwlzR1AGKdiua+TBs8bwBCeVkj+d3tSaA6pass1q+4ezxfkPrQdZz1Rbw1h7kDEVsSOut3jGydGngL/SG1AELiR5dAsO0VkakLVqcw0F26ViIyg+wysjg+oAJBt90iMB/WIGKjxKVDugqMK0PeX0o2Joae6ZFgdx2ueAEGE61Qq/21Ba2VTSVRrWf1/7+dScHAHNfNPidliaGZwwA+iGOOMMEIT/jTMlz6ClysBhaB5ov13cLy8k50/PPlwc5oPKr/HwyJYYtnCAndzSXhUuPS98huFcNBs7vr0wLaSU91Kr+wExsam/eGJ2p81Q73PNyHIRFD57QT/vcecqCJBtfSnUQqQHqeExRMBQFFGj6dgFkG
 R8rv6WC/
 sZ1VpOfW+baoo6DgXFWb0PxMZ1el4ga5W4JJTB5ZoYmX050i2HDHIsXZyyIqcJZaKNIeXY2POPOyNqqFiooZTUnnq3pwE9xF4kdzMaZ69m80ks899C1J2gP9WF7/pmEWCdJMTuur/MDwv4FZxhq0Ta67WsTm4TWYA1Ms9xN4Dat7gQPaNLAxYzX6l7qbufzPtkZ6qAXvj6TD1tJCU78EJ0kJWf4ISPptjJZgzdOMgpv3fmS1I+D5HeKJJXf6gxcKmpdcqxgBzye2xfKRtI6z5oXxkR78+7T2Xf5ISLBGOUNh6Yq1taHiS8/fCFpO66gwhLw7q+zrfApO/2rqMPA6Kk3DXQ3/i8c5OXVkiinzKTrsDY+NfWDUX7EGzfdYsVBaqTvaIofGVxgDHCIesqNHoY70UhsQoDcGShCmGis2GuO4MoyZI5PKsT0SpgzlqMVUW6Jq3zyFkecJV+LQby2RDT0Dn5ADrVTmpD4V8VI5sIL7lKFPHLmt4Yb7prorkZApUVsEskBZpbRJy5z4p9Tur9TRNUjNBk/fwsIouJRk1j1v6ZQ0Wwcy/Qp+gEuQOyMWklhpVgVghWu3SPirz7YVHHHSMILX+Ed+aIblEOP1ExDp6YSc0N0AR4A8T0XDya7kXyRcnwJ0JYJ1kLsDEOr761YTjMbYOHh60cV7wX+cJREKLxYKMcITvASTnxw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 06:55, Gregory Price (Meta) wrote:
> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
>> From: Chris Mason <mason@kernel.org>
>>
>> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
>> by zero when racing with memory offlining. I managed to reproduce this
>> in a small VM with excessive set_mempolicy() calls while offlining
>> memory:
>>
>>   Oops: divide error: 0000 [#1] SMP
>>   RIP: 0010:bitmap_fold+0x43/0x60
>>   Call Trace:
>>    ? mpol_relative_nodemask+0x26/0x40
>>    ? mpol_set_nodemask+0x43/0x90
>>    ? do_set_mempolicy+0x5e/0xe0
>>    ? __x64_sys_set_mempolicy+0x6c/0x80
>>
>> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
>> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
>> the result.
>>
>> If memory offlining just cleared the task's only allowed node in N_MEMORY,
>> but cpuset did not update mems_allowed yet, the intersection is empty and
>> nodes_fold() divides by zero.
>>
>> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
>> well.
>>
>> Let's fix it by failing with -EINVAL early if there is no allowed node
>> with memory, just like ->create() would later fail for an empty nodemask.
>>
>> The same division by zero was originally reported by syzkaller for
>> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
>> identified this path in mpol_set_nodemask() [3], but only the rebind
>> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
>> to effective_mems, not mems_allowed").
>>
>> This has low urgency, as it is extremely unlikely to hit in practice.
>>
>> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
>> Cc: stable@vger.kernel.org
>> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
>> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
>> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
>> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> [ david: update description and comment; add reproduction details ]
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> fwiw also reproduced finally
> 
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> 
> while looking at the test, I wondered whether we could fix alot of these
> issues by figuring out how do all this work *BEFORE* dropping the node
> bit (N_MEMORY) and having people check something like node_has_memory()
> instead - but this seems like it'd be a pretty big lift.

Agreed.

> 
> I've been learning that node_state[] walks race bigly with hotplug in
> non-obvious ways, and I don't like it.

Hot(un)plug races with many things in unfortunate ways ... :(

But at least it's not as nasty as memory-failure (ducks and runs away).

-- 
Cheers,

David

