Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3F50606A689
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRjKIR3C
Received: by kanga.kvack.org (Postfix)
	id 502626B0949; Thu, 10 Dec 2026 15:08:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B3386B094B; Thu, 10 Dec 2026 15:08:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A23F6B094C; Thu, 10 Dec 2026 15:08:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0AB186B0949
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:08:05 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BD5A31A07A3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:08:02 +0000 (UTC)
X-FDA: 85529159604.04.7069909
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1AA4F40015
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:08:00 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PRjKIR3C;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796933281;
	b=kFE4PdBYAQyL0ITMsCBkPN0SQ8/dEZgCAHOT/E+jYnVl2DHUoCK9YqD0UUzEE+2zkip9jS
	FrMVXwRcE5SFZ6Dk8UMEZ/eIpVTaTLrHIyddbq4DNVlPUgpSLrQIDNB7yehAaiyMhcdgU+
	l/CJbFK0jqpnfPLEiQENN7YIOTjzcEA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796933281;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rWdJVPvUyXiCuz/GFiBI5a9HLeEnhO5S5tLEYWatVnM=;
	b=oK/fUsjLMIcYqlEyudPlbaVe3Ud9AIH4y9mBmq7YgSXbEK/5kupcNRKpICYjDj43ANy9zQ
	smOrW6ZaHVxnLg17pc0iSoyu1SK5YcwMiFBeXgZnH4a9uAyrvRyp3Nf+JbnBxVBB/F1wS4
	KHMnNbP/DMSxFmigfHqe1Sx/4H8JOSE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PRjKIR3C;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4387B45E81;
	Thu, 10 Dec 2026 20:08:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D66B41F0092B;
	Thu, 10 Dec 2026 20:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933280;
	bh=rWdJVPvUyXiCuz/GFiBI5a9HLeEnhO5S5tLEYWatVnM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PRjKIR3Cbt3iLt4m4MjVFPPu0uHzQp1Cy6dXIB95S96SaIUxucJlCKU3dNCYeHg/9
	 XRtAxli/ZtzH40N/ToORvKVuXggHvJtPchJVhlykqKyEJhvH/nRmxjXjBVjMFYlT3R
	 RHyHK/5zguOs/epzgNte2ZxZm0/+Wc3DtqnR8p1447+GuAdkxSTw/EN0grryETPbc3
	 2Jlc/APHBU0JhJN2lVtuCXNDadB1tu5wUEzNSUaqwAn8ZfHbo2mS8hIiIOnt6CielQ
	 7uuYjCdXErMMcVyes6xWEc6+yRV+lAApjgxq8Kmt8VPx3nners1YJzu2BhOEqikLwh
	 Z73Q3woP5pt0Q==
Date: Thu, 10 Dec 2026 20:07:40 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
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
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axsEwETpY0lorZSe@gremlin>
References: <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka>
 <axrlo3Bt1EnMX7gN@gremlin>
 <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
 <axr09x_uHPbyGMqF@gremlin>
 <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
 <6b61a4e0-40eb-49b7-9473-2e067111adb3@kernel.org>
 <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1AA4F40015
