Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 940C3606A68B
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqvNQHGp
Received: by kanga.kvack.org (Postfix)
	id E6FDB6B00EF; Fri,  4 Dec 2026 13:18:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E20AF6B05B1; Fri,  4 Dec 2026 13:18:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D36266B05B2; Fri,  4 Dec 2026 13:18:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ABF8C6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:18:27 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 272BEA7EE4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:18:27 +0000 (UTC)
X-FDA: 85507110654.30.A35A7B7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8D19040004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:18:25 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TqvNQHGp;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796408305;
	b=oLv8/qONhh38ftFLwwzp7wMxFnLbr7GZhmBDuwK9sr/U93xiohA2Bp0lRQlmWJMgD4RfXp
	G3sJU54HLaM3VXrnmCjvXEjdd8aQ454thyswlFoQPTRTpEwDZ6phyyPtEBa2yBBO9f0MRV
	QVtTvMV5aF31N4g6TA4wkqaOQ/mrZiU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796408305;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x+cKdL5zex10PKTLpmeNn96zNeLswNPnSLUP2A8RSvI=;
	b=Eva7eGrN15Uo/Yf1fcwdF07goQzYmmdymVMKlupoBp4kWa4PHqvpH4IzOVeBKqnYPjvuFC
	BvnII/oHt8joz0sFVScFIW+k35IJwLrMegKsjC/8rPU3y/0B4E8a8oA7PE5f0y6ZVQMfrb
	ozkoaJbzspXvqoXaQhQ98vyWtN1fmtQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TqvNQHGp;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DBD0B6299F;
	Fri,  4 Dec 2026 18:18:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3EC51F00936;
	Fri,  4 Dec 2026 18:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408304;
	bh=x+cKdL5zex10PKTLpmeNn96zNeLswNPnSLUP2A8RSvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TqvNQHGp/FRfM7t1TS6soE+ctjLLR4Mf8z8cYsgcdQB546xOvkNGToiqTvQLEQe+c
	 mYs8PZ63xt51Ivz8SFewVQi05tAqDwcM4p90q2u7ULG5pQtrT2X8pAvBT6EBnDXZ8f
	 Z/PDtErcKIkVefVEZHyDjYcJ9ECExYLpckJJt1MxL/NIA0XGcateoI0bBGb+qBKK71
	 28Nw6QmkJyKvCcSAcOt9poPjnyxjg15M3Dn8nFpG/eROWONizQB9XFYnPMixMm1h9m
	 063o0tOt6XGcK6Y8N9JoPl/CPye4/A/M+Lv96J8aEVadVuOhni6QSg5HnfkTgE19tI
	 /oXrXcCcPj2Ow==
