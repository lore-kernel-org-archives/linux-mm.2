Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D6BE606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTOVgRf2
Received: by kanga.kvack.org (Postfix)
	id 086106B0937; Thu, 10 Dec 2026 14:26:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0367C6B0939; Thu, 10 Dec 2026 14:26:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8FA26B093A; Thu, 10 Dec 2026 14:26:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BD0416B0937
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:26:21 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4521480770
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:26:20 +0000 (UTC)
X-FDA: 85529054520.17.9757AC8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8A22D4000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:26:18 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RTOVgRf2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796930778;
	b=A0cKd8vy++gp+piW2kwuNzfFnd44ClWIrR6R6JLD/kMcl8orEhUUz5OLsXjGNzO7KqVOJl
	bd9xvgbqeZr0hva95IP6fa+MRpxT+wAsRxXEEiwz1T4WIKI8kr6H02MPkcujdLVaT9uT24
	Xc3WuAYFB0uVNMMPYgVgLP7edakDzfc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796930778;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U9YnC9Gtb/gc49J0RIEsi6y57nH8Yx6uEipfNDGQs3I=;
	b=n6cJt0/WS6XZhXHo0QvmyzdQMxPGJWLb3TSi/SFYeRnQx1l1qNgd/aq0iDxDe9JdNtoKDE
	plP3+RfRmStJIxcHCAewC0jGJrB2og7q2l/sSNpqp9nByCkadmKbNy6mEMXVfLnxELqoSc
	GZ1FguYU+UCZQnvL2wQTtzcVqG8KuQ0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RTOVgRf2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96C0542D93;
	Thu, 10 Dec 2026 19:26:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378D11F00A07;
	Thu, 10 Dec 2026 19:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930777;
	bh=U9YnC9Gtb/gc49J0RIEsi6y57nH8Yx6uEipfNDGQs3I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RTOVgRf2OF/jXgsVq3ZRLi5TRSx+lR7BQqvnnYmWM6y5/KP0qjfP9ceSfzavnSolo
	 ATvMpswdTcoHD4IeHugxVs5/MuBqH8JOm8c2XfvOfQiE1ZvtxCApu55XzgPd9tLS4u
	 vhpcb94NZetinVBpvQdFImaDFr8wcMTss3DZqXnizynygH1zUF6ncUriEoykY0nucv
	 WonpzISsMFBznogXO9pp1tb639NVXWX7DBKtdPs+F9pZ24ICH7eUqapkYjIvGKrYlA
	 GJUwhJaeeQDcIiYmksVECjXD2W5XGMqLok4Xg92bpv+rUGE8CGJb2AFjFjai2n0mCb
	 IkMqFLXwGC1cg==
