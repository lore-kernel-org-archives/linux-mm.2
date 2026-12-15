Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00D2A606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmYHSiHy
Received: by kanga.kvack.org (Postfix)
	id 0ADAB6B05B3; Mon, 14 Dec 2026 21:14:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 086BE6B05BC; Mon, 14 Dec 2026 21:14:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E912C6B05BD; Mon, 14 Dec 2026 21:14:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C99A56B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:14:05 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4C4C61202AA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:14:05 +0000 (UTC)
X-FDA: 85544597250.30.447CE3C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id A2F79160008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:14:03 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KmYHSiHy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797300843;
	b=sPSYCTgp9uZe2HTR3OcmRHkdhEqqBywXcjhXYXzd7xrtbS6NctzuNkMyUVbND9Fv+f4K4x
	e3mzktay6p2pKMUvqfGSL/YKbi0ULqe5KZXRxDPb566zi5F1Flan3PF7yEeuCUNQqJ2kiY
	K01SxFqlXU0/o9jYK+zV4EwsVaq6VAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797300843;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U4b5SZleOuV1zmZsU3nJ72ZDU0l5rna8X+PyTMKB+lQ=;
	b=jsS8YHHLm8ymnyyycWMNm7pJlT2tvZIUGlOT9KpuPY1n0zaw7Jtkqo1eEEnR3nOvfO6CvJ
	jg6JmiA6AH4R5rOJMaQ11nkcKji/R33rXLRN9hpvkSMCmYUjNf0ogEOAY5sjSmt9zRU/El
	Rl+QjPnaSW1ROcqRRsoYnzLhzZJdVAc=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KmYHSiHy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7FA81406D8;
	Tue, 15 Dec 2026 02:14:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBFC1F01564;
	Tue, 15 Dec 2026 02:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300842;
	bh=U4b5SZleOuV1zmZsU3nJ72ZDU0l5rna8X+PyTMKB+lQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KmYHSiHy9qfyR/KGrE28koK4AsIgCkeONm0+Fv1LDtd8TwLLkNdqYooBS7Y1B+BaB
	 0k528aeL9OQmewyYJSDOwNhg/d+6IH3Kb6bqSdwIGSWI47m9lwZBGfXREAv3HMasyG
	 ydfTWZGUjrMCDWmKrgPqXJxOU0rbj+LOW9g4Ha8DdzIRKOCD/UnkhxoPc3Ndk4kKQY
	 GhiIHhrhKqkMXDikXEYeR7Bp4rcaNztsG2rqTMonzlNsY56eV8F77BuyDtshs15QbP
	 3dxlwuz6P+ohHU8i311waoXzuXAOQplc5nYlCgUWW7L3xdKMvO5jEhSNrcvLN6COVH
	 RWMaA4J06xbog==
