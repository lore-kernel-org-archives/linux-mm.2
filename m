Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9C76606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 08:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAWQFv4B
Received: by kanga.kvack.org (Postfix)
	id 0E5F36B05B4; Thu, 31 Dec 2026 03:54:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 048EC6B05B5; Thu, 31 Dec 2026 03:54:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7A566B05B6; Thu, 31 Dec 2026 03:54:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BC8F96B05B4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:54:58 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3BD5B140210
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:54:58 +0000 (UTC)
X-FDA: 85603668276.16.0D335FC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8F7C0C0005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:54:56 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aAWQFv4B;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798707296;
	b=5Fzc7GMAkAaVxDcfvPluJkpY8XyfjVwVZAEiWH03UXaZL15EuUbTae64CAsCdKuhSvik+g
	WkYSdXLOtezG4nWJocTpwRE9SZxUFQiPJOOA1z7cBbJJg/+UbVUgLV4HRkMtq7HtnjdgEn
	5d9x2qXcoCGDQWxvN7DiI51g+TbGTHs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798707296;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h/swk0zI6jofXeU/I5eFdTbYkiG93ljXK1w9o1VISzs=;
	b=wQy2A7XZlyJa7unPlKEat7p2oC+gZoWwtztIYjsUqxAZY5wIRZFv5wqvxaNE2ZkbXG4r0G
	qk1urd2G+CMi4kQo1xqnocCnqK9r5owJ9NLz2KNHs/Ziv0mvoyomhrDjRJcZl8k0C9r63b
	VdqfQpCGKkhR5W5eck/YUqVcF0d6h7M=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aAWQFv4B;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5FCD60DDF;
	Thu, 31 Dec 2026 08:54:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CC881F000DB;
	Thu, 31 Dec 2026 08:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707295;
	bh=h/swk0zI6jofXeU/I5eFdTbYkiG93ljXK1w9o1VISzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aAWQFv4BgM+X+xOP2h2Etwji7Hxj9dmTgjUwOXtbJB54/+VvzALLZdydwlxjST9J8
	 5S8A3xe+kWR5HmcDTxLAy/4vUyxy0MWvdytm+XDBH8lYDH3E+Gz/hDHNGIKKOxiEf6
	 dsrswfr2f+NKpl1zaP0Z+yoGAMore/7EZuirRb0gTVYeq9oPTl7Q3tAKLWysOSjHeJ
	 fGPJhZpU7dMLPv8JiWTGm58lqqji4510E1aDy6yUho06sibmyyyqs0+gRzGWeTQlNf
	 jd+OWrgiI9PBLGM9lxDpbYVrd6VdnOy1wWeP2FDL4SvLE3HUhEvcp2KhP/+CJpByRI
	 cKdV4oUEWH9Pg==
Message-ID: <sashiko-outbox-293763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/ksm: use u64 for CPU time accounting in
 scan_time_advisor()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Xu
 Xin" <xu.xin@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Stefan
 Roesch" <shr@devkernel.io>, linux-mm@kvack.org
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <20261230085430.101682-1-hui.zhu@linux.dev>
References: <20261230085430.101682-1-hui.zhu@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 08:54:54 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8F7C0C0005
X-Stat-Signature: aq3gc4bfj4fk7zz81ojbfc169ppens9g
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798707296-192760
X-HE-Meta: U2FsdGVkX19ntVn4BWxoqgUCSEZ1f3WZ/dQ+KGjhsh2q37Syf/FZ3pNQYZgF84hgRmK69miCvrKJipN6q6kxBzw6Hg73TDtP/n0CUfDXupE4UOIGpvO+ANgzdiAvdvvj8IkPbsz4qInKE0WHJEXURLWZMWHP2KJF7hms2GBidrZuGzrUzeFr7iEiaWKGD7oTJ+jP9dSavjcRA65d9luy22oQE9XS8m7oUWKn/wQkJ4dhB6ph99cdxat0UaJSf2LqBf9iYnUdCkl4xhJKYoSZ64JzI9GJ9CapyBNdSP9VKXN4U8qkMS+a5TCsRpXOc02gOkAZzTfrKSe+uR5/3vdP41lfSbtW9xgshqwiSHI2Jo6ADw734LAKFbZezw/vMP3pZ7HE2qhQTrB9MYNtmctafPRLzSZcGzc1FpwP3MU7ehlJsY8sk07TMKVXi9pnNc/iykPokeR6aTETjiv6PVeO7jbVEe2B8jY7uH8y/KsL+sexfRd+gxiMQ6Otgtqepui/ioTRGOY6mNraWauv2DwS6KSaDmLAIdOqci2KRGoiboE+VSWzSD8VYbpa6dMepbh/dX5TFqkqJ2wYD0cCOQylGJ5GXZGGCOtrvNye8Y/oz+whIrizrY9n/hQSgRgmf/ZIwV0+rrYSw4vHcKPLqRdSoxlK5z7PBZwH0mo+g9HMCXreVSOTnAS+gmUda2GmWuleIpAKf7zXIntdihIcfASVs0LNQ8w8e7EuCn3iMxk/LY/AJQ9lRdDoSJj+n3+6JpBaCRTCYiHlETddplJy+wBzLwR6rTKnQ3/pHDNw4Ppcf5OmjAdNWy3T0YniNzeEK1uT/DjgI2eVZJTUECuIGsYCv+AFpDaLRGHiC8gUVs/iUllMZHoVX/fHIB6CUJzqibywLAgkHljYOEgU/8CVvHv/vj6tpOfUeqmh87Ei8aesb6kEUlHIsPGdbhbdiLduK6gh6QzcrwbNW3ziiio19d8
 yOLs79ah
 usJvfusGcFRc5It4SOYnjgvfQBeIaXMalmruys4GETADd15EbUiJ2+cRZtJ7w7G6nR18PZwXiDfHKFmLiw2qjupQG7cKJsBm+guD5OR1yeYhfRonJNZ/J3sBSbb1kWftw4uGbAbYOxSXuIh7JBSTKnQ28Kh1JysNJk11pTpaMBy/9LRlQryb8MgZfDnkjUbCaPbf4E8K2YlPfSsJwTum4rRcp0GK4aI+SJcM/kB4xR9cK0kQXLu0pjgp9chSQ8LBmiiL+hYS3BccVus8GoEDg8+KWitrlj0z9tIXyRThmnpP5P7SlweF5C1yi5acwJp3VtWbPzhsAe7qoM+EG5X6hv15z61yznslQ0vK/32OXuvW24m28qA3Hx/ByUikYr83gw7FKqhSsKPRVNf/vmwKhg44PwkTwjO0a/7NC5XMUoLYGYgZS7TgkEHFlUP6Wy9n9cIKoavBqT36nb3F3kz0/C0FYsWp1alfILu/5kBI+1nOOaQAMBTlNuxQl/vuBxArJ06U0kZh4woqcPRQa2RovTleHDoM2Q42oyKVitXk7ZTjqazrmwwyt9ODB7qmYE8yoGq+8nKaJ49o5O5KiWNgU/7eZQ0RfpvruQ91DuZeGUYvIzVJnU0UsB05EC7nImAyo/P1sUVPuizLuZps8LFaetIXQWKrQ0dHF1pqhSXAUn+Afz3VzvxWRw2cHbcYTIq73bjpkqAiarm44sLnob6xjNwFqL/1N3yC1pqbz9YaVddeFIlOgEPVvoOsGHX2erSpoGkFwSR0G+aXICwE+UhQnKab9kWDDNHuBPAZ6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/ksm: raw 64-bit division in scan_time_advisor() breaks
  32-bit linking
