Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF6CD606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=FZ0LYV1C
Received: by kanga.kvack.org (Postfix)
	id 2298D6B05B5; Thu,  3 Dec 2026 10:43:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D9E26B05BB; Thu,  3 Dec 2026 10:43:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F0576B05BC; Thu,  3 Dec 2026 10:43:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E12996B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:43:14 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 567E8160764
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:43:14 +0000 (UTC)
X-FDA: 85503090708.08.8E472C6
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf24.hostedemail.com (Postfix) with ESMTP id A576F180007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:43:12 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="FZ0LYV 1";
	spf=pass (imf24.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312592;
	b=uDHKqJNcEqGjfXFuHP7FbfawEmJJfIof6DVvY+yPsHvPE+74GGEUVVI5OkfI34N1pXAkCC
	SWV5skuqzWScKTHhci9PJ6Jhnwjo+FrXoAqXGQcZ/c7/s5Hr00ITr78fiAPYKKw7sGfR8s
	ijHHil4wYYXtAFlqO+NOalJ++uM1xPM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UXWqfh+LHl45lUPLvB88viG/CJuSMLLUtzbR4ORRvDw=;
	b=tGU93P/RGqQc6G/OCjUM0uEfRgLmw2FuPH8t2l5d4GTzzMY53fjg9AtiCicb/BrM6AERCP
	6uTI96VxGQ3ZmKnm3SH82PT3GZENjTVKY6u+8QXO3s8MPm2CUnWc8M09ARRbKxQ/h3JNC2
	DbpZc/FTRUE+9zb9DlA2JZ/MaNvm0jo=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="FZ0LYV 1";
	spf=pass (imf24.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=UXWqfh+LHl45lUPLvB88viG/CJuSMLLUtzbR4ORRvDw=; b=FZ0LYV
	1C/UlC7xW9lzorYcI77FY/aBLKLFG1mzsVJmL9moJUVvA0iIofX8/MH4EtGOOnH6oh7KD4sZYDpZ1
	Ls0hkn4T4+JC/MzA6ahnClkmYkshnmXyx+GuB/z0HsdzkOr2bvNqLZNuMGpzOg/0xn9kGt494uQVn
	5c9JOCUnVGOcR0m/neKbVpcRlygyjw0PEKXY09Jd9IAo+o8n3w2TmJu1fk32Ht9n2BN1iTCli2hsJ
	UiSf/88SnqmCJeVMumuVPrigb89pv44hF2EnEUHazGScTc8B84XGWwaWGSLiUQvu5agqbaaCjmKtr
	QTesidG6+gp0pWSC0ALVd3E1OIGw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZ8xd-00000002DVm-3LRG;
	Thu, 03 Dec 2026 15:43:05 +0000
Message-ID: <0f26316256ec704b910c0d31983b5bc02b314211.camel@surriel.com>
Subject: Re: [PATCH RFC v2 07/54] x86/mm/pat: drop KERN_WARNING from the
 WARN() in __cpa_process_fault()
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
Date: Thu, 03 Dec 2026 10:43:05 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-7-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-7-723f1e33c3d8@kernel.org>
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
X-Rspamd-Queue-Id: A576F180007
X-Rspamd-Server: rspam03
X-Stat-Signature: ohmz7cnczbzkoa8kod6dg1a7izt7xzfb
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796312592-701041
X-HE-Meta: U2FsdGVkX1/7w1AsxTVqx54MbnNpjUxr58mXPx4DnqICnC0B4QqmI45rzJTrrFm9upvseBh4A+hWIjsEYPwohGSH5SMDqjkZel2FOvyJlnXoTrrpV2dPIP1cTtCGQ9rWYj1NgdEt7TEybHltFtPPLXiEDdOZQHnheRJ8T7iV8+8vA/dK79lQgokISvMMsmEi/0bhOqLJCbrsx6l1rSnnH7lCx/5DaOcnoFLMiQVuSxLGKHqOO0A+6shH5DGDQFvbVTBpxr4FZxTC/CPu6XGon7ijYyksEXhl+c1NC+BL7fOlDp1SyqFlROBrri2ga2Iu4Zmyt/J+7SJmJ2hFOOdZWBy5vyryYsQYK5UQDGgEgKroZQudo23Axz13jc+7hQpBpxleXp/OyHsq0JzE+YeAZJP2tkzinLWmC4S2h68G07kRXElII8xSN51OdI6d8pIKC6sv3ZBilYWHyyc3r3VjpfQZ4d+Mv5fDFnTTWqAYBReCZvsb6I5SHMSPI0ZA1zM4Eo7q8XxPz7yLfS/4xk7o7vxKOtDloTYg7eyutEhCdbETcKWvOprPmPaOYy6YFF5S+x7AYEjRNg/9LL/hNls3VJmZedYq0p0FYgul5SrqnJFvrb7tsSIXLRoU2C01awMdHWX6Ao9cutbf0LG/gPo2bi3jcKZtaWn1rkYEhwl7B8facJVPR/bfmOFwJ9lcJApU1GKF0sjrIy+Khgv5dtNRJbDDEwkKjUz6PqNgieTxHjPKeOaRl3EPZdoQZBmCzI+Hvwap7KDQ4RDJgN20ZCvXKnWtEBUog3+9+eWc9TMxuJleFDJ33E7AlGywTgRHEx94ymwQujcUVNIBUrfF4r7100tuKk9LzTvJIcBoD7NuOrT8Spr+RfzZCDlOy6l1Wjvl0+1D/SbQyOaMncaBoTIabIOENkA8CrTSUMBsKxnKM7Ldqvp9MvweAa29DQkoXrTlAlEMuRoJpqahsfNdsZr
 b8ohTkDB
 LNdvytWUBKxCinuX1raVyleRg35nfFw9iYcGx5Za0gd2LLzEl4h2Od8JFS8uJ2icgOWuYUNIeEoZJWOu3WnzDRirXReb/b6HqqTfXCnDJOHfMd2jZwDyxie6a0gDJYGzSUHzKhRO+/QPrRLl0glvPy5CeBnqEBJonrKh8RpMFJzm+GZwvbEWu7y2fw96dcqXHB55ekDk4mFObuO4+yqkSsDll0afPO3pKveyfAdRlkcMTtkz0/5aZSeUvlb0+sDr6AngkUo7molbjn7rId3hK3g0Lgnb+2keu5/G55OgjSv33/9CQTLNhjLj6OonjcS6uoljggdSADC98RnQU4OdOQDo0lrHmNreg+6R9wfcVG5FuYczCWcRWms69Q25+j3EFnoFrRROaD7NmPHL3jCEWmKcJUhViQj9y0Sx9ncKPCXmNm/ELvc2Bt9KNTq1ffU73JZh9I0CBiCGXUTa8DcMFHlKmUz3jsHWko5SGHzwxmUWiX7Li7+xJy/qdYRHAuqOyz8IUvFuFfsdl+LlmzV1gzPH8zEoT5K4DJF1X4dbm+4n2Vkb8eL3147/nrE5AtF9x7pwK0UwiCOZCG8y1nkdHl91OZs2jZxbm4K7/LtnCozyqm4HHQL8apWJI/67aOFZ4k+7Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> WARN() prints its message at the warning level, so the KERN_WARNING
> in the
> format string is redundant.
>=20
> Drop it.
>=20
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

