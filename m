Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 541AB606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=BB9+143C
Received: by kanga.kvack.org (Postfix)
	id 513926B05B1; Thu,  3 Dec 2026 00:40:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4EB646B05B2; Thu,  3 Dec 2026 00:40:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 402196B05B3; Thu,  3 Dec 2026 00:40:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 18E106B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:40:09 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8C6834057B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:40:08 +0000 (UTC)
X-FDA: 85501570896.25.4C3A4F7
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf27.hostedemail.com (Postfix) with ESMTP id B5CD840004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:40:06 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="BB9+14 3";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf27.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796276406;
	b=2333ZaIXU8aqzwghZkTckalS7qxxzitb0xds+rT0iEpvPodEmk0X1rfzy7FaML7etdqTQv
	D0E7S7Y0N0cgznyH/HRgTM9NkoWpMdZXcpSzxi46IjOzwvHjEmyiry6e4UUTh+eN+C8A1z
	JPGd5SgOW+aprCHmLf/zyruHUSXTBwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796276406;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Peau5pSNSO9y38UJOfBmFpoPEfMDOeSdgl93A/8JYB8=;
	b=dmI0R0WdxjQqIO2t2++Q2HT+WEDIWrdadDQn/vOqHaWZK5w4DGFDwzJPmjcW183/oBYRtW
	76inZVLG43dGdmqQIoOihnuxjAnbgGZldouoUDqrrAlclDWjP2jMJnxO1ilW8yKCnzyp2R
	EB5IRgROuXcqBl5B7DKuLI0Z8jyFRPM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="BB9+14 3";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf27.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Peau5pSNSO9y38UJOfBmFpoPEfMDOeSdgl93A/8JYB8=; b=BB9+14
	3C45IdWsvr6GZes93rAR0+rc+fyx7qyKMGRpcdv59YQZ65x1cczrnLxNAG9BOQg214rcNqBF+KRIG
	zALsRWXwIKI0WL12GSsUhjQFf6C3o7j8NW8UZvHxzxoCJzAkFEiuHYtnDemL6nKCXSyraF6tLHanp
	ebh4t9pt+2Y7WA7qICBeo6r98H8pyh8McO+1FCb2sgUj1sqCTWbNH0kNePKQi6eeG0FsQwDZKfFcr
	KEe7mOHi1NrBnYiVf6UwBV1Tt0h/4FWBuWWPJRdXJGSUuJcSFKUNVFXFEGi9k8Fn5XAMyE55vELle
	dKrQrugzUesJAneYvtsuX6pp46wg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYzY2-000000022Jf-40kS;
	Thu, 03 Dec 2026 05:40:02 +0000
Message-ID: <4f31b91cd948c6af321cfafc6d51793585aa665d.camel@surriel.com>
Subject: Re: [PATCH RFC v2 04/54] s390/boot: stop parsing the command line
 at "--"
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
Date: Thu, 03 Dec 2026 00:40:02 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-4-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-4-723f1e33c3d8@kernel.org>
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
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: B5CD840004
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 83me5oq6ijbcmqgmiwupgpiurt4z9tca
X-Rspam-User:
X-HE-Tag: 1796276406-759142
X-HE-Meta: U2FsdGVkX19i9VSQBKUXbwkJWVD53aaBWeasLGKEpBxLXGQuojtdE3IzuvZ9TXmO4Y66ku3clL32NQbA5KhbB2UNSWs0BrDzsdPQvhX3mqx5AqeYiC/Z05cY9f236VDjIJvzd2robFsLIt9rM7TOPJPX2JivHFINNUpjNBqdF5lAmZUX0qkpk3m059s9wnE1gZaahtyjhupmVrUlrlu02iPHIzxiqBdxbbKGNcyc5Wge3qQ6HntSoAttu8466M8X1WLCykXMUyFsRqXsLO/kyYpvPVG0WScYvNG5mjKR0NQCg8z6zUcse9P+MjCTzQTaTlX8fe+1w2BRAD9vTN4vhl5D+MX7AkurxHUYyXcGqW1uSPApLlosepmUam8TINSl0pCJ+c/jYLiOPpWsdwqnaeDtwgyavyfL5My5BTtS52/Q/Uet3/vSd0jpgBzvOxmmss+NC4RMk+ZVxZBrroNPIUA+49iHlHUU56QPl5Hfwn+gGzRIlerCvm1Ap9tI7kwdL4O9Tm0ZUqMFyF0WllRAcNCKacGltUn+uoMBw7a78DJanqdBflwIp33kvqS1Aufp1g61V/9LwAilg629kVFEJnBwvKpkVCpxZ6mriA4BsFh5UqYNFKgpG1Id2mpfNg4CTqpshYuUM3V3qu9btJLnF4FZditaVoTsQ91QD/YL5F7wqeC8xqwrYqj400V/9qe8CNvhbZXs5NdQRgS1d+oS6l4H7yQhnk5Xc66qmIyob7KsuHU396gFABlf/G8pr0f8mcc04EHLHBEEyIlTgOcgBX8nTm74SosGIr8lTumITrzQIGDG2sZ/xdgJ7zTySLfwkZVcxxlWpXy24fATtMzg/IGG5RoKM55+8LUYP2mhG+nGd5Chyw1qAfjN34x8/L1ujte99Vg9mLbrs+jSyYZn00tbUNwmXuNNGdPI5m3CJI6evhLVlsXxJwnrj900baBrrzdxJWl17FZowq3RE1N
 1Y/Qudwm
 mTEMpK+7caoKNEqf0AedTTKjP+/YWMJzGfhqk4ltLa6KDdtcOiOi+ZUAuZ6uiY4lRx+J4pUPEAKPJgxV10cXJGY1ouGnfsSZQYQ9UCOgL2QGnVnfhrZ9X5Y/eyGShdFogl5DrTXh7U1g0V/IJvzOEibBheFzI4T6JBHrl5iQiQYUKay45LDuhsoBcdZRfuzhwtvKDZzGRhxODZe/7bVzM/S6whlqbHeu4tcbrqQqfwFNT0JnHUtNDgIBOLQChGC2Oihrn39UYSE+UVac34dKi7qBV7uMEWX6LvGnXGQSMRZXRmgxg4w2S02YUFNMMjg8ZhG4SpOVmttUub6h888s23/mZgY4i26jnIrveh4RZ8mF0dJKZ4Ji/ly+jPNb4WEZupnnkjZo6tWkdq3JxT7opEIfgmpf2u8W8/0sr5ame/p9wrA1VHGG+VlfbEMUON6gy8rGrLVfVzuvqtPmpWQpyISI01yDD2kVnLYdEKt5BbEEzpCUCqScpkoUnxMFOatQC9xp6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> The kernel parses its parameters up to "--" and passes everything
> after it
> to init. The decompressor parses the whole command line, so an
> argument
> meant for init still takes effect in the decompressor if it has the
> name of
> a parameter the decompressor knows, like "mem=3D".
>=20
> Stop at "--", like parse_args() does.
>=20
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>=20
Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

