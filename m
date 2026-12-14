Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4B82606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qIK+kekK
Received: by kanga.kvack.org (Postfix)
	id DEF176B00EF; Mon, 14 Dec 2026 05:34:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9FA96B05B1; Mon, 14 Dec 2026 05:34:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8F7C6B05B2; Mon, 14 Dec 2026 05:34:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A239D6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:34:17 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0BDEFA8947
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:34:17 +0000 (UTC)
X-FDA: 85542228954.25.93DB9FB
Received: from mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	by imf11.hostedemail.com (Postfix) with ESMTP id 087E34000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:34:14 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qIK+kekK;
	spf=pass (imf11.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.199 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244455;
	b=RXFO3f6qsSEDX85W9pMh4oAxoqDykfFTotJvBcrVYVsgtW82sSLnplKyPdgcIsVLvcvL/5
	I3NzMvo5zJoODjhG030DMAueN8shysyIH4mk5Y/jXW4lDmIuMyKks1we3hfTTC94ZeyTLN
	VMlBeelMkbWaKYt7yNOXZ2Ch/a8Fd1U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m103Yn1zibQp8wwX5tp32nFLiBrsGwhkyI54EaI9Uzk=;
	b=aZ1Qd28r0GQlz0IcRWFy2vIdUY01KjqFUzqAZOyyTeNsAp9UTk8cIEX7Dn9keeBIdcExMG
	1h8HJlIJKqmAj2+zEQv9cJKxLzp+7pDV3fktBMLv71GuzHq4DBp13nqkKSDv6JGq2ooyZb
	ExZ/AhmTAbiCvdDmB+MTo4eWNwP/fyI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qIK+kekK;
	spf=pass (imf11.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.199 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=8w5mjwfaWsEVUJobJq27QaX+ztEcn91mhu2w7uXq584=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244447; v=1; x=1797849247;
 b=qIK+kekK7oL30uzAzgBOiQVry502QOYBZ5E/JmWlyhu6l4ZZ+4SHgcOsCnBLuHv+SXio+4pJ
 0iUFXQv0mBAqBb184E858JAk5mCx8z7o4kPbZ80rrTbDp7NutLBe5Hd7BPyzYFtIJG4uagOp4pt
 zXlmt0cPMUaUjznW4UvfyDrk=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 6c5d5283cae7ae19;
	Mon, 14 Dec 2026 10:34:06 +0000
X-Mizu-Trace-ID: 6c5d5283cae7ae19
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 18:33:59 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/13] MAINTAINERS: remove inactive MGLRU reviewers
Message-ID: <ax_GFxmdNpSlLMyo@fedora>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 087E34000F
X-Rspam-User:
X-Stat-Signature: ik1k9dtsink5cu7h4mgfs1m6651ms3ws
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797244454-680247
X-HE-Meta: U2FsdGVkX1+m7dOGx0bJToRUWOU1naJ4P2FNsl2Tki8vW+SoseRFKmUxmAqAKl8zhhp1P76YhbOgeizo5Aztxa9Pa2oLuKMc5rXSQ6aWiEm+8kf3plPEynNawcDlegfCBcdIj0RnIPtwgvmGAfnWQ4Fd+1m/2PWlRi9+dUjfQoP0yB0L5l7GngZi2MGTHZp9VzFcMo8gvUY4JhmSNbZjqdRHJLwp6shhpxcGwYvXCoBvNZqisueKBNSse7X/zCuHHJ4aC4Mu769hs5GC+tpe3sC1XadMNj57/m6QafOimJB4EEY+z5YOhsvHQ3slXc+7OGC/tr6QDlOlyenGHrszYNNML9xvIB3/egPd6HRc067h6e525f4PMioal0+woFgVFlKslalU76NtBDFXzLjU8LLgdznCPzIlMAYjjWMy+76PLB5xWlNUNlg9l+i0O9LxLcmuymfilijEsrXoAzqzt/k9THG1/kOhmr9TeVWButQcJXcScTAHvxWCfXXYTPpHm9SjQYaYGjdg5pS8DTVHBCvpraZB9nUZ5XuRKVFMVWBmkEMVbA4kcspRBrBOXQN/Lh9lRAfbwC+st52QBFLr5TI86XdCjOyP5ah8gg+GX5Sx9esYZbuRoeDcO85OET2YOT1y2c5cC2iuhnyyF+KrD9wUk+pqoGZifjJB4AM2QQLatg4uVqLXuOl0mXLI2JnL0Vsvd7nxJgJyQT6Y63rqeXi3DsLUWw3BrufV0LF+TpMHa/5h2su2WJpGFajZ/iTIAUsqz1NqagC0+TvHOmXFvbDx7MFR1DXaMLhqHIqiw7FV3ZG1lpXxuH5vd/BTlXW6NDJToQMfqgwPvyXZvtnBc+oQCjF3xG+nvcxATP5RDCKfX3V3Hr7mNJL67B9wiGArYK0lPgGrRcR5JU1kZ0QwlCkuW9t2gPWP+ziLvijz0rqpVkgMdmzn9blrNeY8hF5WvIjtmJFwPojNV/LEz6w
 jJl8pY/U
 axHDvUnrReO7hzo4lhf74spUy/05PJO8TFJrWgO1XVKtTbAVeyTdznw5CM5MriVuA8jW7rbAmM7NhHNiXzikJIeZCzFtHIu1/njvQgCOinBQFIaqmhWBohz+oq09IfAaduax4TRnnJUHoGjH8v3P6wObnLqH4Z+yn587vKlYW0mdMU1pqZWp4wf9yMUMIw9pBdA4C8A1oJkrudGJMGlXcPsT+MttEZH1yWZHGdFGOQKK9iiRfiLlOt0e0yszlJ7NwEIeOInjTBdj7abl3EM5KTZIgSAal0tYPmzIn8MxaXbVQcMNf36Pq/xmaF8C5NeN0HoUKEh+uvoKj5ysWhrHnpL5+d+R+gPdklku/DzmhxPjhsWVA5u69LSi0tGpcQCagiy7S6OQppEMQD+qOLIbFiEXKTwfebuO/Gq6edx7S0HbIK7m/2eVv9SbNwL25sxhO+aa71hG9W9dD38qT4jNoHkqUngW2ZS9ovwGQbdtAsB9BTtQFfZ4XBBsDpqW4KPGqj9dtoXIBBWo++aXZwObiKgLEGT7qcR18ULD55dcDLmh5lYmaZJwtuKeXRWD0xXSbnGY2giJWsrW3AfwL8goK+sgVvAxqRsIq67WutcAcgD+cx9zTL3Kh49UhaGWhgJmQPAKojGm3wIkZg3JRHIMFAfOy4K7oBG2Unr5+hJViDbpxh59ZuihTcHmfTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 at 10:13am, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 651 series touched the MGLRU entry, drawing 2,756
> replies.
> 
> Wei Xu - no replies.
> Yuanchu Xie - 6 replies.
> 
> Remove both as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 354239a012e7..022648fadf97 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17627,8 +17627,6 @@ R:	Barry Song <baohua@kernel.org>
>  R:	Qi Zheng <qi.zheng@linux.dev>
>  R:	Shakeel Butt <shakeel.butt@linux.dev>
>  R:	Axel Rasmussen <axelrasmussen@google.com>
> -R:	Yuanchu Xie <yuanchu@google.com>
> -R:	Wei Xu <weixugc@google.com>

Yuanchu and Wei are always welcome to come back when both of them
have free time, we can add them back.

Acked-by: Baoquan He <baoquan.he@linux.dev>


>  R:	Baoquan He <baoquan.he@linux.dev>
>  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
>  L:	linux-mm@kvack.org
> 
> -- 
> 2.56.1
> 

