Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B184606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 10:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjnHkMC0
Received: by kanga.kvack.org (Postfix)
	id 7E7C16B05B1; Sun,  6 Dec 2026 05:31:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 798396B05B2; Sun,  6 Dec 2026 05:31:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AE626B05B3; Sun,  6 Dec 2026 05:31:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 48AA76B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:31:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8F7781206F4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:31:40 +0000 (UTC)
X-FDA: 85513191960.27.E1F47B9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id D5CDB40006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:31:38 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OjnHkMC0;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796553099;
	b=q7RziRheoT3F9dJTnixs/c/c8kLMqanRXMPShz3IdYgNoEens3ktM+bfV5VEewOGtSg4lN
	b8R6xUnxJt4tYe1PcP3AqPRft1earHHk99e9Kd6KV+m+mnkuCQ1aIRvnLt89FME/CPW4s5
	x1Eib+5FlgPcm5+jKgNoTU2dh0omfs8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796553099;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3iUIDZNcCwt4b3m79hCsE+D8HIgKys7J7NzaMLk3dN0=;
	b=MgP9/Nv+utGGIXLLaidxdNYqtXf1yXx0dsga1EIDhGiDSYZCE/oZaLIJI/qSRTXpxg5omh
	LAZE5Y41kOMPrsDieY8szEFayuOsxdJCT2hZcjW5YEnEC/VL6K09VYa5LyI+mMYjZjIs6m
	mtxBVWJKrLjxb9g3g5gwKvuO9CCQLJ4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OjnHkMC0;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF432418B9;
	Sun,  6 Dec 2026 10:31:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976771F0093B;
	Sun,  6 Dec 2026 10:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796553097;
	bh=3iUIDZNcCwt4b3m79hCsE+D8HIgKys7J7NzaMLk3dN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OjnHkMC0IY+hSNzmQ1cWcdTOzWTOi6st/zMQpeHDb1XuWL4bKORGiZxR8bmU5OtHE
	 fM9xQxmtxHmyHm3ii8FJTUVNBQyOuX5gcDhK91Atyq0yuFTrbxMdLPHNJxJ2Zt5ihR
	 s5ypYuwgFHVf3NcobZ632EZYbpIMrjvgPNuXQFOyAAqyszMF/Qjp7gL2hTP4MCk+gd
	 eYMCg8ohqAZuAzK0Qdf+DIURKmtUDrMuYfgqAlk04ZslNJsB/b84DsaNse8l7SMGL2
	 uKhAzBvtRIxSXgfdXaJJIhEX54OzspvM0OztoUtXm02LRgx2F45aH2jgUwNkLvZuiN
	 Qv5s9vljm5vFg==
Message-ID: <sashiko-outbox-252361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiteng Qiu" <qiuzhiteng@hygon.cn>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>
Cc: "Ying Huang" <ying.huang@linux.alibaba.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Alistair
 Popple" <apopple@nvidia.com>, "Xin Hao" <xhao@linux.alibaba.com>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, "Yuan Zhong" <zhongyuan@hygon.cn>, "Shifei
 Ge" <geshifei@hygon.cn>, "Jianyong Wu" <wujianyong@hygon.cn>, "Shijie Huang" <huangsj@hygon.cn>, "Yibin
 Liu" <liuyibin@hygon.cn>, "Fengyu Wang" <wangfengyu@hygon.cn>, linux-mm@kvack.org
