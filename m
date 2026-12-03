Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70962606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=fQ0oMTkE
Received: by kanga.kvack.org (Postfix)
	id 780546B00EF; Thu,  3 Dec 2026 10:42:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 757A46B05B1; Thu,  3 Dec 2026 10:42:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66E186B05B5; Thu,  3 Dec 2026 10:42:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3EDD96B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:42:47 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C3D1D4071C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:42:46 +0000 (UTC)
X-FDA: 85503089532.22.2A42451
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf01.hostedemail.com (Postfix) with ESMTP id 07CE04000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:42:43 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="fQ0oMT k";
	spf=pass (imf01.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312564;
	b=snBWP3j9vG2lGqGoXe1Xhj96RKPx+m+8rDfmwqypx6Y5RCyPzj6dbB5o5K27mxD2VdUsMB
	8+2kad5p7sdGa+LadBhvMLsjwgAbhDyVqATd8HGFy/IStVjJJhOe8WBD/veLyN+K4vWi2M
	AhkrzoJ9JRr1GrnrK9valSQilxz0pa0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4NDGpWVlQuYBs+NkBYV2ysM1OJOQuerFR5/EC/jd2Fw=;
	b=0AOCA/LT06jNTt5tVsXnlq22DxEXTlwf0IGGaCEi35OdotVfJBcfAL5pFBcvSAelmOxeJs
	1hpowie63vMnJWohZ+w8IdfLkZbi5Lk2TT09MsXwqoz6HJOd5AToMdoPtd8fXpbBDrTE+b
	yprxy917Ypo0XCWrWoe7vH3gbft0Ywo=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="fQ0oMT k";
	spf=pass (imf01.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=4NDGpWVlQuYBs+NkBYV2ysM1OJOQuerFR5/EC/jd2Fw=; b=fQ0oMT
	kEwNgHoZONOkTxWdE4z85khDs0Y+af50ShgNO8Le5s3RJ5HMZY/WaNItm6ftoAleigu/e7XpHY0Mr
	ER5y7xOlAZVcYnNLEuZGtw+2vwRISWEXtPWqwg+lPTmBGgfKEQBbNpPkWEk8B1YDtZ+Qe4vF968yC
	AfwCrX2RkDzSlrebLjTGsyikZd2HEnAxOoMMWLRhCT7GxeUPxS9EPeekAQ/f3b+aLfxZsq83HOS14
	rUXLTjdq85tmiN8ySqI9nq/tvZ6zBIveZPhJfiTabr/rRS1pOf+i0AhZ3yN9q0tBQ7L9QJ/JLpjHT
	IsY193OcDogP/+YJ3agyvRrf/dGA==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZ8x6-00000002DV5-42cz;
	Thu, 03 Dec 2026 15:42:32 +0000
Message-ID: <6f3d0bcde741d73ae63dcb5eda432185ec91dff6.camel@surriel.com>
Subject: Re: [PATCH RFC v2 06/54] x86/mm/pat: don't count kernel image
 splits as direct map splits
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
Date: Thu, 03 Dec 2026 10:42:32 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-6-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-6-723f1e33c3d8@kernel.org>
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
X-Rspamd-Queue-Id: 07CE04000D
X-Rspamd-Server: rspam03
X-Stat-Signature: xkjncfeiqpox8yyf3buxyjytkq8i67mt
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796312563-368598
X-HE-Meta: U2FsdGVkX18Zs6bguVBnN/TazdBYpxdEyoiFKM1IvKmK4f35GMw1SjgPWnkjIALMX5naLK0HxljB1YFGsrbnjoxEevloZ/fEfSMT+7yqWPAYjNLTmVWFWsnY0nRsJlnmwNIrbhT/0SDTWH0VRqA4w+xn7LXrnImD4Yg2V5DIC1EBOciWfkXLBNSxFafVyq3xK31oB7T8fsq79pscY+0vskNNsHVFaZHmeADHchgdMUTVCH4QBBWmf6X49acrx4rYPgGa18mWI6adREzMptbXZRUzxyEdPQJDKf4iCMYsKOOnYxMuN++S4clT3vh9uYW5I9B0D3mixTs+tmxExiQpPQIj0AOLDjPlChtIHmGiOAL9+OOZwB2UK8JEDvdscnbbukgDojVdFktxcHqs+EKN5OsufwFo5xtkEjyRTD4iYTc2MHzzVU6e4j/0dmKBGcLft3o9xTgZJHwxk6oRymLAnwL/ZsiKppI/NvyhCpbdKX3TN8E6bb+TpztuYUdGL9z37WSBofrGVrqnX/+59v0wfVOEjx54sr0VVAZEymd3E0+xGnJJc/BugUOl+liHhT9XKYyFtlx4yF/BC93I+l0KG6H67fzby7A3ST7BM/qX9/0KGrY8Yf5/en8qpVzZ1xclSGZkz2HHFKQ2LURmL0CAKczsgg01l4GRRY+hSCJaUnQJG6evcc+DLZFnsl5uO/Shgs//9jM9+/QUKcAq0vSBSbrJMlUW9f3iYwkiTMuxAywL4xubpukcS/oBdDY7Zvlov+RhfRYxMQdGWkFnPuaB6C9pxlRkETfAggD3RLhvr3hqJ9HbYv32DgDW3CTq7Q81QADI418dWo8RNkbCh1EIRU56+FqZfo9ia+Et5wlSKtuasPjMibITdw5MGZ63nr4zcg22vBFcetyKgu5fH6thKmQCExTGnC0vvE+XX2TZqYs7ucpkkJBAqiNKnuhLDWLqdzjaspua/Gg+pjStiC5
 uatXIKgN
 l4HbQxEmQtIvp8N0xKdcGrD1mwK8w4Ihc6rV39e1v0yC1d8GwYDORR1UpVDIGg29SaoLVZKtZGJSyGgHoFQa7Gkb8m1mHlmVPre441V2vax2GhdFdyZBGF1jCOl6ju9cA/qlVVUTR/9Sm3pgiYsrKTmnNTx4+CSqfpdOnKwNt4qoM71Sc8Ubdtv9Df3wUn4MgfbQJvop8blOaZa8aQC2dXGrD2fi5s+t3U85p7D5EwNqd4oM+yZ+NaR1l+s4qU9EXtCyJrMwzOpsJXm12JSR65ZqLGwuGvDEuFD3I/Xmg8kk75medjIDjeQDv4TURtBm6glaHWRv7j+Ss3vh7yp37Y6rssjSZFi0SXjlWjal/oiLjxzODFE8f2umPMV6sCAGvHnmxPhFkGWzbOwcHaO9oE7IqOoqtcXqqFtwXkNxcM8i7cG+FtOlNPLV7fGRHbwXAUD1oY/qXmHB/Ghc5LSe5FRwE8IDnKh3Woj7QUEPZ5ktZhOuWlxWc3ha5rt/zyWsd2sqX12H+IfMkPTbpE9JIS2erzLhBzQmV/AHNo/3NvwVPG5J3GYGB3tqbUQ1e+4mK6RQ7d+bagFnZUmM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> The DirectMap lines of /proc/meminfo count only the direct map. The
> kernel
> image mapping is never added to them.
>=20
> CPA counts a split if virt_addr_valid() accepts the address and its
> pfn is
> mapped in the direct map. On 64-bit virt_addr_valid() accepts the
> kernel
> image mapping too, and its pfns are in the direct map, so the splits
> of the
> kernel image mapping are counted as well.
>=20
> Such splits can happen when mark_rodata_ro() updates the protections
> of the
> kernel image.
>=20
> Each split of the kernel image mapping moves 2M from DirectMap2M to
> DirectMap4k, although the direct map does not change.
>=20
> Count splits and collapses only for addresses in the direct map.
>=20
> Fixes: 8eb5779f6b9c ("x86, mm: use pfn_range_is_mapped() with CPA")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

