Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C876E60A2604
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVZW7bb3
Received: by kanga.kvack.org (Postfix)
	id C62696B00EF; Thu,  3 Dec 2026 14:11:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE5EF6B05B2; Thu,  3 Dec 2026 14:11:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AACC46B05B3; Thu,  3 Dec 2026 14:11:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 92CAD6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:11:41 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 15ACF12086D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:11:41 +0000 (UTC)
X-FDA: 85503616002.19.4193C7D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7591840006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:11:39 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BVZW7bb3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796325099;
	b=nevKodYwjv4j/7MhbEvT7pU/U+7v11UbPfbv7V/f4JEo33N87MzBESBDoDE8u+uUCUqQ+6
	A/qP6e5mF+YBxli7BG+XH1tON7KFLYYhPPuz22RETFxFP4gJXfR9rG0UyXgbjRqU6trG1S
	G6ZXsWqZ0dQkEd6lrxEvb188IOqWy1c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796325099;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TDTEoeVTpM/1RVeq4h2ePdlCUCBZjUwTZSPBiNYdtSI=;
	b=xd+VSFO2FmiZsIvIYCw35B65CAO9p2iEvN6yxPR7Hrg6zSYKjlRL+QIKIFHUqxvni6P59g
	piUkbbODtDJZUDTeGsmQp05/ZpqP6eqIjcXn4QPC55Vkxc9XGfihEuvbC8hjL76aWK1Onh
	OucDFBvY/fWjjjbZ61szGwns41vFO7w=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BVZW7bb3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5136341163;
	Thu,  3 Dec 2026 19:11:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3E011F000C2;
	Thu,  3 Dec 2026 19:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325098;
	bh=TDTEoeVTpM/1RVeq4h2ePdlCUCBZjUwTZSPBiNYdtSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BVZW7bb3illpuwdryMnF7DjPg0qDCJ7QGqQoYNSuwZ/q5shRkN2U2FTdEdXsaiiF7
	 GYM/VHtMchAQxKvJQzA18pkQktowBPkngGGeQxLhWdYcwKyeeVTIM4jkFKUzLP3OJf
	 rqiZ4+ZSqvxex90Ea6DZM0dMgigcU27KcT7g/JNIu2mkbcr+B0A9cn0g9ZcbeNOndE
	 ehdQgGLM9o4pdqGj7S7s6PbHUYqniIorORto4F/KGH1SvVWgeST9moEZcXgQ9tWC7Q
	 kabNkPM/0v8xO3n5gBO5oZ7HXQTkSSM9GA77HCNlXwR6trLjo8IvkQtL9eNKdBv90z
	 v96f4Es66yywg==
Message-ID: <sashiko-outbox-248471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/19] mm/mglru: make generation page counters atomic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhengzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, "Aveline
 Noir" <jm5905938@gmail.com>, damon@lists.linux.dev, "Ridong Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:11:35 +0000
