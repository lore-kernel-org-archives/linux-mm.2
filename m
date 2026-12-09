Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7568D606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 05:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RDrZChID
Received: by kanga.kvack.org (Postfix)
	id 75FB56B05B5; Wed,  9 Dec 2026 00:50:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 737616B05B6; Wed,  9 Dec 2026 00:50:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64D146B05B7; Wed,  9 Dec 2026 00:50:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 35AA36B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:50:27 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 858E71C3694
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:50:26 +0000 (UTC)
X-FDA: 85523369652.24.19256E0
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf06.hostedemail.com (Postfix) with ESMTP id AF82F180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:50:24 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RDrZChID;
	spf=pass (imf06.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796795424;
	b=6j1P3Jkv9+zgsBkxvbHEE5CYTfdgXeMEYL7EPTo7H98qS6Up9lmhn0Smx1peJKJLcSZDWT
	snd9ElaZLrRcS52WU+0k1ecgjwDYg9k42czldLx3I1ZZfxgB6Mk29P4fg7tloGDaxUis2H
	1iEUu+aQkgkX1FairR61N1ybAJ2gMpk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796795424;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hfMjCzf26tmXruW1V8+BwgR3m9vYLVTT76tX5Jh+cgI=;
	b=itwGuz/1FnETKGg9fGrCWrw0S5SHSfktLlkgMt1sZX46vtcw0wEuDs8WJEYDXtwJecH2iO
	AHAAr36EMIdmBKQ769ksulaziKFb0H2pIpdO8E/PzS8+6KhsBb+MjJt2sEzIlrNrl/t8np
	IFYdkMVY8/ajlxOobSlctf+KoX+fYzM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RDrZChID;
	spf=pass (imf06.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f11330e550so3966495ad.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 21:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796795423; x=1797400223; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hfMjCzf26tmXruW1V8+BwgR3m9vYLVTT76tX5Jh+cgI=;
        b=RDrZChIDf6sN/Druf6titHrfBpi4PzEfeFSKXLPQU/xVV9N8fE89vXKt52CJDDfw4t
         ZZ6gCpXHI/eVgiDnFKnQ/NQWFSZa6iK/YQk6BMajm7eCfjv3OY6NScD8ojMoKcAG14+Z
         +8gjba+/KYs1UMjgiPWJJ50X51POe3LQTBSPg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795423; x=1797400223;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfMjCzf26tmXruW1V8+BwgR3m9vYLVTT76tX5Jh+cgI=;
        b=QZN8HbcS1OPy/fFgePuViML6FCo32UeyqFSrJXwpsdkZTmeStKl4NUGVVpfgXNIdrp
         sOEgSXvworGt6P25zXHPVOT+VJCOcSRrC6ZxwTrf0ywiU8O2UKr0a2PNkoEjXPch+nM1
         OVDHGmAfOHRveQ8wsfikUO9j5DUciztygtt3ISC9V/u+cO8iS4ok5/rBR5C3QBw3l5Az
         2Y9BLwJkMIpLhyo+r/c/Z0hDaQcI6MV3Y+zv2tCwth/5PqjFguTqAEpq7peyNudU7O+f
         xBreMAVr7IPEhFlNUhmf7bLi601167c1C5fTZgDOnVSNxWszO/T7x9AWkFaak4RRiiDK
         AI4g==
X-Forwarded-Encrypted: i=1; AL+hErE0GHFFv40lqttuH3xSbp+4yP6+V+qbhcXrl0HbF4QhvzjuxyNMksAw5Q9NAKxMZseWEg/ecS1FDQ==@kvack.org
X-Gm-Message-State: AB4q+uGND0XiQ6JzwkeERzDYTd7eLmuwDGDMiHnOJKemrTkmL/AqYk45
	dRwCBvqcfZw2XT/NGGi+bsFbcR+UObFdRS4B/8oxAe3ZDEiFV2qzP4Z2bk3JLGFasd5hFoYKKVs
	ikUU=
X-Gm-Gg: AZFdTZebQFOVp0N2Zwqf5Mbxy4x3ZBZendU03zSanntjZohyy81nisvr+onpaG5gfrp
	779f2+cya+baSbHmptffcrub4ii706y9Tb1t2d8cYYLdXxyzndQhDtRQ3b6ZJBlXFfAhD1ZNTT0
	VuxUMZtEio/UbkyURWiUEM8x1R9ynzfF0meIfzx9bHJJBcPJEjjkwTf7nLrV95gtwmUBGycW5pO
	qfjSmfb4fpCB68z9iKWQAdzWyuWUg7aAwv1cxILqfvXYwckP4ujgk+aGMnG2pY/E7AExPSjBdw6
	JMNtjNmFhapm4XVlRHnD3pODB2SecEFgvnvjfv4M2k+s7eAsgxab0T3XzPUq/uC3hp+jqSbLP4x
	8qFJkBvvOFkA9JEDyhIuNiYiVmUwYlvAPqNAEGwfB10V2us7cl6BwAFomphKYoxgDeaCbgZpItb
	SmdIB3JU0oXVL1RorZ5RajjAGrdl3SMZR1ZicFyO4ZAeQ+3fm4E4PqbQPQV2fCpFYhIyVrg0TaF
	J+FiOgNJrVOt8fzT1gek97sgmGAvO5dGXfMh0Q9YccJ/Cdz6axFtdGi435o7wFAUxPCxf7yVSIy
	0f+Ma427PY+6MKwlR20f9Usabri6+vYfxN+BzCka1FMdXRG7p/izU7cKsza40KeG3c7GJ/ejRMl
	XNjqYt4AR7rLW
X-Received: by 2002:a17:90b:4acb:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b86f311d49mr2003855a91.29.1796795423399;
        Tue, 08 Dec 2026 21:50:23 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbcf9asm445377a91.14.2026.12.08.21.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:50:22 -0800 (PST)
Date: Wed, 9 Dec 2026 14:50:18 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axjrqH3NBLyZMY9p@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <20261207115852.49249-6-senozhatsky@chromium.org>
 <sashiko-outbox-256376@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256376@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: AF82F180005
X-Rspamd-Server: rspam03
X-Stat-Signature: tr6z5wc7jhd1a7j1jfw7uckxerbcxxbe
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796795424-975661
X-HE-Meta: U2FsdGVkX1/3syeN2OhV7GSpoABBcpuL3faXDdPxGHc0N+nsc7/MUUs6jXsRYpm4rMo/ZDKR/ui1SnoKthQoIAvtyp7OsKDGDC1A+Ea+Fr+ULPBE4wjrZU3yY8uo/KBkeGfMvNnmfp8uYtHMZe57r8CIFSS2HVEIRw10iWgnXoKsgsKKX9LwEy2XadEVNPLq19MB7/7sze5AilvNv1/u/rweS7ZxkTNKwgFIjONxquegTIZudcQS6YmE+8w99OjGxnPbQ6T4PcEEzgRqGgZIkQrbqStv8YSjXiDWvu8+iYMCTo4E29u0Umv4okuA7+aH0Z1GLpNhVw/JE9XZIG7FiJ/h+E1el+o6/2v2E3U52acYPWKNQkCV0xAw+xnKWFy93spdmqRS3qxIaxJ3Tnh7dmZrbjCGvImOEmh6PW5UJulKlFSy6Iyu4zpapVJYISU+7Pg8yJSETp51MF8gLv/7gTrY0yazAFqmTZYwqn09JmYJgJiZNQRnYvZpZ6hACNISgkSxjoVS0fsw+Gm/MQlJ22xbPJzizM9GA302v4SnWYHwD842SxvabCg2VgCKaHdGejXM6W9FiOJ6OKSI4+YZbXunf9G4fe0jekSilsj/VEpp8roIPaASRSRzy5ilIXP/RUjqYecCwykzhf03nbTK3MtX6LAl4XQ4eZJ4jUYpFDdJ1afzqSwUMTbNd4qlpY3jSzCYLHROi6kL4qTTW1iUZptBASYbZgyhh1vSgQh08Hs83bNf3UNG5X/kmcUkqZItl6YRSA0bhfUyOmKo/MatuYo7hIjRQLsbDqhstjD/7qp4T//KWUOjB1rMvLErMYwpr9l/7Q05F7M+Yg463D5tzTwDgVMibC13iS32FK2Hb4aUzjVyt94kKy2FajFPFT4XzUQDQ3QzvOH8Pp9DehOr2a2BoYfUdQMGmGSluIqIcFsdk+tI77sk1Z/RAAM8ajrFkm5Tg1guuf/8jJx8lK1
 fk/rx3gW
 qnw1XNgQoxvgTwcx0/Tv5VZIcMS5WO9NYwB2K4hfnoSY+3WevLIKxXRV7MbnZtz2CFllezMRrh5Y/pCIQ76wIe+i0u7Uyb+Nnx7msUUwqRAldpxYQ7p+nQYn9GBl1qADt7GA83GK519r+Pz/d3ETbj0nrQGrGHr2pRFFgCphqVa3jJN+O/w6j3spzKoFgL+srttsQvBlIkG1r6Mc/F+vs1wBV14PyR7x/vFXlI4iojWxOHLNwnN0/pCzBkpgxCdMQXiY3Ox+o1FUXLJGMKeeNd2RGv9MDUHyO2kuXjVz1jWecSJ8qXid5zLcn4bkiOOM9giy/0VM69OPTl7nOyRHH5gCQ6jKQPjbqTAbmG7ZWxArPZRc+H0NKnrhXOCyDRsPiJ4MWBcekQFR8H8dM7tY3GkOYNkhBQsQmGl96pQ3CFqeDEI4lqAx2rbmT61Aw8trV1gfgKp7nB138wLkbvMUJ5/6pMqkeurVeNAcqkgRzwOdZzHV2GqYj9m/HHR3CtIXP57/t92zMBKepuQ+d7pg3gc6gZV8jdjmjbCQPsxlnUPHn0K5pYk6jhRbdz3bERclE9owTSroNYSG1cEI1z0NGGQTuJxKNRjXBZOqtiF6IVNiw8KNrXKA68+xh/+8LRRwq+U9zYw6dwOwAazgta6/csudZAoH94xaFnsW/LYS+vEM7zEEbQFnFd0L08Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/08 11:59), sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can routing the non-compacting paths to the out label drop a deferred
> compaction wakeup for a concurrent zs_free() burst?
[..]
> Because subsequent frees in the burst return early once
> delayed_work_pending() is true, cancelling pool->compact_work at out
> leaves the newly fragmented pool uncompacted until an unrelated future
> zs_free() hits a compactable class.  The same loss occurs on the
> !total_pages path and when a contended zs_compact() returns 0.

Not critical.  But I'll try to see what I can do in v4.

> [Severity: Low]
> Can maybe_schedule_compact() still arm pool->compact_work with stale
> parameters after zs_set_compact_threshold() returns?
[..]
> This leaves pool->compact_work armed for up to 80 seconds after
> zs_set_compact_threshold(pool, 0) returns, violating its documented
> guarantee that pending work is cancelled and causing a stray wakeup.

Likewise.

