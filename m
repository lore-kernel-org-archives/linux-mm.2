Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A494F606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EqQ/af6B
Received: by kanga.kvack.org (Postfix)
	id 84D996B0710; Thu, 10 Dec 2026 01:26:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FE026B0711; Thu, 10 Dec 2026 01:26:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7140C6B0712; Thu, 10 Dec 2026 01:26:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3EDC96B0710
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:26:45 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 801904063C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:26:44 +0000 (UTC)
X-FDA: 85527089928.30.7291AEE
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf26.hostedemail.com (Postfix) with ESMTP id 86F78140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:26:40 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="EqQ/af6B";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796884003;
	b=AxVL0dt6v0M2NY2axmWDfSe54WzOfGHSlLF/9UlxG4yr5EuPxK1SMarjEdxGpAgCFG0TpF
	FooJfF11sKgFflr+CyXj2g8N4YyaxCxs4SU5phxqBXTJ8KZ8j09EdhKk7RYi6qhLXe27wR
	t2R+ZO3UYeQymZrluAK7mFDxMCbrHqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796884003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=anI0R1APHL9byUtava3ynUjqV4ggjlhERtlvECNd5ag=;
	b=il2YRS/Lg6cgs6NzGTu8tMok6y/asOTG9+zFGeAgSjdvBY+qvt2rCQixvFbRppTj3sCAci
	b5PsAs+Xzls8pNNhadWd3SJRS+IAlXfCr2R6ff85ROSsaAG2KfDjq6ErcOBDxivk15Liae
	/2hO5kLT+jD4E35NLTjN3s//fhnwe9A=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="EqQ/af6B";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796883995; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=anI0R1APHL9byUtava3ynUjqV4ggjlhERtlvECNd5ag=;
	b=EqQ/af6Bm+dcJHoblaAZqZ0tqxvT9isAVEh5KzpE+g7zvj+fATBE3wiNSZJzuEgQViW0lSTTgG1bKeWhHCap4lsrvxdHZIbOB1F2WUNPU149D82hd9R/vT+2fXvOlq9XbBAnhTfznarBuUiIEJL0zQB9lClxNo09PS3VlfFkq7E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XGvim91_1796883992;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGvim91_1796883992 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:26:33 +0800
Message-ID: <8cdb29b8-c008-44cb-9403-a9c703d85914@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:26:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, stable@vger.kernel.org
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 86F78140006
X-Stat-Signature: hk3rrbp7c4oxb8opd7yszk31a37uq38a
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796884000-858344
X-HE-Meta: U2FsdGVkX1+NRJB9K39cA1xjEHLy2jvQUB/LNWkH/UuATkXkNcxAvPv/UgQr3FsuyFnJkM5ohuLWjnqntAlSdhP/KDsTAgHq082cFUKZoQgxjrCxE8QQMaEsD3JTvgbNTV4I/mDSLQmU1hCMJ+47gHTYaWebFGSl+z03mN7SA+F968r/k8RViJcxHNp2VlpiF1QvYC8uRFxVJLg8qABFno1M4oyV8aA5vYuosaidBOy4DR2gv+a99Bl0K6SJms6CcoQ12SlftLlCAhbR3wcnC4nXR4inrRlRsCTab3l39A50aQaOL1ZNAXOc9RjTQ6YXicsykDi67OTnCbdthlyi71L/+QYYqQnOjf2pTfZiKf66MQJvFykd1e3/HRYkXOVPx7sYEmSxCjLfJzs7DeJ0i2RLXvayO8nEVFRtNbtnS8T4Dj86kf2TNJICA4HrvvPzb8rHC31jxWUYLIlfx2gsxhLUbPiaMprCM/Gidmqkx21RccAb2Hk7UqDyALYZ3+wH3IRSo/DNbaQV52rjkWcMSl7rYurqlGhzkdPnhE2YEx48d1gKfaRDq9WA48doIsxvhGIg4gHihevuwjrs3pJurrmyU6g+rtpIRy0oNlOPLazaOF0NTJT/VK7ZayZ3Ywjc99QVzpzDKnw7z4cPx6AdNKJIDgsd74r3qMLNpT2tazvSxF1LBgzIUf8CjwucesigQ657ePfVzQtptjJoEHp9BGzvimFLFlL9s3OaR3wgowsAG137x/kalL5TVbYm6Tbl/QVCBuBHt6zf2xgLR/18F1eM5qsgJBroCQus/3Ft2YYIHjL3IurhWMMLf1xBp2mf5IsVhYKWLR1Gr4ZdYgVvxm0S0IthMluPhJ4lws1PVmCvGcPZAq7k6cTq/IUwnLFg8qoRtCCy4GAY8Mn/alf6FiMU0uMEIOh07B2OfivnQtJDxHzBJhzO3YdFquqj76QwuHjzZT+wE31IrqvOS9z
 FLagA1dJ
 1zicbNFJ5b/vWN/dwTrzEW0Zz6W2Rldo2si/s2u39cobKdaL7Pa6MS2929ApTmWcFGsBFFELXyncD791/9KW+EWxSv3MqSZ34askTGjCiJHuP4Ut9O5Ba0J2XztqjT+NJKGj2cpq6HH6qUhotxju95cOicxJXIhFzzLIZq0U0z7LOciC5zhg6ftavStnWcuq8Eodr2VLxgnXbqs386AUTNzhUdvBcAaojwUA0QTOUs4mUahC71KiNCv21uUEZ22Sb8Sc0XvkHIEDlHuVv2tL3zwo97NYv4L3o9Sf2bkM06Exz+syEKbkoX3I/iQxXFylEWr39lC0Q61NzNcccGDqU9/D/4VEvGTBFjbqATEejRUx24ImOytSLLykBeMgQOJYdEO7mJT0ZCIrbAXG2kuDWmCoTtx/HItH5gcKt6a/EpvUOPPiKTVQs4FFxYTVflca4ikLr2uqUg9T7tCpJOAuUgLiDmFWRt/6/iDEWWA/8K3k8y/6DVoQWv5k87fq6i+FZLtOiFowChPAM4b4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 4:20 AM, David Hildenbrand (Arm) wrote:
> When we hand out a refcounted page from the page allocator, we can get
> speculative references as soon as we set the refcount to 1
> ("unfrozen").
> 
> Users like GUP-fast expect the page to be fully initialized at that
> point. For example, they assume that a compound page is fully
> set up (especially _pincount initialized and can be modified).
> 
> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
> on weakly-ordered architectures, we can get a speculative reference on
> a page before initialization finished; for example, GUP-fast can then
> corrupt the _pincount, or leak references on large folios.
> 
> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
> just like we do when unfreezing frozen folios.
> 
> We'll now trigger the page_ref_unfreeze tracepoint instead of the
> page_ref_set tracepoint.
> 
> The release is free on x86 and costs a store-release instead of a plain
> store on arm64. Even when setting the refcount of many pages, for example,
> in alloc_contig_range(), this should not be relevant. If it ever is, we
> can optimize in set_pages_refcounted().
> 
> This has low urgency, as the race window is tiny. CC stable, as hitting
> it is rather unpleasant.
> 
> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
> to callers of prep_new_page()"), the page allocator set the refcount even
> before prep_compound_page(), so kernels without that commit require a
> different fix.
> 
> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

