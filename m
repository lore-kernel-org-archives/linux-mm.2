Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF197606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=nFEdqKq/
Received: by kanga.kvack.org (Postfix)
	id 1C9C06B05B3; Thu,  3 Dec 2026 00:29:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 179AB6B05B6; Thu,  3 Dec 2026 00:29:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 041216B05B7; Thu,  3 Dec 2026 00:29:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CEA396B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:29:58 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BA5B080564
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:29:56 +0000 (UTC)
X-FDA: 85501545192.23.56CF69A
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf07.hostedemail.com (Postfix) with ESMTP id 19DEE40007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:29:54 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="nFEdqK q";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf07.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796275795;
	b=bAxqQXKxY7uAjxS+OJv8g0wegLYebUnYfO0WF4tgnGfl+rgxaK0aaiOH9Zpb30zyHSfSbK
	pLGjV84DHbadI458Oj5xlrT6fi75kkmskBrshxh3fNFGCr0LBSwWxH6ZP7MR2jajMTZCc3
	oZka67aPt7GTtFn0fNFcY5a1/vanUmw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796275795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T/OPc2e5t+KFGHYwHKClcDLCeQLBQG8y0Bb7zA+dJeo=;
	b=xRd4sVuGsTHeH1vLFGv60EQKihmzl5EafHlUv9OGVys1RZBXbZqJnUYpeJGWts/stzeCeu
	6apYVGLIbIoLGz3LU3eviPCH32ukZ8fww9N9zvWKTC56QuvqUbYH/fEfCySGWRHK7/KypT
	EpvVcB0t9k0xnLkh7fcaAVBU9Fzah7M=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="nFEdqK q";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf07.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=T/OPc2e5t+KFGHYwHKClcDLCeQLBQG8y0Bb7zA+dJeo=; b=nFEdqK
	q/uS8/sYETDDN2ezngW7e7QkXhl6aBHWgCAuHDUN0Ptm8/iCfubd1lo8xvIDIqyuDK0VRlp+rqXXK
	K1WS3Qhwi3Zr/c1yDOyo0Qu9sigi5AdYWiVZ1QHFvFeO6H00QFvnx0T2M0glwXWQ0EGOm4RTncvb+
	keHqkPSVol9fwhbfMjZ7ZBA+V9JcjGsukRmQo53tWiRT60uFbd3Gve223wXzmJFv+u28xaR659rhf
	hs5Kwdxv8EmUqVD0ylzaX/jPhJxMiit0a6ebLQRHrHZ/XGNMZ0wFZxU2+JeRXy6RhJFzP3xQZ8b5n
	TPu7Tg5mtQwWtGxA5OkcrHjZYKxg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYzO7-000000022Cg-0ckN;
	Thu, 03 Dec 2026 05:29:47 +0000
