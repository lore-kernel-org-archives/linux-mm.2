Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18AC7606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dgRF6gBJ
Received: by kanga.kvack.org (Postfix)
	id BB1796B05B4; Mon, 14 Dec 2026 10:32:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B88BC6B05B7; Mon, 14 Dec 2026 10:32:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9FB36B05B8; Mon, 14 Dec 2026 10:32:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 879896B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:32:42 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1D51A1C3EB9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:32:42 +0000 (UTC)
X-FDA: 85542980964.25.D4E2ED1
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf03.hostedemail.com (Postfix) with ESMTP id DEB4E2001B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:32:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=dgRF6gBJ;
	spf=pass (imf03.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797262360;
	b=k5tlKq5am57D7CFEcth09SVls8Yqo+SXtZN3wwrsYg5dJQD6bG2KJohZkxv6Scj+5PEDbC
	lq6NCmCElIoFHbLLsrUmnMalDWedCktYbgUd1f4p9Yvhu+1KW9nCtqol0hGXqTYpLFSy36
	lXDim3wtuFD88ooEEjOBxPBoDtTGofk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797262360;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bCZ5e4BZF84ZJjGFmGBW0QqJ7dN1PDNM7sQ0zEPtzOI=;
	b=uFT+SBExqfud9wXoFAQhoJCfuuUeg3uBDCDiR4ws7sJX03aypOPaWj4wW37fouZISeiboi
	aE7SOm2diO4GPjWtCgJoMhvX/txEnEUtpCgtkrCeqTA2hwIjQScrpvI6pChqmbwTR+kl4l
	j+gLEAlhAVb9thCxTbjfoJfT4Q7Cukk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=dgRF6gBJ;
	spf=pass (imf03.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=bCZ5e4BZF84ZJjGFmGBW0QqJ7dN1PDNM7sQ0zEPtzOI=; b=dgRF6gBJJ8CXWNfGLt77QIgOK/
	yuoWqaltV3aJJHsZcurE3mqCwGpx48H4VDpfsJlPI+F/D581gdTyMZtA3RWbjWmSytRkisdxe87qe
	fpLC9qjvp9rYCPEDVP1Jzs1tX3yfbZtIlMZ6VX/zuTl9QbhzWDUo3anAdICoVSkv2L92oxcIZ3KcB
	HewrDyCemIvJ5oeESWFDkmKKnU7A6dzqx7I/1NAO+eUpOliHg5uuYz3bkaKcU6qYkTUja3ULGtr4R
	0b3YPKBHHazfpmZjVHvFgQFYywSZX6UcNXM4/TW0842COAYHBxKKQ4kMSif2C/9qkaqfdBU8vJSFu
	KTG6HyqA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82K-000000084E6-01y1;
	Mon, 14 Dec 2026 15:32:24 +0000
Date: Mon, 14 Dec 2026 10:32:18 -0500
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
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/13] MAINTAINERS: remove inactive THP reviewers
Message-ID: <af5uyxglt6ls3fmo5avl3apnlvjujkv3bto552x774euy27bv3@sfftc7bhglsb>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: DEB4E2001B
X-Rspamd-Server: rspam03
X-Stat-Signature: nhbmkz8o13tswkqjf6q67yi8yki3pkcy
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797262359-908818
X-HE-Meta: U2FsdGVkX18yA7JtbAF+sZViwUxjDF/a0/CeKOQLLoMnYbtzhH8pGIbE3cfnFPHOHJBM6CGBmsIaI0276X6vGG629rwwFLe2OCyP5la94ufv8tAqtb1KaCWDpunnRNUXjzSTBjzMGheRHVOYY0lJn9EKNTWGYoM4Qvxz7Lggo07BI4VC8GtjN9V7hMtghUi5dG6p9u77WbY9ohgSO2UrnRDqt/4dtqsb8CJRN1ofIavbrVYqqwgOux3XtTAFodjI32dWgtubKXa5wv1pdAEuxJr80/WSmFKodxGgECBUQ+dbb8eAY4ALG8g5koT+36c1swr7RpyhLVo8/vyA6sdl8oSej6pq8e4Hqi5iFKKXmTm1egH7V3tR40GtjhvmpT7WBArNzEawTK/OF+uNom/QdWB69b6WG5dUy5M3O8hEIv77em3ON7U5bXpFbJtAE1Ds+qMQYkqNRQuhvG1pIhrW+8lEqR+8rpjFYbKl69CK+mkIWRywEAmN23/TZdYS6lqiwtXD+FuIOdA9jBEEAlMj48onhhz8aqE+qVE2IpDmJ8PT3UqrpjLV5znWIyd7aNpcVE30jo+Syot7N24ol8pNS3bvdV8h6rPa+RJJW+Tx4E1NjusQ4b0IhAFDP7Thzm93L9ULx8coQV9r8lLBpzP97M/xvw5XtVqx0wSJGmKNhmtvVatB/VBEZzioKHGKU9NJ6tGQY9kGZhk4mMZUke9L5glFvs1pV9hQDIK9cimZZdfhubXUIIUxqhZn5aKFBVH1DLOwUDoYNr0mLm6dZgN92TOTQOqHtF0LEo6TIu0XsxAbyGGA6t+RxVnTNhHMESfYZrb/SN0y47T36VAk3tGR+7y8Wb7Xrlf2NpUgBZMAFJYM9H+rDLgQR8lSmLIFiUJ7FKnrx0KU3jet6m68R5cUORAsIOdaTEW16XENZ8fzleLy23sTqAjmlFkgC7029IFndAGhelV1NIrDhcbLQGB
 0CPyU5cK
 SeKDYS3HSFiOZvIQhOVqzvw+zWX+tkE8J/NgEXD8bSf6AhNZvnjzfFXZ48H/UWFIno2tFul6bSmowgDXAZAW3jdAIV1urdRsvQe+trIGl1Nw/SDWQv7D9ZPxuUbDoqkqPh1fSAmc/7KbXpbh0jtMSotGiRsYPBV+ekgArv6Jzc2Ux7fxf237TuBXrkPpr4VzzolAi5TUPjMCGtwLBqDAvtMXa3ozXmpIshDx3vEsCoL21jYm6bNbQHHT+BD04u5WY9e699gWOvaKBuqnoxNeweCPsNbVTM71lGZSy3ARBuuet9qFbXfNHjGW/G8b3TeUJ0yT0AkYXy/wtsDp6q8gr1EodYV2x/fhd8JmtL9o2pjYIpV/NGGVzWHEsi4Wp8x4Dga5fpPsPcNoJ6gXGOqoWALWctNhOTTO5Z5N2EUUjOupb1NcesyuvjkQgHE/l+Rjqlq9BZ8SE2Y1nLlnAuHn1c9cJ3OZ38mI0koBy8ljn6NqWueRrEmH6HGkZmEZba1r1FxPWcXb82i3pmPbM5vRy6h8FtvHvrmSCdxXm7jBegkzSkY77qYY0SY6TkoMnapPcj8y5vfn3OYbbGlDvCrfNBdoaIl3HGMgzyv/RIiFKHI93QFrtSVYBJ2lZURRR+kT7TNW1weORh9hRnO2u+RgZnMt6kMgcGiaQtHg0N+slA/p+IMZXpSWu9Emvkl7bBeZPfqPi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/14 10:13AM, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 624 series touched the THP entry, drawing 3,696
> replies.
> 
> Ryan Roberts - 7 replies.
> Liam R. Howlett - 10 replies.
> 
> Remove both as reviewers.
> 

THP has a lot going on.  I'm still following along and periodically
attending the meetings on the (many) plans, but there are plenty of
reviewers listed and actively working on parts of this that can provide
insight.

For my entry:
Acked-by: Liam R. Howlett (Google) <liam@infradead.org>

> Acked-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2a4c25b31a9c..9a0fedd51f5f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17894,9 +17894,7 @@ MEMORY MANAGEMENT - THP (TRANSPARENT HUGE PAGE)
>  M:	David Hildenbrand <david@kernel.org>
>  M:	Zi Yan <ziy@nvidia.com>
>  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
> -R:	Liam R. Howlett <liam@infradead.org>
>  R:	Nico Pache <nico.pache@linux.dev>
> -R:	Ryan Roberts <ryan.roberts@arm.com>
>  R:	Dev Jain <dev.jain@arm.com>
>  R:	Barry Song <baohua@kernel.org>
>  R:	Lance Yang <lance.yang@linux.dev>
> 
> -- 
> 2.56.1
> 

