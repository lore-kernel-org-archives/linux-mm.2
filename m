Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 127F5606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mkh0WKgT
Received: by kanga.kvack.org (Postfix)
	id D967B6B05B6; Tue,  1 Dec 2026 04:39:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6E5B6B05B7; Tue,  1 Dec 2026 04:39:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C850D6B05B8; Tue,  1 Dec 2026 04:39:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 919D66B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:39:39 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BA0981A0C6C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:39:38 +0000 (UTC)
X-FDA: 85494916836.01.A716921
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 054924000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:39:36 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mkh0WKgT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796117977;
	b=xW0RreWbnJygX1rj+gaQnRl99I1UJNLQKlOdobwaPjQnOQtp8ZRL1I1+iEeumQb7O5QrYX
	otmjQNUllZQ7Ja128NFE5hNFVxRhzMAQ/PmarOA0IvkbPCTmKQBHSkhPy7Imj0RDNxiWt+
	+Yj99mj6Yi7tyBrp1UmGXA09V//Apiw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796117977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jlNYt3hUdx7mwFH5lM7NHOnqV0IFrK0oJomqLg3Pj/g=;
	b=1qGyYUrrRl8OTQgWmVvMh8DpZTQw2FSDzhPeQ+LI4DeN2YlLc0t9XH8LLiiIvAixUoE+Ji
	vVX60su4DgfJH2eNmXx1pNjVV0WvHxULXTgSJkEYHLSfKiaksGR6bTQWqfoFTUv/zBS5KW
	YefefrF69pUBL02NmJZcNBNAFGnE95Q=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mkh0WKgT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F01C61425;
	Tue,  1 Dec 2026 09:39:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198011F00898;
	Tue,  1 Dec 2026 09:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117976;
	bh=jlNYt3hUdx7mwFH5lM7NHOnqV0IFrK0oJomqLg3Pj/g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Mkh0WKgTyvr7PyB99mIbnuDf63mnHhtIP23hKUM9JE73ador6gyKlZOGfVr7+zcUQ
	 9we2v3yr3DrtxklAEwV2uBLQvR6kOE4D+4LWyPSmvflvw85s1Xmy8qMHD0pI8I4wh6
	 S17rH1wmDNRCNPJZSdUTSEI6hhQbQKZ/LLI4yWbkybfHzT8Rzwue0FyZjHSajrKPIM
	 zjR1XtQKEEVR4M6WyCS5ObO/MDvaZ5ea3emSC+2kA9Lmvm+owajpCJo551D87Yx4/1
	 oC1F8KzM0H9ZAeKRZbMxhbKfzZj1Y99HeCxoze2eihh82yPltVEKbme0zAldwsvWzo
	 ps/Kq0YoSdK2A==
Message-ID: <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
Date: Tue, 1 Dec 2026 10:39:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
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
 SJ Park <sj@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179606232333.412063.9827468608746549903.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 054924000A
