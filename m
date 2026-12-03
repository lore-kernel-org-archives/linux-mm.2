Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63790606A68D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=MZRCUidf
Received: by kanga.kvack.org (Postfix)
	id 520686B05B4; Thu,  3 Dec 2026 14:22:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F7F46B05B7; Thu,  3 Dec 2026 14:22:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40EA06B05B8; Thu,  3 Dec 2026 14:22:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 194AB6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:22:20 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A682D120111
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:22:19 +0000 (UTC)
X-FDA: 85503642798.19.41993C4
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf25.hostedemail.com (Postfix) with ESMTP id F2925A000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:22:17 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="MZRCUi d";
	spf=pass (imf25.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796325738;
	b=L/8YofmqXvHK44keLTJa2kjGnV0Bm3MIcZMQ4Uz9rU2tk7BqhfMroMt91E8TXPG3lJKut9
	yKqsJpcqRoxoEC+RdxmcoEA+nFHqnhjHzGYhjYeuPtXeOtrrQWWgRGaZHCzG8bGiezuMYk
	CYWqiT767P24coGmN3RkspCDQXxKKlE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796325738;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=seXGPrSvBGwkN74azeoe8RhxIhrfqVDFerX6yFm2eJQ=;
	b=Fv3uzaHEXUAajgyiWnJB5UUYUYbCVjfmt+Uu+duSLC/0m1TDfJdeuF6iBo6djuM0N4TxkF
	K18mw59U1h+sallWIKoAoU9MrHT63fEqx/0Aqbz/FvyjTAYX4cpd3XEUFVR7oT81tnyr5f
	7Lfcge6+F1PS5DdjQufCSLi8w+v10FE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="MZRCUi d";
	spf=pass (imf25.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=seXGPrSvBGwkN74azeoe8RhxIhrfqVDFerX6yFm2eJQ=; b=MZRCUi
	dfowAEwmYu7Y3pbfDLTS3oWxbQzthVcgIOrMra2IyRFlXjYgczzebWwt4ipyqY7fZzOo7Dipg+3NK
	5rtnO7JjA/dA5oh/x/DjhuNqWA7dnlCcOerXp5xGV78tS6qe2S1azdEycyHw4rLuFo8jdAzMlnfKY
	U9PWgj1vm+FV1aePXE9iBrfKHWghG08tmaXcgwbSynfagic9G3XkYglSRRgDPfUbNtx5xvj8n3BSy
	bJ+l55rK+pcYm3nLpE9+z+LvmMogCaVgMs6Aigw2+k46MfY/ToP/d94mDZ+TfvnCB05blP60BK7Qk
	o/6yWjz85jAXsW4V+C4pe/dfpQVA==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZCNO-00000002Ii3-0YJ0;
	Thu, 03 Dec 2026 19:21:54 +0000
Message-ID: <39fe0404c231f984a87af2608183bb2be53afdcc.camel@surriel.com>
Subject: Re: [PATCH RFC v2 09/54] x86/mm/pat: separate CPA request flags
 from internal state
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
Date: Thu, 03 Dec 2026 14:21:53 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-9-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-9-723f1e33c3d8@kernel.org>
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
X-Stat-Signature: 6uzc1atuwxxtnj4mrb14zdffp1qf76mp
X-Rspamd-Queue-Id: F2925A000A
X-Rspam-User:
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796325737-847606
X-HE-Meta: U2FsdGVkX18MMbA+bZQRRCfxSwaunMHYEFicJtG3dZGopvbIIN9To4O5/6/Y+9oRhtlknxRgeYrM217RX0uB4MG+gUFMYJGhr2wtytrRAfO8FSWVc/2DE74c3vp0neC9aK8gav2xFZrfiSv8a9pQCbIefLEeiaWsX/i7KUzlzQ2jyVoUA0RbVhW+5bkIA+kxhMjEtLp+LYknq294C33P29t/1eUTysa2RMr2UzrbvLnaJRh9Gt3TePYtIQkWOyBVDQ1SA1WcC4DgVqAI4U6yTxV1lDA3RS1kn1U2AP6iXmOdURne/ORQNgg0DuFHdIOupo+5c750c92WQ0C5MoRpkohOr4V/rz3Q/cuzEFQYIgBFy6EkZHcZW4e7cve0z4NAEIY3UYv3k1sEq/jqPIKP9vnCmoryE2BAv1h9QB3wHckUNaE04MIRjStHYi526wa/R/yGb0kHsKimCv+VCvUyAvrh5AoVt0JsDimzYppIEntwUygpWGDMgte1NwJQ4iKTR+3r/EmKHqkinA4+WM/6oIvLHwu0YXJD4L3tCw8R0bZBy+4mfnc5wF1p3UOixeP0IBY9O69qvqovgT65Bv46C3uA1MFEXRDjSf2TLOySC9sdpJBjWq8e/H2NkdxlXDlXaLZvRnXI9Fg2HZEcQBJi1QMQTyLGn++bLebjDpEoKce7up+a7KleL+vp0OPP6yunbosDCfUgSGKcroE0WFufl1EBPvc4YVXqOCYu2jfTWvm0T6GqFxWM1jfAa2jAKJyPjbanOVNrGDyBrxf/ViaS4lk1yM+NPRDYZBWhRZZt794DliaIF7gtEQeFQdhd71Ib1dTFrTpwbTthK7uTAcr6fZ3LTDUEyNGi+Zxbx1vLRivCKfM4O+1SpuA6XA0May/Fq6cPPxZbz1Fs3Skvh5Vmimrdv90cjVUAHrGFVSBoN1xmvTOxwHL1WiBdQMfHBLGJ+f5TZ3gydV4VBFt2Mb1
 ++TOmC3C
 iZZsqT7A70KsUiVU+obB8pJ3Hhw0utm0zTWrtaGfi5SQRKiLiUvAGq2TeuA/7OF0k+nHkqiMKaem7D47zI16C1j904oU8sWOOD8nAmDB/wSNt0a063J2ig4CZFa3zIBBrzj1/y/bc5oQjuuh+DMN7V+kWEpCpLREjSDOGEw1GXc+Ryh20HvN6d8c6q2xcWOd3K/OMmElsvicSKQjt06P7C3C+9epfntHsDQUjlQhhLtZu89o+b5rKxm6AnHsAepTcECcd8VRJFAwxWURoAffGGNbDXrSlfCW1CuLShvLRq4PvevGdqR2s0D1XM5gP7chCqMQwqeZNlcsyM3vGl1RFItI0L0UeFrBx72+9XCTOyg7xF59exRNnZL9zAjqLSECSSEKqL4ARPsFgOGNnjHptBYfLNsg3clELB2dUMCrtfC4wWqahKr9/Uexd4NhaQHUZb0YpH+0OVUaRxXEVhyg2BYaa4D4OUjEOJdHhmE0TaAdGLhabHo1v2H6ui6+PtV+IZ39ZYz3BWxO0X/9EIv/s/fTsc9otV9xl0oS7Z+s/fgBQYmhqX+ez/HLHqYHVbrP3mmWzjPhpmqmQeXs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> struct cpa_data has a mixture of flags stored in the flags field and
> in
> several bitfields, such as .force_split and .force_flush_all.
>=20
> The use of plain flags and bitfields for caller-requested behaviour
> and
> internal state management is inconsistent: .force_split is a caller
> request, while the other bitfields are managed internally by CPA
> functions.
>=20
> The same is true for CPA_ flags: CPA_FLUSHTLB is set internally when
> a TLB
> flush is required, while the other flags express the desired
> behaviour.
>=20
> Keep caller requests in cpa_data.flags and move internal bookkeeping
> to
> cpa_data.state. Replace the bitfields with CPA_ flags.
>=20
They could probably be a smaller data type and get
packed into the same unsigned long, but for cpa_data
it really doesn't matter, so ...

> No functional change intended.
>=20
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>=20
Reviewed-by: Rik van Riel <riel@surriel.com>


--=20
All Rights Reversed.

