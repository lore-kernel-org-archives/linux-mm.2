Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9159E606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MegYCNN7
Received: by kanga.kvack.org (Postfix)
	id 8727E6B05B2; Tue,  1 Dec 2026 06:44:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84A0F6B05B3; Tue,  1 Dec 2026 06:44:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 760336B05B4; Tue,  1 Dec 2026 06:44:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 481696B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:44:56 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9A5E3A0E6E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:44:55 +0000 (UTC)
X-FDA: 85495232550.14.762AAD1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id D302A4000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:44:53 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MegYCNN7;
	spf=pass (imf11.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796125494;
	b=324PIoESz3IUwS2EFFag7YqR9iWMCaxoA07PegrnoSjt3canitiBWXfWG8oVCa35UJbx/9
	ogkkZzeRQ23GlYxi0jlAlfs7mvR6APkp9iOeRHgSjKJfdU54a2cR8UZHRoXFSRphkyd+Zm
	hPxIB9ElaWFpl1V08xIbwnvn7h75mU0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796125494;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V/rmGIwFV9kBO/oGjyplk4w/+RvsuQc1pX2Sj2BVAjQ=;
	b=lL5vulHcjWVToPAXYCaWb845F6I3spzBtb+fMhVONGMmHqzZYRe0GE8sG4r2V6axUV5eZD
	0dKmCH3T1WPIclljYLYAINlJQ/bVQ80LYErLgwEJUz/fHhBFUmZimXwkFmBcCyouHl5nEF
	8qZBBdv+GUdDxaE8SbM4lpV1ppDdheM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MegYCNN7;
	spf=pass (imf11.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AECCA42475;
	Tue,  1 Dec 2026 11:44:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259D21F00897;
	Tue,  1 Dec 2026 11:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125492;
	bh=V/rmGIwFV9kBO/oGjyplk4w/+RvsuQc1pX2Sj2BVAjQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MegYCNN79O6002EwwN2LLtlcLY4swQZAWNpkFZivxmoBWgOUA3sIzKyb04Kw4gCVS
	 WFvMYka0bsa1DaPps1F+5ewBSOrK8u3/OQuibP89Vgibf5plt8nR503c2eIgWBPZm+
	 c6ZNOTTkDKQT/NYKyiatpuMfChualYMNQKMrP/q48i15QH1U3m+aPaAbFP6aBqsc6I
	 Ogyd7pnn0V7PGssapUTtJAhMxaFnjhSnwJdutomm4Y0USg04vw/tfNloRKDjGuWqFZ
	 sMxQuMngEyOS6hUY7tHOAMK7cW0dvdYsgVVSbjf9q5lK4+QA/xWhd/gTjqaNMuYLkr
	 EcbH/B2RjCILg==
Message-ID: <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
Date: Tue, 1 Dec 2026 12:44:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
To: "David Hildenbrand (Arm)" <david@kernel.org>,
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
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
In-Reply-To: <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: D302A4000A
X-Stat-Signature: ji4yi9mhrjsnye5p4f6bzeh6xbzsfxtg
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796125493-321551
X-HE-Meta: U2FsdGVkX19M2SLzKcUSVF3zeJWoXqBTluyPGhfgpOBUEoAmWAySwiMMIYHmeoq4Lr+7Xw6Z3D6w4i5UeLTbng4FOtvDwTDt1HJKPckRpSONe3plEnoZaWJ/m3oZoja4V9jRhCa1Jwe6iMLI9xZxz5mH+l5dmIV6+342p1fAcl61lM1YyK/kJT96p6O3OsZBko9gM0u5iiZ0xw6SqsXMKvLpmW0BADjCAh32W9WsKOE7ujVJQlwXGzoDbfc7O91UM2D9EXPM2kGCga1RzjQdamjplmgqQ5IhXrrQA8y4Wb8AM3BgkKVI+Uf7eNFIEiL4o9d6Icr7zZftmPJUAgrFfZfj+JabCuRymqKmGlIgHBp1XgfPteOz5biIGzqB5wKFoQEpy9qRGtGbP1vwd6Y9P//U8c4aWCX8ga/0k+EQ8AQzfpJQD/c9wkWq5qn964d1p84ke2g+M98rgvW4YtUcpB2B1b2uoa2//wal5BAKhwlYDTl8pY8u/WSc9ovoy4mnRqUWkFFUFJarZX3tbiywBxDSuIJWMdGRtSAhtvvABWH/+wKWxU0Fj99X1A57ltcaOq0l6HZcMczk1hCBtROa2tp9Nci8kBD4LKpsi+9tgBDac1ezGsqiwi25Z4rf1e1B1kNiVYGuS7AUN8Xv2b8JbOKLj/RLcF6w9Jk+0PX5OMY3Uv+YGcyA2ltmRPkewh/ZStjljnk7IwjYzeT+sn+al97T1IbI8cXZXw6ZOwX7TiIyT7H/kB/WILt2QJU7Dtw1yNf92qUcALrVPV4CYYcFtPNYOdeqDQpdY1XDIShOUHfcyk3GfRYEoGDrXGXBrhcGoQRwP/oLgTPb7LmBQ/2qheQYF5CnUEBNwYoIh7CyM9YdfnDBLyXBzUkDdMBg3Q7+LZghUna/QsMRocRPpuYV9+hkEDlU75se6dvkWYPj4VwN76IXjVQdDsVNAmj2EMya1H4a6yDv3xOA8lpP7eN
 Z2IhnNZY
 mvWfvtH4Fe5y29IgY57NOZ6hCL2n6KwWBXiB5eHBji+sDIzB2jB1eWt9KT9Nh/YghXjqsjax5fdIt2j5W8+LWMbN76KkunmkQ0Ki/99UKrO796udTlJpD5Uu7uKy75X/mljOTVJkpeITd4/M1+a+Cd41zFxNYxfYMcYnA526+G49pnnftpoE+o2qXdV40oZbAxIga2Oy+GmOQG9lDwiQB9xRFvlPgXO5+Hxl8c0yEZz7Ym+wmWpcDdUBv4GkIFsGvDtT+uT25MiUQ/P31mMS8hXtweudaYjVkCoIY9TrzEngQD5NZhsqhJoxNHjqy/sDm8mcSMQlNz3BdYT/c7wkW0Of/QOr34EbCSEMXV9AJHHDsUg0Z83pfvZBKzf5HrRMzDGAIk6zOr3wpBebF4A2odCcvPVpxdI+0lx1quL15DEW6He8rtrxof8/NK+ZExt+5tNUtJ7RjxonqEJnMWWyKgALpNSitwF7mecAbGxsExwiEDJylIYt5ZWMTRakT5soTBpEWXMvN7ABPeLIb5fz91gowCczZbmrXGQEt8Dt+D6o2oqYlDVC+SScc7VJF75woAnG0I2uiGDkkPtBU1zNbjMbVRRtviC1uRE5tehPKy8XhQqo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
Gregory Price (Meta) wrote:
>> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
>>> kmalloc_nolock() must not wait for locks, including seqlocks.
>>> get_from_any_partial() therefore skips read_mems_allowed_begin() if
>>> spinning is not allowed.
>>>
>>> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
>>> mempolicy_slab_node() calls interleave_nodes() or
>>> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
>>> since commit 274519ed414b ("mm/mempolicy: protect task interleave
>>> functions with tsk->mems_allowed_seq"). The same applies to
>>> apply_strict_numa_policy() with slab_strict_numa.
>>>
>>> Consequently, a BPF program that allocates using kmalloc_nolock() within
>>> the write section of that seqcount, for example in
>>> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
>>> the seqcount can then even sleep in atomic context.
>>>
>>> Let's fix it by passing whether spinning is allowed to
>>> mempolicy_slab_node(), simply using the local node for interleave
>>> policies if disallowed.
>>>
>>> While not perfect, it shouldn't matter in practice, is in line with
>>> !in_task() handling, and slab interleaving is best-effort either way,
>>> unless slab_strict_numa is set.
>>>
>>
>> Should we just blanket ignore mempolicy when spinning is not allowed?
>> If another mempolicy gets added later we have moles to whack.
> 
> Yes, that's what we get for merging half-baked things like kmalloc_nolock().
>>
>> I think then this just becomes a slub.c-only change where we ignore
>> mempolicy is spinning isn't allowed and always prefer local.
>>
>> That also makes the behavior consistent - no-spin = no policy.
> 
> I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> this?

I think it's fine. kmalloc_nolock() are usually bpf allocations from
tracepoints/probes that do their own thing not related to the main code
and its policies. Preferring local makes more sense for them anyway? And
if they get remote allocations, the bpf programs will just be a bit slower?