X-Stat-Signature: 6guktd5xqxw7s3kqfn43y51km6wwy49p
X-Rspamd-Queue-Id: 7591840006
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796325099-222757
X-HE-Meta: U2FsdGVkX18kdYRPq63B/F3W/n8aWEbn3KkLtvb58mlKOCy2XSUsynIL/kVbvmjihc58Ev+ZrM/w7+m0wcTtpQL8CNo7lK569IfMOQCl4tIBlJqbn2tLvFO0C6FEdjlSpZjb3trLs257tJEc5Yu/InLwoQoOfV/G3/SYXMQyaltjgq6+ejYqxVZtzASbcCgAzC2qNziOVBSmSa/BFkKnAAvr2qu9A0ggrsW7PFQYQgNnOLCvLCxSyZMaU7pBHIf8C5GUOqGGmsm/CkYZ35GCKuzYgzFLz2wvBDE8EwkymLfyjBctT6HREJ7zzcaaeo6zQtFFWNePZHXYvSKiEKLPclY6YDd3+b/hjEts6CIv/B0Gw3cI26TaDTmgIADZaap6NFrjGkd2QzwVaXq9dNkVIHQAZR9RitZAvrIfr+lvcy9MH/5n9LTtAuxnHQp6Iq4yP790I9esO5N7+zu+XnEsYjenCFwwHEEbwGO0mj1wlxYwuUWPxe1lodS6YX2d+WcXNCf9Canp/PH+Bi5H1qnkWZQz/1xi9btGuXjQMkpkuWv+nvy0UUC9p3STox81k20Sv2Hqc+Ve41mcwfn2D54TAx1urPi9p4L+4XZs083iVTHunH4JFWpSWLxl0feKPgtlkyUre/fUl3HPV5ozDp63gSEE4CbUe2DIf8k67+c8IjgwJf4/ZcrmYGMTJvq4serl8iK+yQjDUkl5R1fZnIDhzyeSYxVL+H+MMTktsusWBUlFB1B8LY5UFxvmAyq2QRsZqzJK1/dV069yztGdGLTLqsQPp7b+cWlmHpDEwOevBxqrN6jgHsEeNgs++DyzGG1BWGPr9J+JYSifA1e5Z/O7OhaAsCRJRSb9nN8IeTCMFKtPipQlQ+flrp3WNgvlOeVegua68qM9MYIoMrW7VFGwrucpTXLP6i9OA4lR3RYeiQ92s6/w/Q9hwZIVrXkYYr3mCegBxD92sqHNY0V6lLH
 iiDvinxA
 mYUO2VwUbz2IZse44jCuT/cx6SIbn52ahvHJKGsa3sQB4/BoKYw8SuqciQQIHuwmOaZwT6qtUb+kxWy5PX6Yrge11Fp71IKkj6PKoXD0Bu7qsRujcM4kdOnzRpbZcWB3o7NegR+nMePcZg+g/pGKZWXXVbwsUJ4eFGVbYJLwICFQBj1lUNPCqU+csuyjMtJP+70pQFvZr1XPdxmhqqeKO5XCqTl81cjjurmnXUXI68MFDzya8kKl2c/KkF97Sssil01lsVdLfg3f35isZvxSAXkzKC+pa5zi8GTnE1MzsOM2L156BtvxK9cLwtdt6w5nVOVMOll3x+tNNFxfM2bkpeA8GKJfNfcd00ihpX4o24a1w4L7lOIQIZoygSqOntLrl+pMwdXX6tmjLRMk4Of+1Sve/FnoQYkhIyyvHqKFPLSp/2E5rpUqS2PRZIgndFEmcUrWq94HR+/nVyrCg5Fa8zxrM3IcohghTrJNBqMFihSXr5YBFsMMXXIQy5i2sB77pXlDRzkcGhyuCMnqQhiUUpkjIFlvz8prC3JRFeTYmYP+4kq5QBBIm3Dme0paxN1VoD/YAUu1g0LSw/WM0ebzYu9ZpvCSqgAVNLGVZswmLFZcg/wj/TyLZblws8gLVZf2faZT25eOr2+EjHx0uN1yTv0FswrZV/s7aG3TvUAa1RO519iNw47JC9Dyo+YKxDdgj15PUJD+YKkFYVHmbdwAZRsDtHzOsBiIIZaa/PLtS2wwEBR/EI5eLfrbhklI2KhxMWOexIBQcuTtO8diq9WQtqmCMHLafACid5mI0tCWOhSyLpyFOlZG6AgphpBf8uu8FropjGUIhmZhYw0oTJDPwU6AjfGpQTEWSvQJNBa3MbW9ooTx+SIonhcQ+ksMN+s11TIuE++c9M5jSoGsT1shZhYEmL3SxlCjdYc4hLESLyuD4QAUwyzhq7xVbKhmqmL+KfvUuESaGwEOPhxbuBkjlmBXxH/Ij
 abIlptIh
 yIG0wVioSghRcJYUBPjmHo3m3Dpeqi7QDAsdgV0ea3DeVIfHocCIXSkW4kFiSEex9oD29AWm1lRaGo920M3ZUHp+TD7MYHnV8BsmvfJcpdrW4jDYHwHLJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/mglru: commit message omits prep context and upcoming
  lockless caller
--

commit a2034c75d6befdcd48b6458cbf4699dbb663c968
Author: Kairui Song <kasong@tencent.com>

> mm/mglru: make generation page counters atomic
>
> No feature change, convert them to atomic so we can update them without
> holding the LRU lock. A temporary underflow is fine: readers clamp a
> negative value to zero, and the counters only need to be eventually
> consistent.
>
> Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Barry Song <baohua@kernel.org>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Reviewed-by: SJ Park <sj@kernel.org>
> Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
> Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> Tested-by: Tianyi Chen <hi@tychen.cc>
> Signed-off-by: Kairui Song <kasong@tencent.com>

[Severity: Low]
As reported by Baoquan He on RFC [1], should this commit message state that
this is a preparation patch and name the upcoming lockless caller
(folio_inc_lru_refs())?

Without that context, reading this commit in isolation does not explain why
lrugen->nr_pages needs to become atomic_long_t or what "the lockless
updaters" mentioned in the new __lru_gen_reparent_memcg() comment refer to.

[1] https://lore.kernel.org/r/aoPGI__XtDJ08I96@MiWiFi-R3L-srv

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D5

