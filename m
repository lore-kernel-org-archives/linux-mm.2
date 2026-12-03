Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1515C606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbpR1a+2
Received: by kanga.kvack.org (Postfix)
	id 35FBB6B05C4; Thu,  3 Dec 2026 10:08:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29B3A6B05C5; Thu,  3 Dec 2026 10:08:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 162A06B05C6; Thu,  3 Dec 2026 10:08:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9279A6B05C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:08:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 202B64071D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:39 +0000 (UTC)
X-FDA: 85503003558.06.0D68BC3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 19FB5C0015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:36 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IbpR1a+2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310517;
	b=duhdI7U2FQZrBs2zfzfT0t3nPk2GhB8SLDVsis3qxRP6fvbERgKlDegF+f9xpxDLgbfoX5
	s0OXv6JKRh5SF7nSTh/IcDzYxwIC106Qpv3E25zTrjHPBqSf0WvWGFvvDXDKO611Fq8JJL
	DiJXq90+eWJdRuD6655DzmoOtgS1iUo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nBCZZut6NEJtyIAHdK8MnPE19tpv1rASBocwU2Y+ZVM=;
	b=ln7O7GCle60qiX3CRj7KBUFOOes22FphnXytPW1je4VT8VOYriovgqNEz0Ll+wpw/HFRgF
	cWeZLVG3B30XRSRTecw5Oo/nqvFY3UfBRh85WED/FlnvQmhdmgkd39AZbQcs0dGLcoQ+Ri
	Wllq3sDeXhYjPJp/toH05Z/Tg4tGLWQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IbpR1a+2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F37344377;
	Thu,  3 Dec 2026 15:08:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 608D11F0089A;
	Thu,  3 Dec 2026 15:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310515;
	bh=nBCZZut6NEJtyIAHdK8MnPE19tpv1rASBocwU2Y+ZVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IbpR1a+2jAAUy1PhGCGsWEzIvHUTd8PGp9nSywm20ogxLmTkuKJcz9t5A0FG+N4Td
	 uPloTjPpEwKu8aoOvq6xKuP/UCfQaQsyN1D4VY4/m6DCrn96fP5I7TgENlh/xSZsX9
	 nXsl+lbsvNJYaydp3FNyAO7fg4g0vSxBuOCqYcAYcycL2Cafqq/CB5YTeUvk/VtWLD
	 b7rU9fkYVG0jinRIhMNyC+VhGvtsA16sBqDiES5zVtcNJp4dwAPrAcarFu+d/zqzod
	 uj387fH+ApsoS27eWRj/W7qbE2LCIdHkefovO1EgXdl/KPwSBt0hjWNPhf76/toDmQ
	 gEBx8Y/zncZzg==
Date: Thu, 3 Dec 2026 15:08:33 +0000
From: Harry Yoo <harry@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, "Liam R. Howlett" <liam@infradead.org>, 
	Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Amir Goldstein <amir73il@gmail.com>, 
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>, 
	Anton Ivanov <anton.ivanov@cambridgegreys.com>, Johannes Berg <johannes@sipsolutions.net>, 
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jason Xing <kerneljasonxing@gmail.com>, 
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>, 
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, linux-arm-kernel@lists.infradead.org, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Niklas Schnelle <schnelle@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev, 
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-um@lists.infradead.org, 
	cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
 for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
