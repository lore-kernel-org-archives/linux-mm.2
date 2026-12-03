Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4589606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=oEePbrHd
Received: by kanga.kvack.org (Postfix)
	id C2C886B05DA; Thu,  3 Dec 2026 12:04:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C03F56B05DB; Thu,  3 Dec 2026 12:04:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B19426B05DC; Thu,  3 Dec 2026 12:04:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 33AE06B05DA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:04:06 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8E48F1A07BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:04:05 +0000 (UTC)
X-FDA: 85503294450.22.E2D5DBE
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf04.hostedemail.com (Postfix) with ESMTP id C854640010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:04:03 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="oEePbr H";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf04.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796317444;
	b=GOKINtUenUg8Kwac73SeKGbSfdot5LFNhyZxTofurbQWFeNhKZi9DhUEhEXOP7TJSq4CBX
	a9OwCM3uZMJ8g51a6/tPbqrNa4oP+1X5NR6Bsrp91WWCQxjmhRS0uooJ8/nET9GO3bEnxg
	akzpXRCQxZ/irEKYrFXpAsH6fQwjUKg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SuMtmgbDBiEWEILj0PRyIaU1kW6epcdaPDwwG7muHv8=;
	b=4rr9QQsppntP4vujjCh+nITC3gYDBdPty9eHLtyH9YG5GftXh08WHCiDLymOGjAtZ6bgz5
	jYvwQnmx4kgX4oWkOKoHYAKdkOFEe7s0qPBuMhpO4Ev0rug9z3TODGqtA5bW/R+zrkhsHq
	p6woaIXW+bwSTwTau7wqSiFc4Z0krtk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="oEePbr H";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf04.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=SuMtmgbDBiEWEILj0PRyIaU1kW6epcdaPDwwG7muHv8=; b=oEePbr
	HdesqTMZiCPUeTTN1VAFQ58rLZ2ucB9zQuZh5/eJgnspi1+9l0XHPpdmIxMp4hY7IX1ri5BRswFL/
	iAgw3R3ofOtmvmbejLzfPJQHuBvWiYWPJpgPVczp0IbMnu0XWI91RAdANpzTdWazWWSjMN1lLA7dl
	0+VndIBWPlslsVOkszcphck7nOB2jFPX1qEEjwlxLUHbrGN9J/plyr4L5kl+nGVpXFKzMFBHDfJJD
	W4M0ZJzJeo1xIUSgz0pQ4FFaXYfxQYiSTR+b7YVZ6zJBROR0YlD19MNFHAl4alN5LWHc0aHDjlepc
	PJCkJ5LZxZpgq5XfYARJbl80BwfQ==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZADg-00000002G5m-1hSZ;
	Thu, 03 Dec 2026 17:03:44 +0000
Message-ID: <6e556f9cf8227ecc7b3243fee6e2975299ba991d.camel@surriel.com>
Subject: Re: [PATCH RFC v2 08/54] x86/mm/pat: fail a split at an unexpected
 level with -EINVAL
