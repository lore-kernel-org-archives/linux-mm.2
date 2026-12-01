Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F06F606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQbMCtBb
Received: by kanga.kvack.org (Postfix)
	id 4CB6A6B05BB; Tue,  1 Dec 2026 08:13:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A2256B05BC; Tue,  1 Dec 2026 08:13:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3DF6D6B05BD; Tue,  1 Dec 2026 08:13:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1DD866B05BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:13:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AE74680E4F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:13:39 +0000 (UTC)
X-FDA: 85495456158.22.B94B2CA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 05962C0015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:13:37 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mQbMCtBb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796130818;
	b=CY7Iv0NlnJZaodMxAk9RwAqrveSs4P8iuzw8EY+IDhjEfHhy2m2Zzr8o13e2rqrrtsbbEA
	KRWMJt93LbQi0kirAgb3q2jN9V6YjypejOAKjVZJ9TFqjM3Jbg+2B6BzMWucPYGPwtTWPb
	7YjTGOV81c49F0vj6O52eg+PtFsy89U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796130818;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sp4sMOFqQUFagF+Bi1pp54gQV01aozy4WkCWsCaGo7A=;
	b=ti2Y1sIa5SF0mUdmSX1PNoPAe/kA+EK+SuHCsTi2/WRkyfNPOyTmB/DmmxCSTNmxde2bLu
	s4uqnQMkxZrFwQsIQ/QZ0Flp1nfXWhN0I1IUbQ3c78DT28yrs3pXOuEbwgIcjDh5GfwgQ8
	eiHUqtHoCTZuUDCZ+SS9j+RRCU9Dx5E=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mQbMCtBb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E33F044191;
	Tue,  1 Dec 2026 13:13:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4B11F0092A;
	Tue,  1 Dec 2026 13:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130816;
	bh=Sp4sMOFqQUFagF+Bi1pp54gQV01aozy4WkCWsCaGo7A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mQbMCtBb7D4RvqDBNCwD63Oua5t2QwjCoBpiRdN6qgkIyn4yDN7+vEIOfheksNZpa
	 YKuJM+GT6bDJMMMX3JD2scB2fze4HNf6tQGkEF3OejNHfitdn58MAC6Idpel+gyb0I
	 Jbp4oinGHI4OikNqRG2jfqYVIkNirBgJpYPwcUhrwlBWNnid4eOYQBWfZDY9H7Siuc
	 tSSkpSpGp+e5QfPKM7eJZ4m/grp02MaD3PGsdpqQEipJu2lxl7WLWpNOs9iADz8vFV
	 +Pk7Jt06JOy1xbIvW8YzIibNehWgQqp4cYwpZOOakfzU8A++w1AFOcEygjDBN6lHqL
	 lXasgKuvi15uQ==
