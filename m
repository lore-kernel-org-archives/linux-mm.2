Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2347606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=iFF2Ibrz
Received: by kanga.kvack.org (Postfix)
	id F270D6B0682; Wed,  9 Dec 2026 22:16:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED8216B0683; Wed,  9 Dec 2026 22:16:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEE046B0684; Wed,  9 Dec 2026 22:16:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 79A706B0682
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:16:37 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0E53E80614
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:16:37 +0000 (UTC)
X-FDA: 85526610834.11.3965065
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	by imf08.hostedemail.com (Postfix) with ESMTP id 09ADC16000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:16:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=iFF2Ibrz;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf08.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872594;
	b=e4UUikSHBiFhjOvJq0vKXIYyEq/sNAwSfvxXeSOCn2P0obLXNdk0gS/w0KgNuJmAYsSAAo
	02MMp003x/5bRcTmM5zjGGzbL73/Nwiv50FnZhFOWbh0EaTajecGBjsc5kVaplmatAyqir
	9WObSl23+rPFUgcngNOr/NGkRi8M5sg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872594;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yNXqPAxKuMziKxx8tZvoFgKvAA+p085Mj5p2xu8reJ4=;
	b=YgHnbuxmePF9cX9ZVBLVBLBaZ8HHWaaZ16Y/yqlN50oXPvYc6xSctyECY0KGukx6wXq69I
	qfIdnXsBECLT8ct3nHvUkN5Z0SZlr39hDF0Kkz6FhUcm2eWVAqhqeh1N0Dgq3DZuYhi4gA
	zOlWbwYWBmLYhIO3e+Bbw6k1XEEqfJo=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=iFF2Ibrz;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf08.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796872589; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=yNXqPAxKuMziKxx8tZvoFgKvAA+p085Mj5p2xu8reJ4=;
	b=iFF2IbrzXpNPalv2GIcxl5GYg7+ICAUhpTdN5IVt14kTAddYGbTOILiBKNXEjSY2f4XPekeLuBqPBIfzKDU883BrRhe1uqMAoRmVUAD3cI1dXcCu3YJL1LmsoBfzqOOGfyfAW1iktFbg1E9Z1d/sKFOB7U+QMoOJyMrP4OIThBM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGvM2JH_1796872587;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGvM2JH_1796872587 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 11:16:28 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Dave Hansen <dave.hansen@linux.intel.com>,  Andrew
 Morton <akpm@linux-foundation.org>,  Michal Hocko <mhocko@kernel.org>,
  Shakeel Butt <shakeel.butt@linux.dev>,  Qi Zheng <qi.zheng@linux.dev>,
  David Hildenbrand <david@kernel.org>,  Zi Yan <ziy@nvidia.com>,  Rakie
 Kim <rakie.kim@sk.com>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [RFC PATCH 1/2] mm/memory-tiers: move pgdat_free_space_enough()
 out of the scheduler
