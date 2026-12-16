Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA2AA606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlUuihJF
Received: by kanga.kvack.org (Postfix)
	id E2DD26B05B3; Wed, 16 Dec 2026 03:59:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCFA16B05B6; Wed, 16 Dec 2026 03:59:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCD056B05B7; Wed, 16 Dec 2026 03:59:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ADE5F6B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:59:42 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 47A7C80993
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:59:42 +0000 (UTC)
X-FDA: 85549248204.24.95C6856
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8A48040003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:59:40 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WlUuihJF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797411580;
	b=DJYAOm+uOdA4USb1nc71OU94pG6NHFKeX0VxvV5uMdT28AcWKW02+RfaLJlpf0HrRbRwho
	ZKMUIO8VV5q2+orVbXNLzj/L8ZmiqYQtbR+2N/FrRM44xYj+m1c74NhzPqFbKjVVobA6ps
	iUD0J9QvuS1kSd9jwEfp3UzKSf15w6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797411580;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1SHprsThSQD2r2+8/B7TcS6t01ZK9puCNT4ruWXq0UE=;
	b=hCoFv2t/Tc4Xz/+V/rU/m2xTAJ17jC5HY7p+LAZEiTyajAwVnA4300L7uD2M0T1WwXyrvj
	EoWzkQeRmvuP72Gs+jAL2jwILwM8yDlxDQG9FHf+pBysE8QOBRVQ9cIp3tPkA0jost1Mr2
	5P1bw6g9Pyq7LAg/Gkb8zsXKaDDZ8oc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WlUuihJF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9D8342A04;
	Wed, 16 Dec 2026 08:59:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38A921F01567;
	Wed, 16 Dec 2026 08:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411549;
	bh=1SHprsThSQD2r2+8/B7TcS6t01ZK9puCNT4ruWXq0UE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WlUuihJFpOGlvhEMvkiGuGgUkYgMFuRtnyTUKjv6yPEavL5nyP+KgwMz1GT7UgkXg
	 ejJiuILIStMIsniO++z9uDQQ//B92IwQKMYxUFTmEMVigYYgir6hv07EthwWJrhkSw
	 Zah6mHmwEqOpmo2d44GkaG1k0OS/SXOPkKGgIRE9bz3anhC++LgEXP7SstEPeysV/H
	 jNPWeMkx88uilELwHH69pTvM1cUJBwNfzfyQgQsEogRVkv2nxDWktInaE4e3j1R09n
	 R//0fTM/Uoc54guJswoH9iXhxnuy1yjl79kSOPgBScK9AbRRotwCt1uKDp16RTxz6o
	 xgdvr9V3SDhuw==
Message-ID: <sashiko-outbox-272601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/mm: page-types: scan each file to its end by
 default
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xavier Xia" <xavier.qyxia@gmail.com>, akpm@linux-foundation.org
Cc: linux-mm@kvack.org, david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, nao.horiguchi@gmail.com
In-Reply-To: <20261215085600.3519070-1-xavier.qyxia@gmail.com>
References: <20261215085600.3519070-1-xavier.qyxia@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:59:08 +0000
X-Stat-Signature: ghmyxmonzjfeyj8gsj1grx4rkteh4htu
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8A48040003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797411580-9679
X-HE-Meta: U2FsdGVkX185POSgpm8dQi3QbiMZIfmL3hkp3oU+DcriwQjyhryyrbGGNJk0XOP17m+N0HyIF30Ro5rekXn4UPa+VQ+CVXhnvCLMGWeEabMm3gFOzBOyYZ5b76ltv011iC1cEWeidiuflqMsA2aXpj8Oqiyv1dvQ/Sk/RGu1obQl5G0xPGCpJ2MMtSILkEzVzPb5XagmICeioPxQzgHNBkZdv5SovGsPufSAWBV3VzEeKGhtSQi8PPIMg6LQ05G373Q0kykMVQtk9XnVq1Zo0RJwKKhwIhoGxse0XsSmSRK6yABkZe/LSKoNVkpIds3riRMSznmC9wx7KRpNviCdeqPwnCTwOFsyZK5R/OB2QG9szm8vJuBXFW7K8G8Of0K4WPUSnmiB6uV0KtAJN6FyVoQzmLH5/CXhWILLtijh7g46yBOUS13m/Z3R1zFFWuNNoLeQ63CNgXlaekINy7E9zcvUfNTSyX9BRKBmTrtseqxqEQdBl1YykX1Jv4rHm5WiQLKhy0QdH5o+N0cpXX8aneUzSgcoyaEBBBgKSaXN20I033RmOpRPnb/tpXIa1zxeiYlUrYgKDUW1UBQmhJ/0qltEDUbxY7QG2heyGX1AWPf16cXpmCCq2qot475jZbfOzPi0RhRJMiHH3BgoIfmmyhinTagMO/rNrVtGKDGCQpWQaPWbljK/OHoDMJ5u1nybRkhJIOIcQEZ6jOdXRLLdppOVHMxryOiTN9GdzmNWQr2AaW94e0PbF8BFJJFH5JsDCCv9zfUTfuaD2EPzpwqVLzQU2PrGI0ZjfKlA47e2WR6HtLKdXTQGwI3ev1tUK7C+dsNS4ujSLMIQ7ULYOIYNAXPxkKOALXWxU+mcp9VpVEAl1Zz5C/4HjtIJyzfBlldvXaSe5SlcDWMANrjSLsKRkHXXRT9ikqwWquwfh0Pw7te9RamkFyM0sQKp4BcVuRJRC1pN9wfgVanRM8sC6Cb
 WbLFaxuE
 /yHk+wp6bqxA/PUWzpMddVpMu3/4ISCHFVZE3btFT+Zq4QfKcRTVC20X3p47kyICqJZcWUWJcg9EvnuKfQjdn9qDXf21i/99EiLoTw/wAwr932opZD1cFolWriQkNZPq5vV1zPuzNZnY5lSWW4KB3IWJDvA1eKBO5fLzllGx7gGcNKgI69kyQ0b7VX5HI8Kc0krfph52pcAKBoNm8CGT7pdJvIL4PIHEuIOV52IaQ6ldO2/7bgoK/8WCvwvjJKogfDOgi6Q+DVqetkmV/DRr/Mt5f2FDYVLmz8uW38UPdd9kwSYKKg0/qKWKELjFiC44OglhCjTMbsmQMUE2tcJJbYgyFzS/jNdnnblrS4iTzOMI4xplUB8ujuTQRGM45KzyFKrlVCnuBM0c2ETDX6ZB4X71BfWoLdQk2KoDf0AdS9/QZ7N4z3Mphpt0IrRdrpeqBlbwrHCmtgQnOjdyK7VoS+EmNcxRyp2mxMKlu+6uxr8Sm2SUmUovvPA3crfpi4BcoZHl5+Xgsp5sBGNpoRjjZXctK1ZltYYOx13gfacjhEaYgLGmtEOxqSrOwzJLOpb8afrsrpJLRLdge/k4wxLg2/mTcxqwCc02plwojHYREeo5dFmHpDgnn0Zg2iqRVDbJ++JxcdgpZgkOhx3glmh0xJySVcZy+iz/Dn6BPrXpnVe5XNtqti3TgCPG+E51CM8+XEfa4MdHQFeS/LRJdCgSoadruNr3rSrfWXbxSNvXTpEmEus/Qbi9S179sRivRbba3UvYPVP89WIInc/W8kR215EpsQQjfj1heJ6lj6L9xIUOBl76sWsk8bcKXao/M0nfytW47J/8sLyNfU7wRxHnZAWCgew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tools/mm: ssize_t len overflow and sign-extension in
  walk_file_range()
