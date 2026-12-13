Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BC15606A695
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 04:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fIa49+OA
Received: by kanga.kvack.org (Postfix)
	id A5D2B6B05B3; Sat, 12 Dec 2026 23:37:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A34696B05B4; Sat, 12 Dec 2026 23:37:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94B116B05B5; Sat, 12 Dec 2026 23:37:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 702FC6B05B3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 23:37:47 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EE035160C32
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:37:46 +0000 (UTC)
X-FDA: 85537701732.10.7DE1188
Received: from mta1.migadu.com (out-229.mta1.migadu.com [95.215.58.229])
	by imf02.hostedemail.com (Postfix) with ESMTP id C43998000C
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:37:44 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fIa49+OA;
	spf=pass (imf02.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.229 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797136665;
	b=0pXbYOIPhiXZ4ls1GKHwoMO/4GMDJ8BJJcw72+uVicSlof+je5/adiTP0IjA1h3+PoO1b8
	oxpDcUBw6bYS5ji6/xf2Qy/ct7mCAHRw56bE0k3ZTVuKYZx3AzernLzp4y028iAiHCC0IF
	c+4R2jxthSTEfCpjtLnM8wKTXwlxiko=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797136665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GlYX068GjVaemJylXe2VXvc564YzZ5G/BSoenEsxitE=;
	b=IIqDp6EYXunvhNglh/62vLDDCz3fjh1/HAlmKxdB2giYjtXWIm6Za0K0b7Qv9SGNHDaBPP
	TJAo4DDg4BqsXKUOoJujhS/QAfVRHwO6pC03w2Zikx5KDq9zasJLtFfLJEJeKAw4cWCm+b
	BUV1IzD+SrFpK+e/rffbsIZqcN42yyY=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fIa49+OA;
	spf=pass (imf02.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.229 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4o08eqbS1sZX05MH17k3QR7jDOTovU6YmCIx3VPhtXM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797136663; v=1; x=1797741463;
 b=fIa49+OAxLwCJkDGkLAk5GhlKxnuv23bILBoUPujIN/kEh74bW7e4Gyb14zAHehhdMW7vaLS
 16ctqxSAye1stwcp1PckGObyZ47fq3HaHOfCRRKpXF4qt8u6ofaVBD2z0ersIg6UduKv0BMCewh
 BYrm+ei3IGZtVJ/su35RijPI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id aff88e750046480b;
	Sun, 13 Dec 2026 04:37:42 +0000
X-Mizu-Trace-ID: aff88e750046480b
X-Migadu-Flow: FLOW_OUT
Message-ID: <6f712cc7-2bd3-4f7b-9929-d456f03c0022@linux.dev>
Date: Sun, 13 Dec 2026 12:37:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage
 Vmemmap Optimization
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261213040601.93822-1-songmuchun@bytedance.com>
 <20261213040601.93822-2-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213040601.93822-2-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C43998000C
X-Stat-Signature: fs7qt17pmkxz9i3uhyt9jzcto13ememp
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797136664-686190
X-HE-Meta: U2FsdGVkX19tQ6IoS10SpNhISVT6u6uxSKxWFsV9D25j4qNNqgaQVeAx/SfPcWAk1Ew0/4/su32TB4qRH7ciKHcZ004kpjupbb7NhkZpm2Hn+7pb6S31RYG/iF9GNv7rvXsLMk28O2GvmhzslLp7bza8xti+7A9VkhQf/gg2ttGQCqaWBoZxkqL3gIhk/6+ko1MJbKEC+2pbymfZDihaNV2EsujNEsBlraDkRCKIrveLeBHSWxU2TPJxMn0769gS4CbBqlgqyGlV3vKizhLV5sc2vvH1jlw/LlLTBAJ2FMosj9/Rl2a1vUHyuEU2qkwbocj0f3WjKIN1xvU9rbzLnjM7TouPKZkhaw1VMieN0eC2IjVnDb2i0QUNn7X15g05SV668XwkCo97qi7I4/vRc0yKC5OQBMtKgHH8KQCX6PswcAM/UNSSM8pFGSQHU/DILEabaR3q1tnTYWoYkHF+y0nPbPAYOJ2t3Vm9zcMfjCXZumwFYxn6XOUHDj7fMDlJEtv2hqQqJnS1zE20J1hmo53WSXFdMAoOMBgPSLHIFURTzh0FdAwwm9lswcChXvZPOvqZMeUNe2VexMCJ92P2j35JP51pL9o1GTSFWjXQy4JrI8/65cJVMbNsv4Vt+OHk1LOmZ/ZS8PbDZnsLPgVX/2rJE/bRtiTl0hofbhUt2UbEXuWG164rxY/ysv6zI3kqdjB47q7wwW1Azz28+Zzsznup2JaiUMUDFDH//O5EZrSm4v1aUQGuJnMMjU5RRuxG4Q/BncJRA8TgadNxhfiXrdqbhaOgQ4Pgswa3kA8HWNsgwtQpcdRG719OXnXStczz0E2QWbY5Uqay7+jmrRnzCDxsrioYXcIWqJCw3n1qGEnqRQH8x1QHjAGRFTv5FgyIG/Zm43/yhFsiYMxJTjhDKPklNIZo4djimbpMAHctVJh3WKXrhfb1GBeIiwLctJ+PAEJl6eukA6VMAGqbl4r
 O0LFGU5m
 yNyAq9KDtLb5MvrIFA9dHK+R30MZNSF317BYv0LZ85VePOz0aojGuZKCQYI5yl5bJNk2eDFpT9CBhGpEX5XdotvWU4KkodRsfbEJxhGk9L6MNrz26HvxMyNBuuhJvvzLsrNzJIK+7QSfq3xwpOktluV40sDrTbvFueFzeoG1IWqczQWuLrQ+yMabTuoisHuxlep1oYF7gwcX9b4QGiYxNCqT5YESGMMKOJuaxd8H+Qey4/WtIcpHi/BkCJ1bWQ/f3S0CVJULxmoWtrg3h/I7j3dEUku+Eh9YVvO9HDnFynvUAXHRB+M4XuFy6t2cwLUQzKy0EBhxs1El2mw6uQqP5rzhNqP+zml0CL6cfDVMkbJ64t4ZhZpRoIF/ZR1EmTGfQf1sBCSOBwPbsc4+aJVKOOs4FEvYIcualM0OKgsHkuIcJlIgq/moMqKZFkg21+iIM4OrhZxrRL0R5x/HmurCxgKZ5DJc7P+ecNkNmthBk8VG/MNbSIstAAd+k0JGD8vSuGQ/z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/26 12:05 PM, Muchun Song wrote:
> HVO no longer refers only to HugeTLB vmemmap optimization. The same
> optimization is now used more broadly for large compound-page mappings,
> so the old expansion is too narrow.
> 
> Redefine HVO as Hugepage Vmemmap Optimization and update the generic
> documentation, Kconfig text, and comments accordingly.

Make sense!

> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>   Documentation/admin-guide/kernel-parameters.txt | 2 +-
>   Documentation/admin-guide/mm/hugetlbpage.rst    | 4 ++--
>   Documentation/admin-guide/mm/memory-hotplug.rst | 2 +-
>   Documentation/admin-guide/sysctl/vm.rst         | 3 ++-
>   Documentation/mm/vmemmap_dedup.rst              | 3 ++-
>   fs/Kconfig                                      | 9 +++++----
>   mm/Kconfig                                      | 2 +-
>   mm/hugetlb_vmemmap.c                            | 2 +-
>   mm/hugetlb_vmemmap.h                            | 2 +-
>   9 files changed, 16 insertions(+), 13 deletions(-)
> 

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