X-Stat-Signature: snbpdyyzj9u79ymnqys3cemt6wic911g
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796117976-857265
X-HE-Meta: U2FsdGVkX1+JpwsdRwgCADquZJBsclJw4ygBYv0vokR8G1j3ocUP21TWcGDmn2HlOd98PBbdOua52yehO8iJB4dXQxSxsYQMnbn6ki+suN/dC81YAY7kFHAOZCYB5h1mq+BgEvzxsVdPmvWSNi6fB13v9v9Yu4V8Odj/yBxedqsZpT0xwAl6nFR9s7XGcVhlxAqoZo6ePmaoMP77WqC8KEk2cK8FnFhN82hQlpcw5OD6zk94/FKqTd/qFasBDF46mkV4/mFbGkp/oyInjdE22l/xHMqjb6xfUQ5OHXM5ZMgo2lIHazymXYtMragxiN2hX3Mr6P9jW7c65ucyFrRoNThds8lyfcgKvIJiRlflh/ryZzn7SqWNj57EKBQTwlMjvMZLbcUAmv7JDZVSZhEbXBh7op+rWois92bA+xcMS5yz9Z225UVDlEcInKeveStlym2Bx2pRubTTd7bPctKZEELSukAhDHsLloYCIsPl1CGAxE6sIUR7g7Zn6OMQw5FiRSg5YZOfFNwMl1jL6//Xpe06wfmOYchUAaJPErgsxwZn3sxtoLayOUfhc2UosDcJAAu4w9ih+wsoAj4tR4pTrvYd2ir6FnfHfy7TQ7+2c36w9/Hs+5hYDIV6ZThYnExHThEvLbgBBUqjgIOsMJiGiPcP8QS1bog1NSLrTBNUbHlRS4/GeOHKSlkibDWbGG6FapF/14oKxuGhFSAXhBWka2HsfjWHgCWZvKPcpOVSi4Sq2L53r0hrxjJoGCKx63SWMNk4COAdJPp6yG9i24cnjgTNG9S4feW9r8FOS1rJ0NTuepjth4SpZua+BfkHy6PfiEan+t8UhHgiRjioiVzt7PQRbxwDexv8ITvlWFE5ScGapJ46bmEigT/DAXV2NRaoQ4h9pG3vBP9PWKRM5p2u1cLTO6gTsBMX3wck+sDDaKClwxKmjTUzWqW2mNq+QnjxuIujRmWPhDLVvQalG7w
 ZQxHi5z7
 HZqNjaQvT52a0Orl3L8cjPuOkEEC1gnuW+3aOlHTXSuSjvruFoAWQnVr7105A3ZN0h83TSqG943gO6l62npX7J71hx6CelcwgIWEeqsM1yGFsadOVxw/ZssOQ4ssvrnU3XTjnEx7xKHqBUN1nz24mi3vE3YFoAfPJX0mkkghptiU0RzO5W3/IcXYzybAzK2bihLpZruOXCZdngOF+nENIzLdwJrfC187dWh5GgIuq7dEa9kX/gISYXE7dDjk61SqhvZGdGivjVxqGQiY6fuV483lyZQFHsU56zfDxXUR55GEdiCYAIkNkE+zfpq3IMMlC+IWbNxnZv7rkKBXzzCZk6ZFKu4CR1z9pnRBO7U46KGJdocVqMfmvg4Y7r4U5cHg8j0pS7CzzF3vxS6VGN661jhFltwhuqEgjgpyHXj2At6a4qLbtz9Zjvt4bjyHsigY2L2Hnpzqb8UBWqesF9FppKv1ulu6FSFnJcAuwMxkmbQxUJsuwTZNBbneS+EwZksCNETwcx8anJ7g6BCQ2SHMYWGK8W3q8kjopLIXgMHuSo8JTEpUwXZ7dF+QYxt+ouHiVm+njiPCBGE2bxzF8hGrimUe8AT0zfYTYfBHD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 19:12, Gregory Price (Meta) wrote:
> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
>> kmalloc_nolock() must not wait for locks, including seqlocks.
>> get_from_any_partial() therefore skips read_mems_allowed_begin() if
>> spinning is not allowed.
>>
>> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
>> mempolicy_slab_node() calls interleave_nodes() or
>> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
>> since commit 274519ed414b ("mm/mempolicy: protect task interleave
>> functions with tsk->mems_allowed_seq"). The same applies to
>> apply_strict_numa_policy() with slab_strict_numa.
>>
>> Consequently, a BPF program that allocates using kmalloc_nolock() within
>> the write section of that seqcount, for example in
>> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
>> the seqcount can then even sleep in atomic context.
>>
>> Let's fix it by passing whether spinning is allowed to
>> mempolicy_slab_node(), simply using the local node for interleave
>> policies if disallowed.
>>
>> While not perfect, it shouldn't matter in practice, is in line with
>> !in_task() handling, and slab interleaving is best-effort either way,
>> unless slab_strict_numa is set.
>>
> 
> Should we just blanket ignore mempolicy when spinning is not allowed?
> If another mempolicy gets added later we have moles to whack.

Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> 
> I think then this just becomes a slub.c-only change where we ignore
> mempolicy is spinning isn't allowed and always prefer local.
> 
> That also makes the behavior consistent - no-spin = no policy.

I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
this?

-- 
Cheers,

David