Message-ID: <axGErSYXcGHW7dTh@thinkstation>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 19FB5C0015
X-Stat-Signature: orhrtgkmmaxdzufqneqomo3yy4xqz3eb
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796310516-209308
X-HE-Meta: U2FsdGVkX19UgV346uscr39dG800xQFGWSfv6G7eFrJjc3Rar9+Iu6F/jtG4A41uvMeftKTkW89OBMS5TNBDeYD/c4aP6godklv7EcEGeQd6Tnvyq8t0xW28t8PTA4slVw0EUGcoq/7ZruGOF9HBrIeqMUryc8llXtcqf1OYudWRVkXzTvKfrEdkybK+BxRefUzVyzCyYN4wbdV0UGKlH8IAszCI8Jn9Z6ENqzgu5vhlh17sxwkFxu3UeApn+Vkoj5dc6VFcUDjA4Db8nTD+MdkfrAmwyK0osdzl75vMCQkoKSG3Wl0eUmBdRAW2k/MN6hyimMylmJPcXZm2q7fWBkcB9emluwMJHijTWnzBaz9nXX/IZRc00ZD8D5Oey1pIoq2MNgPw/assKyKmk2L4BxQbujk4mLPG+dG0kD0IfcG/vRd0hg4zi6zfzBzVrzllksj85Rx4geOmWzjB05w37CbpNE+WjlYycW0yCe8qAsZ142uAYonW5dYveZqmO0yPwMhpYKNMznCPAlM6RodgFH1Nvjvv2ausNbH2dMOsI4oUXSMe8CbNXu8bwJ6i4rN0BUN56imjMD9EMzuHT10OKWYxHlGIJ/QJD99IHtSqEgthsDTL2JWcdm7UoaZvQ7JeQTDNOE4SzxN2jtTNzLu499Xo0/LRdJQ4tk9gwjfbiBsIPtZqODDMdOY0itvorwghlo7nus/6rFqBTQvBhcW1A7xVajtzmbnNJ9qkfwhxWmxAU27ZrPq8EkTSMEumyhmokfT9DVHkIV2Py+6jOzOvilZW1B1m2SEsauCVoaKlkK4zPgTUpPHes0eZmiO0Mk+Kk5P3oQmp6BwWVIbQyWdGadn03nPkbuJaNlXejxAAEM/wF3tGMgCgSuavMDRPC3NPkoyiXFl4CFUwA4A1KOqaomvI+eFxaBOSqxLmHkeUKqhuT237irWpkOGxFjSHvHhnlGA9ij3Rb06FJKCJ0eC
 q73evOXQ
 6XtHd4yCpgqTvI/oQLyrAQL/dSixYKDBfRt4rsU3hdrIbt0dUI/LjbSuP0g369pcRkjHBVwWYQSlS7lQl7xJgYVMmMjE9RLdHdBoNsX6NjmILcjRSn+aSU6JwNUdX9N9VZTIP3A0mnPuJuzicrefQIOXNmDaoUY9DobIiqBU7FIHOmf/UYaV9bd5Q5HHFXtbuyG1DN7R4aegT30EiD8Hk81elAD3hkDKoIu6sumRfNXUsmvUqK7nvRfxqgl4elnDc7qrtzfGAIsKne06L51DRpLx8qZjGt+sficMsd3edFat1X8tjEerWkx+3qoYHLMSqNyOup9jGB19opfoCUNnkTNGsp3WWY5DUPL2D5Im5fah1xBGHxEIqejn/eSlC6brahSz3Trhe/+Vv4oLLfbzDg+UEdv7R9+d3SHAtp8dT+TDBSkj8eEi7Hlb+gNRyTcdPVV/8m0eQm0RUPoQQYW2K+7mAyCJCnRFf5hkl6MJyzGXN8nvYYrKHrIx40/8eMTe128xVnXxjt65xCkVIcUTwfZps4OkP2aCY8TuLoIZdxu2gsqCDduvjKbUGG5c3KvosHqwz7bWlXnQO9U/mHlJhOW37eKGxcZG8eyHTd5s+MqGT35LOodExn3x+arLShtU99fJ/oRXN02Ju+2vF4DeBBaNEpuEjiAmXvNtKXfLex2HnSZ7zvbEJV4BBgN6PebB2tvRKmkwEg6M7cZk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for the all ACKs and reviews, folks!

I feel this is almost ready for mainline but given that we're already
reaching -rc6 soon I guess it should target v7.6. I will give it a
couple of weeks and post v3.

-- 
Cheers,
Harry / Hyeonggon

