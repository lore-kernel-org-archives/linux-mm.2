Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37A40606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EffLA60s
Received: by kanga.kvack.org (Postfix)
	id ECF946B05B1; Tue,  8 Dec 2026 20:26:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA69C6B05B2; Tue,  8 Dec 2026 20:26:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE7466B05BA; Tue,  8 Dec 2026 20:26:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C03846B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:26:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5F5E4A79DE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:26:19 +0000 (UTC)
X-FDA: 85522704078.14.8A8315B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id C7C771C0004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:26:17 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EffLA60s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796779577;
	b=1YVU6OqX4p8zSBScZ3dtSG6L4XDDYACih+hMV5xv9/Z8oSjOQAeJQJE6Wa0qXZr0OB9FQ8
	Z/qCLaNamY4o3jIW4Ou3GISHIwh5QFoMVHc8S8IyTo81uM/I/Yyc7G97eCcld1DlSKiV7+
	JJ1/b6F1T9qZrIeBaQwNJBrOvcgcwIQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796779577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GAlWFqLqujVoreNawL4rePrniYy6zW7pRBAKzERIIY4=;
	b=Foj9zo1fB1dSwziF5i7dO3fUFCLhZ/f8KR61zplynEMCOoC+W4VgzaV0HzyUCpd2g5c8u/
	s9rUcVymfvIzsf/bWPjFZajmNIkvcqAl3k7xrJslQ3vITnaFJyJNbNKGMyySiuFH5Nutf/
	l01r6iSF8Ll7Ht7ndv5OcG6FCktBJ/A=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EffLA60s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 035AD432BC;
	Wed,  9 Dec 2026 01:26:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717561F0092B;
	Wed,  9 Dec 2026 01:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779576;
	bh=GAlWFqLqujVoreNawL4rePrniYy6zW7pRBAKzERIIY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EffLA60sSfCbcCpSJ05ewMe2sDh44x7fjdl9kRMDOYuTk6bZORS8diiAZgi9sTVdV
	 f9V2McsON+UZ/dicVTVZFhTqU4xJoQnijLxfFu5xhRW2a8vSM9sWCcoTW/X5gv84vi
	 4g5ayhUQAen8TZEk+DHG++fLmEIxD9SBxk46zoNI0ZuCSta/rIZe33gvmhYoQBHfDT
	 ChAh/2U99apUq2EWlz9xGxLhGAvkN9V6TJ5IRATWY+p9kCjV4CAvfdQe3Av5z30cON
	 KaMi/8xmUixIicswjApKwajZUcBK1toqn4ysmMNgoBgMfiBU6z8ZKVn96dx6dEYb6Y
	 KapofeFLoXSZQ==
From: SJ Park <sj@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Dev Jain <dev.jain@arm.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH] mm: page_alloc: add no_partial_pageblock_steal()
Date: Tue,  8 Dec 2026 17:26:04 -0800
Message-ID: <20261209012604.101406-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208222127.3297234-1-kas@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5rmf1s1za84bzw41ci67ih6fi4rj8zss
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C7C771C0004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796779577-662265
X-HE-Meta: U2FsdGVkX1/f9P4T7R9qxF3VPKI2hPg4zQV0GtFTHTfI4dZpg+/V6RD1QA/iL5N6uZtWSPASJ8hac9duhwOCssn4f6Sn4mHFmlYabs/wvjb6JBL6rFaZ3Je8Cb4Ut9K5Cg8vaO8lTk/rBD5cNrdboayKcuUN7RmrZZrI7lKYuqfaFAK5X0a1t+KfLdinMJP5qDgFj9AgmKzAVgEGhquMgXykxjnepBR2e8++/r+wNQYacwDdrNlYu2QjBk1oT/umqNs0lwUHz3ew5kfB1W7SAfYMyLG2bJVzmE1fWCn2HpcsiA90wqM/8GcaM3ZB+XyRMdQxXLEVazP7FhiO4zkXiqpu7HDPlX77Isit5a6GuoZZVXSxYwZ0Piz8LpeKQfDV+VDB0jD2uOBCmX/q2tlTBNZAV9YfUcmdFdXs157vHjke3drFf/pgX7Qb99cy7F4gUpVdf4ej7KLKuqxaGlG47bQ64Iuzfz5xQInr/I7c1hymVF8j2GLPGAHa17D3qWu2SkgfIFN0ypdcdCW0njE6gT1Rty903YYIgGquN7xRnI/OaKRtVcyD1S02APmt+LenovT0WNAXc1TohQ/zTD1/Jh6oxpSmY+jRYFnWsQvPrEPBxJF7WLSd6z7dOn7Kv5G1r7eYHOfBbl2ni/PmTe7V9b/J4qmpr0BbX8f0aK7HyPG9LYFE46VYLD6q7+utgqd/9qwE8oLGTwnBQAN1/5e7cUQze11BHIk+/dJcDzTdkGbIs+v4rMh6UDBY37niqfmfgt1jz49EH6VuL3G/ho2GUVnVoOYctWhCrPR4MmNL5vNbn3dzcXhsM89yRkyk++ofY3MKV02If6ck6E4+1LbpFMmoVIF7Ubf79H7zNoflLs5Lq93DXzCfkjMCCtb3ZOEcad04GGmhPb5yC26yDutnzWoE1+xriotydOJsSg8592tLcw3Hm+NDWDy0hXKsQuKGj+TMbqLZDrGalONk1hM
 0AdSbw/Z
 Q4yL7Ridwg1eAS1OhftfGWlinX0Iw/nRswjwFR3U9lrHwwt70ScDKC5jibKCWJAGIoRvYfOKT3c8FxjGNCb546ZmIO1HmnrdKcCj0p/5RFq2UkjoZfzdA7v4v15ekY8SRnNjc78G3NTye7YPHz58yWIB9YB6ypNopbseiUCpuOoGrFf0IT3g9eCNe6rAmWsmb2QtPhmtGNzn05Fi6bOU8SZKT0SraX2iQW7n9EKtxt5WPncMbwJPuiXleUmLs73IGkoo7a4tEmkQk7qHbunNYkP04ZvDPXKRfI5Ma+slaZIB91F0VGd2LgcdUFccvOzJxWkRfvLJ6Dsub1YetxDbosFQYWAaphCylOH4mphu3uXWHE0evkx6L7W/TJncz3CyK8SXAlJZdqmN281FFZWOwgQh9+yjc6RyzaxmSS1Rj5sFt7s+tWHV4aqZkwYYzvLSncFQbAQKEEhI5oTtoK5LZWsHWMCrPJuA/9k24wnG4vh6aRHzcY7IotyLnp10h1F4z0YZMN1tLXmpcJiyr9Nwj3sEeDA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 14:21:25 -0800 "Kiryl Shutsemau (Meta)" <kas@kernel.org> wrote:

> __rmqueue_claim(), compaction_capture(), __compact_finished() and the
> two watermark checks all open-code the same test:
> 
>     (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order
> 
> It is one rule: under ALLOC_NOFRAGMENT, a request may not take part of
> another migratetype's pageblock.  Give it a name and document it in one
> place.
> 
> No functional change.

Looks correct to me.

> 
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

