Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 314AB606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AOoRtw/n
Received: by kanga.kvack.org (Postfix)
	id E4EE36B00EF; Sun,  6 Dec 2026 17:56:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E01D46B05B1; Sun,  6 Dec 2026 17:56:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D15FC6B05B2; Sun,  6 Dec 2026 17:56:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5D6066B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:56:26 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CBC961C403D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:56:25 +0000 (UTC)
X-FDA: 85515068730.18.6CD78AE
Received: from mta0.migadu.com (out-66.mta0.migadu.com [91.218.175.66])
	by imf15.hostedemail.com (Postfix) with ESMTP id B753BA000B
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:56:23 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="AOoRtw/n";
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.66 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796597784;
	b=i7jg0OpOijZNSyGpw5owD2PbaeLNzXJNGUH3jkDlWIKpBiNyxYsqWGQ8jGQnz6jb8J7vJ4
	LYvx2aSsPLme9dpNieu37SIjzfdt4coNfgj8vxCxXdtIubfkO40Sndsoj1952xm7nAt3b7
	htgk93c6iLAGBd1fX3ybfiGa4/maB6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796597784;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W8eZSsZ8PTjo09F8BWwysOA0uP/04a21DIEe1DSCYRQ=;
	b=MiSsYsp1rxbcuCfxB0EbkhcngH+8LqYWWoiS/iNzx3DzrFt/6yhEWJxhdNt6cV4WrDlaop
	dsj/zeEpxq2SgxdHxVI08ylpN++yeqgft9PlxCgUjsZYwZeNz4qiJZ4L2ccTO46ob97D4c
	lhU2qv6q496z8BKD9WR/jddB7G0qzxE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="AOoRtw/n";
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.66 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xypzsXU3ijD7IRbVrWAwFOUirp+PiIAMJGwSrc3n4Fo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796597782; v=1; x=1797202582;
 b=AOoRtw/nDkX9KyAgKicwAHr3LsF64hWKS1Z6WpiSWHKHTVs3RuXXvm9LGV6aM+En4t3Zx0XV
 F3Wi8Qm2JAFYu/QaNqwJ778UZgqKE96yhuBhoJ0M3w9ePU7LUYL4ewANgnuk1LqclPdRWWdvJzR
 pkeX7X0Ity6uopVqpLA1HD6c=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c5deccc4f63d0ccf;
	Sun, 06 Dec 2026 22:56:22 +0000
X-Mizu-Trace-ID: c5deccc4f63d0ccf
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 14:56:20 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, Dave Chinner <david@fromorbit.com>, 
	Kairui Song <kasong@tencent.com>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>
