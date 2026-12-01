Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C7F5606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=geH009a5
Received: by kanga.kvack.org (Postfix)
	id 5F5A16B00EF; Tue,  1 Dec 2026 08:59:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CDE06B05BB; Tue,  1 Dec 2026 08:59:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BC7F6B05BC; Tue,  1 Dec 2026 08:59:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2D9176B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:59:17 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C2F2B1C47A7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:59:16 +0000 (UTC)
X-FDA: 85495571112.05.4BD2EFC
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	by imf28.hostedemail.com (Postfix) with ESMTP id DFE15C0018
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:59:14 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=geH009a5;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.44 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796133555;
	b=R/oIDrJ//VKzklKEEAfEIcJQZo00qXGYlRQhuPdVR9rK9COwX0Mp3x8QbPnT3W0IcxVA1H
	mVs5lLaEY8for1xD8r3noA3aqHBqcjbPA8yp7l8O7FzHKaqgGRhyMHk70/i5PhMeCRY17r
	/6UQkY+AaLfqj2OWp/J418DB2ALquh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796133555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DgEYreYxtvlLxVB52sliEZ9SQLmDHsQxrEOjeI96fuk=;
	b=tBQKYKwz6bL+KBHnR+Qg7JYxNdJm22D0ZNEd0XQMckHCZwlUYUOX0zU7C/m0G2f53JSg7k
	PN1i3QRSwuKixZgsU3BpqtbhGhbrMRlaEtxzpUrlfieaJ775HCVU/Cg3ntQ5PRwLNrQ4GP
	+FtIq6dUIGZBSQwU96XWjGU3CQK6O/Y=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=geH009a5;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.44 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92130d3ee15so104875106d6.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133554; x=1796738354; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DgEYreYxtvlLxVB52sliEZ9SQLmDHsQxrEOjeI96fuk=;
        b=geH009a5wiEtNAC3QfpQNCVzxgAIPGpOQ/WrNnUDOyvWru6M9oF/bz3/1NZXed2V9J
         yJ0HrcDIz3NuE00T7KYnFfUBfFN/ltAMPFy5186kUZm+TO2mIp8OH9SVll+VlFHBG83s
         fofhZzw3F3OgbyydFvOd8UF4jdrXaNECnt45PZD9x8Qcx11uhXGqyIDsaJswBjtJ4LuT
         PwtqlVPTAAlUoPX3vpITW8wx3cj1y0I9J3zA2KQg2tUwB6/cwvTBHoc99vfD+Gl2x14I
         uiWGGX0KlmFkvzqoe+K5a0QQV5nvHNyELdz5OQ/YbiZQO1hK71rV5/UXraNSpTzHO2PE
         H3bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133554; x=1796738354;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DgEYreYxtvlLxVB52sliEZ9SQLmDHsQxrEOjeI96fuk=;
        b=WggGAGzqPUHZjzMNwpaLzboSIrClfO9GCMfE/30SXKJct63EaNNf5qtAn3U/bYXY5A
         SP5fBFQaf9ikrNcY5ML5MNl/VDj0QPtlVz60MP02TNb2wnmRGQ6TNY+eOAN6Im6j21Yl
         9lWcHAN1SMCNUc3mKVIglCbfmTcRo9QCtly4Ll0RvEGtQ1PeWKL6YtLCV3RJO+7u2W7b
         lTk6/tPn/vKp5rDTctYgeLGWWqzbQxkXn9gdVvgXpGix55QYigSkgH+Ic12W154Oye3+
         raVSWerG0ziadsSXb02r6hqM85Wh6pANIQiw8RfoY4aUOruJSm7VFrJ23PVVathVHOcs
         LN9g==
X-Forwarded-Encrypted: i=1; AL+hErGMx8HnqfCUzmTez0o4x37hZClGLbX81NY/X7tZyS2zgx/kfZxoM80XXixurE/oF0CNtHooKLaypw==@kvack.org
X-Gm-Message-State: APuU4Z+lRcM2aTitiCVO4DHr3r9Xc5pD5q3/QI64nv6N/NA337Pwh49y
	Wy+JVgrCSaf6D9TRVeI7Z4CAznDOpTQRtpt67J5ypbJJ7RrWrDkcMeurBvQKZbnfKZ4=