Message-ID: <sashiko-outbox-250401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] mm/migrate: don't batch the TLB flush when there is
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
In-Reply-To: <20261203181741.2318590-1-qiuzhiteng@hygon.cn>
References: <20261203181741.2318590-1-qiuzhiteng@hygon.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:18:23 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8D19040004
X-Rspam-User:
X-Stat-Signature: iwnetyfjspq7994tmtju4yia68cek1wd
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796408305-657291
X-HE-Meta: U2FsdGVkX1/G4HAxCmseRLfLyrqRHEQ/9rs/8hSWACrOn9FwsDtLE3DNqqNiXGJ+MUJbCKVqiUtJYT93WkVisQrsf6/YyCJglJIA87dSMxhfPQtTocYLNfw9t/zSuIQjed4XvmcUrlcIu/O5KJ6uqeNIebGe+7VWmJ9p4Dy3zkIEinfijlgPxsHZ3TTDorXAv4RlqjodM0VbfXKIdCH9xRybgPKlcuKFDmHONYK0u5qllc4WRuMioKoPKC4QIShUYvkF9bvpEhWt0hyjs9Sl72MDKy9uHyX8xNeSdacJ5j6KuoQNoAvGUz6CDp1xf5Z+O1bwRwfSES+2DzdF4yxvCiDc8KcEKgjaF9Fp0WbqdBh1K5RDZ3uocIcYVckjS9Aelo1EbSS7jfYBoOp08flu3VCB872YkdJE2TWf+TPtUlKOQPF4B7f8mD7MR1Y5G1u2OsVGYCxEw+sNilDC3kxYeHVbI7zB2ECRKjsjdp/EutpwV7fiRJ1Co/fsT4hpN31aBXdfX1mY4GNDfJlC478SPpfxFsQIhi0vRDkEgBsfXs8pwaWfUUau+LG7GkLwSeHtZWU3lw/rBMn/pjvCyRbHL7mOldOhAWBIqcyrwN/Sc5ZLkwCuNqXl1AgEyhe/EepTY8jl4t8TstyWhligd98LIQcB+O8wWNkigVjDtLB4GhimycZLbnL+i2RP1uAjHkNtuON/bVQDNynVPfv+wa0bKtFlKI4NPjolmJjQZ7G2+yx9aPjBiG1dUBmtrTzev5d9uhBj0243xKlC40D5WAS1iBX9JDRtR84WnXKdpLVNb/aqIA7UKkUG6gbWewQxVFqVtiMrsD6ZAZUQ6DfMKsr11OzTv57lBhe1znCw3/p9QKRTKy4lnwBoBF7v5EJBk2CYiwXIqNJLuiZNzvteqLf1S+l/ASQ/icJX0V8hKweYZN+GgUCEFf4DvUJW8MvCnWwOxWQ8EjPvw90IQ0xWjDD
 MLcOje/q
 Tr5gOMkfxZUpB6KrZt2lvkdTjuuWXP3RlSRNNF7pNkVsIVN7v95F+a1fx7j9FI2seZR+ndEY6Yg1kmTN8JsaaBlauINnUoKS3914lGt197zaKtF8yeJQC5eDd+h3gCPlMG7hvbQZWY2wOQNxxr1iO0rpf9d2ZqzbrIQ1tsHerCKH5/HmBJqGF0ix0dY49jpeGePgyeZ68PGlUyHJjd2csDRvCo+gkFbeoaAnJnamRR8IkwV8M/1evUF7nhIphPRpCk5NO4J37EuXtxqj5u8R+QnBnjQoxZm82WrarPJfeZmG5BjYB5bVjrihQi4aZ/IVIIk+FjjvFEIUcESl/y9dyrxRYzxVaJqTzM/aHzZgTe0VZVeDzYxmL8E5EXIT3JiWWa/q2vG36T44GDmq0kiaD1P7oYM9r3N2QAAfP9Nv9jhVGaDED1Se8DccS3A03E5XUNo/HKhyoQ403oob5K4Z/LY9JUZbgeqGKi7ueDu3Up5/EZEBbBGCvV2QfICp8RH3otR+5r7lJztHcqkX0fKpZiem4SOuSId3NbB6D+3V+wJlAVEbjjzhazduQkfSrUxvLDn+RrBleJeHXOMn7GcBhxG05VaVXD2UyfGqpIUaxBWdt8OwOLGq3XlJPO4l2/km5p3yyAgBvo1lL74lmwH3dvYnDfjd3mVZjzWrMvTaq1WgrdZ+EkgaKDzMPQV5xuPJe0IGFBdZdDmPJo1VIqHREO4LurzBh0tWz6QDL+mguAqUAFIPXXDOLZv/+s4Wjqn+pIJVXTG9uhiATyNeYRYcnH/TOsmoD73S7UqkVjAV9DjdruG6KFVDQtUSkz7nWzCx3M+RZqqwngbneQpDK6oCyoB3Mw59IueogHsVmtQDlY4kbPiY+1opiH4D9+qEBsF+MLTIwuk93zGEu76A=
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
- [Medium] mm: migrate_pages_batch() guesses deferred TLB flush via
  flush_deferred
--

commit 15115ab4349d82d585db7d6e31ded84d79bfe478
Author: Zhiteng Qiu <qiuzhiteng@hygon.cn>

mm/migrate: don't batch the TLB flush when there is nothing to batch

This commit lets migrate_pages_batch() omit TTU_BATCH_FLUSH during
asynchronous migration when no deferred flush is tracked, only a single
small folio remains, and the folio is not mapped shared.

Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org

> diff --git a/mm/migrate.c b/mm/migrate.c
> index 96b66a272379f..731d661108f19 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c

[ ... ]

> @@ -2020,7 +2050,17 @@ static int migrate_pages_batch(struct list_head *f=
rom,
> =20
>  			cond_resched_tasks_rcu_qs();
> =20
> -			rc =3D migrate_folio_unmap(folio, dst, mode, ret_folios);
> +			ttu =3D folio_migrate_ttu_flags(folio, mode,
> +						      &new_folios, flush_deferred);
> +			/*
> +			 * A folio that looks mapped here may leave a flush
> +			 * queued, which the rest of the batch can merge with.
> +			 */
> +			if (ttu =3D=3D TTU_BATCH_FLUSH && folio_mapped(folio))
> +				flush_deferred =3D true;
> +
> +			rc =3D migrate_folio_unmap(folio, dst, mode, ttu,
> +						 ret_folios);

[Severity: Medium]
Can folio_migrate_ttu_flags() check current->tlb_ubc.flush_required
directly instead of guessing with flush_deferred?

Because flush_deferred is set before migrate_folio_unmap() runs, an earlier
folio that bails out on folio_trylock() or writeback still latches it for
the rest of the batch.  A trailing small private folio then still gets
TTU_BATCH_FLUSH and bumps mm->tlb_flush_batched with no queued flush.

Checking folio_mapped() unlocked can also miss a flush if a concurrent
minor fault maps a page-cache folio before migrate_folio_unmap() locks it.
try_to_migrate() then queues a flush while flush_deferred stays false, so a
trailing small private folio flushes immediately before try_to_unmap_flush(=
).

A small try_to_unmap_flush_pending() helper in mm/internal.h reading
current->tlb_ubc.flush_required (returning false without
CONFIG_ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH) would give the exact state
across retry passes and avoid flush_deferred altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203181741.2318=
590-1-qiuzhiteng@hygon.cn?part=3D1

