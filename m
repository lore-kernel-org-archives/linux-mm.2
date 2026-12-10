Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95780606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mh99IXUm
Received: by kanga.kvack.org (Postfix)
	id 973D76B0941; Thu, 10 Dec 2026 14:52:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 94C1E6B0943; Thu, 10 Dec 2026 14:52:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 861486B0944; Thu, 10 Dec 2026 14:52:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6055A6B0941
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:52:05 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E63611C4203
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:52:04 +0000 (UTC)
X-FDA: 85529119368.30.EB747E0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 139C41C0012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:52:02 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mh99IXUm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796932323;
	b=bf46dqTLkh0dWZnLjr18esetr5ZjZR01Q5Iw6szjXCsPV9LxQxPM1T99X+5rA1e7S7XZAL
	sZE5O4fm3iD+W+HTKjeCrOj4Bp/WHFa/WrpG8psIiMl8ZVGSslAJOZW34zn2lcCMk8Ui32
	k0dt4lCvKhdJaJRWdDhlFZtmiL9J41g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796932323;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=po34iU9tET46qGyuRpmVquaPvRV3BUX3heuZE9CVtB4=;
	b=2UZATx1M9XsWEpk2RczlblmvpUXT6Bqd+OZ7utpE/DdIHJHZxlYRdSZ4ncm3HSj5b10ls6
	cvAdozECZy8m3YzmjvMYoSskiq6faZfxkEQLqt38oxMe6L/XrU4fpzK16flK4joLYYaD9Q
	USsYUBzsd23yV8qr+cq5jVzV0SL2lPg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mh99IXUm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36921416F6;
	Thu, 10 Dec 2026 19:52:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E291F0092B;
	Thu, 10 Dec 2026 19:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932322;
	bh=po34iU9tET46qGyuRpmVquaPvRV3BUX3heuZE9CVtB4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mh99IXUmhgEE6u2aF8gFjzlBD7SNB/732tl1oIDnOpLJdwefcRMd+MqZt8TjpUwN1
	 Dd4PaR8ffvtHzdHHLm92N7tX2s8ZqFn52VZU5StZCbtuaU2X3qe7jysuXhXUk1vRZx
	 FHhjOy7Gz6VLNYYOAxBVW/yzJgzTWQPHTWIqlaaR9BIe8oHccLI3nRWvpGDlzcJH2b
	 m/U0rWJvhupSZQsYRnwK+H1qC009dr+w6TiRGYK2xd6xpsFpiBDlVMEGWrBP7GwYXP
	 /LgM4AcNDn68160ggOtpNDFnayvSPefK5WdEoiF6jlEYLY1w+tcrrnRsE/ooUxz2JL
	 HmlPEDX1LtZlw==