X-Gm-Gg: AZFdTZcWOAVcSZq9Ypm91drqWjkYFE+CBD77mjriZIZMMXyPErlC78h3Cnef4T2+JsB
	8RciDZpz3c9nyaD/GSaF0MiXJhLAjyDroGknKo3Sjktj5ZtedFQxQl80YfeAWHeonpsZQUZJFDu
	19MLZVUy7nWEOtgg81DWZQ2gVaoeZokfuebX/oYN4JiglKwE2UzrgOTgu7NBsdQW0KiCZmKW3zK
	dCJ0X8cy4iqrjUsbbW/SifqpzLLFU/5HeNpkDRQ9e14fh6fBuHzCbfWWM1VfUZZqfHDHCYMRUYH
	0WiQ/HtxZYXY7p0RxTPg/ek/bPrXmXOXcKVMq3bxdlkj2JWAowu6/+0DgezJJev3uZNGE0G4cLt
	XEbTJIkKXZntcJnuZdfAHcDEcfNAJrt1WVdwWI3Pjmn0boEsK9hND3t7QmWunHBhqzxiRkI+XZ3
	yzItFP7ZF628+o4sfq+YnfUneRKRfoD/BUFw3IGXBLNZJzn991XwYh894QQSsVm2jlJMHU4HQdV
	muJRcT1kweQthCj93kd2BfxZsLoSb8R3ToAmhWTOoomzC3/0kDb3i7kENcnXWmcFCzV5Lo6iNGm
	5IStUgvqL4rcg4bUfQkA5Q57f434w93+2hp211GNLtP1Lvmwkr0TRGwg1wIxuUgBHr28Zlhr7B7
	0YgdQzmJ1nIWIHB9iX88kXOgVTQBf
X-Received: by 2002:ad4:5d48:0:b0:921:6668:9f4b with SMTP id 6a1803df08f44-9216668ad70mr485119286d6.43.1796133553841;
        Tue, 01 Dec 2026 05:59:13 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm319533876d6.45.2026.12.01.05.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:59:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Harry Yoo <harry@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, Hugh Dickins <hughd@google.com>, 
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
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@hansenpartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <aw7BfOwVJ0ghUIHT@minisforum>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <aw7BfOwVJ0ghUIHT@minisforum>
Date: Tue, 01 Dec 2026 08:59:11 -0500
Message-Id: <179613355111.412063.15718514507935111070.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: a5467wc9k4r33fku3o74wprgpj8od1u5
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DFE15C0018
X-HE-Tag: 1796133554-560068
X-HE-Meta: U2FsdGVkX1+bPoI5a6WwihSC+cxBA2ye+i6cj+hkg5zDMt5/c7ztgkggzkBlQnuv3zMytY4HMFH7M/uGG0jQMOs04BYwlDgg2A/0dfrBprvSM5Vie4HfTytiN3HykBTlYpoT0dFOgjq/IRSlGOw/MV+pHz5/780R0iWnDFd6WV/+JojthczDbeqMkmofJZo0e3jQRUJBzBH07iVquv7hHkaVPIX84q7BxPZfwXZn1gf7lVVs11tzuDImvzdJGbTNcBDlvs7REOgQ3eAL2Yw2w4yns+Lek+g/ZXScHqtHpaaY/kpcaQr5vEOzF00N2hdKzCukU9iF2khtATE5gDggHNhoD99hzvKoxtStpZ78feCCO8klgyE5hkFc/TWF6kSmq2ZJwJ5mqbUubdmXQKEG1m0ckoNSJpS0f7yVSUNmXiYthOwpHzCR/rSs4alRqKWr9mLCIKwYm4ak3oZOhBZTs286eHZX3efBkERIDkTMJe4Va27YLR19FmrICNNjsWPYqKxBwvOALSxyI6LcDI7u54n/KpVvlaG9sc1IGYVo5aUVjaJd497ptVTHjfJY+aPOuW/YRsKFny6wU1t8ZAs1YpVq9p+MH0bv537Ox6TTX6AegWlaOBTkvwhCEf+E9gq0edErJSmoffwA09S2HIPRi/B70QFkZpEVUV9uTrzXZF9BqmRbT6FEdg+S8vd0+mMaSWhwJoHXo+IncQet/+WRWit0hVPLeYUxgiKpytDCBIw+xi3A4YzMtlBGY2jgThh7lyYj1m90G+qFh2TuYc+hpQwZc1ODTUrbeuKcPwRXmdTs9qn0+MTCWYrU9h6uOxmhrdHsJCi7s7hc+6k10PQnReGfGhn7XY4EL6jdrRo9eL71XjopBJt/9pdD1oD8Kwg0kgNsrzBJlbgrAdWvOOyYmcWs8f4AY4iumgh6V6G4JhKFzsNDG+lb+EZ0woL9z1zJniDpOIqcto5KXea8WpG
 24x6713R
 vEcpdc74nZqSvMEbJfB+bwyJfF8hS8rJ8Ok8w8R+it+5GiDipEN2ZQEk6LGWDoi0MGzCrr1agQ0C0+C+bmb3hQphFYL+eMUreaFGRT++LawH4TNslfpQBx+WGA7ena7EFK9+tRqWiO6SwZmnjSQfg0dRQRJmUyMZNT+6YsSE31TxmwqLae7MB+aDujOf3yXl7WCMvLizVdJTq2jGjXrn1ejpFLParq3TIPuMHKWjnuXD4r24WgNEPaf2LjeXDTWpvbxBBZboLvtjD5QbrsExiVAEPqAdX2VuQJ/ti/Qaysv5dLXU0tmppCm+8g9ASM8JsxoP1PX3hHlODHoAEL2W1YYBQ0khQH/d/Ipfhpy7/LV8Ku19jwE996zyUjlh+oa57qMD3DBdShHYwd/2ufKxkCgpYuxu8AgKAxgdMsKYa5K6zYc0H6ZHGC+ua5NIZUul+CFbaXFQotna8/IGMt1Jhd944VqoCl+RSWApjEHM0uSnq+W2yOwhoAQPbZ2aHz/ZNEsYeXjYkAIeLLu+5pcRgM5TElgBCRODGM89dMKsVscOkE3UzuGcxFTQrbw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 13:13 +0000, Harry Yoo wrote:
