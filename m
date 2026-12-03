Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63A59606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=Wo/hTVR1
Received: by kanga.kvack.org (Postfix)
	id 6B1196B05B1; Thu,  3 Dec 2026 00:32:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 688686B05B6; Thu,  3 Dec 2026 00:32:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59FED6B05B7; Thu,  3 Dec 2026 00:32:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2F5146B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:32:54 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AA4AE1205A6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:32:53 +0000 (UTC)
X-FDA: 85501552626.04.4E2F951
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf09.hostedemail.com (Postfix) with ESMTP id DBFC914000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:32:51 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="Wo/hTV R";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf09.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796275972;
	b=7Ja0YCLon/8e35zGgIX37yMI7IeiNSsRVArBe+9uTCdbANjHVzZeE+jNmY5MZpcPWT/CzA
	bJuxy7yUOXMqC765lpfXcgZfySTE4MLhnjJiHzzywrWqt1akgTFG6KcYsBMlnjGgyh5fqL
	QvwqycqMAnOHvy75TXimmcdiHCcjnJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796275972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BIVJy+hG/ILxeIOcFSAReKXmt3egbWPhupkM88jDVR4=;
	b=JlVljg58BRu+uDJsxYEe8UpUvNm+jZUD2e69AfI9ZCu90b7byVQAK3xPbJww6wYU+9q02H
	JAuqHElzFMEnqGgqbgJ1JjDEL8MZ8rvbBe9wv4NL7BPiP/Q+pzAahsacTWy7xLpManvZmF
	2m+06TsQQjvwQykz9gZicR0nv+5hd6M=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="Wo/hTV R";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf09.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=BIVJy+hG/ILxeIOcFSAReKXmt3egbWPhupkM88jDVR4=; b=Wo/hTV
	R1fVNIorBWYOVQiPrVLjBEyrAfFrpISHwbCOwKSZ8LhooJtbSpU76iBR8piDW14nZWSlrAui5IsCo
	hEry4n8YTWts1HJImGb6PZtw6TnfT2BqrLjLD6FaSmMefdH5PQDQ8Az0U32GTunnx5oC0NyzjkUV0
	ZxTAIne8pXGJiKNmE00SMCEjQbOjuklHeRrDB4Yi75M1mO6fktz1sqfmCLY7QPNfCdlIXEVxI7UQj
	Fi8kmBcRfTZlkTL+jwMy89Ul2bhEbqZ4cm15HyHHIUzDn6GUUMDlV7cVZtPEfcxj9e/abr+tsBRF7
	2OwiCvHxv1UUR1arf+C1mSBcP7Bg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYzR1-000000022Er-0lan;
	Thu, 03 Dec 2026 05:32:47 +0000
Message-ID: <c3c18ce909cc9c16101c073650a7a1c5b779bb79.camel@surriel.com>
Subject: Re: [PATCH RFC v2 03/54] s390/boot: parse boolean parameters like
 the kernel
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
Date: Thu, 03 Dec 2026 00:32:47 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-3-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-3-723f1e33c3d8@kernel.org>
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
X-Stat-Signature: tgyq3btoe618xnjzadpew3putoxzfqi3
X-Rspamd-Queue-Id: DBFC914000B
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796275971-798077
X-HE-Meta: U2FsdGVkX1+4gaWwI+8sxyBGaJC45cMWjx+7ID3ex/quGZ1SWs724U3QVrEaa+ZvyD79szGDBCL86HeWlonhvAjR1rH+LpjedH5kzvUwdAIBAZe7alJihrD1G3BWmZd/9fIAuJ+yfsosnCsLfj6sEueXH+Q5A7GMR2WhKZI3Atj6ZM2tqMMZOSQSFE3jEWR6hNtHrxNftbZf4VTl2sG0V1/GaKl92SaTGYO6Vxqqajc8X2JIOmrQiaf2pLb8z3D9rZ42cqaTa2ao6yOtwCJHFdbuQSFKoRqOse66uffsF2cRkQLcQTHEmzAtVja+iWWQnrrCvPgftmL0KtmHR4+Gp2dRLumQHfm2mPpExKvG4gYD/nbdQF++5zF2KJjrwsY9fCCDKBBe7ky7vSuKVHeNlH7QzDIEjuXI+MstbHqO+FIWAkxAJOy/25UvMjZ0BAJbkdiszCoQUz5nE2y8L9o2W/U9yLmAszO36WqsQIGyPSIyZDIP8KagoNKli4UeYFLtbceH2A8mPwE8qkc3Grc/ar+vN/uHCf2L1QNOgRR0LehCGi7Ub8QjGFs8OAIIQovy2b3g+C0v7aMTLcP2CUlzbO5Bx8//S4LbuiFL5Nz3CdayQEq1VvmTDrY+fSxaBOmW6zD53sDUaUSxXhm72VpiWn6ZSu5PAQtFyETxTQtfZeAlymBftzkpmy9JNrSGnVGjtKR8bqrQT5cekZ7IE17cA25xmUc6i/Iks6SkKXbZ5qs8yLKOnP2+d9K7+XXIdDDlTyHUgyESz9UFlDw1Si72MWrp6ToT7NiiRX69vbtVXxswjbFhx7B1ac2mEeUtcEF+Lz5l9cR77TurtSGD5UVw5qP8ZBFiXUsRpOvZsMXI19fW4m3SXn9nnPf+Lhn/3vNQ+V1hxklzHIgzLH6aCe86t/ik7cSxSDIimQ5jWTfypObQ4LF9GUObA6fmLAWc8DMW1Vb7upul64g0Th5zB+y
 Ca19Aub6
 TNCfv6GUcQtjL52gIZj0jAZ0LOlDY2MYbS5nemPuolUElG/EZwx4So39geF6/iWIF6Jt+Ljnr2nIKPSCinAVuTmfowsYgyz/HlvapE1XLovPAV8wfaD+20lHn+klvtKcest5BJEfir0RzgObq5g7mCMDcPp1q6IyrJ7BCNUSNdSP6VvqoQNwr7ScOaUdXFdt2ihbK3jLTrrBoBC12/DAFzCbQnQPvehdB+k/wrhEft2Zs2xTaDXNwiJvu6gFzewJFeHdjHXmkAWP8BzmhhT+Wskwoc8W89+ETNc8sywDnP8IDCXEpcY/TgR+cIapLVBAgMBBlRQikdxzI/Uv7sHYiiVzzuS5QA0P44pDzPR8fE83O+aMOW54h/HjaglH/9jHATjj2GJBuaP7RyKL40XtaF7T4QLQL26uof8cgdru0q6KVw1fSEvoyECyL2g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> The decompressor has a copy of kstrtobool() that takes only y/n, 1/0
> and
> on/off. The kernel's kstrtobool() also takes true/false since
> 0d6ea3ac94ca
> ("lib/kstrtox.c: add "false"/"true" support to kstrtobool()") and
> enabled/disabled since ae5b3500856f ("kstrtox: add support for
> enabled and
> disabled in kstrtobool()").
>=20
> The decompressor ignores these values, so "cmma=3Dfalse" leaves CMMA
> enabled
> and "prot_virt=3Dtrue" does not enable it.
>=20
> Copy kstrtobool() from lib/kstrtox.c.

Wait, why does this need a copy?

Is there some reason it cannot use the one
in lib/kstrtox.c?

If so, that reason should probably be documented.

--=20
All Rights Reversed.

