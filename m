Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41BB8606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3KtjUz5
Received: by kanga.kvack.org (Postfix)
	id 332646B0620; Wed,  9 Dec 2026 21:34:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E3ED6B0637; Wed,  9 Dec 2026 21:34:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F9426B0639; Wed,  9 Dec 2026 21:34:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EA29D6B0620
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:34:30 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 792701A05D6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:34:30 +0000 (UTC)
X-FDA: 85526504700.28.47D24A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id C25CEC000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:34:28 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k3KtjUz5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870068;
	b=VR7f6fRBclnda6yrbkT669RUxBNJ28PKBdn+3W0WH6ogKeuuukP7WrpiSFToeRDrlV1wk1
	DBK+lKNBei/s9CDFxRCXBGS14WC4wwyE8+yBqax3M60ZPT/AGqQth32JQsdAAtKqlxqkm/
	zkADOs2WShN9UHUocqYKp5ANIB4hoOo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870068;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ogzGPug80b5+4S0NWRdsBdcWpbXDUrl+kyxItudjCYE=;
	b=2uSAlMVIi6WS/7QBIpnTtnZJNx6H+EvzdDtjRHQg1ju4QQCZaIOnHnRvFcer5nvJ/+zRxI
	plqqZAmNzg9ThbPI01MlYIgkPuC9jRnrQLL65HuTJ0039t2V7xggvOPLR+rk4Ftkg7ZiDo
	c43/lqgava9LIC8zkkw0MUcAyMpVpR8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k3KtjUz5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EDD0240465;
	Thu, 10 Dec 2026 02:34:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540411F00936;
	Thu, 10 Dec 2026 02:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870067;
	bh=ogzGPug80b5+4S0NWRdsBdcWpbXDUrl+kyxItudjCYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k3KtjUz5rfuWvCJJ5u4yUfzFHK34y7DUufTGucISj6Prl2ll7ocos5y5cARheAFMn
	 wvg+9wjvXEwwWi4zKmprGKtKIuNpmN5l33wyu+zCX7P+BbaxmbDsRkFsXonbc2PphX
	 B7xQxzWz16N26w3SCS9mmvqf0cG+ZIsreVc8IxpR+aKg9XyhFZ9VyJLVH8Ws/pxXn/
	 HIK0fPjpzmatD1dsg5jdzoUSDaE7fr0mAE0GnO5ykX7ocgFl+ejd+EHq3RtwiXOtKW
	 T86auo2VegodAgAz35vUAl/IXL9jW3/T7Un3iMbs+ju4TgqpImaX5IfGuCaCvgSgUT
	 I29YNmnGm9SgQ==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Enze Li <lienze@kylinos.cn>,
	sashiko-reviews@lists.linux.dev,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Kairui Song <kasong@tencent.com>,
	sashiko-bot@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH] mm/damon/ops-common: make active filters follow MGLRU accounting
