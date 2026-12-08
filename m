Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB706606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKeow5ui
Received: by kanga.kvack.org (Postfix)
	id AE0F46B05B0; Tue,  8 Dec 2026 16:59:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A91C36B05B1; Tue,  8 Dec 2026 16:59:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A6F86B05B2; Tue,  8 Dec 2026 16:59:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 706FC6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:59:47 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F386CC0263
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:59:46 +0000 (UTC)
X-FDA: 85522183572.28.A00F03A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 23AE74000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:59:44 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CKeow5ui;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796767185;
	b=vQ7zPgx/5VSmm4ealnRusUoe9xYh5VXULbqF06p46QJcnHa+D/qDhTnjHbjMBB6anbhtWW
	JogQBw+QV+JWSuiLyQQp31afbROH1bwM/GSZ9ZZCniA5b8LQcw0j4eMRlaNrzmz0ckVRcf
	GU1NBBS3khaxtObVoTxPT6AXnXXQeVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796767185;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DkC9lGW2v/Fm6fuQXVz0qMx512mlh1pLh4YZwyO/3Zg=;
	b=8rjfDBBZ++Dt5r1NMmsYODZjUZB/Mf5kTptXlxI6cfiFo36HEZ4K/dOOwV5ginhpeLgiej
	/yqceplel6pbfSGKDJyoDpJ4xAeJXskzwSjc1U4IxqJITZ+HadCLuHqfu4b4QxDFA1hAz+
	bo97G9f9PX8RB7Eb8b5X24p1oHjBSug=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CKeow5ui;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 982A461302
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:59:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E9F1F00A04
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767184;
	bh=DkC9lGW2v/Fm6fuQXVz0qMx512mlh1pLh4YZwyO/3Zg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CKeow5uiIoe3CpwjUjisQHLjvsa8pT6HQDPud9RRRK7lPMEwb/0pNPoXI8nZFc1o4
	 69nNdKdmpiFKuNG6DrmiZOsi0mCHypY4L9Cl+MiQPkFnLj20PBztbx8iDindOdDGO3
	 zMbtObHirR4sL9f70xpDmp3gYSa32C277WI7VkaE/rRlgwifP1hIgEdZQ0j9tXkIRw
	 aIGE/nwoYt5TuKWx1aWSZ4emv4rweY9L2Tf5e4ZUc/iQFBR8JU6bAdyGgOyOUpkrFp
	 VcQ5K30XfeHW+UBFrb9dGDPt5OSGhBudJEzY765Mat6Ax4Of8Q4UdyWyxiksyccnaU
	 RK7Yov119T91A==
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55d30c054dfso2397481cf.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 13:59:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFsNcfyj2vvEic8jXf6iF/hmjHMHhLN204TtFoXxNGLtgncIfCEYbfajFSzOD/JLN8j6h5Us3XJGg==@kvack.org
X-Gm-Message-State: AB4q+uElj7x/q5pw0RQepb7sU+HYM0swnkx1QXK4JvYWBonCDt8hctou
	dfYLLQZH/4YESAmtpSzum9/l2JY/Q2bhqU4H1CsOUfHdpT8edxASHBt20YexPrvMXSqUzODV9BX
	xb5T0Cio5PcRtmK2WXch4wgilHiWBP8I=
X-Received: by 2002:a05:622a:2282:b0:535:1f7a:e29c with SMTP id
 d75a77b69052e-55e7da5f5bdmr5975711cf.37.1796767183636; Tue, 08 Dec 2026
 13:59:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
