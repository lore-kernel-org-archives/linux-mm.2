Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15F87606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZB0PQia
Received: by kanga.kvack.org (Postfix)
	id 068C46B093F; Thu, 10 Dec 2026 14:47:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 040816B0941; Thu, 10 Dec 2026 14:47:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBF4A6B0942; Thu, 10 Dec 2026 14:47:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C32F26B093F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:47:56 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3CE46A088B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:47:56 +0000 (UTC)
X-FDA: 85529108952.10.A65C929
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 94D3B40004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:47:54 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XZB0PQia;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796932074;
	b=CeQ7ejgT3293WzfntwGtuo0givdWX+dtYalcgRuzctdeAYE41stIEJVGYmXAjcL2PpqI7q
	pZtvTA7Dda/lpbQxV+7TvXuxDF2Jb3PwCoNxT3eGdLtdox9fBX3pl9eaCzU+jfhvfK2HVw
	Vybk474go0ZI55jlezF3+dO4Kk2TGvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796932074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GNygTkXHpTgCxhD9fAYPPiXPTyO2ac3VCODuVdDbjsc=;
	b=C7r+Z2+KWVgHTBM25vKneKcqR93sX4Mf3mi3KdUDWUzHh08szdkJjoj8/Co/dSJPkm0ruJ
	pHulSfAi9Vn1ozricU/EoIMEv/9SVkn4tRpiahIS6I+gURd/OOx3/yum9aR0V+mj+LazbP
	FT6d4k3LxVlCklRkgGjlYh8BZ4eYSQ0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XZB0PQia;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB24B4441F;
	Thu, 10 Dec 2026 19:47:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1AB1F00936;
	Thu, 10 Dec 2026 19:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932073;
	bh=GNygTkXHpTgCxhD9fAYPPiXPTyO2ac3VCODuVdDbjsc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XZB0PQia3+YO5dFb43aS93WOh7N+zn73NnYiF7IygweJ+CCI06Vzv0AVIVVRrjmvi
	 RRgInw1ng6dMET6LxSxY4qnYqOj0M5zX6MGwsDePTknlxHfa6cGdLhoJJoa86r3y5F
	 ZBe5TbkJQvpB3s/ufit0+FQIdfL2qypFV9DhBqdeDiksCLqevrbAhFBcIEZQQL8Jaf
	 /JRIxr4zQbAjzH9lr0CqmuExfbHZIX2nftflEZl21Q26vDXHCYwtS+Fp9MgRSWT16N
	 lII07EmJvcJIHO72CQJy2dVxCSpmoJ39wh3Ai4Qh97hW9ZSotNDZSPeFiE2HVVplxZ
	 KvrlQ8Kbcc46A==
Date: Thu, 10 Dec 2026 19:47:33 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Roman Gushchin <roman@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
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
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axr9LN5GvcCUEzPq@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka>
 <axrlo3Bt1EnMX7gN@gremlin>
 <7ia4wlph6iu8.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7ia4wlph6iu8.fsf@castle.c.googlers.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 94D3B40004
