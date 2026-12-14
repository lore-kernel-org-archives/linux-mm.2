Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03061606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9H1XwUS
Received: by kanga.kvack.org (Postfix)
	id 176696B00EF; Mon, 14 Dec 2026 10:48:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1294F6B05B1; Mon, 14 Dec 2026 10:48:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03DA56B05B2; Mon, 14 Dec 2026 10:48:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CC6A76B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:48:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 88207A03E3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:48:11 +0000 (UTC)
X-FDA: 85543019982.20.8825056
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id D9E2D4000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:48:09 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X9H1XwUS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797263290;
	b=HL+udbW+XNto4fpGpUj9AqIDTrrpkaftt0bUgppd2pp1Zrrvh45HjiBWc7WuwUIYsW/NJG
	mIIxAlVlmy3MPEBYC4fRkm6cI4jDGv4aSxrTCND4mPIc1WtvRZXUhsdrjBT2loyxw8X2Sn
	Z/M1jGHg8IBMHLMb4vuEFi95zZsozSg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797263290;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BCNsfe8yXTNNMVgOx4BDTO9YqqVqrEwslfruaX1sd/I=;
	b=fUBEs/fW3xN2EHTCVwz9mqTiVpvV29NsiWLxVtkPGEOhU+0uGNLhqsQxNkq45VK2/P8iIf
	EfDqOWOBo/xn31WMAZeccMLDyNXEST1F6SKobN40pzpTN7lV2EtMPm82wN5EJk5kSHLqfE
	kL/askh45OLBVV1SwqqZh1MsCSuFhuQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X9H1XwUS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6B4D860F1A;
	Mon, 14 Dec 2026 15:48:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D871F01564;
	Mon, 14 Dec 2026 15:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263289;
	bh=BCNsfe8yXTNNMVgOx4BDTO9YqqVqrEwslfruaX1sd/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X9H1XwUS43YhxNHyoUwmvZovWXzr+/d6yGumnq3znN0LKy00bYS7zizWj2enpvz4y
	 7UnA02OGZvKwJFA82qgx7PXCxjpDvvsHb6zdf2c3a4ptMdHH/HOiyBmUQLCj4UMM6V
	 aXkf21a3Ai3i1ckK4HTu9sWDvdeKMtAu0t3RvH3jRzdDYVC9Uks17RwVNNF3kJOOn0
	 ulXXnS9MGAs9G9HS0H/cH2G/rS3R4uUf2cBhaiPsnUJ2D98Zf1rA8fYhFlvAi0uXcb
	 uhlDHqUrjD/4Ay7EfHeOcSe6mxUbk43A49p9OzfLYJKwGhqiFjB+PU5EdBnVqUYeOT
	 lIruFSUAaIvBw==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v4 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Mon, 14 Dec 2026 07:48:01 -0800