Message-ID: <6b61a4e0-40eb-49b7-9473-2e067111adb3@kernel.org>
Date: Thu, 10 Dec 2026 20:51:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
To: Yosry Ahmed <yosry@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett"
 <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com> <axrj5JJbBDtYRdjU@tiehlicka>
 <axrlo3Bt1EnMX7gN@gremlin>
 <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
 <axr09x_uHPbyGMqF@gremlin>
 <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ghfb3ipipq3eo4tqf7s11r3ibeznxoaf
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 139C41C0012
X-HE-Tag: 1796932322-494323
X-HE-Meta: U2FsdGVkX18iOcXXBcCcwoZN35L53hJcSpMOUfpGYb16A08/92O+1yTdApooQXXZupW+sf+uXovg6GgOz8+xrkCsLAEx9uBksff9vkX8LE0UEzrRtE93PXZmbinfM7Rqvem2FpE8oG377aaH4O95BHbYr38DwfTTQVWM7GNNF2gypPf/M/pGMH68tldN8pK7NePMtZ7pEfXqbB0+p8YoqA0f6ytQpdwNgPrhNU/t/q17mwMfYngKPu/ml6hridl+jLOEIy24Qqv8Bsdl7DtNghDh68pMyTdyw/7GDwKuQI6Boq1CvsX2oo4wESfJ/eQz+5zScfvIYGUlwbATD5rhlC/u3bO4VBb/s5TkzmtT928ahOAThNpiW5U5keUbHPu8UoAuTGSK0dwoF+sgNp81t7hAEeyK2R137Bufym0xY/v3PZa5wSkGIizdosw3WDk+5IFc/YLT66bOYwqT1MNA3kkKnHj6vwr2stxi1PSZbVbSCICI4S2tovsIhiK7g5rCuDia4LX0csmY16yyG7YxAKRUNC323Uc7AzIBS4yqK/G1quTrdttv+saG6U+uKzir+rW9/PiVKCINW+KC3i+qDl0meKeGIK9C1CYqCZzZkbLST70PKxtsXAUYmYeHQfDPEPjiwtSr6KAoqehVE1fO8LcbbtsOzzTgMzi3Apb0GicEAruLWjLIwR27ey/gnuWMmj/D1xmXWlxcq6oqFSLR6HaomQ3zjB6P/NJBH5PTp/vnUXiX2FqiB2lFYI3bFOM0P5CsIn2nLI4S7YgBISZAQk4JkJQZ32mXbCEMyMOCvnacU+hqow6aZ2Hxcez4dl+rdTI0AsM0lgR+j/qN7dpRW1yJwPKUXZG7mNgUjNCHF5zFxorHu2jVlvOv+WuUAiKlxVhW3dTMNNHIDe0QmLEm+1C3bSylSEjHB3zeQr86ryzY/bQtujJVJMuiXup85ocl/j36R1ilpkYT0TKXAEq
 bs80jlD7
 gLi/nCnEbJM2d8TdB6FxnMvSObCqp8853C+HrESzfN1mEnLJW5V53qhlCsOWCNI/gvRyfi5GATrch2JfV3u5GI7S7NIXaEY1v+T2eCQ9MrZA+W+7kot0AhW0937yFx1ddj4BuPUi01ro5h/3+41bg9eMsINpxxeHx7ZHLpppd2G6iit4Oy03Dgybz4mev2j3yIZrtrjR4fh99HuPZ+O4klg0o7knCTCV9/cOPoGwe/UiIwspwlvej42JkXjKJ+yiaYb7gVy7xpO70ou+S68pJO13huSaP2s8SPQxoAHo8Dw71Js5cgPQ7Rc0Jb6RD0RQ8HZ9G+pWUFrl4Nn+IkRMleQ6fjzCwvEoObcMmjWms05XnyBg6RNhjxyEyx6CQwDFzNc+6SJELuauImFSJxcH1w+P9natxBcCYEiTI0dHGASP6mPKvFcWHA9LlIqZCGw5pLvEoTJRG1M8NHCUe7o9t/y+id0IQHS8RF5BWeDHYK15Mdh8x4WSYJuSTzbIMHXq6oERHf9dYhZaLOXs5WaxeCNLfa3AaFdAo6pD6Tr0ZMvR/AhsLkui2csmlTbulH3Qye+DZJQY91FzUtI5FOEq22ZYBtLcLRqr/huyB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 20:33, Yosry Ahmed wrote:
> On Thu, Dec 10, 2026 at 11:26 AM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
>>
>> On Thu, Dec 10, 2026 at 10:24:30AM -0800, Yosry Ahmed wrote:
>>>
>>> FWIW, I agree with Michal here. We can certainly use stats to start a
>>> discussion, but I don't think it should be the ultimate decider. It
>>> should be the people maintaining/working in the area, who probably
>>> have a lot more context about why certain people could be inactive.
>>>
>>> Yes, maintainers can be reinstated, but it might feel like an uphill
>>> battle that isn't worth it for a lot of people. If someone has to step
>>> away for a while and then have capacity again, it might be
>>> discouraging (or just not worth it) to have to fight their way back.
>>> It's easy to lose people this way.
>>>
>>> Not saying maintainers should be for life, but that people should talk
>>> about it and decide, not solely based on the stats.
>>>
>>> Just my 2c.
>>
>> My feeling was that over a year you'd even out the totally understandable
>> situations in which a maintainer might temporarily not be able to engage.
>>
>> However, thinking about it more, I think I was wrong to front-loaded things
>> here for 6 months (I was hoping to get a sort of rough trend that way).
>>
>> So I will send a v2 which considers only a year without the 6 month
>> front-loading.
>>
>> I think in light of this in particular, that will leave Roman excluded from
>> the series in any case, as it's clear that such an agreement does indeed
>> exist between him and his co-maintainers.
>>
>> Again, to highlight, this is purely a statistical thing + not intended to
>> be a negative reflection on anybody whatsoever :)
> 
> Thanks for reconsidering, but please see Roman's other response (which
> I also whole-heartedly agree with). It's not just about the time
> window.

Well, to a big degree it is.

As I wrote in my other reply:

"
Maintainers that are permanently inactive are not maintainers anymore, I think
that's clear. I'd consider 6 months already borderline ... but life is full of
surprises so there can be valid cases where that's not the case.
"

So sure, if we expect people to actually maintain again soon, there are
certainly cases where we should have exactly this discussion.

If this whole discussion encourages people to actually maintain again or review
more, that is *great success*. Lorenzo's push then actually helped remind people
what they signed up for.

You say "that people should talk about it and decide, not solely based on the
stats." -- and that's precisely what we are doing here I would say?

I mean, this is patch review. This stuff is not committed upstream yet.

-- 
Cheers,

David

