Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C845D606A336
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV6D21OX
Received: by kanga.kvack.org (Postfix)
	id C1BF46B05B2; Mon,  7 Dec 2026 15:46:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BCD0D6B05B3; Mon,  7 Dec 2026 15:46:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A958F6B05B4; Mon,  7 Dec 2026 15:46:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 728C36B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:46:17 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 56D3BA83B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:46:16 +0000 (UTC)
X-FDA: 85518369552.09.B0C1904
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id A1CC24000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:46:14 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kV6D21OX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796676374;
	b=vlUbHNik83Y88C5y1rgI5tr4cAOoXzzA9QclycXQDSzlNqMXK2IwnfxSc/h/zkM0SXlcnq
	G459YVzCH68RH9RIe0q7ozZkFQWQC+oOP0A4ofN6h6AD74BUeU2oA+664VChfL0OBax7y7
	COKihBR/OKJobavtU6uPlIwvdhNF7X0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796676374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nq1AyxWjpCUphkokyGWVn1VkSKspQsLaXiFlprsIE9U=;
	b=TAPbjAOd6jksg+grx8/Oz5NsaKreuRLLRwozjNL2djKYCNscFvtmkIsoxBiWfRoomlRtwQ
	s7ufQYsVwjUzyKpsQZoBPNF61WrfJyKD8Mv2tOCHz4odpvMC3cq2Myajv0XeIT+RS0hgJU
	G3mfnbjQmAeZHe931E/pIefoK+P3E64=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kV6D21OX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7551462456;
	Mon,  7 Dec 2026 20:46:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D7C1F00936;
	Mon,  7 Dec 2026 20:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676373;
	bh=Nq1AyxWjpCUphkokyGWVn1VkSKspQsLaXiFlprsIE9U=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=kV6D21OXpWvACX1FULsOxKCFhSOnj+zeE9cCjAJY/VMhXd3U1KIWbNhstEwKyFMBP
	 /BDAg87Pm3xcT3Pp7Ht543Z87Wio4hBTuQb/fjsFN2WPQnGSPgUsp+H1uRe8g8ab4+
	 wwXI5AvqnUsgTGGi8KjFKWyOv/2Q5bgfIGEPaqculbNyeqIloJDMFJ18gG71esEu8u
	 om5dnnipfHB+Nznw9DRj5miJtWKbp4sRnoF5dhfGF5OqFjR4vXMBYi3j/9hjeeBr4l
	 TCDr/rpyl1RXxgYu8/aorfFUt605lvY2k6BIh4rlJBwd9ImugDf+NNQpgwdmTYxz09
	 MbgAcdX0+1aNQ==
From: Roman Gushchin <roman@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>,  Andrew Morton
 <akpm@linux-foundation.org>,  Miaohe Lin <linmiaohe@huawei.com>,  Naoya
 Horiguchi <nao.horiguchi@gmail.com>,  Mike Rapoport <rppt@kernel.org>,
  Pasha Tatashin <pasha.tatashin@soleen.com>,  Pratyush Yadav
 <pratyush@kernel.org>,  Alexander Graf <graf@amazon.com>,  David
 Hildenbrand <david@kernel.org>,  John Hubbard <jhubbard@nvidia.com>,
  Peter Xu <peterx@redhat.com>,  Xu Xin <xu.xin@linux.dev>,  Chengming Zhou
 <chengming.zhou@linux.dev>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Qi Zheng <qi.zheng@linux.dev>,  Axel Rasmussen
 <axelrasmussen@google.com>,  Yuanchu Xie <yuanchu@google.com>,  Wei Xu
 <weixugc@google.com>,  Baoquan He <baoquan.he@linux.dev>,  Baolin Wang
 <baolin.wang@linux.alibaba.com>,  Zi Yan <ziy@nvidia.com>,  Matthew Brost
 <matthew.brost@intel.com>,  Joshua Hahn <joshua.hahnjy@gmail.com>,
  Byungchul Park <byungchul@sk.com>,  Gregory Price <gourry@gourry.net>,
  Ying Huang <ying.huang@linux.alibaba.com>,  Alistair Popple
 <apopple@nvidia.com>,  Michal Hocko <mhocko@kernel.org>,  David Rientjes
 <rientjes@google.com>,  Vlastimil Babka <vbabka@kernel.org>,  Harry Yoo
 <harry@kernel.org>,  Hao Li <hao.li@linux.dev>,  Christoph Lameter
 <cl@gentwo.org>,  Roman Gushchin <roman.gushchin@linux.dev>,  Chris Li
 <chrisl@kernel.org>,  Kemeng Shi <shikemeng@huaweicloud.com>,  Nhat Pham
 <nphamcs@gmail.com>,  Youngjun Park <youngjun.park@lge.com>,  "Liam R.
 Howlett" <liam@infradead.org>,  Nico Pache <nico.pache@linux.dev>,  Ryan
 Roberts <ryan.roberts@arm.com>,  Dev Jain <dev.jain@arm.com>,  Lance Yang
 <lance.yang@linux.dev>,  Usama Arif <usama.arif@linux.dev>,  Kiryl
 Shutsemau <kas@kernel.org>,  Dennis Zhou <dennis@kernel.org>,  Tejun Heo
 <tj@kernel.org>,  Johannes Weiner <hannes@cmpxchg.org>,  Yosry Ahmed
 <yosry@kernel.org>,  Muchun Song <muchun.song@linux.dev>,  Suren
 Baghdasaryan <surenb@google.com>,  Pedro Falcato <pfalcato@suse.de>,  Jann
 Horn <jannh@google.com>,  Rik van Riel <riel@surriel.com>,  Jason
 Gunthorpe <jgg@ziepe.ca>,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
