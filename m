Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9A80606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 02:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aGEn9BTH
Received: by kanga.kvack.org (Postfix)
	id CDE7D6B05B3; Sat,  5 Dec 2026 21:53:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8F396B05B4; Sat,  5 Dec 2026 21:53:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA51D6B05B5; Sat,  5 Dec 2026 21:53:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 97C006B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:53:42 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1219240792
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:53:40 +0000 (UTC)
X-FDA: 85512037800.29.AD197A4
Received: from mta1.migadu.com (out-192.mta1.migadu.com [95.215.58.192])
	by imf11.hostedemail.com (Postfix) with ESMTP id 02D1040008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:53:37 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aGEn9BTH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.192 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796525618;
	b=Q7YLEL898a+ZDlZHbbcFoFWXEzMgfuse78gDF2HmY6iKIecP2AOkUTcUSulu4vS0+6jY7j
	DHxXeLZNZSNUZfYaYk8ytdWQuTSHuhbVRC/WlmToGRG0I1x0OnoWsBufCXDZTtJZnvVHYS
	VsCmsaWz78S4dSNLFtRxVzBnNaygH8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796525618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TFOlvLBf8TBQGV+Z92zvaxxIBfrppqs7fTCg8vRhEgQ=;
	b=BHbebdZjGpejJEpNL4sxqvYoRAAvFfO6d0l/nkAIj22GxkGYQs7uNRMpSvFPusynoRRuZi
	sr/UwNjoO98AbvmeU/8IU0y7eoqlLjx+ztQ8iJmIJkk/arTrIDfe82y5O3dRq7iScxjNoR
	hmtArbNdv2XtxDHwy2Xedu8PZXMLcfk=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aGEn9BTH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.192 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=5NNhGhGeGnDP21k81GdQtSlu/7a8m/gapHb6gyqgMw8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796525616; v=1; x=1797130416;
 b=aGEn9BTHbKRepcqZu5isHaAdwf0vaOWWCbmMAOCHFkGU2pkKj1Krpc/89ns0P787o+D6zPB2
 bIB3rgHeZMNbGODKx5VtTqTNbwbzQJuYOEPtrL1aRhXRxSIBxwSlBVQSfNE+CC9X4JyO0cYl3W7
 1bpG+XF7REbjdyjT15303qEc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6ab2d6848286c078;
	Sun, 06 Dec 2026 02:53:36 +0000
