Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AA73606A686
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BM4Wbn7D
Received: by kanga.kvack.org (Postfix)
	id 6346A6B05B4; Wed,  9 Dec 2026 02:57:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E4F76B05B5; Wed,  9 Dec 2026 02:57:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5230A6B05B6; Wed,  9 Dec 2026 02:57:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 04F476B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:57:37 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7086EA033B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:57:37 +0000 (UTC)
X-FDA: 85523690154.19.0191A25
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	by imf18.hostedemail.com (Postfix) with ESMTP id 2C2211C0009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:57:33 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=BM4Wbn7D;
	spf=pass (imf18.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796803055;
	b=SMFT3+dMt0cokR2lek5BYzY8S3OqrDozyCMqeMCqG/uGZqU1K0TnHGmQEXdDPlVj+iX/RK
	VwJ2RVD4ZxQxSFVFSVhmQylKvyGpEf44fPdooLj8dQhFlB47WwVGC4udtSWud/AZvGX+Xr
	vyMKeCjDyWGUZLhj2tbomAFYwi7Jij4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796803055;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dwVHVz8TC+CArpo2HX1tSpLb4IvhHDE3uKZxAFML1uE=;
	b=oo46vctnt8dAzB2lQKQrU1SmFp6eNnpNeYPhFSgkt0T/6LX1zxc+r47hpyYyl+W60+Ldch
	pOStMU5lc2Dy10Z+ebnRj3oE5myHdZotYQmoL9TZPPWHzlgMr+LM4b4/CQKlX5hg0pE6H9
	UsCs4Q1tUJ6OATn4f01AnMI5hiCMhDk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=BM4Wbn7D;
	spf=pass (imf18.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796803049; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=dwVHVz8TC+CArpo2HX1tSpLb4IvhHDE3uKZxAFML1uE=;
	b=BM4Wbn7DmjjSvYfSvE+shoVDvy+D6YfpgbJ5dVglIHu4PWT3Buqoubyhr2SX5FGkDDXRcuzVuSafTr6aVaeqVQW7+P8jQjABE0SVfA/eTdq/QyvGghP7RksKkYPPkUOixv2ApSeice0byTC6v7De9iLn+OwW4F+qnb8lKefPSzg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XGsTDVe_1796803047;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsTDVe_1796803047 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:57:28 +0800
Message-ID: <60290376-55c3-4c87-860e-5b6de4ee846d@linux.alibaba.com>
Date: Wed, 9 Dec 2026 15:57:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
To: Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dave Chinner <david@fromorbit.com>, Harry Yoo <harry@kernel.org>,
 Hugh Dickins <hughd@google.com>, Kairui Song <kasong@tencent.com>,
 Matthew Wilcox <willy@infradead.org>, Muchun Song <muchun.song@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Qinyun Tan <qinyuntan@linux.alibaba.com>,
 Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
 <20261204173929.2355221-2-hannes@cmpxchg.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261204173929.2355221-2-hannes@cmpxchg.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2C2211C0009
X-Rspam-User:
X-Stat-Signature: jr6w94zscyahtx5yajhx5jm6ghph95hg
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796803053-51955
X-HE-Meta: U2FsdGVkX18wZuvJVLuosjlAQvkN59XgSZELUnoeby8xwhPP3Zmhyr7XDC3ZD15Eksw8jDUYUY0iYgGf+1hCpw9vw1MOFqsXPb0NotC3FLo9iwKWB8PNRwaIbr1i6E8xCNzeIDUktGCVNpzDs4YAMX0EpP8KBuDiDDECLnmXTuuznnGhg56no/rAc1wdCkt/MS2z0TJiKgSR9fprHcmloaUfsLzkvd+03blWLI+wajnmDQyYcI7CcI51RllZJ3fLvolOj/Fh9Yvb7LFNlT33ZT5Shw42XDD5PAZCCyvK9D5sYSpKh/1zXohaWsRDrS7MVaNXGicsfpQrWlYRZPhsoyfGqlAcLWcPrsVErEjwV8iHDE/5WnBnVApavyoUJVKamOUVk7A4ZnpzDGy1u9499rj+RyMyxunDGTxqhRO0TPdz89r7G0gKB+Y0uXUNWPKga4rDwnb/P8nWLz/bymIOx95Qurh7ksVM92AHYSqVCT6XP79Jg1+ZCRl/qU6t+CiRDBfud5jxBdHqPuu6ohAOnNyL0h/BoThupF5U09YNwHS05cl8Z6lhSjYbMFBPXYKziKFOcbycqauCpsycrQj49Ri3j/7FAQWmg34qJa9dUfbMRzynHahNvnzR7Tl33lNsg2b+YJ9y2doFcK35RPGKaB+O3I9DLnCXHaOYgMST/IByHRihJ/1EaleAP3ZucSg2gDwYAgbm8wDZJYIWUjB7bwZ2SER5rN801fsbIhn1WAR8g+eJlrREh3HUoDVPlMu/hv6ZrqP4NedmmXzq9hZuhQSN9FmzlQ09JI9kx2ld4pEeTaQg3DI3H/w1e3k8CxOSyB85r/w1dw9Od5vqDs0RJ/7iHU1XXnjip/IOjUSvGSK4Wwt+cQbcoshWNe+KthbONlA88ITAw+QoqndDuJLg2k316JaMW6xz7i83cY095yd30qud27RAQj6kOcl/q9wYgzNzjbrMQq7iOVuNj5P
 bR8CNdLo
 TG3X1z9YXp/KXqg6KCh5bvLuBo5fq8nD38iL+Vf+dW97HE26WX265i+//lVO3kpxnYqdSTzMDPsL/BiOvmBocqRHqnWFR9Ymh3LjrcnXD+qSIWAxx6B7iA1mqryjVz6hmHvnQtKFq1UBGgndIbf8Fi3scXWYGm4WA1Dd9lm4qEF3RfB1kaqwsawazKb9nGHlHLUL/2s9jFmAfmU86Y5RuxWYtt65UGk2/wWlXARijUhAMv0Z4q+OCftKAeVBVAKpKO3B+oo0lf+uWxC5gJ+PXV+/BA79aVlPTTwTfGv+sneKBchqK7M7xF3j3jHUHNV3PwJwTcRgRPv7w+GEOy+WcO/uEYXAMhMtTlp5TetHkjrFYoJJ/LFmxE4OGnncBWWhg/NkHpGEszOoFFpORRMfd17WW+1ND6453AP0ufcN0NX23cN8DcaH3Oobv3OCZJKrmHgDVBTdE1w5BdcZFGtJp8yqweqEteOYiHakMf2/O0+SBGdimMGuDj/oi+9xEGl58wg94cPfXIi7+FHH4GAMaE+HC4cqFkrwXKAd1p1g48pQYfYu2k4VEBiXCLuHxzgip4z9wxwxS5OJi7GFilaxb2+UJXPTqAn4wnV/M3XWeVGm1ZHnr5pBYi9ZUtBl0/FYKZ8UF85hwF24JhejWwNKLVAX3chSgqcwB6p2dgf9xTvL7/2PrpsXYLmKFYE7KDZZGAWc7sMwSzQLmOBe77fC43D7sCYO48efi4gn6/uywYGK/krH0kbblMP8UZRt/72RXsfYCXUOJB9X0t7w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/26 1:39 AM, Johannes Weiner wrote:
> From: Chris Mason <mason@kernel.org>
> 
> If many child cgroups each create files on many filesystems, they can
> consume several times their parent's memory.max in kernel memory that is
> not charged to any memory cgroup.
> 
> A memcg-aware list_lru needs one struct list_lru_memcg per memory
> cgroup, and each superblock has two such list_lrus: its dentry LRU and
> its inode LRU. __memcg_list_lru_alloc() allocates the struct when the
> cgroup first allocates an object for that list_lru, and stores it in the
> XArray lru->xa. The struct stays until the cgroup goes offline or the
> list_lru is destroyed, even if the object is freed right away. So N
> child cgroups that each create a file on each of M filesystems leave
> 2 * N * M structs behind, plus the XArray nodes that hold them.
> 
> None of this memory is charged: __memcg_list_lru_alloc() masks
> __GFP_ACCOUNT out of its gfp mask, and lru->xa lacks XA_FLAGS_ACCOUNT.
> 
> Charge the structs and the XArray nodes to the cgroup they belong to.
> __memcg_list_lru_alloc() makes that cgroup the active memcg for the
> duration and adds __GFP_ACCOUNT to its gfp mask, so the struct and
> the nodes, which the XArray allocates itself, are billed to it rather
> than to whichever task is running. This covers every list_lru,
> whether the object came from kmem_cache_alloc_lru() or the caller
> allocated the lists directly.
> 
> The deferred split lists are allocated right after a large folio was
> charged. They now take the folio's gfp mask instead of GFP_KERNEL, so
> a failed charge fails the way the folio's would, and the fault falls
> back to smaller pages instead of invoking the OOM killer.
> 
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Dave Chinner <david@fromorbit.com>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Hugh Dickins <hughd@google.com>
> Cc: Kairui Song <kasong@tencent.com>
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Qi Zheng <qi.zheng@linux.dev>
> Cc: Qinyun Tan <qinyuntan@linux.alibaba.com>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [hannes@cmpxchg.org: charge all callers, pass the folio's gfp for the deferred split lists]
> Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