- [Low] tools/mm: 32-bit truncation of file page offset in add_page()
  call
--

commit 630e909df7771e72ea9d082bf4b4b9f16729ac46
Author: Xavier Xia <xavier.qyxia@gmail.com>

tools/mm: page-types: scan each file to its end by default

This commit passes each file's byte size directly to walk_file_range() when
no -a range is specified, instead of storing the first file's rounded-down
size in the global range list.  It also widens walk_file_range() offsets to
uint64_t and caps nr_pages before converting it to unsigned long.

> diff --git a/tools/mm/page-types.c b/tools/mm/page-types.c
> index 1695a7b42169f..c5f87cd1d4cf8 100644
> --- a/tools/mm/page-types.c
> +++ b/tools/mm/page-types.c
> @@ -977,7 +977,7 @@ static struct sigaction sigbus_action =3D {
>  };
> =20
>  static void walk_file_range(const char *name, int fd,
> -			    unsigned long off, unsigned long end)
> +			    uint64_t off, uint64_t end)
>  {
>  	uint8_t vec[PAGEMAP_BATCH];
>  	uint64_t buf[PAGEMAP_BATCH], flags;

[Severity: Low]
Can widening off to uint64_t silently truncate the file page offset passed =
to
add_page() on 32-bit builds?

walk_file_range() calls add_page(off / page_size + i, ...), which takes an
unsigned long voffset.  For a 32-bit binary on a 64-bit kernel with 4 KiB
pages scanning a file >=3D 16 TiB, the offset wraps, printing wrong foffset
values under -l/-L and risking false coalescing in show_page_range().

> @@ -989,9 +989,8 @@ static void walk_file_range(const char *name, int fd,
>  	int first =3D 1;
> =20
>  	for (; off < end; off +=3D len) {
> -		nr_pages =3D (end - off + page_size - 1) / page_size;
> -		if (nr_pages > PAGEMAP_BATCH)
> -			nr_pages =3D PAGEMAP_BATCH;
> +		nr_pages =3D min_t(uint64_t, (end - off + page_size - 1) / page_size,
> +				 PAGEMAP_BATCH);
>  		len =3D nr_pages * page_size;
> =20
>  		ptr =3D mmap(NULL, len, PROT_READ, MAP_SHARED, fd, off);

[Severity: Medium]
Can len overflow and sign-extend in off +=3D len on 32-bit builds with 32 K=
iB
or 64 KiB pages?

len is a signed ssize_t and PAGEMAP_BATCH is 65536, so scanning a file >=3D=
 2
GiB makes nr_pages * page_size negative on 32-bit builds.  Because off is n=
ow
uint64_t, off +=3D len sign-extends that negative value to 64 bits, either
wrapping past end to silently truncate the scan or stepping backwards forev=
er.

With 64 KiB pages on a file >=3D 4 GiB, nr_pages * page_size overflows 32-b=
it
unsigned long to 0, making mmap() fail with EINVAL and abort.  Using size_t
for len and capping nr_pages to a safe byte window avoids both overflows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215085600.3519=
070-1-xavier.qyxia@gmail.com?part=3D1

