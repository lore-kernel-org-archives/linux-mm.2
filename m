Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A6BA606A682
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VmkYpvAX
Received: by kanga.kvack.org (Postfix)
	id 91D796B00EF; Thu,  3 Dec 2026 14:25:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CDD16B05B1; Thu,  3 Dec 2026 14:25:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80A796B05B7; Thu,  3 Dec 2026 14:25:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 15CB56B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:25:02 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9207EC010F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:25:01 +0000 (UTC)
X-FDA: 85503649602.08.E14977E
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf28.hostedemail.com (Postfix) with ESMTP id 53CD3C000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:24:59 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=VmkYpvAX;
	spf=pass (imf28.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796325900;
	b=4/Btp05n3lIgtOeeu61ovkaFlh6PE2mSOic6u6YYryG2E7j+it/Q+DIV6MLMdBlXuZkoqJ
	w8iwNJh1hAwd9P4xpBaTBgeAQFtha8iXjTBwLMavQ6cNbRgafn/3J3ArcWE1w42EZmRam9
	xkYv+r+1d28n8RyoUAvecDGXZnGh83o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796325900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KJaqdEcVn2hnvTqFbgaQl2zxy86VglkOMfyXjU1D48M=;
	b=bFN18JZ+kQiY3vucGyzXBN4c88nibj/vijqYXn3kzFqmqgeYChA6haH9Y63xw0n0g1SjAR
	BblyODPtW4btEqUbyTu1dOtYfhQXB7ILXoFt7LA0ZgqN4Vf8tleJ3JFqIgz5J4IDgnvLyu
	wIBhDgDWQby3jhvCd20zyvzekIVAyfU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=VmkYpvAX;
	spf=pass (imf28.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=KJaqdEcVn2hnvTqFbgaQl2zxy86VglkOMfyXjU1D48M=; b=VmkYpvAXk4FcWrr2smuP5F9F4+
	dwEUjyAWIhxj5SiWYWX1WjsN4fj/DEmx+1TZo4rex1xUWqj9DWKHDB8UkXbGxYm29o8dAAyTp7lqH
	yzmpkF1CFvlPKAFuR6I2Qq1ekx1Cjly9ROKWx5fz/2NnLJHjp1nW2VkDBueF5Fcbu1TJKhi3gpmgA
	QWk5HMMg2krF4NN91y/DjV7lGBFEWhzZ36mMRrfwhSH3cK7aak4vXCyve+RohHM63/f95ie0zxZ8Q
	xfJydzUnKcpUISCfaWght2o6hbL+gkrjpDNQpbpKOg8zvQhgGFAg8bSSlYmK1Uz6OT471qa2LLUD6
	kEYzzTRg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCQA-0000000FnNQ-1Sh4;
	Thu, 03 Dec 2026 19:24:46 +0000
Date: Thu, 3 Dec 2026 14:24:40 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Message-ID: <blgm6hhcnvsaiim7e2jhbafeinftgbc5i4wi56cjfrkssfglhv@fiwze3d4p7rm>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
X-Rspamd-Queue-Id: 53CD3C000C
X-Stat-Signature: 4fgt89m76xwtutz511asbng5ny19shqm
X-Rspam-User:
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796325899-816339
X-HE-Meta: U2FsdGVkX18q/UEZKr33fWNjbgjsxsDX35mqxTeAU5eBxzHGXJTJFPN/jlJ84jHakpO26EMks7XgngIwYro4bWYmHh2lNrixTkCJwuHniUkXef7PIvxMt+xCe/BmGIMILT7mpGU6svJ9SGBMecudq6Usf64O5KDbOFXomxCYzSIbb/oRPSShdhrTa+cQaXd9lcZbqDcQn8+Knx4J+G0rZ21zFkg7ELNAMYfxla9cQ18TK3aRakiW9ZsrGfd3g9nuCM90iZUMKD9mkw0Akz2w28iza7x71Hm1/erOrQb4C7WjdKJcskA2KwM0W1xEBOipLElqa6y+TZcMzUgnl2vOen93WN3nnqOrNVufSHIXoFENO6QXKb0btVqvCFCO3g0DFjWN0n9zM6Q5ObsoZ5EI163LedV4XPQL2LIlBSsmU18+v1qeQqPNT6Od/E3zb+yg9vUFz9gQUF/oItYKQIV3MMoQsYMYnv3vhLvZNWk4xAuKxTjcuCSwYM2OHm8/ZpfFY/Cw34qr+3zBDvHUAylBN1EIE6K1PY8TMVlm+pSBGtQh0iZ3goxVXobTK42NlHiW3N0+WlFJlLbhSaesS7nKB16Dh5i5B6i+5hqiM7QaRAXcC8eiUKsFCbpWEFaThGjtUQAjE4raqPoY4HG5Uujg7rlzzZV/+Dvtw5grk2ByEBvQi8Hu8KWrZzn1MK/eJv1o153gb7vXfhd11gBkU2EiPCun4yMR5UHWTC4gQor2KLAtTPVZfBW+Uryz/GBY7aoGAfJGof+swEw3ZXLhcY2WuoffZB1b/Q2MQPCFj2qS4/iLM1qflOdGxF/s2u0G0837MiayHKGDgk2gAnwSeIeHTDXcseADZTv0ZK9VrKJGLViIJO1f63FrhhfZikt/lMC5TWnglj1yjEpr1GUQJtYNS6S9gA1US+FZJsIpCcLFMdHCiOKOa2fm/f+ML3aYzR1lHwJc3B5txGYEciF6Q+e
 z4dwLywX
 2MF4ywBkPfKrddjWWXoyQeKOcU1JONR2gZ8cUvHNQdymhzsG/ZmDKf2aPj2GtBJft6/KQSWpnrqvt/SxPMzLiZHRuWbIr9IgSyG5r3cwvldlnXZ7ppM7KIhiKOxYAjT//sSO9qL7jga2+kV3G3E5A2PxqE+ChrDu7GO+ndR/d7/C2GGk8ec+WIc7Gy2gPZY0Rw5tg7q25K/qUKBOkx5+6TP7Jqf8ymR0Piwbh4jleJ+I0IoQ9elehsrf8BqLtp0QQYB9KYUFqm5RlvniiC5w+2Y2UMJIuLU8o5n9f8UNvNVlVSlSnzRkxreO+ewPhnUP/5SB9jFenQ4B/Afy4PDURYqsorNgKzZUp9xmo5ADsyI2G6Oib78U1pozk9FlQMTgsSen4OzbS7g9ROHsSWvqmtdS/poHGXVYj64RMnJJsso3FdD6HiKxNYZLrRtcwGPUrsb5p8Qa4UiCQBXOEyPEaIgs4eRdnRWEJjSqklCmOm6bH7eOVJiIBaUMKFH96SW3mRylrKAbE2/K/7NJ13DFzFLu4iXfOcxUk0i3iYz8cbdmq8x0ZTyIVVXHUf8eBA4uPw0lBrc2bS0wZFboRXuf9+MghhSHsOMunPY1w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/01 06:58PM, Lorenzo Stoakes (ARM) wrote:
> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.

As someone asking others to help, this is not a constructive way to
engage the people trying to donate time to maintain or review things.

I don't know how much time I will have to dedicate to R/M at my new
position, but I have negotiated time to do it.  Your changes don't stop
me from reviewing things but it certainly doesn't encourage me - quite
the opposite.

> 
> Therefore, this series removes maintainers and reviewers from mm entries in
> which they are no longer active, based upon on-list activity over the past
> year.
> 
> Activity is measured as replies on linux-mm to other people's patches which
> touch the files listed in each entry.
> 
> Everybody removed accounted for less than 0.5% of the review in the entry
> over the past 6 months. Only entries which saw at least 100 series over the
> past year were considered.
> 
> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
> 
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries correctly reflect those who
> are actively engaged in the community.

I think your script misses some important details.

Please provide the values required to meet the proactive model of
maintainership and reviewership, from your perspective.

Who has decided on the values required to meet the matainership or
reviewership level?

Are numbers kept hourly, daily, weekly, or yearly to meet these
values?

How do you handle a specific file being monitored closely by one
reviewer/maintainer and only being a small number in the metrics?

What about specific areas within a file that are closely monitored by a
reviewer/maintainer?

Is there a delinquency period where someone may have been sick, on
vacation, or otherwise unable to achieve the proactive model number?

Does it matter if your job is to focus on upstream or if you're only
able to work on upstream in a limited capacity?

If you are removed due to not donating enough time, how do you regain
maintainership?

I have negotiated with my employer to get a percentage of my time for
the community, how can I ever ensure I can dedicate enough to reach
'actively engaged' status?

Since this is an email quota, how does one equate a rubber stamp or
spending tokens vs reading through changes and providing feedback?  Does
it matter if it was tokens spent vs time?

The metric being volume of responses encourages cheap responses over
thoughtful answers.  Essentially, you are rewarding AI slop or blind
review tags over peoples time.

If you want to be transparent about these changes, please provide a full
table of the statistics for everyone within a section and the cut-off
point.  Before you do that, please provide the value (email count?
percentage?) we are being retroactively judged against.

I know I haven't been as active as I wanted to be and that's really
upsetting on its own.  This change makes me want to leave entirely.

Lorenzo, you have made 21% (7/34) of the changes to the Memory
Management areas of the MAINTAINERS file in the last 6 months.  Does
this meet the maintainership level of engagement?

Who is deciding these things?

Liam

> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
> Lorenzo Stoakes (ARM) (17):
>       MAINTAINERS: remove inactive per-cpu maintainers
>       MAINTAINERS: remove inactive memcg maintainer
>       MAINTAINERS: remove inactive memory failure reviewer
>       MAINTAINERS: remove inactive GUP reviewers
>       MAINTAINERS: remove inactive migration reviewers
>       MAINTAINERS: remove inactive MGLRU reviewers
>       MAINTAINERS: remove inactive swap reviewer
>       MAINTAINERS: remove inactive KSM reviewer
>       MAINTAINERS: remove inactive slab reviewers
>       MAINTAINERS: remove inactive zswap reviewer
>       MAINTAINERS: remove inactive KHO reviewer
>       MAINTAINERS: remove inactive THP reviewers
>       MAINTAINERS: remove inactive userfaultfd reviewer
>       MAINTAINERS: remove inactive VMA reviewers
>       MAINTAINERS: remove inactive mm core reviewer
>       MAINTAINERS: remove inactive mm misc reviewer
>       MAINTAINERS: remove inactive rmap reviewers
> 
>  MAINTAINERS | 28 ----------------------------
>  1 file changed, 28 deletions(-)
> ---
> base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
> change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11
> 
> Cheers,
> -- 
> Lorenzo Stoakes (ARM) <ljs@kernel.org>
> 
> 