In-Reply-To: <20261205103115.2552729-1-qiuzhiteng@hygon.cn>
References: <20261205103115.2552729-1-qiuzhiteng@hygon.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:31:35 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D5CDB40006
X-Stat-Signature: ygeu9roh4fcfmie9t43swhnjtujdr4hm
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796553098-501192
X-HE-Meta: U2FsdGVkX1/qWu7YS4fHzCC1Pc3vuXXPkvhIZqrQXCQ/MOdIqsfkIx1s6EAovnVXXkh9ASx3zeLnAHMUSjanmwS0ZwsyiObPrZvHuK8qXqVJWpNxE/XQE/+08zn/YZhgpiLXxCXv7Gmg56uT3/niBaye69+sL/iFgSN8Y9zNaeGMGEhJr6GpcuTdd0eCKhYB4+adkHahpdNYXDbm7TKYjlFFXhPh0SmXFtHKlwiC4Mi0h0a0pp5L2Qp053HAWd/2b57KgChUstUgQ/Bou2h6ApnBRArpCaK89ADFL0Sb1Ldsm7nTq4r2lL1hvnWhBtzNqtPES8ikuF/s0uD6qnqWX+4F+PKPm1h5Dv3P1leKDtMsEBAIgRBX3w2s6Os7i43N7WHUpLhju8HDuQHHKPEnINnNjI+QHeWQXi3hdsP9+vSlwdsaLMWwaKXh3gkpGAnFTEb72jIejXYBJ4ktrFVl3vyemVwOVkjD29KcL13CskfPkbZF6IaJ/AK32NCQ9mNLNpwbQjQ6gv3VUusBpmn2rT+CXNzIP2oQ8DgiC5JpJwnviabN5eFDcAHNWov2NIeNgkxW8ZMBcamwPdXf3bclsYd/3q8iBNfvp/puRyLcNzZuxj/pkM8x818lsF/CXwelfbzB3u2sBdWaYUEuDiN5cKjkn36paC3e0ycCH9SaZOshNFA6b8iob9dQI9O8CyKmdQU+BESrsK8S8laQ2iuUmMh8zwFSVOG63XycovmDsTu39rbcIjM+m5PEorN9ZBnbAnGHPi2m1PFqA62UJPpLF/6bUoMVkqiy4QLE9jpVLTDlcVa6sFIvyIKLwBS7kdC6qTLsQ5xusv4u24S0caEVYUWJR1Ot2M4bOCSvPoJU3yiu2ZaYSa8OJA55GgcC9+HPXyaHTlxXbhm+aQvgybU6T9eCEk8lc4RNY7Kc9Niw1FR92U88J2fuV9i90OmDMf2FySSOrpEPpyQ3lrl2P8/
 BWhxHaTF
 FJBPGvCRZYYmmz/bA4FLKg9lZkGKj75OYmFy11/gsY9Fe3SdtyOaRCofry233HL2IPS44aK155hFVGM+YfG9385rOjuGD5SqNDbQbnTSqzSBuuaFyeOMWtMM+KcWcD77ZThW/V0LOoEpkRe7TPC6kHTmdKsEOkDxLkBpYNerWKKQRFFsHAH9W6acoCtoq2aJCc4GSnwFa4g/GB3GydEIinQdLdz48ykNm/rRt8DwJx9esNVHDWLav+rfBnabt7f4eRYlQtZgD71hgmiHIItCVV1rLal3RvVM3cE5oeDk+JNnHGt06uaat9nO4V6B1cmPtBZhNn+0by2/oel93Xf1jfZz//8Sv9Vw+ABWouUmvDRO/zTlLlWA6lYTc6ZBcRn0v5QvJPJ+zc+0Ba+hGvm/cjm8D9C1rVt6iQQGaigAvCx3QXdYM/9vlluJF7IITICdjS4ais3srY0QHg8Q4+3qvVjaQADEa/ZLZr9qcMp4lpzRgR71VGrSZqoAcXq2YR1e+OsDqGvLlEUdhcKQ0lPtS7t596jEgzmx8LF5/tK+DgFgt6/2BL+w//5ZgbFEjc7q0BsVTQ/2W5/ovmkoxFrWCSi1H5CHHmED7RwQSh1rPrcg8iaTfOQ8g4CTu5mtRByno7apuPEIZWcNfvaxW6c5dsFUgvyi6eNOEGX/LILv2zjAIo8KRglXl9Ot06vtJrlaP7Nuf/eBrC9B53WbHre7ZJOg3XemSHRI4uf03ydUGkjrcNSkXBbtX6kTtgVHMM+Eamv1N11/jSVsJ+s0II1qaZWA78j8FrcsjciiWTH8ae+HdRsgj9XGWH2hUg9WVMRGNgodGljeF7iQgzwlhyabL1ZwqusjjuCO43s4EYhfQW1Qn6o34aRhLkWhfFs/r+d3oPEd8YsDOOFwEEFI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: folio_migrate_ttu_flags() reaches into rmap internal tlb_ubc
  state
--

commit 9fca0aa81908e53f9d294e047c190b0b06869c1b
Author: Zhiteng Qiu <qiuzhiteng@hygon.cn>

mm/migrate: don't batch the TLB flush when there is nothing to batch

This commit adds folio_migrate_ttu_flags() so migrate_pages_batch() omits
TTU_BATCH_FLUSH during asynchronous migration when there is no pending
batched flush and only one small, unshared folio remains to unmap.

Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org

> diff --git a/mm/migrate.c b/mm/migrate.c
> index f59dd50b3f229..0737a373c850e 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -1227,9 +1227,41 @@ static void migrate_folio_done(struct folio *src,
>  		folio_put(src);
>  }
> =20
> +static enum ttu_flags folio_migrate_ttu_flags(struct folio *folio,
> +		enum migrate_mode mode,
> +		struct list_head *new_folios)
> +{
> +	if (mode !=3D MIGRATE_ASYNC)
> +		return 0;
> +
> +#ifdef CONFIG_ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH
> +	/*
> +	 * Keep batching the tail if the current task already has a batched
> +	 * unmap flush to complete, possibly for another mm.
> +	 */
> +	if (current->tlb_ubc.flush_required)
> +		return TTU_BATCH_FLUSH;
> +#endif
> +
> +	/* A batch with multiple folios can benefit from a batched flush. */
> +	if (!list_is_singular(new_folios))
> +		return TTU_BATCH_FLUSH;
> +
> +	/* Keep the existing flush behavior for large folios. */
> +	if (folio_test_large(folio))
> +		return TTU_BATCH_FLUSH;
> +
> +	/* A shared mapping can have more than one PTE to flush. */
> +	if (folio_maybe_mapped_shared(folio))
> +		return TTU_BATCH_FLUSH;
> +
> +	return 0;
> +}

[Severity: Low]
Should folio_migrate_ttu_flags() read current->tlb_ubc.flush_required
directly here?

Elsewhere in the kernel, task_struct.tlb_ubc is private to mm/rmap.c,
and all batched-unmap TLB flush helpers and their disabled-config stubs
live in mm/internal.h.  Coordinating a helper in mm/internal.h would
keep the tlb_ubc internals and the ifdef out of mm/migrate.c.

Also, when CONFIG_ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH is disabled,
should_defer_flush() in mm/rmap.c always returns false.  Returning 0
early on !IS_ENABLED(CONFIG_ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH) would
skip the remaining checks for an unused TTU_BATCH_FLUSH flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205103115.2552=
729-1-qiuzhiteng@hygon.cn?part=3D1