Date: Wed,  9 Dec 2026 18:34:09 -0800
Message-ID: <20261210023410.94530-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kkf341skhcrsocodbwp67xpzykoitquy
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C25CEC000D
X-HE-Tag: 1796870068-642881
X-HE-Meta: U2FsdGVkX19mZlo1/TFybqgf/6mA6Dn9q6fj/2c9HL2hn1PQEIGkbK2qHdYEO6qSpcjczCP6R8y6E5PnjKuR8Ai+ePFlrvk/jQwUNGo7c3NGuKLooDWAIjB5mgzdv0nsUXyUPsfLgPqFL7vXzhFkORF3YZVY980fmtM09bsCqwxLhCsUAxtEkLWg5kiDwEgEFa8WQPu60i4loW9eqaSs507iQwDjVt+IqrTXG2EJT5qKIoJyeAS72wkExIUyHTFy9OHrrsHb0JQZnqIDlPfUcjWT1TpQptKzxb2o27WuwA7L2HRb/F/+9zYq2bHvsNqCor2nKXKAJxNiTzyMtEGZvmp5FRR9J4asm9aLdTWbZvZZDPzpgNtPjYSBNxEiHK+Gde93FWJeYDnl/Lc6Grg9VAWXSpNkUlwc0pSzvYlE1nWp7nQr6z5uGpHNhV2HTNXBfuFl1KBym5rCEUMMeAw7Vq3s0y/6pzg7GpgcOe6vQVuZtMctwNytgJgT/aJzwaT4KPT5zQIAEEffMFrqq/9anpwxMfaDlRinHDH0vB9fmQi10+pWx+GjCpbLOp6t/qlKSIduFf/m+Ftvu7B+5vZ+97sODOd9jxKGNPvL6nVjITnKSXSsC5d7AWjd4emt3ckq/7qrq28pianOlZMayROco88UmGB3YB7Adz57seijc5x+L15n7vuh4D7sfOZNA5s9ZpplTuadWpFZdYmgc9XNSyYIq7DQycfpLOUAQKM8VdHJip89qPW/q7EMFMWFHpSxPwwkz5+ngV9p4Pn3UXoyXwCuXyc/hE0AHJg4KkQYkEM4eviRLzhzf877bG2aHn/5BixjbfruzgyaWXk0JhF08MD/qRqWQtw5jFLrXeSfDfODnawHtqrh1/PncctqoKGJvKmFHGcFLPP6UPgdXHwcP4UVWJN8pE22bJ/oN1ZQMgrROD8qIw7EKuKsXUZtU26zV9c0NgJsP8xO5ntMR62
 WeFPzACo
 j5ZrT+H1CX/ABCoArUAdJfjQev3RVBUOOnHbit2D3c943QeGbI1srelNkwX/yKZN0VKv+okvwbxqaRgFjWyXdnWnR4KUUNj87hYhevfW3D1a0I2YtE3NAK+m+rQOjxq+sNfwKDm+skNZWy2VKozRMd/ZvfJR9b2TFhtXFmCcxpMHU8tAuL2GUtC9huYVT55L8BkiZJXVZ0dQZY9dUOT5fJtJJMMsaOlmV1JlEDjZPQq99YSyj6pljM9WrsiKKqThK7jXtJ0e/sHdtOaL9Ow4VLF4eimZuuTRPrW0qSW38JIKKQB81ZeZ8O9EmmaEapF+2BpGQxgBGrVpLh401CK0xHuyNxECuNsUA6Coe4zAIRvk0EUCiRO+k1yqT2M6WA5KDKXQkHX0Mv+wz2TZExecrVKLX0Qp/tXlF0kMdHAlzYELWhBVnZKOxlDhQE9Fl3EaylZabz9nPI3l3lI7SgKiC+h6GgzgfZGrFcLZYjX9wbRsaRiA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Aveline,

On Thu, 10 Dec 2026 05:05:44 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Both the active probe filter and the DAMOS active filter test PG_active.
> MGLRU clears that bit when it adds a folio to a generation, so both
> filters miss folios that MGLRU counts as active.
> 
> Use the same reference count test as MGLRU's active page accounting for
> folios on a generation list and use PG_active for folios on the classic
> LRU. Test list membership, generation and references in one flags
> snapshot so a runtime LRU switch cannot mix the two representations.
> Skip isolated folios, which can retain PG_active for putback.

Thank you for this patch.  I agree making DAMON aware of and better act for
MGLRU is a nice idea.

> 
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Reported for the active probe series:
> Link: https://lore.kernel.org/r/179649087812.104716.470941636811035781.b4-reply@b4
> 
> Depends on MGLRU-FG v9 in mm-unstable.
> ---
>  mm/damon/ops-common.c | 19 +++++++++++++++++--
>  1 file changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index adbdba6dc6da..da63f23ad1e1 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -5,6 +5,7 @@
>  
>  #include <linux/hugetlb.h>
>  #include <linux/migrate.h>
> +#include <linux/mm_inline.h>
>  #include <linux/mmu_notifier.h>
>  #include <linux/page_idle.h>
>  #include <linux/pagemap.h>
> @@ -373,6 +374,20 @@ bool damon_folio_young(struct folio *folio)
>  	return accessed;
>  }
>  
> +static bool damon_folio_active(const struct folio *folio)
> +{
> +	unsigned long flags = READ_ONCE(*const_folio_flags(folio, 0));
> +
> +	/* An isolated folio can retain PG_active for putback. */
> +	if (!(flags & BIT(PG_lru)))
> +		return false;
> +#ifdef CONFIG_LRU_GEN
> +	if (lru_get_gen_flags(flags) >= 0)
> +		return lru_refs_is_active(lru_get_refs_flags(flags));
> +#endif

I feel like this is bit too much open-code of MGLRU internal.  I'm not sure if
this is the best and recommended way, because I'm not familiar to MGLRU.  I'd
like to hear what MGLRU maintainers think.

> +	return flags & BIT(PG_active);

Any reason to not using the simple and useful folio_test_active() helper for
non-MGLRU case?  If there is no reason, can we check if MGLRU is not being
used first, and just return folio_test_anon() output in the case?


Thanks,
SJ

[...]

