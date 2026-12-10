Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB5FE606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTa3iClb
Received: by kanga.kvack.org (Postfix)
	id B62066B0716; Thu, 10 Dec 2026 01:46:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEBF56B0717; Thu, 10 Dec 2026 01:46:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DA866B0718; Thu, 10 Dec 2026 01:46:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2F1666B0716
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:46:47 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9766B120647
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:46:46 +0000 (UTC)
X-FDA: 85527140412.17.48DCB6D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id E5B6B8000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:46:44 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UTa3iClb;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796885205;
	b=x3OB8Es5R6QW/21lqGcjb9deJHrNEqeWFTF7bh5GEbbAJVN5MI54mzOqbB86WZAf1kV4sU
	zR+TPFl+LLlyidNME5FXQHMJP8Vn97V7bliWT1DpwAgtp2KvXSoKm+hg/snJr8phrH2A2l
	Wx/6zf6qlSxYF+qlZMU2ZdvCWH1D1JA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796885205;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z4CtCSG9ICN5Rc1DL4iWBnxb7vMfVmVORT2WjlKc+Vk=;
	b=mugiK+fa7hel+ty8j+5Gh0cMNHoq/qEAI3zcybJyY0Z0hM/TwRhcJhZ+GwQv9/FkS7lc3B
	EqNPk/OUPBtFZz0Tck1qCjLJRzEfe7APiIaVDhQKp2sAeeXs+I8GsBjHDu4fT/bahG9XmB
	sZ8s7BXm6n0+sNoHsK/Xzk0Ce1HSJSI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UTa3iClb;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF62460E01;
	Thu, 10 Dec 2026 06:46:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAD221F00A04;
	Thu, 10 Dec 2026 06:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885203;
	bh=Z4CtCSG9ICN5Rc1DL4iWBnxb7vMfVmVORT2WjlKc+Vk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTa3iClbXsK1pxTDEPE1KY/A1o0BQSjyXb7Fn1y+uqklYctjytDckDDTpLYqIJs97
	 S1nflxHAJZegifon24waKNt9Xw2NIgr10GmdXzzbPj2wUfsk5HqjBsUrvd7MQUWYL6
	 l/M33P8mAdhQh9IYskXhCqjibSnmPByecww07zr1g84bc4U9K+RfD0PRA5fG3bl1Hi
	 b659MO+sUgoEAS/U0D3ribh20//rSzOVMJnFi5TnMl5vzR9/+NZYjA8hRmCR5SKzy3
	 ChGvaon8+DYItiU5CK7DWJ6k6KqeNj8cNzZxyn0TssvM6n04HUgsq4cOFdqJD4ZKp1
	 drwfPZjzWjZtg==
Message-ID: <sashiko-outbox-260335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 1/5] mm/zsmalloc: remove shrinker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: "Brian Geffon" <bgeffon@google.com>, "Minchan Kim" <minchan@kernel.org>, "Richard
 Chang" <richardycc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Xueyuan
 Chen" <xueyuan.chen@vivo.com>, "Nanzhe Zhao" <nzzhao@126.com>, "Chris
 Wiseman" <chriswiseman@google.com>, linux-mm@kvack.org
In-Reply-To: <20261209064551.1637354-2-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
 <20261209064551.1637354-2-senozhatsky@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:46:42 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E5B6B8000D