Date: Tue, 1 Dec 2026 13:13:34 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	"Gregory Price (Meta)" <gourry@gourry.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
Message-ID: <aw7BfOwVJ0ghUIHT@minisforum>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 05962C0015
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: a517iejxzuwfifihxbd474j5mzx59k6m
X-HE-Tag: 1796130817-333407
X-HE-Meta: U2FsdGVkX1+Qo2jpXbRxZst0QIl5u7fESrclOqbBKT7AnFTvdoMO0LnbXFAItl/Le8YimHq4SY1Z1OJfVmZ8pg3MfWT9FaIpgWjIsLWHRs29HYZxj3C0JEfP707ZfbL2EKsQE6b25yQLVuLlKONeEOrTINVy60KNYkHUyspcTkPJF2QJpWXI3Fb90zq2IX5BMcsa9ySf2nCInE8Ox7pmeTh4ZZAJLJ7njn6oiXQpES5ceKFeAgoo5Wy7E0+V0mk4hv8XiPi0nzlDyex24S3MAGy8CUWuCR7PNVqU6724XJmOt1hkeT5q3s1rkdBcfkWr0HH09anyCuOK9K/7mDddC+r3Ijq5CFELnsB66nxC8M0iaJvG+V/M/0tm4gH2q6zEZNOw7eejZGOilmmY0ysuFZkhVDIDweBluJfHmBUV2pq/w+/PrKZ7UeW0utNYSb70igR5pix1BgOV/IxL1G+wlwbfeFCOUZAPIAEkfcGDij8ujd5bc6CmDNyLdyZs4iNO/VrTo85MidCoCnpQlJgfPCUjq/FKjedz/FQbcDMpvS1Nmv0qp5x2ioIiYAAz1AShf5DYzsMrKIh+M/N2rAUJF+y9n0kDs0OlLOfyyoKWnwdYML1jSeomOAcWIsWGTu/iFjxADgiSb4g1OAmzpsTt13IQK8fiKjIA1a7bc9b4hRWmNC9zTeaG4c8YaqQgjcN3pieVDtAomAQuZI6ALTBVKDyexqIPNtdB4IKB6gbKEYo0WfuM6AkPMDyotghdBNc4CQ0/8cHBHWpyM4He3P0/2RvV+331849ObR894YtRgBnw2dFcGmej+To17Yl6KSdDyXcftKFxyUeIle+UTswPg5osjpLIQEOxq7HNBoqG/lP4QLsX198MQ86n27GmHqT5mGxalvPLJMRUZQEnEy0FAjKP5CtzQASogvRbawLcWGquUIkrgGt1s6+7UUYoz4fvrXW4N5hiZIul68JrmO/
 bAQKBjOf
 9Az6NnNPn+XFld0LYvvdm1VsI14LpqZb8ELCHeWDHaHsQdf9+d94m3U/JpKkM0yhNUkAocLbf7e7XeFUqiKauj8uBOcjL7dbBaSCCEWmKWmObOc2dYJ4OnGeXbZTGVsgeRo6xa38P1LuV88gOhptHsYDocHwM2BqEx1AI/5t9oilnEERzOQFTkLg/NXOmX+26BYSvfjR/So7gdjoOTq+l37XMv4+gIjYWOAOgcK9NihtMA0vgwGXpbhI6arSRV62pikh8h2dS/8dNyhopRWgCFo+C2CG4wa2i4OuY3nLJ/tksAZ8uT2rSfE7SkKNeICR9CkPxLVGP+ZKY27hfIUkHZ0EQbaFWu304iJp4LlPx9Xpad6vVM7YNcBThpi7RaYv0YypRoe2bHCM/TSnjfpfsumAx/3rs/dO9soIZ0pyRU1s3b4H1vZK1fHCbGjEGiFhOu/xKe8f7riZvaDPfRIx+wVzFnomA8zJgZq/YPUFxjHff9QF1rtvaH9UX4bMMOmgjOGvvVQKGzdXIPpLU1PaQL416S3t5tBSeClzOTsgN3BvsI96DQfE64b1NgWx9s/homRCHiZmxJOScen9iFMMY0gq9K62PMMLu8A5D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:44:35PM +0100, Vlastimil Babka (SUSE) wrote:
> On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> Gregory Price (Meta) wrote:
> >> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> >>> kmalloc_nolock() must not wait for locks, including seqlocks.
> >>> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> >>> spinning is not allowed.
> >>>
> >>> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> >>> mempolicy_slab_node() calls interleave_nodes() or
> >>> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> >>> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> >>> functions with tsk->mems_allowed_seq"). The same applies to
> >>> apply_strict_numa_policy() with slab_strict_numa.
> >>>
> >>> Consequently, a BPF program that allocates using kmalloc_nolock() within
> >>> the write section of that seqcount, for example in
> >>> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> >>> the seqcount can then even sleep in atomic context.
> >>>
> >>> Let's fix it by passing whether spinning is allowed to
> >>> mempolicy_slab_node(), simply using the local node for interleave
> >>> policies if disallowed.
> >>>
> >>> While not perfect, it shouldn't matter in practice, is in line with
> >>> !in_task() handling, and slab interleaving is best-effort either way,
> >>> unless slab_strict_numa is set.
> >>>
> >>
> >> Should we just blanket ignore mempolicy when spinning is not allowed?
> >> If another mempolicy gets added later we have moles to whack.
> > 
> > Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> >>
> >> I think then this just becomes a slub.c-only change where we ignore
> >> mempolicy is spinning isn't allowed and always prefer local.
> >>
> >> That also makes the behavior consistent - no-spin = no policy.
> > 
> > I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> > this?
> 
> I think it's fine. kmalloc_nolock() are usually bpf allocations from
> tracepoints/probes that do their own thing not related to the main code
> and its policies.

I don't have a good answer to "should BPF programs follow the task's
mempolicy or have their own memplicy".

But I think it's fine. We've never properly supported mempolicy in
kmalloc_nolock() anyway to avoid deadlock. And at this stage it doesn't
make much sense to try too hard to enforce mempolicy when we have a
bigger problem of allocating memory reliably :)

-- 
Cheers,
Harry / Hyeonggon

