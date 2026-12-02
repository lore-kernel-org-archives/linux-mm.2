Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00668606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 01:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=eby9sCvN
Received: by kanga.kvack.org (Postfix)
	id 0720A6B05C3; Tue,  1 Dec 2026 20:49:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0492F6B05DF; Tue,  1 Dec 2026 20:49:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7A466B05F9; Tue,  1 Dec 2026 20:49:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BE8FA6B05C3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:49:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 441FAC013A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:49:16 +0000 (UTC)
X-FDA: 85497360312.22.3A7E1F1
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf21.hostedemail.com (Postfix) with ESMTP id 785BC1C0004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:49:14 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="eby9sC v";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf21.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796176154;
	b=PsawEJKoRXU/o6XltHz2sHpWM6zouCX6AB/dNyP7hIupY8rBbL41gasEmliFS0RlY6H0EO
	exdyHiyrU41p90WgQWalyys7tLkAfcEca+4/SOYhV13LRnb57Jtrd13FNsKTvmwRUC/xyx
	wPm+g9Mdy5YS3vgq5F4frDy271n9Img=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796176154;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8dWmM7JwioU+RiPlChag/Pd9eklcicX0iwHQAUM0Ops=;
	b=tiIyvWU/y3D1blUAPvccECrIxWmZj15gWIA2TSMi4gYRJS1E8hIYdTjy3zncyWh4yzpbNf
	oiEBjLR0NS4jMq6hKweOILm4pGp8pD9qm170A2K99zHMTmVjaDST4WJsS2IZBF4n8miCLZ
	vsu7i3XnkobIAQ2FdtpdO3bHbiUPgBk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="eby9sC v";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf21.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=8dWmM7JwioU+RiPlChag/Pd9eklcicX0iwHQAUM0Ops=; b=eby9sC
	vNtYBInDxxKaULXVBRhls3sCx9euuq++Wef65ibDENPr1gYXIDBvsY565VeRGUD9SSTHQ4WTUTWCo
	Dxm+JiYDVyTHDy3DUeRBIXM4zSRLdB+CvazHJBoDNnZle/Jpq8/xAFy5Bmg31e7hz0fdYNqYjy8iw
	n+bIDu3TH7tekuL5zy97b1lyOSpI/+ZfQ79yEHVvSCOmQW5Ll2SdpwNoeOMcCBXc09VVEgDx2h3xz
	6grk4P2wjNXrqEcNAqYDGlnJH+67PQXdXYPT6CH/QNnPiqAxzJ0QcDxwEhEaO83LWU5PfLiW6eHqW
	M3JLAl9hmh5jm8BYt7+dLybgJqXw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYZSk-00000001jGG-1HN4;
	Wed, 02 Dec 2026 01:48:50 +0000
Message-ID: <04f31f21e9fe537a1c0ef9c637186fec803b2b2c.camel@surriel.com>
Subject: Re: [PATCH 2/2] selftests/exec: test the argument block's in-page
 offset
From: Rik van Riel <riel@surriel.com>
To: Brian Witte <brianwitte@mailfence.com>, Kees Cook <kees@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner	
 <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Lorenzo Stoakes
 <ljs@kernel.org>,  Jann Horn <jannh@google.com>, Helge Deller
 <deller@gmx.de>, Justin Stitt <justinstitt@google.com>,  Daniel Micay
 <danielmicay@gmail.com>, Shuah Khan <shuah@kernel.org>,
 linux-fsdevel@vger.kernel.org, 	linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, 	linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 20:48:50 -0500
