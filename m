Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 408EC606A33B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KQZp39oz
Received: by kanga.kvack.org (Postfix)
	id 16C306B05B3; Wed,  9 Dec 2026 03:43:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A8026B05B4; Wed,  9 Dec 2026 03:43:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F00986B05B5; Wed,  9 Dec 2026 03:43:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 805146B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:43:42 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 012A8160319
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:43:41 +0000 (UTC)
X-FDA: 85523806284.04.AB6F349
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf21.hostedemail.com (Postfix) with ESMTP id ECA6F1C000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:43:36 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=KQZp39oz;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf21.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796805819;
	b=31mN2s3JihADVA+y/06+TwxJFV6jCUIzT97mVTWm2QrcDAcHLNV7CNqh7SB0BuCjf0c++h
	u0WhSHE14uKinai2y1cOfhTgyLjwV81pbHOoFrldsYJKoDKJsH4ihQapmxOkN3LGgsQNJy
	YoKwuqCDb+yIRoBOEsGKbKlAAbYT7q8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796805819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UdlHaRPvjU0D0xNIS/leN2KuCbQ9XUmqdBD8XklUePo=;
	b=VbD8XZ4OhXqA2JRsEVRCuRZKpQ9GAhULANJ3RQp1JehEpjzodkiLxBTphhKeYHVbsDv+D5
	1OxDoZxIIntmCUamFsTT7ql5/q4P84uFqBDP/tQCbmIuvHjyytdXClVKww3TOA5+GKeg9w
	Uf6VglBQdwJrzKN7GdUXTXwhpZ1YEqM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=KQZp39oz;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf21.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796805813; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=UdlHaRPvjU0D0xNIS/leN2KuCbQ9XUmqdBD8XklUePo=;
	b=KQZp39ozhqoB/5yh39nGVfXDyLR7yeDii8ch7mz9bCIKQvPq+A9q2qtVhTwu0nh058XaKty2mMVu5wKJXWWNV7pv9xqNMQFN5MRIq8cp/bDmXz9s7kHfByf7T44cIwUf5Xvn45pg+hX6QpD58YQWFoXLlnWLaoF3rP8d0w2dROU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R471e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGt.loi_1796805811;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGt.loi_1796805811 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 16:43:32 +0800