Subject: Re: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
Message-ID: <axXn_xGiwVkg0C2r@linux.dev>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B753BA000B
X-Rspam-User:
X-Stat-Signature: m8t89yij6sf9okjnkwy9x9mb3zq3m653
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796597783-918457
X-HE-Meta: U2FsdGVkX1/cQLirRW0l82ZTlU1pI7uo/rNa4QmKaklXMwZ6KbtGtoIO9Mplynn74QP5+MGD+WIAQhxRXqAAI68UhExvLwQWeX/M2oLpsLqZxA6ewVQpvr8U4GoZPm/+qQkF2ox44GQ3STtJzlB2ZmL9nqZrw14Nevp5XuF8KKqWOT9DNL3FuLmGbhvRWQy03kjYWE9nD7mNbqMxaoWErYYXxdSDUUm2QDQ6uESPNoy9F6an7E0pawP7yl9Itd/55o9UbwuQCrLWeHoeFJcat07I15gCZ6QeH2o3Rw/fYN/DTjPsLc/ImmWb+nT4dZ0nr3HiWHy9DbVU7HMZuwI7ZDcatA6WXBVdBigd+S1/XlNHbfbEjLMubAJDGstoeYibZUm38c9OGWfTiv+qYwtOX1ncRvQxo7BFFYiLHsLlO3T5ToprkDF1v+0kHs3VEAnP084NfgfzqXUBFiQ9wD/SsOEPIKxqO3dJWrnY9SorE9wo7iPrdHXOVgWL1igSdfCz3ZB8LJAauizFyyem4NqT2APGKfs/mvJvtoOXhqibuY8woKWVk8t5ouu4yFfooy1/B9G2bTBjCd8/eM8hvGcGsnEHcq086+WdkbrO6RT1JPuut9X9/RcYv2aKvFCpWh0fVyVzhng3Ssgz5aG4sesuNs6bLF18bhVoMLF1Ib/Q+VBcBWqz1Dj/3bfafPbMkivLRekwKaVPmGtRD06IwGa058hJrfIZSqd5X0iKmSbbDXaiN+QQTJYwRiSe1v8Q4l31Bb8oNnKrjwABKeBeKSneMVKs1Ia4ceXdviKc7FylgpDvd2WVF0ohXnnmMFs3GZYLaj9f1eoFvCfo66gycX2y4PXq0iiC+wApxxeBUS3DxHCoabNEZgPecVeFTChAKOumAB5xO1Iu7FVpwmxG/u/YVlYRj/vVSb+ugLlZVyDHNRm3VAG6HKEYUgIYQQcQSOlLTp6vTt8IVeBW9TCkuxK
 7e38j180
 o4RfFg3M0r3v6VV4CCW686BSGF1EtXC+LvEnZf8ZC2Dhfb9JLQkk356V7TMcz5n3XmPNzxRhrZrNj5BbHUItfeYxP9+2rtvzRF3oD6Yz/nzssfIovIux2k/R/ctZmX7eyenTIdEuTodhuZezzQp39ptBN/x6kXCBH2tSe5YNVNXdzM/6sXB2yzXeG6BlGjHjgC0fRgUiEBWxW6O3EzDH5RmQHbhoRRz3zeo6u1f1XgrpT10gzg26eOdW/pnhUvxv0VnGIOpRcytLTZ1Gk/RsGpA29leMaTn1Yyve3gRM5q7L4/bhhp/JuGXLYO5wpm+z5LMxi87AitwgN6Hco4gBXF7Pm9jzTbFVIR9kSMPoKSthB4+Gxe41k87kHHGkEfrpmYmcairO3fNJCLlHN1+pKNJTCVs/LaMHLQ3tLcygZsXu0WEl7xMQ0mznaRQswk4bs+86Rg8/PBxiTVNiRX3vfmfb8762B2Q+7FDbgn2UNn+PDVIt8CWyToXQjJZDRbODswZ12mU0iMMP7hw9+G0fam1vDkbeW1hO4+2ag35AeixJ6BatbrGqxqNN19U/Ux3mhWbxzUdWwbDT2uSX3slSQCElVqqhQaUg9Hcll75qel83rf+XsvVE7bU1nyNtn7FBGe3imwehOzkZesy6kgTJZQrsTtTELbdQc9JoZWrS+22xmo6VlhZgM5VS3WeEx2am3dYWu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:39:28PM -0500, Johannes Weiner wrote:
> From: Chris Mason <mason@kernel.org>
> 
> memcg_destroy_list_lru() tears down lru->xa by erasing its entries,
> and relies on the XArray to free each node once its last entry is
> gone. That is not how an XArray is torn down. A node can exist
> without entries, and nothing frees that one; it also keeps the count
> of its parent up, so the parent and everything above it stay
> allocated as well. The API has xa_destroy() for this: free the
> entries, then call it to free the nodes.
> 
> Empty nodes come from a store that gave up partway. xas_create()
> builds the path to a new index one level at a time, and links each
> node into the tree before it allocates the next. If that allocation
> fails, the linked node stays. This is by design: once xas_nomem()
> has refilled the cache, the retry descends into the node and
> completes the path, and later stores reuse it too. But if the retry
> cannot allocate either, the store returns -ENOMEM and the node stays
> empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
> page cache allocates a node under memory pressure.
> 
> The leak is small, a few nodes per list_lru, and shows at umount.
> 
> Fix it by calling xa_destroy() once the entries are freed.
> 
> Fixes: bbca91cca9a9 ("mm: list_lru: replace linear array with xarray")
> Cc: Dave Chinner <david@fromorbit.com>
> Cc: Kairui Song <kasong@tencent.com>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Qi Zheng <qi.zheng@linux.dev>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