Message-ID: <sashiko-outbox-269815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] mm/early_ioremap: remove unnecessary KERN_WARNING
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWRyaWFuIEh1YW5nIChMZW5vdm8p?= <adrianhuang0701@gmail.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, linux-mm@kvack.org, ahuang12@lenovo.com
In-Reply-To: <20261214021320.315-1-adrianhuang0701@gmail.com>
References: <20261214021320.315-1-adrianhuang0701@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:14:01 +0000
X-Stat-Signature: gnshhetxuu7uskwaexn7q9x3syuahw6c
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A2F79160008
X-Rspamd-Server: rspam07
X-HE-Tag: 1797300843-934605
X-HE-Meta: U2FsdGVkX1/Qx+gv7DNjYwAc0M8Gr6U2FCrOXCN/y19q30sCuMWiVEBVN1TA09ZF5rkN57ouOh8pZYOpRjjJBdICwlTOMBmTvExis/R+uG2SWL5KF5PZ0DzGZX0kGPRsQcjPiYerkcX9KSbgfZSJPPcLZLmVHsBvUcf3tQ+t0FHthMvtE3/kxBEbdkC6xVwBJcjpGvzPwh8bq6SRyaOI6xIzGF1f1vvWB6+oCqfpmK8t5IPQ1iERaBjHfIOUH8hR5OmUwlY3xz/LVenK4q8BMyDBMG+6y/WjJ+zNt/AXEqs8CxPFSlYsmJIyJENlB5pgFMM4SIuAKLv/xNrTwPHxXodFDUjkK15q7PlpyqnXvuOPAim1rJMr15+1YgxM3ZQD1A4uuZ776m7R7s62XZJ/dDwEPYF2VmDXqzhaYm9Mm3ZP9RMhp/3NZTUU/Yv+ixL2O1yTnwLQX2MlSYbzSupy32Ro04QXCH0JZViHm0UQRSfPtCzceumnmICmo+SAw2W8dHu4YcBXnNRX1Tw7w/67jj8UbdKYKgMDi2cgK9254/9SPvdPHNYaUb0wbgE30+KjuG1mgUMlN24tdGgvMQ4CNOD4S9OoMVi1ksNdLCKtq4wgwGESd+o05YRvSFDyWGuD0z9jYyptiIBL1n3IA/HOnyHEBoACUctoctB018sI7BYeFdTnuAXdJUwGAzcJJHa/+f0TZW/ulv/AP/tXJTpS1PMpJ+Qj2I8Wk7CK8h7CpoQZmwK3O3wPWy/y6Z8/viIcnvjyp8AHsZkqJdTsW38pYx7b9ROx49r9ZGu+/EPiDzyej/MOl7XXzZ465Fmn/MRNDybHGSmHVsq5ra3lzXhQrSV4GS8usffBmkeNx1utioNu/NNOrXKJL/jPJ5mcc697LtJ3TePYBGipxTGQ+642RzYpFgFLX8ba0/UvNfDkzulULLFmq0YqIha+aSFI0YBjwpE+x0PACamZclRmG0u
 e7Oa/QUk
 ffw9QEQZXeocoydAf6ysM73bQLMhdesEpcRD9l9xI6IMtmM4/rqOsZCFuGz9tKmewDAZEe8UokxuSmzATX2rcd0dJdJ06PpECc7n+Mb+VJjMZVk9uJ7/hWmCZpoU98Upf2OOQUgRti0O2Q+TTf05g6ngigvJWEtJIIznErgmS7xX9M9/pipJbz9AY0SiuydW7PocQurfKfgBfTCAoYjF7bJQQHKqVDAzsbbJc0PxecQZMWiPeEQ1IIZAzyxkcEE6YAYzswH+aV0x2LqLY/fbCXXPiXpXIiQ6sDxY1N38zfGcvyq855r//bMtPbd5xQxavMoNvacIhnTOAMgKe/vrQGyOX6W1VWJ09BfT/psfiunUyVPQiONgW63FkT4eXkP4q/64y/Coc9njYbapdo7JxoUgJCcBgW5bn0+slNuQ0ArufS6mnRg/Atq9wkhJY1+kKXHBF1x3YzHqVfpjEM0zbAZiNOoeqLnAWSd5tafLZEe94V3h+0j04mhg7lJS+BYWDPODZHhzlNvFxmrwMQZec4TDG1UX/Ry2f5aQ6vyS6PztgonUPv6XKG/ozTChOB8VE8tQlIsCpuBuq9OnqDo+7u+XSCBklyzwCJCe4Kfs8nj5Adqjg4UCg5+mKdUecKV+iRzB3VYaQlKcmC/CX5pvFYYw63MEKJ1PTDL1LetIUqoksr/x1O2fXUStSXguV+kDuL65Jh0Z4LR04UTQeiao5hcV0foUt9UQmS3420vjEWvXUuAhyQux1U6/LrkYjJz4riAVYygNVr14x29ZPUawDRaUbGyIhqjl21IwKnapjBNA2Onz4EKU2GfsVjtiz4HS0CzBIUem8V98CQYHWJoOrJ1uDVBd3gXZFl3eR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: check_early_ioremap_leak() WARN() loses KERN_WARNING log
  level
--

commit c9d9b751ff43478bc7ac322ecb2a5272b5f6429a
Author: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>

mm/early_ioremap: remove unnecessary KERN_WARNING

This patch removes the KERN_WARNING prefix from the WARN() call in
check_early_ioremap_leak().

> diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
> index 6215b90dfef3b..70d63b7a0c18b 100644
> --- a/mm/early_ioremap.c
> +++ b/mm/early_ioremap.c
> @@ -99,7 +99,7 @@ static int __init check_early_ioremap_leak(void)
>  		if (prev_map[i])
>  			count++;
> =20
> -	if (WARN(count, KERN_WARNING
> +	if (WARN(count,
>  		 "Debug warning: early ioremap leak of %d areas detected.\n"
>  		 "please boot with early_ioremap_debug and report the dmesg.\n",
>  		 count))

[Severity: Low]
Does removing KERN_WARNING here drop the warning log level on this message?

WARN() prints its banner with pr_warn(), but passes the caller's format
string directly to vprintk() via __warn_printk(), __warn(), or
__warn_printf() without prepending KERN_WARNING.  Without an explicit
prefix, vprintk_store() falls back to default_message_loglevel.

On kernels built with CONFIG_MESSAGE_LOGLEVEL_DEFAULT higher than 4, the
leak message is emitted below warning priority and can be filtered from
consoles or warning-level log monitors.  If matching unprefixed WARN()
callers is intentional, the commit message should describe that change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021320.315-=
1-adrianhuang0701@gmail.com?part=3D1