X-Rspamd-Server: rspam03
X-Stat-Signature: xu4ihhc89z1xyq65czqhyjts1pjc5om9
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796932074-867241
X-HE-Meta: U2FsdGVkX19VV6JqwoxfQraxL4nqNq+nMWjIqTI1homdqXjZcr0nWd0UYL4Ry+8QPAeQk3YPh+N94LbCZy6q6rndCqgBUtDyZ3Ki1lSz2UwMq5VStN3dVk5SRFPmdcNSVYc1jf8zCH0OcOu7Z9LlCPA3IkRhXRobziALe36IsE6WqtdrSa13UXzt/+/4i0xQMwxKLYugcgvwC/E9LmkCSF7WI+rKKkK+Y+I1uw2f+XMotecIBU6QyCrbbnrSLBqi/YBSPuPTlFQCOKFW0rvNI2e7jCKCD8augKIKuMD8kiN0lgpw/F742cnrXpaF7QsA+e9Lzn4Rpjbaydai8pfBx+x9NXFQzdH6wsunrZeKBNGKd8DhZqq7hNTNdprrs5eNzCvaZzXUXDMAoQww55Nbn59sMUB26dr4IG8KOZ1LZ8H/9z9jFbfQmWoFRd6qIwRfad7cmQfmpaptJIQEhmKvmKOpbdizkMIp+xTU9/BUOGF2gmrknluzorzGvjgtZwALk/r5DRl+NRQLcgGRS9G2z6NXRDR3lozaLCJAStUAQ9YNlnOqTeFEbW/SOfCzwaYqEzqO/DZyPRjtuuKFHDmUVQxTyK33pNBcf1ZnAGcM/dRpzqqIP1efAxy8bjhahhhK7nrFaZbgiPY9Rs9XKbkSrEBr5DRqz0UIbFx8GEOzT2Ua9VkYfVCjvuW4NLP+LwcXO7ah3p6JJX1RSpNixSxsZl4e0AdN+2p8JdjgIDvDSZbUb6yA1jEhLXwD265w/snmXj1atE6vS9yCMZtDSG6STH1HxtAqkqZpZMaULBUOu7sJzInHIp6+YoAr6j+4CfGS6J7c1rv+TtJgYahfTfcsQeBp6ljuj/UxjnFUE7tytSc6DjNQjjcSe71R1LIb8/RULX3X5fdcYQqL1bzS5TnELtGMcs/kM3bg5P+XulCz3BAneL9ADef5w866BQIh152FCiyn+elSYDftpVXh7mu
 3x2Zah60
 XJfhByPwLb0vmJQq/VuvFQbCndzqBbKX7ISE+5N4t31vjH62qWrG+2stSVCt80hM8IlLnL4FzW4rLTZ9+0KLuNowoMrAyTKgcW7OHuscznouZ4r4I2an6/6TWoNdc38nFcnzdIkkfEkXy2CUNNfd0rAU8y7PHmDMtPZAh5C9xjYDVgDTHfl4Yy/oLknZgz/Qa5KaBJ4QELXxlhfcUlC2zhZ4zJVaeW7KW2lkAbVtI/RUKogpnGBU2mDFS3dWySAEJtSzTM/KuO3fJcjFvF/8sHzCgCUNuSMldDgdAYBiT3ZQRtUwIS/AkMYv4aYpTp3B150pfTYW5gdqFUAJlceCIXz9hypBIgJfNgc//CR4SbjB3o61l4DiFQmIQVe65QL4KegYCfNCgBunpcWQ6rUGMtc2uidwsQYvDpPCx27MK47iam/6Vqst4jNB6h6putKdDHHwnxb65Urw0udArMfnKD/TleIumizTQiPpnW5zm73JXi7EIGsTMHl8ofFMHMga+bYUpA4dsJI5Zi6Y24dB6Q7Z+s5u9TTEUOXW1Px22lhjt2pU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:23:11PM +0000, Roman Gushchin wrote:
> I feel a bit uncomfortable to comment here, but 2c from me:
> 1) I agree in theory with the statement above; but the way it was
> handled wasn't great. You very publicly kicking out a lot of very respectable
> developers who literally authored corresponding subsystems (I don't mean
> myself). Without any prior private communication, without touching
> CREDITS. And it's based on expectations, which were never explicitly
> stated or communicated before. This *feels* disrespectful no matter if
> it's "just bookkeeping".

In collaboration with David, we were trying to establish a baseline which
amounted to 'has any bandwidth whatsoever to do the work', as fairly as
possible.

Prior private discussion would defeat this - inevitably people would argue
the case in one direction or another and then any sensible baseline would
likely be overridden.

Doing something like this unfortunately risks causing upset no matter how
it is done, but not doing it means the M and R roles lose meaning.

So the intent was to serve the community, by establishing that in mm,
maintainers and reviewers are responsive, and that the entries in
MAINTAINERS reflect current bandwidth.

It was a conundrum basically, and this was the chosen resolution.

It was not intended to be disrespectful. It was an attempt to solve a
difficult problem in mm governance, at a time of peak review load.

The CREDITS thing was intended to follow discussions as to the series. I
will look to doing that in the follow-up.

>
> 2) Entries in the text file are free, so are cc in emails. I guess there
> are no doubts that we need more people reviewing patches, not less. So
> setting certain expectations upfront makes sense - it creates a pressure
> to people to review more. Kicking out people retroactively has an
> opposite effect.

I think it was already fairly clear that M: and R: entries imply at least
minimal contribution, so I'm not sure stating that up front would have
changed much.

And if you never remove entries, then the roles essentially don't mean
anything.

>
> 3) I really appreciate support from Shakeel, Harry and Michal. But as I
> said previously, if David and you feel strongly about this new policy,
> I'm totally fine with this personally - I'll have less work to do.

As I said in reply to Yosry, I think front-loading the past 6 months was
an error here. For v2 I'll assess at the same level over the course of a
full year with no front-loading, and on that basis you meet the bar, so
this patch will be dropped, in any case.

--
Cheers, Lorenzo