In-Reply-To: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 05:59:32 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wnz7fMM7if-5LZzT6gaYV2P3Uq-Mghjqs+x8gpS4_DCA@mail.gmail.com>
X-Gm-Features: Aa3M54ogb6f3dW4pKv14sYB3ITLxgaz7xR_0_b8-4z2wjYZp0i7K0hQUx9TXtWM
Message-ID: <CAGsJ_4wnz7fMM7if-5LZzT6gaYV2P3Uq-Mghjqs+x8gpS4_DCA@mail.gmail.com>
Subject: Re: [PATCH mm-hotfixes v3] mm: memcg: always move nr_pages on
 reparenting for all zones
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, 
	Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: a6qcceugqi6ecj8ht666bgcz1ray1ry7
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 23AE74000A
X-HE-Tag: 1796767184-409473
X-HE-Meta: U2FsdGVkX1+YsWE18SZCwymEy3WA+9VKQnNQ/VhynN3D9zctlH9L6WCTqRuj3Wn2Y1d9drIz3Bq+kQ+NDwHxWW+puk0bqBx+L4Tr/GbKznVu5fyAbvzYMz2g6QI8mU1MfNiv3K1ap8Sv3KsDPuQb8Uoo+eYysKtQyYoRnbQWblgYMemSJH0ANI+Cc2Np+HuMALG3Ouoj0n4327KHLDBW7kBzwtt4oMRDYkkj5jK9RMZM1E+tQQ5y82JlHCdenBNbgyTvN6VdRcOVOalMW2OwRdQTYB2YFOVIJyePHuHXA7tGIkbOgZZ70Xb+8crZrd5V/IRqxNqgs4j6OL/RMcWkXjlhgp7wlQ5QZ3STeqMsTaR0r+2UtsaoSSNYHdq0wx8xpViFSxN/cNPFgelP1aMun4ucl33K9JcNQFAtRIkdqQh4pUQ3SeeERAofMmg0l8GcTW+7g/NC4hT9Rooako6gM23OVLJEhGGPbi0NUCnLowt1R87emHchpij9rT3AxW7IB0PAP6z16o7cxVjNRMAB/MjgPgomXgmCaDgIn9a8mwLiDCSF+dporLe8DA5mGlqSLlyuMnFlatplqiRmKaVAOyFjM4YbPsxQsRELmKnUE29KMclA0inMVu+oRAs5m+mg6Bjf2zKKuLiEWScn1ls26NJS8T1D1i2+DmIxkaD+Sd2cvj88IhT6II9+uJ6+P9gcTcDBlzArsGbZod4gT6KxfdTFw4PTBmFU+vRHImu2ZOo5S5+cwlmky2UJqaCQ1yTWb8rLv6S5bwKiPV7vTxJk0DcTazO1ZSZH75gGXyzz34CbA8g/wg36bYbiFpeZY/VWEdRBOwLF0/1bCbz3uRFlLdJQJX2lTtomg9PgzS0szHtJeItxuRUcCuOXyJbyxwSc7pQnWJT69LdRz4cWgPRQVcGGPtdV/gRcE9RT5dPLq9537V52dvmUB7JS2fYgFv37GPUV+vQcApLjRiQuzDX
 lXCJwHsI
 4wmwitIhtbBgrKFTw0pRSHaj4zBXGPoLQhn6lfVHO1caeanqeBbD4sbmpuCon5Ei0WR1KiRnTg2+8mJjOzJ3kbeD9uT6BYeVC0Yn62mebed1i6nPXDs60FjMOqjwqyw8N4VvVhoFwG1rXCgiRjGy1PkdgsqC/mGpnh/Ah1aU599bx/6s4K/JQ7KSjFYr/sNXA8sVgIqE/oMcaeQegq0N9zgZs3KICvM2Y4+qIJgFA/7NyYWIzqlFkcCIP9LptMCOLUbSylcCRGZyxbxMzCm7hFOiQA5EcdHf90FUKcTbWKlXuXvZXQd3VrQdqUVZXZ1YnW9u55d04+l03VM9fbKDy5nx5nWc9ZqNrrwFXv5TxDMFQKdZ9tST1Fvy5yf5Z/Sn2cvL5WjhjY2Pfs+wTaFP9r3/eV+E99S2q56xeFTC5P4S1tecA1hkjLg6Gtadug7m/um7taq4CIiDKjfIkqBQRHa35w9k4OXfvzlxWsaw7b4zXHKC1bq0FAqk11fjw3OQWRAzX+gl4EOBui1VDlEU/FbqHvMre04pWOP3aAVkkNJnWrjZoQPWyE47yjrS3vnuGBPucTuDNnIKrTAcoIepnJyp3qIZH/LwKMzsPiAX7qedck5w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 7:14=E2=80=AFPM Harry Yoo (Meta) <harry@kernel.org> =
wrote:
>
> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> updates after memcg reparenting") made the MGLRU page table walker apply
> its deltas to the first non-dying memcg to make sure they are not lost
> on a child memcg whose memory might have been reparented already.
>
> This implies that the parent of a dying memcg may have inconsistent
> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> to the parent first, and then the child's folios and nr_pages[] are
> moved to the parent at memcg offlining, so the stats become consistent
> again.
>
> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> offlined while the child memcg waits for offlining with its deltas
> already applied to the parent, nr_pages[] stay inconsistent and will
> never recover. This also leads to inconsistent Active/Inactive LRU stats.
>
> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> child (it triggers even when MGLRU is off) due to a non-zero value
> in lrugen->nr_pages[]:
>
>   WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kwo=
rker/2:0/32
>   Workqueue: cgroup_free css_free_rwork_fn
>   RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>   Call Trace:
>    <TASK>
>    mem_cgroup_css_free+0xc0/0x190
>    css_free_rwork_fn+0x121/0xfa0
>    process_one_work+0x98b/0x18b0
>    worker_thread+0x4e6/0xdb0
>    kthread+0x314/0x3f0
>    ret_from_fork+0x5dc/0x770
>
> Fix this by 1) calling lru_gen_reparent_memcg() even when MGLRU is
> turned off, and by 2) walking all zones as pointed out by Sashiko [1].
>
> When MGLRU is off, its folio lists are already empty and only
> nr_pages[] and the active/inactive LRU stats are affected. This adds
> a slight overhead in the reparenting path when MGLRU is
> disabled at runtime. But let's fix the correctness problem and avoid
> optimizing it prematurely with additional complexity.
>
> Skip gens with zero nr_pages[] but only after splicing the list, as
> it may still hold folios of another generation. Document that as well
> as it is not immediately obvious.
>
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg repa=
renting")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [=
1]
> Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

It seems to me that this patch addresses two distinct issues.
Calling lru_gen_reparent_memcg() in memcontrol.c addresses yet
another issue with the monster that is MGLRU runtime switching,
while walking all zones in lru_gen_reparent_memcg() fixes the
relatively straightforward issue with offlined zones.

Ideally, these could be split into two separate patches, though
I don't feel strongly about it since both fixes address similar
accounting issues.

Also, reading through this code has completely drained me.
These corner cases are real brain-burners.
There goes my energy budget for the day. :-)

Reviewed-by: Barry Song <baohua@kernel.org>

