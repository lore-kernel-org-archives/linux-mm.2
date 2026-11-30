Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6191A606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HbqFHmUI
Received: by kanga.kvack.org (Postfix)
	id 34AEE6B05B1; Mon, 30 Nov 2026 08:15:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 321C36B05B8; Mon, 30 Nov 2026 08:15:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2381C6B05BF; Mon, 30 Nov 2026 08:15:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA5816B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:15:29 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 43323409DD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:15:29 +0000 (UTC)
X-FDA: 85491831978.17.79EE401
Received: from mta0.migadu.com (out-73.mta0.migadu.com [91.218.175.73])
	by imf05.hostedemail.com (Postfix) with ESMTP id 064E1100007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:15:26 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HbqFHmUI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.73 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796044527;
	b=utPFKk6oS3K43ieQDlobVXscmdOqrTqqEpOZSBmmzNx38NRDDz2QcO11hT7bAYDaRyiZsX
	tQiyMaI/6J5GLgSSMzY7gjmw2r/I6mN/+Qk6jC27B9b7JHmUndyKtyhj5pC/lHbOyX5FYr
	GeAzuNv6AY0kmDPHv2voh/eitm5bX/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796044527;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=myX+LvpohOVU9ywyYv92gWa7fvlrHAwV4f6io12cetk=;
	b=Q+1LTN67dkrysUgFDtf3ZxQ1q24II7gjhgoXWRRBQfBLxdR6acXPmvIolMlEdpMNYruPrp
	iAYAZC91Sc8LKNb947AGzuQZCGHuewDkKzoo3dS/2majyC/yiSzGKCd6YB7Kmb3Q5qnXuV
	RJZdAMD4ASS7wdz837roRF+StVpNY1A=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HbqFHmUI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.73 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=myX+LvpohOVU9ywyYv92gWa7fvlrHAwV4f6io12cetk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796044525; v=1; x=1796649325;
 b=HbqFHmUIUP32YmoKozDk+ZqqNRZpZkJM6HusKM2GZ99ZbDoy6+JG+EqfidvKYhDj1z/wWsDa
 G3oFhjQm+j55FGEMTmWiTIuJcZ5OfFEXkv/dHYqhY0SxwOeHUh/v4z+q1YXyK1QymWnuzdwCGzM
 7BN/AUPKheUQuV8ZZ2YkQNN8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id faf70526a950bc30;
	Mon, 30 Nov 2026 13:15:24 +0000
X-Mizu-Trace-ID: faf70526a950bc30
X-Migadu-Flow: FLOW_OUT
From: Lance <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: osalvador@suse.de,
	rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/6] mm/hugetlb_vmemmap: remove the vmemmap savings boot message
Date: Mon, 30 Nov 2026 21:15:13 +0800
Message-ID: <20261130131513.59142-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261124110530.3004071-2-songmuchun@bytedance.com>
References: <20261124110530.3004071-2-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 064E1100007
X-Rspam-User:
X-Stat-Signature: qy1kuwjd6t9rogw3w86ykb73puy3tp5r
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796044526-182672
X-HE-Meta: U2FsdGVkX1/7fbdggYzmFCOJFXtLn6W8pKye5Kz1aK8+hy9U7g1wQkU4PRf20hY9JpmIy2Y7gC59DKZo7lrFkIxAz0AdEqP8Mg0Mor5nINLDOqD1mRutpVKZ+wfcrYTdVl3dlNE01THjHz4h/ND3VSYwaMGZxHIYZVyS0eiyEJtmk5rMykUgPUOEsVw/+iKSJNzuvs6/1AhlLueLVwS9T7cV3mhH3mAK8tRxu4a5tsANwd1ppB3kgN23vteEK0wAGw2KQ8ND5IYx12B0tUN5yrlzWkvh1pLJ1jS7OwoVCxUwjOJHAyfPeq3/0Ez7e6qi/e/dRDQ/orxkCCLLj4hSfNnNFyB/a4U3aaaufYzYjOQExT6pe0b4t5SuIn5i3qhNsBi2lBmMwY3dAtkoxMgbVjfeZWpSA5ynyv2IW0E4bMzXg59cHoYnO3tWxvU0jmkbLjYk7Ow7LN4jouwUIuTsglBFcXEBNVQ21kQ8L1QwS+6L955RDPskvcNDyn+UJbFF52+/2+7kkrWArak+nWhY3wJaNihMOxH4ewK5cfnDFOn3hzdzy9c4pDJxYYAHcvd/P0fPrIQQQBpb4eWuek0ETWgm+PeRA6UB8nn5fE5BkBtexwlIhDbBGI1hgttCllW5/0H9I3x3jmSrLcT1gkizdCbtc7IL/83Eps6o+XYMkG7Y/Xm5vuTZlYsFpff4EsjViAsrwXZm+ZSGnIkhAogooqyyRxna0mjeCo9UbpvYpnDP1Ay9KpQu7XTgB5BmiGKBEyCCyLA3nnBb2hu+R40ZScI2BJYhVaWbXX5MbQZKOTMRwnkcMTMbpy5yp9IONt6ZyYl+7vA0/hvzuyyiocIr882K3lCYT37UXPg0VZlVUenUqhcmXcBSffmI4BUDwDjrTo1Vq1W708PqIL+8hDv8Lpd12kvLaLWja9yN9hmj98wB0nfWschWmrIpuAGRITFAG74iyiJvnagxjyUr0xR
 +mgLUbo9
 WcKnj2MDOgRDUGq5uwKE8+6nAcb/NRfN7mzam0nkeIF5iMVzLPow8LY6aIhE9drkgiMNHnVjGBu40grZoPwM6kaANcJ/R+9SW+8i4w7Rsv9KdQmxGGjQkLqBd8y8gt22eUvlrnu4TRt2sM26xZ9QwGa3N8khPTh49ZHZ82jorGT2yGWozUUSHeVY2PyaSmEQM7VxkZVMFgcQaahnn//gPWJVqjZHcZbh8kR1Uc//D6D7qoXqn2xBx591pW+Lb+lB8owFipBqlbjH/vHy1LeYKlBr602uX56LIBIdmNAZCRTLsaunMe5t1LibDNIsExlKex4RJIR/IXhwDaiwkdzjuizACmj1ZpS8wqHxILvtj0Cfpn+p+Qji7Uq9KevZkI6mEIU9xfURVhNOzvZi0i/Q5f0T+144hdUTGCeiStf/zIhF/tNXXHadA7Ki0jgRwFGQC7LBMExw/mX/OfoJFozBrQefVwBag8Dfi2wjrVfOcxrQHSoPViOhdnnJKa+I/T2fUVgkt9iTuIM53meA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Nov 24, 2026 at 07:05:25PM +0800, Muchun Song wrote:
>The boot message reports the potential vmemmap savings for each HugeTLB
>page size. It is a static estimate and does not indicate whether HVO is
>enabled or how much vmemmap memory is actually in use.
>
>Users can query vm.hugetlb_optimize_vmemmap for the HVO enable policy
>and inspect nr_memmap_pages and nr_memmap_boot_pages in /proc/vmstat
>for the actual vmemmap usage.

Nit: these totals include page_ext allocations too, as documented in
mm/vmstat.c.

/*
 * Count number of pages "struct page" and "struct page_ext" consume.
 * nr_memmap_boot_pages: # of pages allocated by boot allocator
 * nr_memmap_pages: # of pages that were allocated by buddy allocator
 */

>
>Remove the boot message and hugetlb_vmemmap_optimizable_size(), which is
>only used to calculate the reported estimate.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

Otherwise, with the const fix Sashiko suggested, LGTM, feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

