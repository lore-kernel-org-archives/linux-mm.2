Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 380E2606A335
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yg09vSh/
Received: by kanga.kvack.org (Postfix)
	id 155656B05B8; Mon, 30 Nov 2026 11:48:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12D286B05B9; Mon, 30 Nov 2026 11:48:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 043366B05BA; Mon, 30 Nov 2026 11:48:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BEF546B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:48:28 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3A7FEC0B4C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:48:28 +0000 (UTC)
X-FDA: 85492368696.05.56F8338
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	by imf13.hostedemail.com (Postfix) with ESMTP id 5468720002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:48:26 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Yg09vSh/";
	spf=pass (imf13.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796057306;
	b=zsy2GLOdLfFFB8HC+72sxbYimevjP02UxNdfvRY3xN+bd84ubthcAAyt6SbAken1Az5/Zv
	tb5TPpWfC0eoGD08ueNXe1/HJ1Q6QyBZ4RqjVDJrkdbDeah8mcMMMY1EbsSYDF6YTRZKLF
	zGeLGe1S6KYK7lCvwl3Alh5vYrC6zo4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3vM0Ibb9B5+5rZNLG8AguoS6Ud8rB3eN7IxDxLTucMM=;
	b=1GC2X6Yfy44xP+QTiAlH7FAQEzVhS3cR4RRuKqJpoAiuwOG1BRQWGA/dL/lr+rpJIzOZ0w
	pYQjSuX2pVi0VpJ7KH82NrdvjKdeOpFyNKHjxl7NrBJVv/rHnZ5aUI2NNG11sjbPbc9pD6
	ixnNAuIzskTd4+BCGfbMiGAC2TlIDkQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Yg09vSh/";
	spf=pass (imf13.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4d37b7b345cso1184844fac.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057305; x=1796662105; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3vM0Ibb9B5+5rZNLG8AguoS6Ud8rB3eN7IxDxLTucMM=;
        b=Yg09vSh/zCIBqf4z3/wGoWeFCrZ2CIs1lP0VIChmNXQAOSLMEFhm+5yWoHT2UGxUyG
         CyuuNcHrdSnJjXciL66xKLh4R65sAB+lNiQtMExftCKhKpZJEzfJcR18FxMGwN/y9Gwp
         4hB2jmQW/H3F//JeTk2fA6mBEXEw5DgpoyVXHW7P2HHJ8DHlHD86I9Dvp8EVUJkxwH5N
         JqBi6gIw+VpcuO6nPi/zn6H025K+w/ocAsOsDWGU+JGlNcpmAJEi7xta0WjHCZaqPr/e
         /CcUHgN1W88U1lVMETw3iLWEk45ZVFmnfRtbODovT141Y6qSVBGUYfpnAdITe4cp24Hx
         qaEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057305; x=1796662105;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3vM0Ibb9B5+5rZNLG8AguoS6Ud8rB3eN7IxDxLTucMM=;
        b=J1tjiT1CvXqySm2YfuXKIkU/dRUKb6cl/VIKdGLocm8NlXHSJ8+5YDU3h9QXzJTFO2
         /QhZQidb+/NXzbaJhvED+WKkLYZ33lFQJTX1cMQuwZlAVjLJNr2p54ASMcBfEH/8D5J4
         CBMLXSWbvy/pq9pUMCpOulMgknET6tCougIUF8Ynw17EZxs9Z3Wk7pcoVA4twQ5TPaWs
         XYhzBohCnYDK1WM3qPrbetoiUH5BznqRZlQdyS55Vi0YOtE4wsu3/NEEInc4LkP3r6Bx
         C8Q+TK2vI/8FaKbDW+nL+iIELB3bw5FC3SeoUA839tt/kJUxlh58hqSgECukISK8DsZx
         03bA==
X-Forwarded-Encrypted: i=1; AL+hErG+D47XfMpGDoJNCZBLfZUWl4l4JvsSLPk8y7x1WH8Bp+W/blIfRdMMyArau3VIbue/LWykRumEkQ==@kvack.org
X-Gm-Message-State: APuU4Z/7BH+Pr1v1Nm2/LMzbrBNSzYpkA7Ap5F7SVfkLncr8Zajz4Ylv
	tQPiWxAnSha7sQCL/Npqba4IkmBpzQiX5QASwKYogoaOJiEXlCIvGbR4
X-Gm-Gg: AZFdTZeH7KLvmONc1x36UJzupRqH19uTJWuMvYzfIZq1VwkZFp4eQHbFz61nqfKB0dE
	/I9bm3NlQgRreGSIMW1+QSVIYbgQgr64PZnqcgotDOQLSz1qdYYhmo/bwfyAFubE2CVNWqWCqjj
	Dx5A5GL/o8qHnPO0eczJn0Qql1gAG2kGv9MOwThClLNilOWVuntnXfOzH7jVb4619WiNvHbzV/d
	DjGPrdzEGHKHPZ3uddsOmiwdyqt77kIYUAw29UwlvdDvTEdjmzjG6r62XsJFd+lkRm3M6EL/oPV
	wko1iZC0d58OOJzockzqcEGLgv7NByVZTxraw5uIwTr9OdEX7gVJsfpjucqbgQwdJXoArRqM065
	y5k/JSO8qks1rzURdt8omJMeP44kb31SO3y6Q9uce3GWeZCDCG9v1dfpegA8WdDegXdqAOKghuH
	r3Ko4UjqN53mX9bV46Iy4RBgQ6iqWybBW2muuAWIUdXKu1y9ySMh0Fdpv/V+pjyRNR9YbxhxqMj
	DntIojT4wTdQOYGTrjnd86PBmBTOT+xQqbRXIR16Yey4D+xn00bYaD6F3NsE/Zs+nPFaKUNLvMv
	nj3Bhqmswrx5QmyijE7BlUtqTCkk54/+nRAwFMiCoCv0b8RPLUpyfgPSdGHYwu2Dh7hMF3cLB2q
	zWvAGWQ==
X-Received: by 2002:a05:6808:4fca:b0:572:e0b1:18f4 with SMTP id 5614622812f47-57a0a405395mr36392452b6e.20.1796057305169;
        Mon, 30 Nov 2026 08:48:25 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:56::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a34252251sm26279822b6e.6.2026.11.30.08.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:48:24 -0800 (PST)
Date: Mon, 30 Nov 2026 08:48:24 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, 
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
Message-ID: <aw2hQb-p5emr8fmo@devbig011.atn3.facebook.com>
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127230128.111933-1-ynorov@nvidia.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 5468720002
X-Rspam-User:
X-Stat-Signature: ry35m9rjiiex9e6zc5eqjb3s387whmx5
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796057306-155062
X-HE-Meta: U2FsdGVkX1970w0ZNa46nzfb7kSzD7vVW+0sScdChnxL9BEJqm4b29qd4DsoLHSDBmIEvTl1KJmqHh+jA+fNicRGZhNSRRYcR4bwya1QuY3LNH19KKHQowxWcBVKP7lqVB+Rc9+7eKaWNEB6p4+U6M1F7YlTSzIRmkmPlAt2nQYMd0BZBNNXWjTQzUXveBLVQmo47V0cluGky4zBtMnXAbiuZPWrbYnM+bfCd8KiBgRY/O44Rad23gbtcQA0VIo9G4emeXFnJuvwDr8wa92aLoP1rmIVCcRc/yWGduhfla8AKb679Rhmpnk/CKTsjLjhJDcbwtlJ9RZUOISvMcimIEm8U2eWx1/9NlxZRJ+APMlyowQkcCcDqO8gRgroLezlhepE8PbBC9gj9hgFZ9TGreGWnofvrYm1eopX55bXoU7bvZEMKBNCgIgmJPOVD2DHz1/fx0I9wmgfc8uunvs+FuTRGJUDVdNnKQDU1+9RvgYYPdeQ9YI+rqh86qyqRv1oc1fqquTD3+iI7pto+QnZHzIiw/SzNQ0ZWt4oTjIiMB2Eugn25NQvNJLiiAEWRz01z1hUnXLGqW5yRmME0Lh10fFRb3uNpLbygqidTumgigL/p4TFc4HbjTCqEW3croG1m8tPUZndzTrm0RnfWQA0cBC4heQijmD/A3H1Ze3InZidPefUQ6UZFxkFVk808pnGXRG0iKxaQONK4FKNyhfmh/AYIlGlZXQG/zWzpb+R/VKHFH953JqtkA5ZR5dOYDwXvn5w0QlFsZ6FN+d4vdcvDYJI3G/0MFqaENzOF6vmKqsjuOAsASuSAhgcL6qVBjiV045ICrCs2bUHFOGLzuK3VBoY4QrDFDZROT3Q47IaTkQraUA6azEn+yhbZIrOYqLZkpLsGpWcM17I5syWW7LMMAJssjdxpAcjaP4VgWYzGQ6Ph6sZaUOgpA5alvh9BvUkgYKGNdqKZho15GgdS6H
 acb2vjf8
 vX2GHBJrju9Ryog3ssANVyYgohOjnAn+dMGOlPWtTMewcjLeFte9XoIbrrq5FzJXoA7MOZ4N4SDk5uS6yHWZJdwKLpbxgd5WaVn//dfUGUO4ZTp72uc7CIbYjc2j9xeYqbouTJLv8F4naMN0Mqy/UCD//nL7f3dczaksigUOkFoTjUMJfQ81qk8TjvrkeOUJ2+WpamdPAXc1BKt+hPs3cfBRN4apH8vosHdBy0+N9AZ4M7AfZsGFIOaOd9PvKwBvTzLLXtgs5BNWmK/IK3R9xITTnrWxrm0UIztJiA5WuQxhbTznQBquZ04Qy/uURv5QynHIkal+QbCsHgSpVhqhyFk2PI+skDU7DrEd9lcITX494ee0+Zl6F5nr9s23lQBWq9nF8XuNkrIgKEOOZGZ2k1yRG7mBLYCh8DWwBK7RLBW7lWjIglw++SNCM3DvLQc5WdjQL9y4KEWofzwrTtCKS4pV7AQCdayYJt29bQNtgrwESl+4F5M5tXckED2224ldFq8baceJsRyChZ9BYO5w7JmwiBHnrIUGq6ijs8MJgE8Ga3H9Fy9KL9SYchU9noG44nsdnIkHOiHM3lMlHGPvKLAv85LkLdXxmjRWw4GEqMPXVfMY/KaFFgCqW2qrwH4ou1iL8BfEVgAWDQlsn0cPwqDGWBxT2oH/jg/KX2KeEHVrRWzyC35WshI23YEOBye9mBFN5UqU8Y2npPXUZVmcPF18XUQgqZQEbWc9jz4/v7zPWnX1PaaFhzGQb0f3HTzeBfh61LmZV+DTQodmTAufpWBAKb4MiUAEoxqOGxbyDXTdmKggW2LECHiQ0vLBEBJOjn2vu2rBvcs4acLisT58ttl4Tm92bpROl0B3XOUqWsx3o5j4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
> 
> Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask functions
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
> 
> This series switches the kernel to runtime length of nodemasks, which
> also saves up to 8K of .text for minimal config, and accelerates basic
> nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.

Hi Yury,

Thanks for the series. I think it looks good and a 4x speedup on the
nodemask operations is pretty awesome. I had a question that was a bit
orthogonal to this series, I wanted your opinion on right-sizing
MAX_NUMNODES.

Something that's been bugging me is how much memory is wasted by
statically allocating MAX_NUMNODES sized arrays, e.g:

- mm/page_alloc.c: node_load[MAX_NUMNODES]
- mm/mempolicy.c: preferred_node_policy[MAX_NUMNODES]
- mm/hugetlb_cma.c: hugetlb_cma[MAX_NUMNODES]
                    hugetlb_cma_size_in_node[MAX_NUMNODES]
		    hugetlb_cma_percent_in_node[MAX_NUMNODES]
... etc ...

In addition to the script to build the configs to match the local
configs... I was wondering if you've thought about this side of the
problem too. To be honest I'm not sure if there is much we can do, but
I thought I would just bring it up : -)

Thanks, Yury. As for the series I agree with Lorenzo, I think some
additional context for the cover letter would help me think about these
changes.

Have a great day!
Joshua

> Yury Norov (11):
>   nodemask: add 'small' and 'large' compile-time sizes
>   nodemask: pass nodemask length to node search functions
>   mm/mempolicy: reject migrate_pages source IDs beyond nr_node_ids
>   mm/mempolicy: preserve full-width userspace nodemasks
>   mm: switch to runtime nodemask length
>   MIPS: IP27: switch nmi_dump to runtime nodemask length
>   ACPI: NUMA: switch acpi_map_pxm_to_node to runtime nodemask length
>   mtip32xx: switch next_online_node() to runtime nodemask length
>   nodemask: add nodes_copy_and_extend()
>   sched/numa: bound cpuset trace masks by nr_node_ids
>   nodemask: add cpumask-style operation size bounds
> 
>  arch/mips/sgi-ip27/ip27-nmi.c     |   2 +-
>  drivers/acpi/numa/srat.c          |   2 +-
>  drivers/block/mtip32xx/mtip32xx.c |   2 +-
>  include/linux/nodemask.h          | 122 +++++++++++++++++++-----------
>  include/trace/events/sched.h      |   7 +-
>  mm/hugetlb_internal.h             |   2 +-
>  mm/mempolicy.c                    |  55 +++++++++-----
>  mm/mmzone.c                       |   2 +-
>  mm/vmscan.c                       |   2 +-
>  9 files changed, 123 insertions(+), 73 deletions(-)
> 
> -- 
> 2.53.0
> 
> 

