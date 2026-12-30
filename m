Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33161606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HAivXfJV
Received: by kanga.kvack.org (Postfix)
	id A70166B05B4; Wed, 30 Dec 2026 14:10:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A20126B05B7; Wed, 30 Dec 2026 14:10:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90EB26B05B8; Wed, 30 Dec 2026 14:10:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 702CE6B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:10:59 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C65488015F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:10:58 +0000 (UTC)
X-FDA: 85601591796.12.B1C7FB6
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	by imf23.hostedemail.com (Postfix) with ESMTP id 09A19140005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:10:52 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HAivXfJV;
	spf=pass (imf23.hostedemail.com: domain of rientjes@google.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798657853;
	b=JJj/8Gxwul8wmHH/hejEu82wNbCKqNwTuhJanuwKoQkhX9Wbjv4yudHg8jwz4J5tDmweKS
	SQl/cIW2zBsknmDy6TS8kfhDCgi6GCymOtg/wPGJK6yoj1HV9YLgKFmY8Lu6XLrGRnJEw/
	MnxIg0KKxk+ARjXUb2w9qEtSwOFkI2U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798657853;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ufZ35f9deMQdECjosfVrnPIU1h4cNJIbonFVaXAJg9E=;
	b=ysetDdRjcHSleNQQI1DU6jFIwtTxIamxiW4cM3+Vr28TJWev8WDslqKOW7z8Fn4EFeTtz1
	lyBF010F2DjtZZsSD1IsTYqohwVHlgmtnxQkaxju2WeS+ao8rFeZgajlXNgTFpvQQyYo7g
	U29pMJD8MUariOCTev7oJhQVl66DXT8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HAivXfJV;
	spf=pass (imf23.hostedemail.com: domain of rientjes@google.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f761231c6cso382695ad.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798657852; x=1799262652; darn=kvack.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ufZ35f9deMQdECjosfVrnPIU1h4cNJIbonFVaXAJg9E=;
        b=HAivXfJV+czTnGM1Fjoa1G6JyusGaClGVKXc0oiIACb+ydbjT5TxQDA67KkI6Eix4l
         bGUz3bqDU6CZ4s8OS6hIWqU997UuF1ozR/EB04Bovyy6Sn5JpzG37+lVO4vtw4QlltR6
         Q5V2aONMVOyGzyS4V1ZN8Fi0j0dnlwCtfF2j5USZh1eJgdnRle23dpX7LdUv3ZFJU0MT
         9sW+YpDDtDeyH20loITZLVSdvO21zs0JD4KYERgnHieqXl7ZSW/KUUQd1de/5XKib89R
         EwtKcpg03mL0SsIG0Fak6Zj2Bu3ytHPG4zuRvGrTNTInCxKIxgcOzdH3J5ExvaJy1h8q
         9JPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657852; x=1799262652;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ufZ35f9deMQdECjosfVrnPIU1h4cNJIbonFVaXAJg9E=;
        b=QmHOsvnlfZIWpWqs11wrWYJNZdAf/qivowZwTSyy3vDQvy6TlKfEnQfRWhtn1R7iE6
         WmKkAxi9LR4pFvtBFA0rNRQJA111tdeFkJ5bXt0WP6i/SSa7isfFdrmcTqF+Z74Tvc7B
         Mq6n1vk/vnKeHA/CJYUJoY2xAv+9QkpQ2ldQxqHYA8+vO1o84DLzkXtiXHlckORCOgFb
         65Zyp9DkjgyqUL1tTSWMcQ8gfKt3UN96MQQcHW818HvOt4xg8t4tj00pMuuHyLDhaSaH
         EUQr4NtpouXi9mf5VMq6WqsSKym11Q/MbS1ql7aYz67yiYdXMSI0CWJAE3swR0JSYp7Y
         OC5w==
X-Forwarded-Encrypted: i=1; AL+hErHQD3+Bx/c7nq165NLrZsF8cBEf2ab5Baph/ZjBJgGRssdyO7SjLKxrfNTLldzuHDDxKTfK29uN/g==@kvack.org
X-Gm-Message-State: AB4q+uH3TLLzJ9kRxuBDookfZdZj0S3QcsMJJZM5pqMNMq8BxIo+0JGH
	Vnf6bM63FzteWwt1dIB+o5fpqG4RIgdq/S6WUbFWJ2ItL6SkCw1N5oXjvfKTgsKZ/Q==
X-Gm-Gg: AZFdTZdVMvydAeYuDVULZAzRSWOg0q2BVs/HJa6AAcTLmbjYjqyTODflHrAkp2SmvW7
	JE9VyTP58EPlAQ5iwf0fSTv85s3VEmvKVR78oPg7ZXc34yMtfJ2js4fy+5/gE3PSHwDpreMR7BW
	Uuq+ZYfk0L74GFIzn0Y1ZszH6w+eRaoYkwrrlgXN2G83nsA5M+GGd46GGvdtrxUjou2vbiKEPE9
	XbcsxBdNSR+PxcCA7eL2402WU+5GpVRKx3/j2FINpyiGquSWGMrAK079T5Egu3I7XVZ8mIsH2kb
	o+b+L1eafEzEGY3uxU/g+FjBLcU+7MItaNyWmPPTu51IfNIzg48fbe1uX5MPbXHbssYKka3XiG/
	ZYIzGdYeDS6V3Vb8REgjFR35dajFcCFGMW182uKU1XnAD1qsruVaJrQ9TX6gWENM1AtRyTNzux/
	pUOU/QEM77Hk9OfuJ2xUKIdbPqfM1l1lnScMlY/4ybEN6TIjRicpamVdQVABoA4gviOMfHdgU4X
	FEZS22+ZOb3+YOYMSZYAT44vXFHX1CJfRERgHoJDctE/R8iZ7BznOw6W/nrwGwwBDOFr/1g0Wjm
	c+d0Iov29ByNtabBMkTtE2OcY2rsuf97t0J8Fb4p2atJtOyt/m8yHaaOP0WVhXeuffIeM9qFV9l
	Y2S95YQK3yw8QHMib+zzi2x02rh+WRwk+09SUE5oX3br2zsn+amZGhMcNxUoW7GV2o0ibGMZ0Ua
	mHX3Px7agnjrMWgHjd82/iMUpSHDCyOV0e75PfhPdVmLGnkYYzRQwPqZmGBlOfzYoYBEw=
X-Received: by 2002:a17:902:da8d:b0:2f7:56c5:ba89 with SMTP id d9443c01a7336-2f76bdee9c1mr21286795ad.17.1798657851199;
        Wed, 30 Dec 2026 11:10:51 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:eccc:76b3:90b5:cbea] ([2a00:79e0:2eb4:9:eccc:76b3:90b5:cbea])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm234844425ad.60.2026.12.30.11.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:10:50 -0800 (PST)
Date: Wed, 30 Dec 2026 11:10:49 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: sashiko-reviews@lists.linux.dev
cc: Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
    Christoph Lameter <christoph.lameter@sifive.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org
Subject: Re: [patch v5 2/2] mm: slab_bench: add synthetic benchmark for the
 slab allocator
In-Reply-To: <sashiko-outbox-292334@kernel.org>
Message-ID: <c1fcd6d2-a1d9-cddd-7a78-509f25fb4972@google.com>
References: <20261229060111.4114083-1-rientjes@google.com> <20261229060111.4114083-3-rientjes@google.com> <sashiko-outbox-292334@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 09A19140005
X-Rspam-User:
X-Stat-Signature: ocbicsbz46p4o1nmtypqbkmnyfw73fq8
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798657852-32580
X-HE-Meta: U2FsdGVkX1879wP6A6zpKyO6Bllm+LLTgqIlRozNtiHQozyQS9YnSNUfTdCuenPKIY7g0XE2MsneDmWDbsnZy4sIfEFSf8fpwZTHAhH/3s1lYAs0kDnrOP4VNSupyXJZlmmKVGGqmnB/e2ek1yMaXrUzDIVsNtnrCtt+lXuLa1Helpd/zuB8sG2VII7TocUbO97//qDYIpLo1ttYqYBCu5Rmy8MlEqaHbS94aFQv7vOpsgf1iWwQ/uu/Nh5CRKUZ4sCXBAbn6OCHVPS5O8YKLxtRkNohPynzvtXICseDfT03dbqq4HHXm1V7ud+Ik2UFTijqcluvY8/Mxq7ikbo6SkBzOHPOzKVuqur+GkTViXnDe5RfE4NgKhZ7x7sPLDTuFrfcPE/Z6GJ5xf70/oKznHgm833be8iQTFETf4Jz3tFCAUX2F45zTOn5G12iBp09UoQL67bEzBeTb4AWTdaFbSCFBSmdM33u2gd7Y6psMkqN+/d2x+0em8ALffsOegbVPgoAaWrbzDmOyFNpe/c9BpHi7d4Tdi3taotiYi3Mi0tQKz4HojfG9UOC4yPGGCiD74NKkqCJivNgNtMa7RL1dlS+nBOf8m2Pf9syzPMKb7pAzucF/3PZZyFiqEF+4esCvmp0oy5fFu7/uh5lx9SqGaC5SaKoJzlxDtKMSv2/ZS1LqsmPWUJGvU+xwm8+QVTgpZgg5Valj+vPrLz81Oe6T2q0EfajNMZZp/0l37/Skse0NsSs4TKgCjxrfBf17flPhGEPnXBP2Kl9josxlokrEwETxU/XWC6DOX6O0HzgZJzKg5zZKmed/o9Z5AurVu0sJgXnn3597BJ85LOkicRaLJ2h2SHaLek2ffW59YBSXo/NSs8tfawlc8Lq2MEDOUfJXWOgZwtmQkTuM/PepDS7grnmiPslVOKjRHp6QhflxG4s17xK2hJMjG/uFM7KAcK5doKtSetPt0GJvNbhoul
 V+Ab1+Te
 PyaPNVbwjFnKPh+4kI+E62uBdf+j+Ib8jI8+3XBCTBMeuCXlRB/ey1+Wc7FjLk3FBoIklJO9advL5N8VJNWdY7X5qJeowUiav3q+uxfWovVqpvfOxgiY6VEYsCmWyHqbWPtA/iByDi2Xd5cblZfzuK8HBJupnkOTBfn9PbmFt4mnvOg16gnpIvrOHt3HJ7WK5tGCiQcqvhlKyDck4G60AO+FBad5yHj4AZwQq198mi31o9CXFc8LCSpsCpTmuPGVg+T2sGGmH9yLC75R6iidwbn/LyYU1RnX4Nsg8NeH0qRyYJ2P2NIFCDqP4Q0fPNtXHxD94RYMSXkhiop4N12B30qwf6ZN7iXs/vVIk4ntTyfTAg2HrZ3ITD4yA0kM6XHvRvVSHXF1CFQ0nlRAUGDuy6OPGH7cZYENvoc418mnwg2462W+flbyUrE2vYTubRQQ5ioOn5OJRUiPQUpHDh8SmttXKA/tbAQcTWTMadNBLMiZuQSnIjJYrhVFy5kwM5wj3JbEMSxAFJpAkIt90EbGG7UfaQ/dt52Ua3Lk6IZdGbHruq0hgxjWlYLgDvOz5j6mQkVFn8juW6wmBCHX+UPaXpSb0KgXbsRWCBoPdSaYQZh8xn/m+d6vw2zJvjsJJuUewjdp2pXNtMBPefLHnlgr/YkF8HxHhS0C2o8BZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] mm: unbounded spin-wait without cond_resched() in
>   alloc_n_free_consume()
> - [Low] mm: costly contiguous kunit_kcalloc() in
>   slab_test_kmalloc_then_kfree()
> - [Low] mm: duplicate benchmark timing and kthread harness in
>   slab_bench.c

This is all good feedback, will include in a v6 to be posted shortly.