On Wed, Nov 25, 2026 at 09:37:01PM +0000, Harry Yoo (Meta) wrote:
> TL;DR
> -----
> 
> The purpose of this series is to convert existing slab users that
> specify __GFP_ACCOUNT on allocations to specify SLAB_MAY_ACCOUNT on
> cache creation, to reduce memory waste for slab metadata with
> CONFIG_MEMCG=y && CONFIG_MEM_ALLOC_PROFILING=y.
> 
> Longer version of the cover letter
> ----------------------------------
> 
> Currently, there are two ways to charge slab objects to memory
> cgroups: 1) specify SLAB_ACCOUNT during cache creation, or 2) specify
> __GFP_ACCOUNT on allocation. The latter method made it impossible to
> assume that certain slab caches are never charged to memory cgroups.
> 
> Since commit d4404b0f5b8b ("mm/slab: stop allocating objcg pointers when
> unnecessary"), slabobj_ext allocates the space for the objcg pointer
> only for caches with SLAB_MAY_ACCOUNT. However, kmem_cache_create() sets
> the flag on every cache, because any cache may be used with
> __GFP_ACCOUNT.
> 
> As a result, sizeof(struct obj_cgroup *) bytes are wasted for each
> unaccounted slab object when both memalloc profiling and memcg are
> enabled. This is suboptimal when memalloc profiling is used to
> profile memory allocations on production.
> 
> So, let's make memcg charging opt-in and stop wasting memory!
> 
> New rule for slab users: a cache must specify SLAB_MAY_ACCOUNT
> (explicitly or implied by SLAB_ACCOUNT) for its objects to be charged
> to a memcg. Otherwise __GFP_ACCOUNT is ignored and triggers a warning on
> debug kernels (CONFIG_DEBUG_VM=y).
> 
> The approach is quite straightforward, but converting all caches that
> may pass __GFP_ACCOUNT without SLAB_ACCOUNT at once is not.
> As a best-effort approach, I swept the whole tree (with help of an
> LLM) for paths that pass __GFP_ACCOUNT into slab allocations either
> directly or indirectly.
> 
> While I tried to make sure the sweep is exhaustive, there can be a
> missing conversion. However that is not a correctness problem:
> the objects are just no longer charged to memcgs. Patch 13 adds
> VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
> missing conversion.
> 
> Patch 1 allows passing SLAB_MAY_ACCOUNT to kmem_cache_create(),
> patches 2-12 specify SLAB_MAY_ACCOUNT for the caches found by
> the sweep, and patch 14 stops setting SLAB_MAY_ACCOUNT on all caches.
> 
> Memory savings and testing
> --------------------------
> 
> On an idle x86 VM with both memalloc profiling and memcg enabled,
> slabobj_ext memory (the alloc_slab_obj_exts entry in /proc/allocinfo)
> drops from 1,280KB to 910KB (-29%) after boot. The savings are expected
> to be larger on real workloads, which allocate far more unaccounted slab
> objects (8 bytes per unaccounted slab object).
> 
> Each tested cache was verified with the warning in patch 13:
> I confirmed that 1) the warning is triggered without the conversion,
> and 2) specifying SLAB_MAY_ACCOUNT resolves it. However I could not test
> io-pgtable_armv7s_l2 and sun50i's pt_pool caches due to lack of the
> hardware and emulation support. So they are compile-tested only.
> 
>   cache                  tested  environment
>   ---------------------  ------  -----------------------
>   radix_tree_node        yes     x86
>   maple_node             yes     x86
>   buffer_head            yes     x86
>   skbuff_head_cache      yes     x86
>   fanotify_*_event       yes     x86
>   smack_rule             yes     x86
>   io-pgtable_armv7s_l2   no      compile-tested only
>   thread_stack           yes     ppc64le (64K pages)
>   pgd_cache (arm64)      yes     arm64 (64K pages)
>   PGT_CACHE (powerpc)    yes     ppc64le
>   PCI_DMA_*_tables       yes     s390x (zPCI + vfio)
>   hostfs_inode_cache     yes     UML
>   sun50i pt_pool         no      compile-tested only
> 
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> Changes in v2:
> - Rebased onto the latest slab/for-next.
> - Collected Acked-by from Jakub and Reviewed-by from Casey. Thanks!
> - Patch 1
>   - Resolve "sysfs: cannot create duplicate filename" warning by
>     encoding SLAB_MAY_ACCOUNT in create_unique_id() (kernel test robot,
>     Sashiko).
>   - Define SLAB_MAY_ACCOUNT in tools/include/linux/slab.h to fix
>     the build of tools/testing/{radix-tree,vma} (Mike, Sashiko).
> - Swept the tree again on the new base. No new cache needs
>   SLAB_MAY_ACCOUNT.
> - Re-tested all the conversions on the new base.
> - Link to v1: https://patch.msgid.link/20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-0-096800aa3330@kernel.org

