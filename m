Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A5F4606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=BDw8C9Yt
Received: by kanga.kvack.org (Postfix)
	id 4D9C86B05B2; Tue,  8 Dec 2026 00:21:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 489F66B05B3; Tue,  8 Dec 2026 00:21:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 37C2C6B05B4; Tue,  8 Dec 2026 00:21:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 191FC6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:21:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A4A371A076E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:21:36 +0000 (UTC)
X-FDA: 85519668192.27.6607263
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf11.hostedemail.com (Postfix) with ESMTP id C343940008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:21:34 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="BDw8C9 Y";
	spf=pass (imf11.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796707295;
	b=GXM471yWiZQD7PK+hKb1JrW/3Mts+Cz9V2/tAfSP5fWlP2S/86mSk2TWOMkk+X2+8X5jAE
	tS7qzO0ZwLGBB1XeshQXCJdR0x++VqWCkCH+82f3VcokNx36cK69iJC9qpL8XyagLU11od
	GWSghhsf9diPVeMPiqg+tmM43dkVFfg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796707295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ML/RjllAy0Stsab+YpniIYEo0gOIdpz/fLbyNl2WVIs=;
	b=4BUqn2EX0tad261SXf40H6kI1VL0qkLKlx6X4wTxcGFy4abP8bAvmrxnIUxPXgLaQqbmgT
	Mr/SRFJeJWr8Ul9Vti2cDLJAPtXQb7dS8lYNTHT6UjdgYE+WKXjyZFgR7GJV4vkWgGH6UT
	+979SemjjPBtnwCFcorWqDwiGG1yo8M=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="BDw8C9 Y";
	spf=pass (imf11.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=ML/RjllAy0Stsab+YpniIYEo0gOIdpz/fLbyNl2WVIs=; b=BDw8C9
	YtBKZ+/923O10q/YaJ3dGFxIHF2xg1j+fUTann+xp4d042syWNBCzzT34y/XyP8+zgAmIfY958NNV
	S1oGv7KWaDJZKYNdsnvLxP4twhyeDemNKd3wQ9UdG5G/omOaDzDLCpETOJd7sAI+H6v2ZtaeJMZNT
	WjE1uad44ie2wcNLijPeDJz8IYG/VpoSSe9QzFMjVFNjIkdTWXY5FCC6oPgjPIn3fYiJKKP99qAAp
	DFv/GQdFrLKEfbh9bglpk1PYF2/zsai+Pd2wPkb3VYPhXXBrpsDSWVI+rMKfJ8RV0Xudm36EV+ZVS
	rSVi66xLvruVtbaJ37mtQW9N5efw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xandX-00000003GRT-32F8;
	Tue, 08 Dec 2026 05:21:11 +0000
Message-ID: <23dbfa903f133a435079f09f213644486dd7678c.camel@surriel.com>
Subject: Re: [PATCH 0/4] mm: page_alloc: compaction_capture() fixes
From: Rik van Riel <riel@surriel.com>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>, Vlastimil Babka	
 <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan
 <ziy@nvidia.com>,  Dev Jain <dev.jain@arm.com>, Qi Wu
 <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan	
 <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Brendan Jackman	
 <brendan.jackman@linux.dev>, Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,  Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Date: Tue, 08 Dec 2026 00:21:11 -0500
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C343940008
X-Stat-Signature: newgex1i5rt6pwzi4cfsoxpebmzz946s
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796707294-425301
X-HE-Meta: U2FsdGVkX1+rP4RNjsTAcrhfHZFq0Sxz9rYK0yORiM5UNMAkK2HvwtbFQQqWoPAdmrkSIwryTiJ2BGog3y90xR218t0X6WkXglDkhX2Xy5OSn68e+V1Lt8KCqq5XbMsOwZww63zKnH9d6zFqk9dB3zAD+KoTw2NXIR7+zFK22Z9cVB5Z6sjvyKMdNuD6jZtI4vQ0S10H8DoKkvGFpUmXRA6PGnPjPxanleAd5islhNLuUOGJH6uPxuMTOd9OnsbYFIAzXcdTDKMAxSCCjtzyW6CHCMyr/H56T0mDEQbMi8/m4yubzAwd3JZUz5DV1K1C7rdeqKQFAN8ZQ8Lp4kM/4VMFxZGOIa+bD3fjlFJKjJb36G1LTOI1kYJfOHddBDFkbTWNsBHR1tdceKmm/I6/o9Zx5ODFXKGZULSYSPOb8qkIb/hsXt9cNEm1icGCE+WJOf9sYLIOEbc7UWUzfyrwxCSJZYXpO/8Q8VdU5B+fu70dcsooh50ZnsMGW12d63dOv2xEGQ5K0aILG9LqHZHyQ8kZF8UNlktL6H1Tk5/jhAMglJMFjh9pGsd7m6o30kUX/n57KITWh4ok0i+hPvgbHa6qclgIFXVqR9N8HjiycU7YDwzftJhDUlPBKLH0Euy6m1p5qF47bYsw9j+AKht8524kVweOFfkMBIGRwZRi2lZtXxmrH7uwrY3DlMhBYqjCId3woTWVUUWdpjbYp2GT48+doQS7ud90c6OFyhlY8LpyrrjCHwkre5IymZuTWOVHfd0/40YuRVoaKbGX0c6pIXCIgo9Gq0WH3C8sUveofy46lj7eYcuWQEU4Fiaw8ZhsyPRxqUhtC12fkapUxkBiG4Hrk1cyWQaNRjFJPG9VUsP1YAusqlioz49aXqrdizCSit3uCFmj71Dt+GLtGGH3UwAa8xk8m+jgBe/w5+0YMc0zFwIU1jRDtZDq2f0Ov6rlRMRelvI/UP9t72KKmHY
 e07DEbhK
 vY0hnkVbdVNkjeRaQQLajDUwHczZ1E57aJYITLae5zJjt2AGhTKI1iNvijBYBl5Hay9dkdWOhjBeh5ffrRBj200bVb/t5VQNqKft2lfcLA0cgG+T491CTluj5glw+7ApkyT1nbmrX/wwOodaEWagV7mchHIoWJ59CsVBXk8Jnjv7VEqVJMzKvM+lujcAcu+YUHUI+O2MkT88W/a6UFuSdY1dZaB4gswP+mM9xy5Qr40802VDFi4SPaTHg0D0i6xMvCelbQTH3n89JbOtdov2+AdRr6oo0/lLV+0HLVFEQc39QRe8bbSFkLyMn9kEHZ5ewQEVSl6INEXP4cYZSA1CsAnUy5ihKm81omORQwhhFBUtkRpsttVp6jKbJV+pJL3bSJ2qkgCfOx6Mq9CUy2aNUpUqGGQsgV1eaUKFMPmhV55WckUTlWWMcDbfGrGLxB4Nrcfjrgi3Msajs7ytE5cg70cXbm0ssp7wG3RTg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 10:24 -0800, Kiryl Shutsemau (Meta) wrote:
>=20
> Rik, patch 4 also covers what your RFC 5/5 [2] does: a non-movable
> request taking a whole movable block.
>=20
There's some fun stuff in that area.

Running a web server benchmark with defrag_mode=3D1, I
see an average 25 unmovable/reclaimable allocations
in movable page blocks, every second!

I know a lot of those are freed pretty quickly, but
over time this just ends up spreading unmovable and
reclaimable memory all over the place.

--=20
All Rights Reversed.