Message-ID: <07ae47c3edf6e76e9adad8316ec36e36fb587686.camel@surriel.com>
Subject: Re: [PATCH RFC v2 02/54] riscv: test for Svnapot in pte_napot()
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
Date: Thu, 03 Dec 2026 00:29:46 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-2-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-2-723f1e33c3d8@kernel.org>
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
X-Stat-Signature: i5qed7ijbrqebifgrktyi3ib8izrgd4r
X-Rspamd-Queue-Id: 19DEE40007
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796275794-741913
X-HE-Meta: U2FsdGVkX19rStY8KOTiR0XkRm0xSzQzq3bMicCQ6c4kyARgr6nXrUjC9oKhANuln66enODDoEIt4e0TQMuhn2w+FHJYTwpzHOWRxTOOyijVplwrES7RYKkM2T09kLZxZNBtTGhUwmcKgjJYArIby1CZSTKBODg3DkwtugN0JSAkegXRQ/be1zx8+KZeM/hH76BF+FxnBPTz2a8G/tFsZ6PZuAaB5R1nFk7aOXT2niXC/ZzolGk/lZIZKQooJOrk/HuVWGRniXum3L3+XL9lp/tAbh2/IsFK6mhQWfAFHDM3OmqwUuoszvSBGd5WKekfIK45FeaYfoEk9cHQtHjELRnw+v5yhzZ848R2YgD3nWw694whXyllnNELUFzgZkTRzHDiNbBLMv4vsD4Ff/oya7P+E7CDLw6zF9v5tj/EALVMWuCwZXx+RdYNgdeL1f43kayn3U/WA1mXoIqZTa2VVqmhc4TXp0mS69A+HQt9PBUPFjfKKSBGd7nUb//QJ1nZX72F7e6LiBzzWohVKG/Z9LKrav8Z593hSho+zRVqrkYooJgKoNWMxq0xwQsBlUzlVRQApcOrneaJr91mp79Y7nitR/dG6ihTAoff5xiz62nJc467g1DFoeN0Ru7zMEef7LlP253YwNm/SDSnAkxfSSCV2ncehxiDJYa2lEkREFBwOkHBM0GPngavSlYjpWdRCac/cbFhphw1bQXk0RQ+o/8UhsfK1/UzK4V14ZVVNz/yfPfZanfK75vpck6XBxKOfvrd0FuAdSBUaGn4LcvYNe7bDkgCoZoxHPh8EblzUwcEkzecz2TK3BQSgLlnAgJyMa7QPfpyKnB0a5oX2L7pJx4wBX/RUyrAgE8PHoNpiXUCk8aaRHT++Xlvk/YLEZpRzLwCLvzP8Q6emto+0ISrw7gMciBZpb4XPhD8XMS0F0KcqX+LGcar32f3XmpO6jmeyDIs4vNffmKYYavmPmQ
 fpAuXsXg
 2O6O3nFOQeG/F+b0zoOMPPZhMTzBiUHY1yGy+Wty9IGWnmf3lTZ3sS9x36VzMIi8+q0mIBXYEdNpb17jydbg0LJHYATT+8mD+5fKcMuxZ+br2SjvEE9xXnGDh5xhpH0LwV6XJrc5hozBcyE0zcauBhUkYZ68Edd5dySpuJyk23tPNRkIwRGGIk3VHREJs7w+7rbEy2hOqRJqt19SMS29ERwKnXKsFbBFeIN0PU1ohtHZIzcqAHQaPcUyerFuLj1huY7YMZimNJPjVms+hKKkwl4TdEO3kY7PVbkg40JI+vf0f3t1tFpjaL/mibKIIXx6+nryuc2wthh3jwo6IxgMcMLk+0ul8CnAx6LzdGb/P53DuczXgMWN1LTIVnm+1SoTRLxq+6ZKU6q3KraLhcu39fHXqbfD3W3iCY8zHeIsy7XUgYMW6fPKNYPYTK/OXyJDf1UQCtQ46rxk0QyUCcnUhhx09XhrxJ+IAQnRUaq1nisGgznmdm051ZH21e1uFuX49+Ef4nMLT11J+gzaJBSSP0S0JHFJ21CfiO+lPJCop+4My+ylWoIivztCsKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> pte_napot() tests only bit 63 and relies on its callers to check that
> the
> CPU supports Svnapot.
>=20
> On T-Head CPUs bit 63 is not the NAPOT bit: it is set in the non-
> cached I/O
> mappings (_PAGE_IO_THEAD).
>=20
> pte_pfn() checks has_svnapot() before pte_napot(), but
> pte_leaf_size() does
> not. With CONFIG_RISCV_ISA_SVNAPOT=3Dy on T-Head, a page of an I/O
> mapping
> looks like a NAPOT block and pte_leaf_size() derives its size from
> the
> alignment of its PFN. perf then reports a bogus page size for
> addresses in
> I/O mappings.
>=20
> Check has_svnapot() in pte_napot() so that its callers don't have to,
> and
> drop the check that became redundant in pte_pfn().
>=20
> Fixes: e0fe5ab4192c ("riscv: Fix pte_leaf_size() for NAPOT")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Acked-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