Message-ID: <20261214154801.98979-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214081643.3788770-1-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: afiqk4rqpr9d1aju8cfnqdc58k7ucysk
X-Rspamd-Queue-Id: D9E2D4000E
X-HE-Tag: 1797263289-718429
X-HE-Meta: U2FsdGVkX19hDNcsspn3UB43P5lBLnP+d8E1HbzrDB0FZQhqBVA3g/noOhz4yrHUd/CCAkxIbgxToEG+9lmJzvAePOczLzFTyXlU3O3LofQNLNJDCX85DMMW3oWJJ2ZiXu0kHgwPwCyAGVHndNpVqFW084kireA1Ngn2nnWkJjgkB/RWXG32unb2LkZz6jrNeMb7Jhk/jcaMSq8F3g/egAyvI+UwCR2CCd84QaKfEmsD4L5Ybxpp+FNYZckWBHCeDok7YRq2NZ+s9ahQz1TBV4e3ibd9YhggW4Ytcxfuyj0gec+44ZaN3/2Lygqj6bpYa6sJ7e/H3fc5T9sXjdzow/tkrvPT2LuzoIlrZIUd6bw33x0C1ANH52QesN+CPQykb3FW+18SYZr2X2Ti2Xlb/VA6Xi7VMeVoy7D/UnmmFsrTLtgE2G/qGM0hMNqRUVwtgFjoZa3mU1AVBaM8Ml+qUVIPTTYIqXha/zCLJPklo93cQ/irOOgidfc/JvwsNQOdGbO5G6rG4nManW0RNCPTXqjD9HCjK5VFGdBUi6yXph5B0fhWDocv4kGDfwtMjJPqTTMgC6xR2K/WQCnVAs9bpNTlIH+YFMhUIhEVOizR4lj0K5ct7yljgWBIhRIab4h4GZydIqNrNsApm096LupELL0/DMmZZeSpgr28+k09xgxBH9rc4dSZMccBbmXz/jEEQbfFAKDad/RtodcAueHG2vLzwAWb5lPHZiDU8hszomYG7KlkKUQbVJZn0tJy+gEOb+12NjY2m8ViilWgTytE++serWbur3yaEHuZivn6v3UAf0tp4bcegNK9+3zdoH06dynatnlQP6p32+5MeuJmsBg8Npmo2QhwluGHxBD9nDDpE0BDP4koDTsiu1zz0yVSGfIKQm9VrDfSuISV03VQal69UQ6OPEvxWdjXr3F4OvHodYyLCOYdDPt33S7ZQNdNc1qQFYJ6G19rllg06lt
 wwa+uGnY
 wh1YRObZdL4gFmtyPy+FTDNZuaOKT08aFpyCpIJfBIfiVfvQOPcW6qJ/ORjgPo3NMq6ZjgVVs9qGJ43G/gzPa534wzVB6QKhY02Hoy6gDyQeK2RNOPfWjDYhHeBv+aafmoswiVK3uQo+lDzvEi5EdR0wwIW0hjNBd32lfr5vcbcuQpFopgrRSa0D6BRe1jm8zPn8KomBZMh5uAxKa3INEMov8xvMl/bQRRYkJobv55nT/w0ogQQq5q70T3dLLP+EnbnBY/T4BiQmZ8cGlO2DjnYN3/RtP/UT/r0pZGtcMNeJyu7vvTS+seCowkI9lcqIrWFKi5IMA1VqE4v0P0iymUDOR9Aj4S7kY6EL3DGIvtRn3Fj8RixfGojvspaD82YPvsAP1ENSj5teBeVwafxEF79phQDfPfe/4nNqVUAtII+kgCahecfnrG9+nlyxI0y3EkSN79zJ6QO1pu6vZu0vhWBAYd7JvUnVl2Xrh4Tip4TaqKgWq7c6IYlsAG55PYJJNC+01
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello liujinlong,

On Mon, 14 Dec 2026 16:16:38 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> Several monitoring calculations in mm/damon/core.c multiply values in
> unsigned long, which is 32 bits on 32-bit architectures.  The products
> overflow with the default parameters, producing incorrect results for
> region age tracking, interval auto-tuning, and the weighted averages
> computed when merging regions.
> 
> The five fixes are independent, but address the same class of 32-bit
> overflow.  The divisions use div64_u64() and div64_u64_rem(), which
> 32-bit builds can link, and the intervals score is calculated in the way
> mult_frac() does, so that no intermediate product needs to exceed 64
> bits on both 32-bit and 64-bit builds.
> 
> liujinlong (5):
>   mm/damon/core: fix 32-bit overflow in age conversion
>   mm/damon/core: fix 32-bit overflow in intervals score
>   mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
>   mm/damon/core: fix 32-bit overflow in age weighted average
>   mm/damon/core: fix 32-bit overflow in probe_hits weighted average
> 
>  mm/damon/core.c | 35 +++++++++++++++++++++++------------
>  1 file changed, 23 insertions(+), 12 deletions(-)
> 
> ---
> 
> Changes in v4:
> - Fix the two 64-bit overflows in the intervals score that Sashiko and
>   Aveline Noir reported.  The target access events and the score are
>   calculated in the way mult_frac() does, by splitting the division into
>   the quotient and the remainder, so that neither
>   max_access_events * goal_bp nor access_events * 10000 is calculated.
> - Add the changelogs of all previous revisions.
> 
> Changes in v3:
> - Rebase onto the latest mm-new, as Enze Li and SeongJae Park asked.  The
>   region merge patch now follows the damon_for_each_probe() loop.
> - Split the series into one patch per overflow.
> - Use div64_u64() instead of mul_u64_u64_div_u64(), which can raise a
>   #DE on x86_64, as Sashiko reported.

Thank you for this series.  However, you didn't reply to my comments on v3.
You ignored my reposting sequence suggestion that I replied to v2.  If you do
so again from the next time, I will IGNORE the patch series.

Patches look good to me.  For the series,

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.  I
might make a few minor commit messges if it looks needed.  So, no action from
your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]

