Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D590606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S6qXE2Kb
Received: by kanga.kvack.org (Postfix)
	id 9E0A56B05B5; Thu,  3 Dec 2026 15:17:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B8076B05B6; Thu,  3 Dec 2026 15:17:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F5286B05B7; Thu,  3 Dec 2026 15:17:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 722CE6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:17:17 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EB08EC013C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:17:11 +0000 (UTC)
X-FDA: 85503781062.01.201E8EF
Received: from mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	by imf27.hostedemail.com (Postfix) with ESMTP id E83F940015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:17:09 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=S6qXE2Kb;
	spf=pass (imf27.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.4 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796329030;
	b=w9AeJ0mpnAgAF0Aqpl+pJqPqz2Ah0cSQXr84mTm4Nt06p9wcr7twNA4rZ19mRxTmFDGnoh
	0CLrD3/72yp3K9FxtCjhQb1jpByT0mVARtfB2EykopF98z+x8A8by9IgxBEZYO1yEqnrCj
	W27dTZI6zeXxqNKztBJC3BFHVJtEzYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796329030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JIqHcfP9QFKSEseAeRbrQDH03Y3ip0ymert8cGiger8=;
	b=E+HxqYVajWXsLJ8Y/Jlb/8NoGI5GYfPOoP4oLWQrWxhKRpRVd+IxD1STUgMcMCmXRCOa/s
	FhYCuvb2TzDuI6JSZgtJ+Au1WlefCFpn7Jue1O+21YAcU/ABMVey+qCK64gSySk4uaRt/b
	P6m+gJ1Gh11ermuTCEoWZLIR5p6t5J0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=S6qXE2Kb;
	spf=pass (imf27.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.4 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=8jYib9jWvqk4mE4/ZVyhiqNaxHQxPyLU4S03HSAWxRw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796329028; v=1; x=1796933828;
 b=S6qXE2Kbtz03bG+BI/ggTwHqXSAmSxphWWEbL0C6SThmuSHg6OWlPadJrfcjqR8CU5+vnpBQ
 oc2ALmUWiqgNme2bKgp+rlAIB6MIB2lOa1MNNTvbuaHjTm/lGPluNt+lwgRjxUqA4TSJVhMskVC
 +82bYb2+6hSb2h/G5V8arYAQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 243590e37830f5d7;
	Thu, 03 Dec 2026 20:17:08 +0000
X-Mizu-Trace-ID: 243590e37830f5d7
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 12:17:02 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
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
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 14/17] MAINTAINERS: remove inactive VMA reviewers
Message-ID: <axHNoV4cbgpzEdkh@linux.dev>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-14-a20c7610600e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-14-a20c7610600e@kernel.org>
X-Rspamd-Queue-Id: E83F940015
X-Rspamd-Server: rspam03
X-Stat-Signature: 6688dmu77rw78tyk1hhdk3w8ne3n5mgh
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796329029-49643
X-HE-Meta: U2FsdGVkX1+WshEBuypowkQJ0T8jOZr12wF9yO6Kr/NWYLn2WCuFvbzlenQ4/nyDskcNKu1dpcKLH2QBkzjfkkqFiCC7ynH9hTpOiZeszHBdIEQx92/oZCX4s9SRFxd5G3BZEKCLGM5MvXgS5CEmWDVqPBaOeq2soGwuE8tuR4bFm4+Db51vjhginonJn/G4al/Xmcc5/6iuz2io2oXmv0Xq2vjsFo3RecG0dMrHlKeWQgxqeBzH7YUmN/Wx1Ot1X0rV75lLqKJPas+kF72gQSNCpj3vLJif3fZnvtolz5kRdPUoazjtW0u9V3RFRoGmPqU2tNxTdV851mSlsv5U7YAzBDS03honTz5VhRg1TlnH2lj0URz94WrybjRSewcFEPFVMA/AHzx287QWAr0DMi/jXE3NB033G6ot+GmcOemNFUuLR/C1Yzn+rD9oIuvBOV83LHRVfgMR2yOHOQW4YQLOxc8jtUE2gQ6k8J1tI++mhScNjx2Dm2tUtofaG5od8bSI60nmYRE2CMn7qPLIr2JzGTWIls3uH60ybVVCAH5FjXns/XCFHoJ3lvzLjeEqfogeXXInS0o7W7VFJOWGtYXmaLl3Y6aCZHIM0QVgY3Ad4SghyWWiObEMEwcqiDoSqsrcPqxuSOBcidz6cYsBru2pOhwkLgjPb+hUJK8w+3FBEpy979nqgWQH5Oj80Flf2IKQNQKIlIPq6qsPV/0ptUnkg7MEwlNFfa2CHiSfp2PDBu+fnw7XG0I9nk0wvD2h5Y8AUs0zrRtfSUKtT/PAotIbA07qYuC3CnknwTqA9HQV34Yly9TBcTykSRFRCormZ2DTPHHGP2AVK0zOD8VE6lUkUcxht8KWWJoXIeLvmQO9KOlnFO3d8VPhhqUyH7ZzDZuMZU+n8h9/sN3hFb/6sXtUwOe3Vh8iE+DmHKg8ab+8z2FV3i+5VfEqf9Ac3w/HCN/bsLccxGpqc8Mp52F
 aPz4cb1Y
 NiEgSjb8KXzg/CIIym/r/rVf81H69aKVrCyRmTUd3vZeh1/jSA5JLlc7rYgFcKQdLWAhOZgQp2y+DFP6CUh+LvjwBm30BIfNG5t3X0rvnlGpvjasNIuhbe4HvIYsre4dIyDufHVBEs87zGomdMocNfGXi1hclCTEkA0d72BrKUv5wiEaAmQL8KGjUsftsx+8j+xAKeo7MBPirnJ7qi+2EbId7V6naff1oX2/9hH5Zg0ynFLKDpGKBFQd6MtEqPtjql9KOAS/WQdp9ylX2Xa1up7OaVnMkzRm58C3QhIFWdX9ISdYPvBPi5KfIZFIxOzDzagWA1k/Vd7eH8LrlgV+uucW8Au/ikZaFY+LcO8WHt3FguH0Cpsf9p1I70rvxrofAdJ4haYPmTzyj5HSQ7w4Y65dZt6D/C89drwKitBbSej77KULQ3ZPug3sFDDayfGvCGF04Wuu8KqBZ6XxfX3Z/XEvw7KiM1or9f/LOlGtXPt7kg4wkqFdTB2sMsXZso+k7IB7rGEawcZecsQ9/6sG0EI42qwNQT+tUGH3gaRydCm6uKx+ee9Ck7K/dpdwjK87FplhctnYXyJUU2PbYE+CF5vyAWwbr01v79AsMMkXfYV7E1r9NtboTrU2B8vqg85f6jGZBGCZRMExpQojlUVSncGp1uPnqV0HktRbwIVHhlMQFOKDeXCd2patdxUCw00nsz7VbhNDTTuayzeuTCFrQSW9SDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:59:06PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 526 series touched the VMA entry, drawing 2,558
> replies (342 series, 1,675 replies over the past 6 months).
> 
> Shakeel Butt - 12 replies, 1 over the past 6 months.
> Jann Horn - 10 replies, 4 over the past 6 months.
> 
> Remove both as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c634ce9eae18..b96f7e069603 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17946,10 +17946,8 @@ M:	Lorenzo Stoakes <ljs@kernel.org>
>  M:	Liam R. Howlett <liam@infradead.org>
>  M:	Suren Baghdasaryan <surenb@google.com>
>  R:	Vlastimil Babka <vbabka@kernel.org>
> -R:	Shakeel Butt <shakeel.butt@linux.dev>

No objection from me for this. I will let Jann comment on the other part.

>  R:	Pedro Falcato <pfalcato@suse.de>
>  R:	David Hildenbrand <david@kernel.org>
> -R:	Jann Horn <jannh@google.com>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next
> 
> -- 
> 2.56.1
> 