> On Tue, Dec 01, 2026 at 12:44:35PM +0100, Vlastimil Babka (SUSE) wrote:
> > On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> > Gregory Price (Meta) wrote:
> > >> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> > >>> kmalloc_nolock() must not wait for locks, including seqlocks.
> > >>> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> > >>> spinning is not allowed.
> > >>>
> > >>> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> > >>> mempolicy_slab_node() calls interleave_nodes() or
> > >>> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> > >>> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> > >>> functions with tsk->mems_allowed_seq"). The same applies to
> > >>> apply_strict_numa_policy() with slab_strict_numa.
> > >>>
> > >>> Consequently, a BPF program that allocates using kmalloc_nolock() within
> > >>> the write section of that seqcount, for example in
> > >>> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> > >>> the seqcount can then even sleep in atomic context.
> > >>>
> > >>> Let's fix it by passing whether spinning is allowed to
> > >>> mempolicy_slab_node(), simply using the local node for interleave
> > >>> policies if disallowed.
> > >>>
> > >>> While not perfect, it shouldn't matter in practice, is in line with
> > >>> !in_task() handling, and slab interleaving is best-effort either way,
> > >>> unless slab_strict_numa is set.
> > >>>
> > >>
> > >> Should we just blanket ignore mempolicy when spinning is not allowed?
> > >> If another mempolicy gets added later we have moles to whack.
> > > 
> > > Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> > >>
> > >> I think then this just becomes a slub.c-only change where we ignore
> > >> mempolicy is spinning isn't allowed and always prefer local.
> > >>
> > >> That also makes the behavior consistent - no-spin = no policy.
> > > 
> > > I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> > > this?
> > 
> > I think it's fine. kmalloc_nolock() are usually bpf allocations from
> > tracepoints/probes that do their own thing not related to the main code
> > and its policies.
> 
> I don't have a good answer to "should BPF programs follow the task's
> mempolicy or have their own memplicy".
>

If you want my real opinion - I think we should kill task mempolicies
and instead convert set_mempolicy() to change a task's VMA policies.

I don't think allowing a task-wide mempolicy to drive kernel allocations
is any definition of sane for a variety of reasons.

-- 
~Gregory


