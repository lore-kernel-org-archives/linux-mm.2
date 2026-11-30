Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00859606A69B
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW6qNRtZ
Received: by kanga.kvack.org (Postfix)
	id F2F186B05B0; Mon, 30 Nov 2026 14:18:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDEC96B05B1; Mon, 30 Nov 2026 14:18:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA7AA6B05B2; Mon, 30 Nov 2026 14:18:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AE2DB6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:18:15 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3D70AA89E8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:18:15 +0000 (UTC)
X-FDA: 85492746150.06.9A49DBE
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	by imf29.hostedemail.com (Postfix) with ESMTP id 6A0E112000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:18:13 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aW6qNRtZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796066293;
	b=EazV7V4cr6MgTO7uAzPzFi9aApXwi3oU0ICyqsVbOgeZmG+1WaL40FDY79sUm6SEzFt2ti
	H5qEhvI4pB6vn5A7GgBp/2wWRxNVcv5lQnCyxE84QVWs25WwuEvoNi+7M1SJhhBtQtQ27f
	Dbpa8DqpUhWCB0rkpWkE451Qz4U+4FQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796066293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e0jMNnS2iXl0w9BU16JEmjAAAZM73DmVU0PBiZOx3c4=;
	b=l5EeohStoJBEkDU7tja028rF3kDzZCTdDTc43idshbrrjPOA5gnHQR1z/3QUR+nq2INGvC
	EqPGyNW2PSbkIJ/kETpVSPkxMzVzDmpL+4RHiK0wC/lHDqj688zLSwDNvkmT9yMZm/w4ex
	ZZ/GX8cRjEB4wyfy+yaYHaiLMY6zcBk=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aW6qNRtZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-84a248254f4so6387533a34.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796066292; x=1796671092; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e0jMNnS2iXl0w9BU16JEmjAAAZM73DmVU0PBiZOx3c4=;
        b=aW6qNRtZ7udIoipVSrY8FmBlqyPMsSgmqZEjU1umXSS0KGD3fxsQr8oNpZyz89qkNM
         1ar6+8qAZHx3T73Y1UJsfyx+Wl19gjdXkASssYUGHw60kWmIXsNXVOy/3NOYhU8oksj6
         AiK3Dyn4VM+HZp+y5YbBNbgkv+McDf2T5pQxgl02CDoNh8APkzhA5HVhTL/XgAyUaRML
         VZ8BOYwjlh2iC7kNqfX7YLV2r+q3kEEw9a/ZHp0KLRQra0uGLYAsmSmsLTsty/Wowr9i
         my6UpnuHn0vRWAnDhWLuGARc3bWyFGgaMsQuF5fCJpSJ6Z8P4aVncyaILIET7fwRg7RC
         lIgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066292; x=1796671092;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0jMNnS2iXl0w9BU16JEmjAAAZM73DmVU0PBiZOx3c4=;
        b=N3JbZN7BfBTu5s9bim+b/mKb3OM54zwhI1gK+J7XQxDkDqm9AufSXdI5LNxHAIM8xA
         6LPVvlCAFi/3I3El+jON7WbxzSiUcUinP66WNILJE+2yRdCYwE6wX93HTLA8a4AKoUjX
         T67rDgUaW2pYZL15GfaGrDjiHPg+tXrSXmQuUya4oec0P/xRIbmalwJ4m8qKSsGeY/Kw
         FToVxCDLjRpGyYNWiuwHeh9jT16uZ90lgq5XcSk+qJIblly8jmyhAJTZMtmsbUjERBoI
         zTcpW8RtiAumIHjC2YvnoTMSLyzCwFiCDQaX1ps1Rjez4eC9kGbYxjYGhxDzUMiGeyCE
         Ha3Q==
X-Forwarded-Encrypted: i=1; AL+hErFi9BPg+Wq93NxW85XS6lC3pvR2cJt66eoSsR4L3htqxm2wRoZCD0NWQ5tlnVVP9oH0GYapIPvE3A==@kvack.org
X-Gm-Message-State: APuU4Z8pSfh/JkrMyp1Wtb9mSlWs9/KriIg1/l4XOFVhem/Bb2PHg442
	eu83Mj6/w2wdPV1uovusSW0nXLBRGqjtCd/QYXsXOcChxaqKURwbX1RA