X-Mizu-Trace-ID: 6ab2d6848286c078
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] mm/hugetlb: stop hashing address_space pointers for
 fault mutexes
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261206004239.3250411-1-zcliangcn@gmail.com>
Date: Sun, 6 Dec 2026 10:53:21 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Davidlohr Bueso <davidlohr@hp.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <1CFD7635-D3A6-42F6-9901-9E03FD43D2EB@linux.dev>
References: <20261206004239.3250411-1-zcliangcn@gmail.com>
To: Zhengchuan Liang <zcliangcn@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rpfx1sqerk593s9ko9no38w3tkcnqznd
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 02D1040008
X-HE-Tag: 1796525617-253852
X-HE-Meta: U2FsdGVkX18vXfQdVPcqYLNeGKmoJVy8i+9jIkVrqqYuDuP5+UVNiSV1172Adk5XHTutW49MjUYkJcEItXFJlidYS8scJJjSWfsJZs3uun24sC/mm+dkPRDVs1KOhJB+FxLbYcLojcACw41h0O/m5Nu8anK4gvOSxjpE7HmKsThBoyP4QAMqBbNCRgnAykMAi0BJdxu4yX4JYLPbcYKpO3bbaZbPx3CVPaIawuksv36Bj1NaNVsyYvhm7gHljOKrF9Z8csXT5jIvuEWyzamNShnSi+wcII74zCkv2eiCkN1LmOt5zDGwC1YJYLM0q96NtUqYPRs+IXrAnwW8dy/JhgIDYxDYO0dZzcTxYfeMDmuAw0HMhneLjotGww1K/qbIdnMQEw8EsK4v0laRsV5jScXvI0NLU3ZwQAELHUKhMvlf5E53D0PZ5h75NR46RReIgtNdXALgkVWaMLknV86kX8m5FSg5lpwm+vzRXJiIufO6gYtbzGgCYTXH1swVLN8q+l5/W739Wx97xihNdj84ILBPSfgzbLWd1jr87if6INVmoomD+t99C6wXwKSlpVr+5EzThbgEIcQ+Ps2sMzO/KAuCUv3lcriJRU8E3Sr0wyIV3tNlX6M+wE0aNxEdBBMttZYYsu3SPAT+skfQJgY/6h+ZDfEpGK9KdY4/U/kRwIjnqwugM8HPlQosIdUVWvWWgvAdNYBnxEtkJlPg7J/fYx6knCTf48t4EMa/RU5OWM/hUt2Pjzr5vNY6mKuHkQmjvOQnj9QM8utV6Qu9DIpoV94fdltyv/yDoOV5BlLfCuYzbnKgkURYri+hQIkM5J8kyPYSYyCwL5lh6OZZ9jqx3XntesRhBQT/PvqCet5wmvYoPr7yuRZjJzJtxXJsePEyPcCcsBtZgVwCRlcR18rCwwzirdHsPSX/SfNE1wtXmufuarodwmWDCIMR54FtZ6jM8oBwZcNOAMDVHFLj/sw
 Rjcyl+kb
 odHuaGLJ9M5Qv03QlGSAlgt4B1uK4yATiLJVGp/QDCHdVMHUHgFqVxFQPrVR2aeTiLHIZuzJOTFzXcBzpZgpcA5mKSx/oSS87NSuEeIqaD2Ymmr0EdvDF8cSakdVSf1K2Yq5d2N1LG2MA55qgeCqWSxJpjHYAW/+Yl8hGjfpiITcatE7eVHF7n0JS6KC7zbMN4ucyuOflRhsqk0WczqheLEgqEWF1qW9zUwpXtHX31BLMszOaZahOSmGUr0zHz5DlRP1vCHkbUacBRnsn/5qOhHgKqDNfFxNNEyuaTM22iU8eJ8fWcUxPJAzmfUwnzdV6+z5tUNBH1GhWqRSGpfZsZIyG87ZILLBAOiQTOLEp0a/5rm8l5XFciqZFeNnwTFgrZmw5cnIDoFojuc7hW+zJ08ZYavCDw9xDEwWCef+GU2DOU8rgtb1wTlY5EUq37W9pZY0oTxels2fdlR7nUKJCF1cjIlySi9WhZMoRMlYcObtvyau6D8jj0cVh9QzYLn6Oo/QKUbZwCDwmt8JCNKfIotlc7x2P9Wvp4trsr+7YfPXjRc5hfTZMI4G11pre1jERqfFr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 6, 2026, at 08:42, Zhengchuan Liang <zcliangcn@gmail.com> wrote:
> 
> hugetlb_fault_mutex_hash() hashes an address_space pointer and huge page
> index to select a mutex from a global table. An unprivileged process can
> exercise it by faulting a HugeTLB memfd mapped with MAP_NORESERVE. The
> mutex is selected before allocation, so the hash remains reachable when
> no huge pages are available and the fault returns SIGBUS.
> 
> Fault timing under contention reveals whether chosen indices share a
> bucket. These collisions allow exact recovery of the mapping pointer over
> the allocator-valid address range. Since address_space is embedded at a
> fixed offset in struct hugetlbfs_inode_info, the leak also identifies the
> containing hugetlbfs_inode_cache object and replacement objects if its
> slab page is later reused.
> 
> Hash only the page index and use mapping->host->i_ino as the seed.
> hugetlbfs assigns each inode a nonzero 32-bit value from get_next_ino()
> before exposing the inode, and the value remains stable for the inode's
> lifetime. jhash2() mixes the inode number before reducing the result to
> the mutex table size; the seed does not need to be unique, random, or
> secret. This keeps the same mapping and index on the same mutex while
> varying bucket selection by inode, without encoding a kernel address.
> 
> Fixes: 8382d914ebf7 ("mm, hugetlb: improve page-fault scalability")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


