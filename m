Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33C24606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMboun/0
Received: by kanga.kvack.org (Postfix)
	id 55B256B0645; Wed,  2 Dec 2026 13:57:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50B796B0647; Wed,  2 Dec 2026 13:57:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AC466B0648; Wed,  2 Dec 2026 13:57:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 197CD6B0645
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:57:09 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A227B1A0419
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:57:08 +0000 (UTC)
X-FDA: 85499950536.27.2F186FE
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	by imf30.hostedemail.com (Postfix) with ESMTP id C851B80013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:57:06 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="AMboun/0";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.50 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796237826;
	b=Yw3xkKAkNwbO/kNZX/KzO+Lo2Jq9Rjv1OZnS85SwwD4NeHOCifBg/ynj7uxUcckJbnflYI
	cFUUUJXzMqKyl0s8fadhHizYQK1bECpwlB8I+R3Kljca5zfabXr+AHjttXjNrNbmbIdmAE
	dSTGKNWwkooYNE0Y61GLGCXaF1fjeXs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796237826;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9x/+sF6du1DMqiHjYKQ+7ZH6cyuvbvgXFHHW7ag/jWA=;
	b=RzjL40VXGXZJk+JGhC56CGDPA1bsleEjBxMijJDKG8R74VL8HhYhEY3OfBdEm+7E5jgWot
	z2BujwQ0UKf1pSo5JunW/4qDrYkeM+jE9DizKhATnNsMlqvMxgCfnfPhgfFTJD63zWWbEo
	+XeC/YcqihxXEmPsEgi5KfBLcSKtnwk=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="AMboun/0";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.50 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6d68de53053so10302247eaf.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 10:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796237826; x=1796842626; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9x/+sF6du1DMqiHjYKQ+7ZH6cyuvbvgXFHHW7ag/jWA=;
        b=AMboun/0mV3fFccUFt/8uKdNmOqXsDoDsrGmsu1yh8vHxUPsr2fWriqYmcOGYBNWfp
         R5UDOfykqV+Rd8MJTtbpCv7l10mNzrgEeNqkClFzwIcO2Ik/0f282dPHcxQesD32YjbL
         SNfqZezxy0EQe2B8Y1q0cmBRTabxzSSOVWgih4DsXk0oGs9cJuLd9VLBUWiKMJODxQO8
         5k49H4LgrLJPLjmQzEn58cfebOBqAc3/4JOxP+XP7/maUFfqDOYlkso3MebycqhQpDVR
         FpOQcSNRCu48cJ7Lv2TlPSa6S6g55kuTp1RTThYhHCIFC3Krh7yuLqOWTTyjdh0/kBud
         MOcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237826; x=1796842626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x/+sF6du1DMqiHjYKQ+7ZH6cyuvbvgXFHHW7ag/jWA=;
        b=cC/cxOF7Lcf918TlYQoI/ddbO536FB/Yf8DxDfcQFBBf4DtNvbfwLt42R+CFrnlEAT
         kPYIHOEri6x4RZWdjtGVgGzUd9Bn/MLGMp79RKfVdlmiao+qfJSjpa7XlW+OioInV0nn
         i2Yk81I5GQDwi6suc60XXO6JI3XBU8JsALEUWqzM/nTkC/Jr7AD3RKS0DVoV50+UDpO8
         zfxMyB4a8zCrQCNLqcfQci22qCQcnEca1KMH6aWBy/CRkflOo1FCQLKg0h4JVQb+XWIX
         dgrPp2pKMtfjuu98vukCHbBnxIrZByrObP9O6k2ePnYMN/f9xv517xSGhAwndmo3YxyC
         FHXA==
X-Forwarded-Encrypted: i=1; AL+hErFRkLXkM3G7pnd9X9usAPQlJq5U0VtZ2gQRi76XZZAUHVTYQp/aZxR4x2PhbuNEDjbDHNBPSv73Zw==@kvack.org
X-Gm-Message-State: APuU4Z/Xpyam0uU9a9BoY8jS1WtW/mPRxVUKP9XYps822LICNksMtnAI
	tfJBVSUYrWME+XJdxXnoJaeQ49RloW6QhZ8tArFlP/i6tie1BkoB0GQN