From: Rik van Riel <riel@surriel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, linux-mm@kvack.org
Cc: Adrian =?UTF-8?Q?Barna=C5=9B?= <abarnas@google.com>, Alexander Gordeev	
 <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, Andy
 Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav
 Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>, Catalin
 Marinas <catalin.marinas@arm.com>, Dave Hansen	
 <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, Gerald
 Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Huacai Chen	 <chenhuacai@kernel.org>, Ingo Molnar
 <mingo@kernel.org>, Kevin Brodsky	 <kevin.brodsky@arm.com>, "Liam R.
 Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,  Palmer
 Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, Peter
 Zijlstra <peterz@infradead.org>,  Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner	 <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka	 <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Date: Thu, 03 Dec 2026 12:03:44 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-8-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-8-723f1e33c3d8@kernel.org>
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: xes6it3bmyrw7pdosmizxg6sa7p3ne9f
X-Rspam-User:
X-Rspamd-Queue-Id: C854640010
X-HE-Tag: 1796317443-992450
X-HE-Meta: U2FsdGVkX19Ebw871qjXUAdARLrDoTkNyIuoqkW7Spt2LdVDDcSfYedTGMw/5UEO/E1BbijSIcWoP0gyGYlNkD2IWWPbN4McR49JXg5pmAFrwkUzaU3OJua2sPg0fupy8BBXYwrBok9xX81OSQaWv+28x8rl62qLViawXX827Q5hVClUEMJXbW3dDR8oT2C4WhUYut25b/o+USW78rDuIyficcL15/xDyN6khnuVR69K0mYh5YWDcr+/MVy+bwqjjmjGlshHdL4tx8iO+oPzhzMsVODChv/RnKNe+LDRn0n78mhSQqmAC1hCabchhVxpMr0WT/NmYJ8zrpEjzeIBrkqyPrN98MjnCngzjhJs0viKNrIAZg/uEfyWBsU1EHLEFwsBHCxKNZFBMIZGWxWwCjp/sONLNNGKarUsIR94jYLPCj+2RgTYFjV0vnS8aKUEmlG8wOfQJt/Ovk3JUDvojapSN+JZZp32uKp2jsuNtn1Xt7b0GAO8FKGU8Pjq8yP/Sp0sfxfaEqOgKHLRj0eIoXNGzhw4VU9qK6ctTnxApzWHEAsKzOhChczfzmu1Y8FurxDLwJexfYBrfM6vH+ZBF/lqBOjWwFciQH8uhjCy316LAV9Z7di0PUB8qep5dr3AfTCcYO3AuS+wNyf7/O7o6FWd6Wj3EJWB0lZvvlEYIlSHU4tVIrgWCyz1jZv05UnITM/sMwK6MVJ5vJ+XPjrptLDiBFxCIIXniBfTsP+2QePFLDMROANrwlouYvD+U7L58IdFtjeSu6QFxCaENp5CsOiztyevk3ZTe6Q/DFwnFuDMacfi2qViJ5Xdlt1UCsjQlTJMaMnKZ99TuZbD6AP08oSpQwcR0V45Wn8ot8lDIvYsj8udUyaEt9Te8IqMqcI8k4M75qL0oYzDMfJ1RhbtdhGuDZo3ml4mB8Ema+c4FzoTr0S3ulYbSl0xholNZA3UXBDFufgE7uBxKOFl4TK
 AyUmt+O4
 M5YXwWI+SpQknY+gDd/ejLpyewwAE6B52+HiI0A90Fz6wfuZ1J+VMIVDLx0bu78x7xwSJoSunXcwcmxFTb3nqlrie1+Rm9FMI0ZJ7iTQOzBifeh+qkaCkiYWy5dpXi2VYG4bKkdNpViDww6d8jWqNoiH63pgKT2HIGhBF80WiZsv8b640+0S2rUAdNAxlAnj1oo2/Ja5NiFnPkz7o2VZR6JaEDSzWuLw4acKPxDuLT+3E0AjTq+9cPK4i8bsYK8ghCOBsxW6jesT8hzLCcW5nFxbH1bUVZ9sKFEvEE4Qopp+rN3gPkAyr/5zJS19ISxBmpU1cGk4sVJqPACiNqSzZJ4KyZss1VmQI7+aJf7lOft710sQXs54U+gL4Ma3G/4v5e4p9f0WxkFrG5hnUn44/O+SgHKINpJJwINcgi4a6S3Zo4aAJ6JUJCmHp9+zsAWvyxb51GT8LZ9Sv+gZqivqx0FVanv/+ewT8gYLwD+9xTEdccwO4kkvqMQYaumhYlpUioU6KeKoO11RlM3myOkHrcRTCjRAyKlKreV5apTahbql0M18zQ9qV4tzFqS3+mtRD4Y0pk+qS4+7XjNM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> __split_large_page() returns 1 when it encounters an unexpected
> level, or
> when another CPU split the large page first.
>=20
> split_large_page() frees the page table and returns 0 in both cases,
> and
> __change_page_attr() looks the address up and tries again. For an
> unexpected level it tries forever.
>=20
> Getting there would be a bug, because no mappings ever use P4D
> leaves.
> Still, a level CPA cannot split should fail the request rather than
> loop.
>=20
> Return -EINVAL for an unexpected level and pass it up to the caller.
>=20
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>=20
Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