X-Rspam-User:
X-Stat-Signature: nfz9cuuqnq9dax9apw5z96ifxdkoontq
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796885204-354701
X-HE-Meta: U2FsdGVkX1/HCRu/LXEH3xgYw56jVcPQLBVwMnWClN+nv3Xi5jp1nFVJTrMLDgcwAxRMH6fk+YbcgxL/Q/y9bxnYnptONBYjR4FrHDAI1lFned8vaCdSGHrL/Af2E43HE7Y4ONg6eU+RYCNjQrczirpngLBwQtd3fOMz0twBKcP1+WOvxJlk/uQqGV8suPfOC2YoJJ3bXPx/1bqkUSpABXZAwXXEJK7t89Gexz2p8xtdJ8OVO7S18JEv9kb39eDMwGH+W+wrqAfx3trnCaF0/FmSEDWhwZmG9YINUzzHuNGVPJ0dZY/1yEEKL3z4c0FFdVnAz8EJkHnntdTDfDazKMXLtbv6LlCWUbYRp/C+0n2U2soP0xgrXaFwLF5l6CO3HF/+hKsbq/nqbe89S8+B4euJBCE8/aVYBc4dqV2s6vHL6gzlbbdWoHO9EZYPwl31cGC7MO92GjhOfeTSSihqesb3NDR5vfsL7p3NtlYl28V7+UxQvr+Uvka44Q9u0ehFrr+U/OhZwB5lQs7G8+5FxcA+moshte+38gaQfCRt3O8ntRBuhgxKvtnlTkHu0yal2NC3DeFNLfxFIJbuTn2JTnTyJtnvsYJ9IMNm5GUI64RHg5Nbtfn1/29i/JwWRBdHLOkr1CTzWB7faOVQDa2Fq+omEB2DHspKrsRecq9vEJpssSGMKwnStqCKEJlta5gZwgrg9e7BMofooO0Ewz4bGLufWMTuJ9Pyy4A5BCTD9jqn8cwr5rTMtKl5sQt0lFOWxkB85Zk18AaFiL+YWNxGJQy7XjvJxXBS6PoA/SmidbC7YZGmeBI9odXBjGgy9PGwncnXFfhq+cW1Y3MIjmedqc+ms7qAz1c6UdMJRgRIQcQETLcurviNaxgkCJx3GonrrlusWeiRRXfh+Y+dzX6F9iEhEv/I4RjXMpho2Vf8lqw0swQLZ0z0+UKRTkGGm0/W0kLG8hbh9SIdTKzsNnk
 Pu+kSDxf
 ACSjfTkoVPL3x6DBGekLwBb+vxrADvuvWiCWZDvadb9NuU2Q32OcUBZy0hdxPPlw3bAP7ao8DDZUmBKY9Fn1LzoW3NgyjWosE8AGQNLo0vFFHkwx+JWwUnm2qJFzmgcMoAPGDjG0O5fANsLWc8wk8qurIDc/wp18mG6dc0R4f+5jZ2aZNVeeSNfPSPKvTC5+UfDWomzL1SeZNteYxEYsCFwubEUg6mrIb+/xHT3PFerhO6e77dF6uC4k7q68EtktO1IJoja3vYcMVdMi2GlhiLMtbkiG9hDFjh0gsDhjQZ62GebYXtswITmOW7WYp5q3iD2O/AbjTvfhKPGT4Qs9a+H3hLtf9DN0/SNn8r0hn2jUVRf52gOwFCpccRbt3ShbTwnVxMBJzA0fJu7YKf6SISSqCexqVprW2yHdZ+yyIgtdr2RAcvwkqJ3NmybdAbFbrHTGD0nJyuimfeSkap71buGAxs77NWl0joAayMgTIDOjDYumr2ip1nBTOiImk2bBLl1UTGfyQ9CHmiQUEc4fEA4SVp15j1CfUiFJnPXjI1t/HKXg3O7v8iy8XwSS54WwGzK7E9wWgLkKzUuPttxUBX0NkHebg3dXr87QIs48EECKUYSBHYXHuYdrWJM70xihN5X4CG2cK9e1RdOMuVTuZv9QxspHrjpLuykg6b0B/F9LfCV+OG6ntNBV4aWjx6UjsBGP0AnUWHDou9F1SF60keU28kDJzV0BDIKOWCKYt09x85AAkyiE3nldiGySOnvPbd4Bzd+AT7YUzdPikMETmmMhJ/QARkrJJpIoX2JHvG71A95PSidJWS3zFOuC8505WHIgKAyDiT3qeXnfxQUcnow0PxrI0CnGXIZGuYIVi+BKeM7BtMD0aJulO3OrI6HHxS3rTvNYBQwTgMRPHOrJxvx7zqB2tREscxIGm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/zsmalloc: false sharing between pages_allocated and
  size_class in zs_pool
--

commit b7489d5d0a40fe40757c359f577a0e89256bd513
Author: Chris Wiseman <chriswiseman@google.com>

mm/zsmalloc: remove shrinker

This commit removes the zsmalloc shrinker used for automatic pool compaction
under memory pressure.  It also drops pool->name and its allocation since t=
he
shrinker was its only remaining reader.

Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index f263bd2b8d468..17ef924f748bd 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c

[ ... ]

> @@ -270,17 +269,12 @@ struct link_free {
>  static struct kmem_cache *zspage_cachep;
> =20
>  struct zs_pool {
> -	const char *name;
> -
>  	struct size_class *size_class[ZS_SIZE_CLASSES];
> =20
>  	atomic_long_t pages_allocated;

[Severity: Medium]
Does removing pool->name introduce cacheline false sharing between
pages_allocated and size_class[]?

On 64-bit 4K-page kernels, ZS_SIZE_CLASSES is 255, so pool->name plus
size_class[255] previously spanned 2048 bytes and placed pages_allocated at
offset 2048 on its own cacheline.  Removing pool->name shifts pages_allocat=
ed
to offset 2040, sharing cacheline 31 with size_class[248..254].

zs_store() and zs_free() atomically update pool->pages_allocated on every
zspage allocation or free across all size classes.  Concurrent lookups of
size_class[248..254], including size_class[254] for all merged huge and
incompressible objects, then suffer cacheline invalidations.

Since both 2128 and 2112 bytes still allocate from kmalloc-4k, annotating
pages_allocated with ____cacheline_aligned_in_smp restores cacheline isolat=
ion
at no extra slab cost.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209064551.1637=
354-1-senozhatsky@chromium.org?part=3D1