X-Gm-Gg: AZFdTZfvL5Bm6UhWVLye30SB9p0vkyJ7alVFK2pGxjnWL12uiJbxk22pDxrpCe7Pqxt
	YKd/1gXK7Vg+lgZeKm/Ln670ezLSaXbwryw6uqilBb/5dj+l9j9cu7WeRhlfoaCkND8wSi0frA9
	0lQvfs9YrMMW2UpuqiddxS3Z5BrwLQjyb8jhYRbyu8xLrH4LUMLHTpIVSSBpKrlcBZVO1ACcOur
	0ie7B1cvYO0Ygtsz2rO6aH6pZbcMnfe3zUVp6ctx11Eum+dwdG4+BCGo+jDW0oKD1FzKlkzAk3b
	WE8mvbzMIG7pT3P4H2aY4hZKIZDdibrDOYE4DYIrjD3J7jEU5coh8hCRvlwZnrMGtK35ATs5o2J
	muIbVjzaS2nyJbMPH0ILNEjZxdOFqGbsP96cy6HPUmgFiFyt3WiwCa9lPRpTeEsXDkQXT5sasng
	4Vs7+NnOFjeP1mddrus1Onjq5nmVoi8o+ruwEFGkbuMOminnL5siDBhueXpefNeVsf4z0BbBq+p
	8z2DF6l/U6YN//6BwfaYv+TQ+rllrh8ZKH+fXR87HW2nXbH+fh7ETrtpdKvP+kMIYvV1gl5lvui
	lTjuH1kN2hj9NLqX7bpaR3nluSlZyAPcNqc25ZhcHdrgeKM/PRXXpwLsvOtkHWw+Ief8lm95JE/
	2gGQO
X-Received: by 2002:a05:6820:c2cf:20b0:6f5:217:b0a2 with SMTP id 006d021491bc7-71b3920a765mr24247746eaf.12.1796237825678;
        Wed, 02 Dec 2026 10:57:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f784fsm29908544a34.16.2026.12.02.10.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:57:05 -0800 (PST)
Date: Wed, 2 Dec 2026 10:57:04 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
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
Message-ID: <20261202184825.2250433-2-joshua.hahnjy@gmail.com>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <aw2cCGYgk7XnIbv8@devbig011.atn3.facebook.com>
 <0b0086cf-456b-4db6-babf-3841c50845bb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0b0086cf-456b-4db6-babf-3841c50845bb@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: C851B80013
X-Rspamd-Server: rspam12
X-Stat-Signature: 6x1wk1ayetrm44h1bwnqsm95hi33meyn
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796237826-222112
X-HE-Meta: U2FsdGVkX19vm2xaGKuxnXrT3iebWPEDNvW9ogDieLr4pvDdoLc4UV1hqipsZ0zA0+DGXlo46mLkufuLumIOK4hkNAem79Xqmkaj5ww47bK8MJJZlf2SoUQ7F4EoKMseWp89MerqYBGhAB1RqWC9baPJPjPBCUUdY/iKRNZgjMwAqwR0QxDIbcQAcrWyd/NIWmQ6vjhvcctSfUqizY3wqsZTxkaVgL4Zm7bZdgyC70ohzseClV+kW12rakWcKtXcokCmcC4/Ppfbf7Hn/mFUct0Q/G+yaTTklPMtrqN/HIIV/cccctkk5QwJzuCBWT0DiGe4cTqs+01GS0cbGzI/Xpmz6K9yrcuPQSjYOBTpNqO+CNKS/L5J3xg2XPbOKXbhBSbPIZyrE9Sp1KnuA4BmSX/wx60W0ie2Ya0UNuaoapiny4gAafQnvxJJ+rFFWQM0NPoRXSvOc1stk13E09HgppmeP1/BC6yi/HYxMalzPgy10N3gb/pbh/8hy8NW0stZ5j79mWeNvh503Gq1SlVhv59T8or//Bk07SM/o9V3e1l+bCbqmWeQMkUjYo2KpxKviZohiEAcZYzE7RmRUI3/byVR/qc6Ib/iMdRz3ySN42fZ9G9cyEdJ9IWsS7GIql0GHH2Mgf1UhIOVJMk7e3pZGXl4W3E4amIM6SiLh9Pg7hN130kEfHYU4u93iKHBPQ451mFwAAOMTC8a2t0mOcMCnyQ4SKAIp+hBgVNX2XoTavzoDGfx+6u3WrRXA/AvUGBK+Kev+oCYgYeQNafLZB2E9yL0/d9tWgytfvAXgDP1/hNPG+S5lETVoQK5Y+OVbXYY9x+Mj8I/vlJhJXrgzBuTwaeKY1UBxVjQSqJ0PAuI7e4mBY73SyrWVt4zqP0GISXDXEpkC/Foir/pL/4dH4QQU9xenV7nJreYIIRCDCYW6AeCzGBkwVhvHAIwaFY+HCaPanrj1rXbKaBaKMbzlQV
 xY3P7llM
 qagOURGho3JNdbRlezrRUupZ6IBD9fYrutVfkfdgrxNPL+8zw3ocwKPg/ROgmu37fd82e7t3Rw7NjQ9R2Z3p23lzZM1S5ynYMbirV0pvlihrskvjtZM2fMwpLBT9fuC9Nq45A1hkcI+uDq1PsoXx8+06/mcALG6H1M95q/jmCcKpd8v8biL3B/upmSQc1GMGZFegvy/9IRUO063c4HEbxAAKg9vbrHj+vNdL+v1kZMVVwwXspPtc4wGUup7CT8crx+wSzpEDx6gCOJnEZy+foQveUgNUDdCEieidXSMT1KnPwKHZRyffeHSp2+WIfFXqZi2Z1acVwbbMfjtVR4AekJMkrylogBlf0icwO3zc3fnAPAjHOMVlZPF/GKLcEENocm3rZwrMrbxgEcmxBuZ2pY3nFo4Jef2+mjgxPabFTYrGnf96S6pQmgkoKHXkLGY8pdcksKWLj/gyCcRo1JFxrOvWek2amG5+TQLGDJTgU1XxwXwKpRzVZ6EKqOs0+xhAe9OA+U+jkWPJlqHpt2sb4aSC9DGbNszlgY/V6wk7sWWCpB0jo1Ds7yiAcILTAodu0xjuM/FYc0M864yiET6WOdApJIAKk6k3HvZRllzgjnUwk7+wxYKqejwXLqXbEW6Ve10g0HD6j2elBTP+HDX56Srwe29oX4vLuh+peqaMhv86krSMAQNAry5jrMU68MReX/l8qCn6dTytvdKc8Ntwv1ikewlAKn5icRrSQUDkFtYVIFWCzowKFxbEJyY1vMA6TT4v1ajlvGkfY4U0XQiowNvv2kqbPq6utyDAQd0ri3x+9Lpn/x3VjaHPUWWYSSkGIQqLXOKIpyLaITSk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:40:17AM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 16:55, Joshua Hahn wrote:
> > On Sun, Nov 29, 2026 at 11:06:56AM +0100, David Hildenbrand (Arm) wrote:
> >> kmalloc_nolock() must not wait for locks, including seqlocks.
> >> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> >> spinning is not allowed.
> >>
> >> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> >> mempolicy_slab_node() calls interleave_nodes() or
> >> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> >> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> >> functions with tsk->mems_allowed_seq"). The same applies to
> >> apply_strict_numa_policy() with slab_strict_numa.
> >>
> >> Consequently, a BPF program that allocates using kmalloc_nolock() within
> >> the write section of that seqcount, for example in
> >> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> >> the seqcount can then even sleep in atomic context.
> >>
> >> Let's fix it by passing whether spinning is allowed to
> >> mempolicy_slab_node(), simply using the local node for interleave
> >> policies if disallowed.
> >>
> >> While not perfect, it shouldn't matter in practice, is in line with
> >> !in_task() handling, and slab interleaving is best-effort either way,
> >> unless slab_strict_numa is set.
> > 
> > In general this one looks good to me but I just want to note that below,
> > we turn the strict slab_strict_numa into a best-effort case when
> > spinning is not allowed. Maybe something that is worth documenting?
> 
> Yes, probably, what would be the best place?

Maybe in Documentation/admin-guide/mm/slab.rst, right below the
slab_strict_numa section? Maybe just a sentence that the memory policies
are best-effort could be good enough:

 ``slab_strict_numa``
         Enables the application of memory policies on each
         allocation. This results in more accurate placement of
         objects which may result in the reduction of accesses
         to remote nodes. The default is to only apply memory
         policies at the folio level when a new folio is acquired
         or a folio is retrieved from the lists. Enabling this
         option reduces the fastpath performance of the slab allocator.
+	 Memory policies are still best-effort, and can be ignored and
+	 allocated from the local node in contexts that cannot spin.

> Meanwhile I figure out if we can drop mempolicy support for kmalloc_nolock()
> entirely.

Yeah, that sounds good to me too! It would also make the contract a bit
easier to follow as well. I had an AI agent look through to see when the
mempolicy is consulted, and I think without slab_strict_numa it's only
in get_from_any_partial() anyways. New slabs come from
alloc_frozen_pages_nolock() which just uses numa_node_id() :p

Thanks David, have a great day!
Joshua