In-Reply-To: <179685702971.3270528.10469465011601788209.b4-reply@b4> (Gregory
	Price's message of "Wed, 09 Dec 2026 17:57:09 -0500")
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
	<20261130215258.2202513-2-joshua.hahnjy@gmail.com>
	<179685702971.3270528.10469465011601788209.b4-reply@b4>
Date: Thu, 10 Dec 2026 11:16:25 +0800
Message-ID: <87o6at7rli.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1za1xgki8wkc9ryumnuazwxndpez3xay
X-Rspamd-Queue-Id: 09ADC16000A
X-HE-Tag: 1796872591-825614
X-HE-Meta: U2FsdGVkX191aEv/VnBitfsXrG+kEOORSnHWKggwPoMW9ksBkW9hS0eGQiR2fzqUs2bqUxEA/B6rPW4/tQj8fHRG9+ll/WvSwWY+MuwlN/lyEiwEI6qL0rk+GmPak88FvcdmX2JoZ2MvmbN3OrzZgHE50dmb3b+lrxwZqCsBvEhV4n0fbDhohhfLALMPF0xPYK8hi21blpL0Dcyw4oDE9+HUzPoxSZQRjT4WETNvksU+Swq/mNZPTPLeeSWnID358h4++qDCWT/VlriDLI0uE21/9+XqboeAtIJlkGikUUrTh2ye+Bz+nOIJwHPmX+tQX1HDvmynGFGAsbGg4Kgv1DynuymdFATqnZ7Uw2sLvvsbmJsrK3sl93k8S+/i0DpYJ+kUzawfQASOxa9F4WIexB1lpq812moH7T0GM8X8vbfNb8FvRGfkpgSMJkZHQz3Coi8scGtEwbfYtRHpY3CGkIS+d+aexGG+jbuZ3CBp07tWiOIahhe2rRL0P+uTXug2++aKSsTdlGdaDXddygTjSHRbAf8yRUbagYg8CHeFzSodWRoVRRFx2sj/D2eYZ23T/brLEaZzSdsvl20R54pOzkYoOOmQHz/MPvufCiwPEzCo6rcAnkIkud5CJ6Vx/0N7PAh7aUoXiFr+McZDyj6cflpGQ3AYdrLiDVhTsR1zL+fSdkQj+8GB+YogYqSiRjsoZwcDsuqBx5o8a5nqAlh6PiAC8HzhH/5owzcD/epdOyMVTDkRyJ/TtHw4ctBt96yAwp8MxYHvtoXGg/fRlxAEQWtkUsDdJeY6WuM6IwgFstwN6+/NQCodIVRGL+P12e3Hfg4VYUoB1lgPK7m+iLzOfmeub29tsiJJcpr1/rveF1a1JS4fR7h1HB7T9CxZF5MZOLWVwdKSDrhHndpLfjcKm8/kErJdVNkM4pyKtlM/u39Bkn90rUWhgBt/Jth29N6Ies89kQ/kpgrRKFiiths
 2BBUXDFP
 dqehUeS8NjHzl4FojpbsRZF1SeeRP5WLlXrvO273jcD3YaDruJo267bCOrZpc3ITCEYg4xsf8A/XUJw8N1Z24cJ3qpjniVW/719CMSq9PZV4BSpDu+Do0hWCsUSv9ksG4ifXzkUYp8JeqRPksHxzdiTrLEo0DNKVeL4Xi7rUBADklzB7SSsap6l/nB9vasuJg4HxZxqzxOC3az2K+F8//uh4XmQcj5roThmhAvThBBpmJEFrrGuFQxVCfe9kX1Xj3JgHAOBUa7ZBzASRx/9+WP9E3aWcyz26iYVlPyOBqXEnA0kZQdgZ2MuRAZvRhRcTLncRMA4Y4Da6LnKWZNglEV3O5cJzvr/ui/VUbc8yWn05zB+soULJzgWzHDRkruPGWEwgzHH4Q5544BQb0trt8YXinpRZ4ezsiTl+UCSJs/42gthsTrokz1YZw2H6XZoSJvl4jCJkSxXJr0Wm3mtunJ243Xv5KB8ntEZZQRDntv1WuaEnKvs845Pst8Z05miTQYktV4Sr5IIXqfrAqtuzfBOo4LYwZHtOU8liNqDTa4MYN6MAbeJycIZ+VKMbBCOwBkQDsGjonJej4uw/7cAZcmbiH70iWgZ5LC8XFKxeCw3xp4qld2m3gKNF04w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Gregory Price (Meta)" <gourry@gourry.net> writes:

> On 2026-11-30 13:52 -0800, Joshua Hahn wrote:
>> pgdat_free_space_enough() decides when a top tier node has enough free
>> memory that NUMA balancing promotes slow memory pages without applying
>> the hot threshold. It is a memory tiering policy, but it lives in
>> kernel/sched/fair.c as a static helper, so mm cannot use it.
>> 
>> Move it to mm/memory-tiers.c and declare it in <linux/memory-tiers.h>,
>> next to node_is_toptier(), with a stub that returns false when
>> !CONFIG_NUMA_MIGRATION. NUMA balancing depends on CONFIG_NUMA_MIGRATION,
>> so its caller always gets the real function.
>> 
>> The next patch uses it in reclaim, so that memcg limit reclaim and
>> promotion share one definition of a top tier node with room.
>> 
>> No functional changes intended.
>> 
>> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
>
>
> Debating whether we should just rename this to something like
>
>   node_above_promo_wmark()
>
> or something.  "free space enough" is not very descriptive

Or something like should_skip_rate_limit()?

---
Best Regards,
Huang, Ying