X-Rspam-User:
X-Stat-Signature: e7w3q1mqcytstfgknpbxsn4niwy5n3ex
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796933280-778184
X-HE-Meta: U2FsdGVkX18oNQB6Lt78AIqPY4hmMRSD63YmQuCM8x1u8RHZRcqyylTU8As7zwmPgWTb9IenaRJjUC2SVSgGCbUKIu9AXKrH4hwrjNheuh5m18mhPtYIxFvfP+NPFAYWEy4gqw08woLSXmE6tVIiPGqCJKBAP/jg3IVwQ67SbifV/7u45rVSAbFVtNNCW4jSC+jFhf4KHxcGQUWrkcbx2lSx05fO8CuEOGapLlRwmOOIFESIUw4UxwoGZAaP/N33kn02IMVRZBcdnybg6wy981eHGOjmz/T22jCp0Y0x9iLQ7Z4T4LfQP08mBKD6W4dd4T9m1FRWrSBN//ByHDYB3I7qKYsYxNemFiedRshBwn5tYmyYFVNTwy44WHZxndABf9i+MzIbs0BJjmtjM2cAaaGRSi97VC4bjRqmCXvvvG/8pvVk8b5+Tsj362PlGg4mrZl9Lj3iAaw1nKQS/3UOHobbizhkYnOm5bCttYhqiyNuxTAmfUgMBC2Jbr1HouMyb6s9XtMfPBrn8OHm1cmOshMfrY+NFIoGYJqU7LbTSvZH8T1mnGpgK31n7cdnvgC1hzIYRvhu/HEbZUPC91Z2f8iE596RvmG0XBbYMKLue7kVgxAOBUdw1OFkXmDPCT4IyRIbmxNfP3Prk4qD9p48vyvCZ+jnRd6kmCHpfgyvK34SNvOTudSeafsKz1jLTEiK7s/rUGC49M7hHmqn9MJGNDAS50ZYPFggvEfU3rSoQOp6K1rX7+/4NyQ0I9p2FGDBp7IE4bmYg8P2TgIVdeQgvPZrdWWcNnCCQOt0IuwN1nlIIDy7hyCKtQVKgB2ZuHJxWv9qJiIHEbPL0t+AQukiBB7bx2la08zp32oyGlt/NAzkt0E1UvakMq95xf+cu7NaaQDC+eSZ29EVl9MLWFZ9cMXOcZr8/yNcGM9IbB3ncXGiSIBokX5VY+sMrMddN1RB+FAkakiJ6ehGtXwzZGm
 EPCNyJ9I
 Kyr9LD0Rn/TeUbr4mOqtegpKF6GpPTV5L2VI3HjSFyFRC+0p1Xq5WCOIlXsAMJjrXmBS0WtnorUTuuyJKlrBW929zZqbqN5gt8wOg1syHQ9fKBHR6QXql1uZfK5Mucyw3OtaP4MlWuyN9YTyB9zUo2azAqlA5yidyRoj1oW3xnAxfC+DC8IMkWJ2qdIKqLyUB5QrL05jF5VZr27T8ZJDgpVs6/nO+y9/zeqF/uiB/8zqkHcfdFwUMXOHSfmFGdQp/fccUkYpnamRzsq3DQhj0RUknL2zm7Aa/ETC+waR5MmNdx4XGIEmr3R7h/hUxuSI7UDnolQoojNIW2mVyMnnir4OgL9WMfv1kSfHKUv/TwrfmzEiAYzj2UmMIhJlRAotNuKO1ZyfmQ50RFlku4Q80VcGbGVaao1AfVzrDjP7Tl3oFIQyaYxBmwSn7gMIsQ2+xiheElLsscmH8EWVnNQlnFsKw0NpJJJMHoVEgXWOt3ZR+j0lVdsxmaDeTrb6cvH3CD2lhSrQbbwXhKTT0J5ba73u5s7MCh8aIXg5fOZau/fc3MUI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:57:03AM -0800, Yosry Ahmed wrote:
> Some comments on the series made it seem like this was a data-driven
> decision that was kinda already made, not a discussion. Maybe I
> misread the room :)

I conceded a methodology change as a result of discussion in reply to you
earlier in the thread, so clearly there is discussion to be had here :)

I think any attempt to make changes like this is liable to cause unintended
misinterpretation and I'm sorry for any upset or perceived disrespect, as
I've been at pains to point out, that was not what was intended, at all.

Personally, as always with everything I have done for mm, I am doing it to
serve the community, even when they are difficult or painful things.

Having said that, I apologise if the approach was perceived to be incorrect
or disrespectful.

I outlined the reasons why I felt this was the most sensible way of doing
what was best for everybody else, but I am only human, so perhaps the
reasoning was flawed.

The hope overall was to keep MAINTAINERS up to date and to encourage
engagement and to maintain the vibrant and excellent community we have in
mm.

--
Cheers, Lorenzo

