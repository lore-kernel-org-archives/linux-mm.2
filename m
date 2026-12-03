Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C38B6606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=OpHWrpPS
Received: by kanga.kvack.org (Postfix)
	id E8C846B05B5; Thu,  3 Dec 2026 00:41:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3F7C6B05B6; Thu,  3 Dec 2026 00:41:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2CF96B05B7; Thu,  3 Dec 2026 00:41:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B191F6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:41:36 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 22C2B14059D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:41:36 +0000 (UTC)
X-FDA: 85501574592.09.E0ED28D
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf08.hostedemail.com (Postfix) with ESMTP id 7808716000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:41:34 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="OpHWrp P";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf08.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796276494;
	b=6jvUEWbVT/82Rl2KiaPPBaBRpGIi/1caTxkwtGf+l6Vbgv7z4Ck0xGjwKlmN2DNHnjr1/7
	H8ZBIDuzxQA/9YuaqGkyuBLVQUEyHts/4/7ld9ELaXP7uoKOlBvlWgk8zkp43jSH7jyYSK
	YwsKNK2J0//pJC8OOjy1SMrjW05HApw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796276494;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oUDBfcopy5BfOQko2Vrn6RSGvZFOgLb7NzXNptUu57U=;
	b=U95sNnmln2AidceKXwRAMw5p7He2uv9sRskroP8P8rsgcO+z0jEzso1NBbuegJkhETQ2gl
	39u0TmG+fdDzj59QfurRUVKp2UCEQ4DbLjK43ebvcVRjVO7IQaOpBfPJegi4tUYFGN9ZSR
	ymUdMhRXc0AftUZ1npcMk8b5OijmRhM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="OpHWrp P";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf08.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=oUDBfcopy5BfOQko2Vrn6RSGvZFOgLb7NzXNptUu57U=; b=OpHWrp
	PS0QvBUeiXGwHmXG4CHCvTHO6RZNkqONcD23HHnIvGEKbCMoe3D9kJz0XvFOVPUW6a1Zsf0Ifp3N4
	EDftJrvFxKCcAEV1Zk2tJWRUOG/5w8GdFhrjdrPTSAgZI2zCKQnJk4V1PxPY3xpknQQ2exsChTyOR
	mlqO2hMqhxoAmf45Iobqrp2kel96lyjTHdh92IMp8rpE4JeL/S957kEZu5uKvFHPmJPCeD6X2VLQs
	93z8ooXlMI5W5ZY2Pj+WcmmlnQfZNzR7EE+9QCYCzRKtNHXC4kg3N6X4v31ObwjhpaV8rtLLm1z7M
	zAxf0Rm8zJlo/xw/tsIc9mUtRoGg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYzZS-000000022Ld-0rvX;
	Thu, 03 Dec 2026 05:41:30 +0000
Message-ID: <90ec67f853ebf4424c9c76b4c05cebec748ad845.camel@surriel.com>
Subject: Re: [PATCH RFC v2 05/54] s390/boot: treat dashes and underscores
 alike in parameter names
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
Date: Thu, 03 Dec 2026 00:41:30 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-5-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-5-723f1e33c3d8@kernel.org>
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
X-Stat-Signature: jn5zzg4aqsoi51zyydgyyuatjyrpb7pj
X-Rspamd-Queue-Id: 7808716000A
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796276494-117985
X-HE-Meta: U2FsdGVkX18fOLMUY7mSMvTDeRlJmnENs4FIOmDLpgAEzD4PP5S4D+i7Z6DpAdyXhi2hEotphVe64qaJnTGJIT5oehyg/CgGKZpzYBdj7kde6xUNAz7kt6cEEa+1QDu6sV46FuZAZoHhZgTQfeO5oJ83THJ39xF9/K+AKMClfR22nU9cqLFJPcSipIzUoNxIoZrZE/g7we/g2/yV/YNkGY/Br1N5SDM+pV66lJTovs9H4rounwhNgirm/EXwX/1FFq44zM27/1fRBjndOMilw5q0Oyxpv5oOe/CHjEDpFV+QOE8AmkjtrW61dFcX4J8mCHZSe++vKmuT4UpkPGb4nHk8yTQ2gLdF3WGrC3DGD1nJ6oKgRM6INF67G+fTpV3Zt4raD0nxrHV3kj+6gWE/2V94MFu1uYSQwgVwPlt+NAjJFKsa6WJTf7/7PTnAkJ/6j5KjccFkGdM/LsDvfMQCWkPZQZdoRsm0f8LEomw0twwm6BjH/uAevC/FLG1Xqhkks45YTNKBdYq9KtVsiO91TeTl7V+SRH471PTlKlx6OMyQPgboZUGubQDE7RJvvnA/PXojGZ+Dgag/BekASMZIvKUT69OGULx4cdw7G8FCYocWtyjqQ3dxhIXiOJ4t8xgr96Nc/lZJRlrqU/OR9ZICYN1iSrHCj0YUSPcyjJwHsF8aGP/3tJ9vCCR+caLDfBXezNH1ZBLX8FzfHlyK36kWSJNyukhr2SSHUlEIWf4Uu1Cw/J6H9bBEVmAmGC7pdP+mofczUicZUc6er2qDnLoIHJwbknNhB6uj8UAjOEGE6wdr9akQgbMyGKF8joIyzh6SC3iTinT8xeJ0k7wX/Fn5sFzDTOmBG0rXgaT3XEi/hS7VwdXNDiuW4a2K+mBdXcPgxdKGdUGbkJjTa01Om/UB/3ObV+F49bssoP7vluDQ4R+qImTJ+9gqxDDlljrF9BVrB+8mu/qO2R5LwNLGQhl
 A8YUlMK4
 pMVfU+c5FpY2nLXp1u7Q+I56FjIZDJiLzlEiW2yyRXB7+kQlCHFAligZ7kt7LLOfgun8Np+PLFb0Zv5Dv2uH67V2z/1zPQAZlokrs9OnhVmbjt5MuQ6mi4MBD/mT1axHg+DZEi5QKXBpAapECb95+/4x4ee3wjJKtQufV96at2r1DfbqDJnMZX6GupRbMfjq/qwSR6u588aFrSdOGAbVADaaByk6UFz2N7ZpbHtGxSHwQhKFxT2/FI0pSH7Swx+NuAxqmRYJK3znoIu8p1blSFYLURdPUNWhFB8D+VZHM7vB5OVcLOdGE5MhWzT7hXOjZMOhf1WrcNIR9zNc/K0qmz7FWjv4Q0KU71EffI4UgehQzD4cDe01obH+5SeYElqxrjdjeng0P39Lx+jdv55qnDo1Dz8cIce7d53F8WQFL0LKtX70TpvlrF6oB+r1frdgRgAmjfk68IpPaBzRf5Mb2gOYFkjocYsjq+rq7BUPTF9j9GMq6FoREdu58lvD1Vbzz+eV9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> Dashes and underscores are equivalent in the names of kernel
> parameters,
> and the kernel compares the names with parameq(). The decompressor
> uses
> strcmp(), so it ignores "relocate-lowcore" or "prot-virt=3D1".
>=20
> Compare the names like parameq() does.
>=20
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>=20
Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