Message-ID: <55082164-4fab-465d-bf48-ad57395b54be@linux.alibaba.com>
Date: Wed, 9 Dec 2026 16:43:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
To: Chunsheng Luo <luochunsheng@ustc.edu>, Hugh Dickins <hughd@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chunsheng Luo <luffyluo@tencent.com>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261209081555.763924-1-luochunsheng@ustc.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: ECA6F1C000C
X-Stat-Signature: cydc9k8id8fbqeojpd3ofqjme69a4j4b
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796805816-53587
X-HE-Meta: U2FsdGVkX1/nSlYXt5vviivx3PctK8t+e9UOO/XShxHuLP93mmyziUYHd+AWgpeVcbIySno4nAo82nDQuTl5WQZdPy//3LbcRRdU27DvST+UplLEfYAIGrLFteOzUSbqL96xDXqP3gxRrXTxQsTu7auhJjYcD6yGQ95c3j09THo4XVF9pbklNukDEto+MeuNwWamZ0/4umqZwGE2kn9uVZ0CxCfG2EO3JtTZOTgB13fhX95y6ITtGV4mCwS+bguwM+IIEhq8p5ajVleeAS6L3eTfTm4QaZuXV9jbqNq/hUBuvz8HyPji/yh0o+AiYBp9w0KHiZ+UlEUquZuaOYm1i7aDF1R94yuG+S8NyOYr7WTKtENrPodDwHRCH09THdQzIid3NGh4WWN9/K3wFJVrSRfUbdr7a2Ej/V1YPPoGx0Vb05gReCkslOEMW6nRHCs5OsmLWN4BVR9eCpBGeOcPSSpB6d6/1UDnRkXhr1S6r2vKX3x+Q6hw4Ag1whemxgcKogDjajCA71qX4ebZZeWoyL9zfb0ywde3cCxWAZfGEtaATd57wlOcJZcYNzzPpI+UFJFJgX9objXz83NRBjF2mRnzyfVuvj1u8KOXHHKGObW04DtAUrEW2jU95OfIOsXe3rCSuGsz1GRIYZyd4DtQFSYg6ABQ+smx5Z3/xL14xdKM/rxKaLCv15N6hIt1ht+Rg2i0YsFZRO6QFGt4WYq0N++AF5UVedx93FQxk9dBR81OMWL78eaQ3G8qDEGtywQEoW46xFn164tB1Ssf/Z33mFqlX7Pp/hfoy0C5Tt/Yab23n/6v2ptDsn8MKgEpuTN4IkAfbV39Hb+Gol47x8BMyv7fG3HwYizPczPGdOB8mIXbgr3LKJYIzoyduxxmim2KaFUKQ3e2jiMj5j5xkKHkeWToGD/Q2GVBhy3pfYGsi1AlHPovj5jIV6I+w3DzUvN1WLy8rsfr/KYnyl47qjS
 cBjUOEzN
 w9oQa3GJ4bBJsmFOuDaNM82fZYVaXZkVyPg3zZR4vvP8+bJob0ulBWsgYjGIjndkZNaKa4xPLXe/JyyqNSuJl3nXRHa6UFYHFG3LJXU2X4sH6CeyQxZjN05HQ+t/EYNUCno7CMOpNiwWUDlhcsECmm7FcPnANDPl038sRrZNMxHF8NEqqWFvJcw9yGPY02LnQ4vbpCFipKjZD8SNPnzGIevJNhr0w2S1Cf5ZorXOJR7AEFxwUJUJWPquDUyK465o85lJ2lMlDrsF+6+FmRtP33FlMwqz811whttC6b/VYzbyGW2HAkujZtaNm8x4U6wIXV//xdT/D8ATlDYqf26eWy5Y6ldL0mGBFqMTPNy8qgw7O7FGdN/AlO7zTErXX2Xv4QTL2pS2ODhBxqCiHzTaG9KHryoWnh+XneHJFmuE03p+osggOAvySFD4lLve9hdzu5rfeWkJQLvm8X8rMCdR/aJnA4WW2qcBF3w0WO5i7h48OWmw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CC David and Matthaw.

On 12/9/26 4:15 PM, Chunsheng Luo wrote:
> From: Chunsheng Luo <luffyluo@tencent.com>
> 
> A hole in a private mapping of a tmpfs file is logically all-zeroes. The
> fault path nevertheless allocated a page-cache folio to back it, which
> accounted i_blocks and, on a write fault, was then COW'd into a private
> anonymous page - charging memory twice for zero data.
> 
> This matters for sandbox workloads that keep a sparse VM memory template
> in tmpfs and restore many sandboxes from it with mmap(MAP_PRIVATE): as the
> guest reads and writes its memory, the template's holes are replaced by
> real page-cache folios even though the mapping is private, so the template
> stops being sparse and tmpfs memory usage keeps growing.
> 
> Handle the hole directly in shmem_fault():
> 
>   - read fault: map the shared zero page read-only, mirroring the
>     zero-page path in do_anonymous_page();
> 
>   - write fault: zero-fill the already preallocated COW page and finish
>     the fault with VM_FAULT_DONE_COW.
> 
> Shared mappings and non-hole pages keep using the existing
> shmem_get_folio_gfp() path. The hole handling is skipped when
> mm_forbids_zeropage() is set, the mapping's pgoff is out of the file's
> i_size, or a swap entry is present.
> 
> Signed-off-by: Chunsheng Luo <luffyluo@tencent.com>
> ---

This should be an RFC patch.

This is not just a tmpfs problem, as other filesystems have the same 
issue. IIRC, Matthew mentioned before that we can avoid allocating 
physical memory for zero ranges *in the generic pagecache layer*. So I 
would not suggest adding this kind of special hack in tmpfs.