Date: Thu, 10 Dec 2026 19:25:57 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, David Rientjes <rientjes@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axr09x_uHPbyGMqF@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka>
 <axrlo3Bt1EnMX7gN@gremlin>
 <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ee3prndrd8a5a8pxb96xmb5zbo6otcs4
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8A22D4000D
X-HE-Tag: 1796930778-656931
X-HE-Meta: U2FsdGVkX190ndYKRqFHCKJ/m0rRf9EnzTPnRn2LuvygETkriJJe0LqtWI+Na2WfZgtdp0eHuo6SbTjcrJ/rIjZtSQZjtCmmcsglDS2pzjasPlOOXnRU+IQJv9Ob6waqBg9tOWG05qZ9pi7ATuIzWOTl3RDa7mB47UBvCY0LG2T1pcFzH8Z7xKglGsssL+Lcxr5IoFmrOgtU4dSRdD4567ggU2ViVPbhnGzR/iia01Esp79sAVOP7YVHNOEn4FRZwIC4xsPNKhHJAy2xKBjjp5X/QSyEh/s5kNnwOLWHJrgxk0v95QJBuip6NpZGScP/kIe2VNdbQpBcxPAcu2aOkXjnW+TF8cIneB/h1D8cOEiPuEcGailUC8N4H1IlIjCu8TgLmanOAXVzuhu31zFiqsrwVqfTNxWLotThyKbHGoUXaaZ9jS0cuWf9WEYDLZt4Xlozmuxp6a66kmbHot0px1hBsEZXD91cFViMfkEpkS6J7UUCbMVA9tMWJCY3a1M3g+ilzt/U0ohlvGmxvAkddfdoyqiiXRwNSmwuyDfClC/PLCbt9woZC4e/gbcRuwagXsU+Q7D7ff9WLVcPRiOBCWpOAZJkoo4ekNamtC6CJwKkHLgNcC8GJenjkJ/aXcSU8kzRtX1jF8AyRkAXZprqrILMLjps2L6iD8PMkqmGZ7AVc3xHv72TvUgzMJC8W0UGLtrg2zlUTm6o3VMLnWzJcXshG9Iph1+zl5oTc/m4H+gNzsEH9KiCYcPlgdnJpVSJHrGojWlXhc8YT+dzT7mT+K8nRnP0C6/rKx44STset1BMItOI0Y2zkYcHGjeiwkruNnIoL19J8lftK5E8M7GeWYc4Gcj/kVXIEKlQIvLtzU9oanEc+nn0YQBERrn2K9noUK1wEt2v/f/qTSRJNsvXSNUa2nmc7AexElfMszCUeK2zCZMOXAk8BuFnDQKgkFWRmx+vSpY+nJ/0I7JR9nt
 ijsGNgIh
 NYrtxKondr8POuxPU5qzCBRyDYsQ7YeXAld6PmdESy5vecFjdf7RUbDAVtYjGVFlFGh5nUawbQlsRef+bQgya9NkZKNHmtz5+/oag82DRxrJVzFFg7TGQSvDc1sHjE1IWts7oIlfPjOjPgvnqk3JLXHnu2pwJbSHxVlqax6Fdhbge3VBMh3bGbCjFEUaadZ8MXny6RxKbs775yCYSSzT5UGCwuw51zXOjeBS/sarkpyA5CMLvqp8yjYvIbGg0jFV+CJHfKWUxUwwrAW5J00YN7IE8ygyFuLRUHb/t/N3cR11S6Ibb+CAw1NstErlRlf2ENc8YK166eAYGtpzVAYJS2Rjtyhni1y6ELGqf/s5yeER5//yc7KVz8c+Di2o++tBazAbt0Pv1vaEsfCIdPA9mJg1xdxjHCm3w9zLDyJqKK18FQAUnYryrkeg/Vig4ka0XByv3eCEXpljmAe2V08QIhI7iVgiiHMPIXyh/Y0TxxmPU8t5K1jYvgTGI4w8EUzAEoBO1H/Rnt2QD1d2pL4KwN2JVBNZNQUzcK+FceMHMXQ5Nig0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:24:30AM -0800, Yosry Ahmed wrote:
> > > That being said, I do back up Roman as a co-maintainer and I am not a
> > > huge fan of stats based nominations and more imporatantly
> > > de-nominations. Stats might be good to start discussion but it should be
> > > a personal decision of anybody involved.
> >
> > The problem is, if it comes down to personal decision only, that's the same
> > as saying an M: entry is for life, and at that point it stops being
> > meaningful.
> >
> > I think establishing that maintainers are at least minimally active during
> > a year is a sensible minimum, and stats are the fairest way of doing that.
> >
> > And nothing prevents somebody who finds more bandwidth from being
> > reinstated as maintainer in any case.
>
> FWIW, I agree with Michal here. We can certainly use stats to start a
> discussion, but I don't think it should be the ultimate decider. It
> should be the people maintaining/working in the area, who probably
> have a lot more context about why certain people could be inactive.
>
> Yes, maintainers can be reinstated, but it might feel like an uphill
> battle that isn't worth it for a lot of people. If someone has to step
> away for a while and then have capacity again, it might be
> discouraging (or just not worth it) to have to fight their way back.
> It's easy to lose people this way.
>
> Not saying maintainers should be for life, but that people should talk
> about it and decide, not solely based on the stats.
>
> Just my 2c.

My feeling was that over a year you'd even out the totally understandable
situations in which a maintainer might temporarily not be able to engage.

However, thinking about it more, I think I was wrong to front-loaded things
here for 6 months (I was hoping to get a sort of rough trend that way).

So I will send a v2 which considers only a year without the 6 month
front-loading.

I think in light of this in particular, that will leave Roman excluded from
the series in any case, as it's clear that such an agreement does indeed
exist between him and his co-maintainers.

Again, to highlight, this is purely a statistical thing + not intended to
be a negative reflection on anybody whatsoever :)

--
Cheers, Lorenzo