X-Gm-Gg: AZFdTZffUKkDaD6vbgRe9GFqre/hLSZgpzprUKp0/KXy8Pcxz8mt3g5M7jEKuJ2xGUJ
	keMw3pZsfVvrod0nV1RwA3S+gWJ8Xa0HzYNLfUu69DbjNwoTxINznoGhgbmm8wkB8v4ugtBa8Dk
	ZGsF1aemeXk+D7WPIpRo1WzPg4aBj7fB2r0tsNQVZz+1KNLjsgV/ZST/SJ6m4jb0bs3J26YffiT
	sVIJ9esJRP2tl2IXVwvS4GCtdxgHDotTqAYbGgUy6AKdX236JlcRd7XojSwS3t1Ir/LJZtEcwP/
	4DrBu9g/Ao7bJ6OgS0S4dL1XmrVqrd+VokWCfqmGi5wfjKD6p68vVSIfszqC5qfHYejlZHpnPGR
	HT4Q/j4upzAlDRa0RGmiqV/CxHpHIS0vWdZfTNQTmUMtkeOOeQAR3aIPI1f04NW2Hkm1OocKSJc
	rolHBzC1YFEOYoLgmVzZMMXJ6cq8G8KMvIKqGkJXokr9HxwoKrFLf6z28q5ra6O/DRR/qAZg2gP
	NzKH9128JdCBI2pxnFGWCkReHeBJ2QRVm3D4CS3p//z1LIdbl+3K/1OA3ruGkxE6FcaqhOufAUT
	UiL0fPesdVBdleXlb6uO9yFsc1Pe1Vyrv/u4LRn4dZjDK5xNXSmc55RMYEsC0rdHr4B/8DRzKQo
	+Dq56
X-Received: by 2002:a05:6830:82f6:b0:862:bc33:da95 with SMTP id 46e09a7af769-86315995c28mr35880490a34.20.1796066292301;
        Mon, 30 Nov 2026 11:18:12 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316910337sm23287210a34.23.2026.11.30.11.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:18:11 -0800 (PST)
Date: Mon, 30 Nov 2026 11:18:11 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <aw3LaAMBnwKKz_Um@devbig011.atn3.facebook.com>
Mail-Followup-To: Yury Norov <ynorov@nvidia.com>, 
	linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw2hQb-p5emr8fmo@devbig011.atn3.facebook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2hQb-p5emr8fmo@devbig011.atn3.facebook.com>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 6A0E112000A
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: jj8iyxahry73wsmxa71neqodwdbo9hgn
X-HE-Tag: 1796066293-18963
X-HE-Meta: U2FsdGVkX1/hHdMraJw7UFq/1B/Jkn118ueJeR+xNvsbmGjv5v0ad0QJ97jqzJfP1JOqZk9nBSkpnpcNV9se9gZvZOS1CBGm0CN3OaA9AllEwfCvzKpmoq/QnPRjTbGjYMMKLERyQbr2JoVXenTvB23I4lgfKMVNm2T7ftQ9sjo91buI7GskXUNrc0mVUkaEN6luCcuewAjDqE+UrDSrFcqe8susYThOrTVWOayjoTLoO3zn0+AKetWNHev07pyaLT78OlHvCC9VhJNLOvZYmQAMrhcAMh2UMyoq5AQwra1PBupDX5PITp9IBBf73h2xClW7RX5HfNAdzVcyM1lB+F3vAPx2wa5767r/gZv1JqpyoglEvaXymPmohYLtTa3e9HTIRUWtxoXsNlvvfTKxyojx09fxhWCvlsQz80VkBm3cnxygz0wAqdGzAnwfAYr6wfAR6B0Z9KfrkBMv/GPrrPTiaDwmV6yKFZ4FrsFSfE+NTP+UAKCqW7Z8/h7yTzVFsy2kMHV26W8yl3mPjxEWdWbWmocLSXaxJ8clZ+JwvTCx+mvQgsFtdH7eEyxiRACvL4a2JyDcUDiouJoFIv2uLLBPXAgTY2yoRFVxmnO8Xh3u1O6lL41uyfwzjxt1dYTKIjtIKMyWbqst85hrp38wgBF/tEJ2plAk8r3KfEHEHpPUwblM0s2uZJLo1+FpbqSPqtE0/TitoqhyvJtVXC7bmnWzx3bNZ+yBTtnJrXSQcxUu7neW6wjtbcOIsm2mMDCC1N6S4qDFxs2BiuxKvRdVfVtq4tRKZrBtqRKAibfumwI9wWsTcHUSk5dFN55W7OOdB3X6izyZfbjiMC5kK6YjH/TsF5aBa5FPSaweihxJAOXQ0IUJtsva8o1pz2/W8imLnyVfzgnmVZwp35ySfzKnsRNheveEXsNbb/eV3DPhM9Lec16KATs/qqOky3s7jMKQQgRK2AK0D1R35y7QTUS
 b65Ypvty
 HX3kvqIt1nFU0LIjGXKoknsQb826GbfD8eFbb2N1GiaPO+Y4xOT5/J9s2ex62T2L8NAKs2Yuu+xa8vOt1TATrH/6RUmo/n8ww6iL5TvgO140DqEwIkKP00svI9nM+RYIyKMDNjRqIhfLl8YDeiWT98K3zWrBZYpPuIz6bwe465EW+EmTLCuVcqw19REfT/zH6nv9wQnTwvFg0QdQNZE8RBcZtpjKWYhJhsfwU7jdyEc3KzNDNx1TZUSUVUr69dlIwLbt+nhuCJmtDRCLkKxLFNwO2+dFjMyq5BPQl2eJN6iaD+9NnqGmrbjDhSCdqFaUxYRGyDHzs1jLX2oCPdoTDFNuIF0oiTE9l0185/J1AVvz+QB1MypJn27AXrxrheWFfa26gPMCOesD2nH3BkLFuIfUgDyuOU+aiduYVSLoT1OMvE+D3DTlmt56Kj4B/dCjxJY8cYwSPH55A80cqPg7cz0O1ONESCHth5COHjCdbsDod7Mw6AppIjJetqhaZWVWVKzkfWcbBi84k1Mqa1vpFajaste6kv6DyOdQ+O3OnScDYizClB+e06PkXG+jHOZhfUxMmMVKZPEMZH7zMZol4uc2twZdICoL89mHswSkUqgBALVaPJnN9RlaB+bElxIBqjHgtWyONuQqVUxZF8YiCZAIhSf37avVyd6T6YFLZSIp93xhVhbuKLlyyzWOF0+bNFJ4Wy5h8/tCEQcfOTfrIvT7A9cOFWFqGtx8Igxn6i/iB3qzM14xJaN5gZI7a72Oo1Wgk4UTiUr8bgLO29wABSqEBfX/fxggroJsoc25Po5SH1Dwr+8B2x/yi8bsMduwhLP5SeWR0oH8Px6w/UbPux/vfsYnf3eEhUbKV+01rB1vsBgE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:48:24AM -0800, Joshua Hahn wrote:
> On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> > Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> > nr_node_ids describes the runtime node ID usage.
> > 
> > Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> > actual number of nodes is typically smaller. All nodemask functions
> > currently refer to the MAX_NUMNODES, which adds a substantial overhead
> > on every traversing operation.
> > 
> > This series switches the kernel to runtime length of nodemasks, which
> > also saves up to 8K of .text for minimal config, and accelerates basic
> > nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
> 
> Hi Yury,
> 
> Thanks for the series. I think it looks good and a 4x speedup on the
> nodemask operations is pretty awesome. I had a question that was a bit
> orthogonal to this series, I wanted your opinion on right-sizing
> MAX_NUMNODES.
> 
> Something that's been bugging me is how much memory is wasted by
> statically allocating MAX_NUMNODES sized arrays, e.g:
> 
> - mm/page_alloc.c: node_load[MAX_NUMNODES]
> - mm/mempolicy.c: preferred_node_policy[MAX_NUMNODES]
> - mm/hugetlb_cma.c: hugetlb_cma[MAX_NUMNODES]
>                     hugetlb_cma_size_in_node[MAX_NUMNODES]
> 		    hugetlb_cma_percent_in_node[MAX_NUMNODES]
> ... etc ...
> 
> In addition to the script to build the configs to match the local
> configs... I was wondering if you've thought about this side of the
> problem too. To be honest I'm not sure if there is much we can do, but
> I thought I would just bring it up : -)

On reflecting on this over lunch...

I did a quick check and it turns out that the static overhead associated
with wastage coming from MAX_NUMNODES >> nr_node_ids isn't really that
big. I do believe the real cost comes in the nodemask iterations, which
you handle here.

Sorry for the noise, I should have checked before commenting!

> Thanks, Yury. As for the series I agree with Lorenzo, I think some
> additional context for the cover letter would help me think about these
> changes.
> 
> Have a great day!
> Joshua
> 
> > Yury Norov (11):
> >   nodemask: add 'small' and 'large' compile-time sizes
> >   nodemask: pass nodemask length to node search functions
> >   mm/mempolicy: reject migrate_pages source IDs beyond nr_node_ids
> >   mm/mempolicy: preserve full-width userspace nodemasks
> >   mm: switch to runtime nodemask length
> >   MIPS: IP27: switch nmi_dump to runtime nodemask length
> >   ACPI: NUMA: switch acpi_map_pxm_to_node to runtime nodemask length
> >   mtip32xx: switch next_online_node() to runtime nodemask length
> >   nodemask: add nodes_copy_and_extend()
> >   sched/numa: bound cpuset trace masks by nr_node_ids
> >   nodemask: add cpumask-style operation size bounds
> > 
> >  arch/mips/sgi-ip27/ip27-nmi.c     |   2 +-
> >  drivers/acpi/numa/srat.c          |   2 +-
> >  drivers/block/mtip32xx/mtip32xx.c |   2 +-
> >  include/linux/nodemask.h          | 122 +++++++++++++++++++-----------
> >  include/trace/events/sched.h      |   7 +-
> >  mm/hugetlb_internal.h             |   2 +-
> >  mm/mempolicy.c                    |  55 +++++++++-----
> >  mm/mmzone.c                       |   2 +-
> >  mm/vmscan.c                       |   2 +-
> >  9 files changed, 123 insertions(+), 73 deletions(-)
> > 
> > -- 
> > 2.53.0
> > 
> > 