In-Reply-To: <20261023015345.1594514-3-brianwitte@mailfence.com>
References: <20261023015345.1594514-1-brianwitte@mailfence.com>
	 <20261023015345.1594514-3-brianwitte@mailfence.com>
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
X-Stat-Signature: 1x3dfrwcfcbpcn3cy33zbzr71czwzg6s
X-Rspamd-Queue-Id: 785BC1C0004
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796176154-191674
X-HE-Meta: U2FsdGVkX1/mYW/Rc14jAOrhamzJCCEVmwK8pocLNk+0Bz1XOUegL+DiDdf7THyOqiMr4bl7Ssotl0yXZ9OYSjqPi5a3hLegRVRGPt4Pe7Q0cxcFhOFSj1rWI9kRT1vniLQcYkS6gOLdYYIbcl/d4k5JunrYjk4Ns5r28oPPRBgkN0GBYFnzgREOIT3sby+brXlf+H+WqYGBL+VTcBD0vQ/0oyxfgml1c8Ru1Ff21brknQAeZDgxHGXNQK6H9LoUOfsLzjMXPz4cZNZ1IpSdJkVgDq8A1/EMHkJivV1S50hf+1csf8ZUoBu1IJ9tgQwbLBLpW3d//wr5Jt7Q1hRbG9UgXzy2erU2NWIQ/qa5jMlwOmHRK49SCg4lDk4xXBWPGZobB2bxrQosfqgxVZpYY1h3jM0iIzth2f3MYqRA5XluNt1+2nMvcrtJClYHJcA6OFo2AGnwulC5HqMtNbUB8nihjXhTiag4udi1dtCkSVG2VHFB5wyAwdk1uCnwcSlxnuHYbUizvdai5vd5gzfA1myuPIBnCWiKyPKd/n7WHk6c4nsfsijPy9dmGioVKqM8xc26/p5Bs6G7qQyonoVs91P5sh0jjW/eZlVPSH64NJuR7COvD1ma1hseaa+wax8MW1Rs5mvMA4d02+goFX6x6/ZShLPOHjuVZBdk05DjeoJSxaqNDZz88al1y6ohymIi0vMogUeozWelYf22Tv1yf1pLgiEP9xhSsRA/pXq6HArlsqxlesqmFPSVLc9GGmMI0Hj94tarqtJjGUgwn5VRxiKt7V0E0n9AcM0gHP8jCsdiQCwcfy9FmuQwzbCpZ1D0YR/VQbxxu8/1rJBvSEYYw0WF7uBBEe+19GaVmRNtyMUTpiBFMSfEmsRsgv9QzEOAKZV3MjGxzd6udWLb5ceAKwG23Q0WYFLkwn7/HHmnRJdE2LlL//OceIHDGN95/6LfQafsQTG8LsICH6s6f0G
 V9vr3/dq
 Ieob+p8xDBw9VQ6/ABx8kh7mMRbe3jCm9n3s2LfGdUEwH1Tv5sD5iV+Aur/eWTst6L3tY1b4Vn1EfcSpuLczhldTzI/3JpR7j8tSeAqzeRvAT0mkCdH8yRBYvY1THNDBSXpzao9m7+a0hq4RZgT+RIwCP5CL3sOiqb/TKpB8crfVbXBbnWitQRlzpAaj/x5bAp8CcmChKXawog26l3fZWNMxgAkFliNRRii6/kXQJMSj009zjJ0ojCzpwd2AszqkAdckpTv/j3J0gUH5muevvVznKbX+U5vZRZqp9gbIBG5LLF8Zj9kRl+2Q4HAdPZbaRI5boQEfD9TiUgSmzNIFMU5T1i2tUk5dJtJk24Z2tdDheQmmrhdsxuZL4snOYlp0gVh76WmJnwmnUXls41qg7YSbvfGMvp+9rFEgY8ZZBtWNCsWyr64mX0a9MRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-10-23 at 03:54 +0200, Brian Witte wrote:
> Exec a helper, argblock-report, 64 times per case. Each case checks
> that
> the in-page offset of argv[0] varies exactly when the stack top
> chosen
> by the ELF loader does:
> =C2=A0- under ADDR_NO_RANDOMIZE: fixed;
> =C2=A0- by default: random;
> =C2=A0- a set-user-ID copy under ADDR_NO_RANDOMIZE: random;
> =C2=A0- that copy on a nosuid mount, under no_new_privs, or in a new user
> =C2=A0=C2=A0 namespace where its owner has no mapping: fixed.
>=20
> The tests use the kselftest harness. The fixture keeps the copy in a
> private temporary directory and removes it on teardown. The copy is
> owned by the caller, so no privilege is needed.

Given that the kernel does not seem to have any
selftest for address randomization yet, I think
it may make more sense to replace this very
specific test with something that tests more of
address randomization.

The execed helper could also test that its
executable got mapped at randomized offsets,
and for the argument block we could check
that both the page, and the in-page offset
are randomized.

Can you re-send the series with this test
replaced with a generic address randomization
test?

Also, if someone runs all tests on a kernel
without address randomization enabled, should
the test return an error, or should it just
skip?

--=20
All Rights Reversed.