- [Low] mm/ksm: commit message misdiagnoses 32-bit wrap failure mode
--

commit 90062937e4648db9e5a3df51b7253ddeb4a85528
Author: Hui Zhu <zhuhui@kylinos.cn>

mm/ksm: use u64 for CPU time accounting in scan_time_advisor()

This commit changes the cpu_time, cpu_time_diff, and cpu_time_diff_ms
local variables in scan_time_advisor() from unsigned long to u64.

> bits, so it wraps every ~4.3s of accumulated ksmd CPU. The diff is
> usually correct (both ends are consistently truncated), but it corrupts
> whenever a wrap boundary falls inside a scan cycle: cpu_time_diff
> balloons, collapsing per_page_cost to 1 and ksm_thread_pages_to_scan to
> KSM_ADVISOR_MIN_CPU (10).

[Severity: Low]
Does this accurately describe the pre-patch 32-bit wrap failure mode?

Because both cpu_time and cpu_time_diff are 32-bit unsigned long on
32-bit platforms (and advisor_ctx.cpu_time is only written from cpu_time
or zeroed), modular 32-bit subtraction across a 2^32 ns wrap still
produces the exact delta when a scan uses less than ~4.3s of CPU.

The actual bug occurs when a single scan cycle consumes at least 2^32 ns
of CPU.  In that case cpu_time_diff wraps downward and under-reports CPU
usage, inflating per_page_cost rather than collapsing the scan rate.

[ ... ]

> diff --git a/mm/ksm.c b/mm/ksm.c
> index 5fd551a6bb07c..adf5611eb9d7a 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -409,9 +409,9 @@ static unsigned long ewma(unsigned long prev, unsigne=
d long curr)
>  static void scan_time_advisor(void)
>  {
>  	unsigned int cpu_percent;
> -	unsigned long cpu_time;
> -	unsigned long cpu_time_diff;
> -	unsigned long cpu_time_diff_ms;
> +	u64 cpu_time;
> +	u64 cpu_time_diff;
> +	u64 cpu_time_diff_ms;
>  	unsigned long pages;
>  	unsigned long per_page_cost;
>  	unsigned long factor;

[Severity: High]
Does changing cpu_time_diff and cpu_time_diff_ms to u64 break 32-bit
builds with undefined references to __udivdi3 or __aeabi_uldivmod?

Later in scan_time_advisor(), both variables are divided with raw '/':

mm/ksm.c:scan_time_advisor() {
    ...
	cpu_time_diff_ms =3D cpu_time_diff / 1000 / 1000;

	cpu_percent =3D (cpu_time_diff_ms * 100) / (scan_time * 1000);
    ...
}

On 32-bit builds with CONFIG_KSM=3Dy, dividing a u64 by a runtime divisor
emits a libgcc 64-bit division helper that is absent from vmlinux,
breaking the link on the 32-bit platforms this patch targets.

Using math64 helpers such as div_u64(cpu_time_diff, NSEC_PER_MSEC) and
div64_u64(cpu_time_diff_ms * 100, (u64)scan_time * 1000) would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230085430.1016=
82-1-hui.zhu@linux.dev?part=3D1