In-Reply-To: <axcDUOjhaLGK3-0c@gremlin> (Lorenzo Stoakes's message of "Mon, 7
	Dec 2026 19:53:05 +0000")
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
	<20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
	<axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Mon, 07 Dec 2026 20:46:11 +0000
Message-ID: <7ia4cxrcizu4.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8me39ew7hs5oqwusb4xp1ok6pbfm466k
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A1CC24000A
X-HE-Tag: 1796676374-438612
X-HE-Meta: U2FsdGVkX18r2ftSxXQSqFNzdTDaOIx+4YvBTxZr1AZrKwKHrLp1egklw3Cmv8FylPNUOlgT2gEoATYVJIlpy8O207iDMd4KxAG0dKcskhzvV+wvbX6wa7XfOPpdhIGU3TPa5Zvf9jnxSUl440aG3zOdLXHkcRnF77GtS/6Fn0DnapnMHFdhGmEH4BMsnMv93Mg4F2/dCaJ/LyT+JV01V3MAz3k/4m6H3kdtwM+oJ2gOfeG1JuzuL0Zy5SPJhxJO0S6hMF4y3h6KWrVPhX7Hr5rlirp+xYpL0D9eFxlzVFREN3qughojScsAYBquj8JqH/9+s3SEY7erfOJcGzyOdTarsKE6MZfLK0SuIs3N40ZGJRpRXkc+GOhtrXG4s0RUhTXFaOUup2WPvaRP7iW2G70Bn0/HU9m3BwNjEgv7CXLwlAQwVA+xA441W7ejsBWZOybjKkMAc2vOTyE1+XTpMXTEB2o269e2VFmekQ6okZOHvzWdcxD1TdyLt4iFijXoj8nbV8hg5a5+eCUcKFrAzukcBvE7hIfySvXdAoWeA2PEvP+IT/ZKxTnH0QFb+vs5zSizfZFqyoi7L7/P3xkTNQHtRsV7GPOjxZKoCB0hZHunRABYF1lmChIe2M+k7UeBX+ezcSmN3lTq6qqWUKOR59UsZW4H1bRByY0cqwFU+ux5lrQAKv597rJ1H+V4qmTkLdMvOYYJ2/isqGKNkWeZ8WuJ3BZ/U7OhlAmr/5HHVsH4YFLfqfc9cjXDbMrs0pyr6ANYUmCCjnfkdCpLlA1xVInht+gZ91TAe8pVMdxiu7WepijdDWzEcpPom4xEwEF8pFG2LLiaxgb3FsrR/sRaAC8qo0fBqAczrKJ6LeTvF1C6I0+nOXj4gS717r523FUpULIcy37P8PPpzopMdSJs6OJZK2njbO/FJvFg753LxFnfv47wahl8jvgDZ+lCgKU5yrYEuxpefWSg3IjEazV
 iLfm60A+
 4YUQjF0CUGHUkRAdWRHuCC9kSzj+aKFnFVk62ucy8pr+8b68GFr2rmfnzDG9e04Z0KFs84P0B5wAoEsieTDUDVOCVrmmJ7VsXveqQeELg9E5B+7Zd/ZpfYoJ29lsRpq58oYoA8w5Uhh9sU69sABbtJHt+ovUuh5VSCZUf2Wi+2577r8BGr4H5YDkuhiAP23Ir94nRcr8CUIC9r5R/310G00FixYm/J1jAxApGL6sdY5FZsydtgcstGqOhr32KCR072l1/4IkMQGp8eiWg8SNkffP0gO4+ldUs45dMMbjZR/wGuVjWPFiNYKn1n3FxBWkDE/Zn1Op9tpsRQ2vLvfEPmfJGdkG7E07g/9+OXNoesQl28imye8LbjoP9H/hYkB5PF4dS/mBh8V/VU9uz/uVyYJsw6KHsbMtpEYIC7mOvdYgHIWr5kMJe9eSizuxvlggB2pSULwTDr0CP4fDjZR5Tla6yEUwxe64uWx5HF9ovabOIsrQpi4mptyzJOw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Thu, Dec 03, 2026 at 12:14:12PM -0800, Shakeel Butt wrote:
>> Please drop this patch as Roman will continue to help in maintaining memcg.
>
> Hi Shakeel, sorry for taking so long to get back to you on this.
>
> As per other responses, this is really only about bandwidth.
>
> 16 responses over the year and 4 over the past 6 months, for a component
> this busy, suggests the bandwidth isn't there at the moment.
>
> As David said ([0]) there's no shame whatsoever in this, we're just trying
> to ensure MAINTAINERS reflects those with the time available to do the
> work:
>
> 	"A maintainer that is unable to keep up with the responsibilities, for whatever
> 	reason, is in fact no longer maintaining that code.
>
> 	...
>
> 	It happens to the best of us and there is nothing shameful about that.
>
> 	But that person will be listed in the file and contributors will have the
> 	expectation that people listed as M will actually take ownership of their entry
> 	for code submissions, reported fixes, high level guidance, conflict resolution,
> 	community work ...
>
> 	This gets even more important as we delegate more responsibility to MM component
> 	maintainers."
>
> So I think it's a question of whether this is likely to change - Roman, do
> you expect to have more bandwidth for memcg maintainership moving forwards?
> If not, would an R: entry be a better reflection of things?

I hope so, but obviously it's hard to predict anything now. This year
was really busy with Sashiko. So if you/David feel strongly about it,
feel free to drop me. R makes not much sense to me.

Thanks

