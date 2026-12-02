Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA28B606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 01:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=QLQgUEKw
Received: by kanga.kvack.org (Postfix)
	id F31D16B05FE; Tue,  1 Dec 2026 20:43:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE3176B05FF; Tue,  1 Dec 2026 20:43:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD1526B0600; Tue,  1 Dec 2026 20:43:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B71986B05FE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:43:17 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 319FBC013A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:43:17 +0000 (UTC)
X-FDA: 85497345234.25.F5C9927
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf11.hostedemail.com (Postfix) with ESMTP id EFBB140002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:43:13 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="QLQgUE K";
	spf=pass (imf11.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796175795;
	b=dUKy1XPQDMQ9fFpPYyxhkHNnu2MIIodTpq89/hI57asJ33ngdim7r0+sosLXyz7UVz0Qe0
	mszX7y3DQulme3gwlZ6sckNcGzTIu5UZ4FRWj2WRtvYQTaKsjJw3EcOZWWLk+ayllR59sX
	D6GqV02YliwnDhqkhKVFKngaLFPLZPU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796175795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zwngex7tNsLbAf2I3CuE9ZOU8rbQaC0sGITlu77T5k8=;
	b=194aRsNgmW3PC/XLQfU5MdTHaN4MEvS4DEx2/68k0aNUJ6g+/nKub0kdtIE/WQv8zlnTMr
	F5OfG3RSKtOE+61MowRRBitGNZjGw6JkjxpW2tGe/zXvpkK1dVw3EARsi0eP0sdpDkiJPJ
	gXUmIHigG6W/+oT1QIvDsIDCl2hXuko=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="QLQgUE K";
	spf=pass (imf11.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=zwngex7tNsLbAf2I3CuE9ZOU8rbQaC0sGITlu77T5k8=; b=QLQgUE
	KwQSnPPb8J+oB7CvtCJLVGN6FiS1zAUFgdeW//utjWTNAAM0dLHVUlVAcglE/8pS6Y7TvAns6HIzf
	Gw1vVwytyE7cS3FsdtRva5OE3Buk938BWfaZ1nTzFZJo6LmF/4dWqACLWY7FCsye/9xZxeIpjC6fc
	FvRR+pm4lLu+XcShCpj7mmcz0+Tyhh2HOGbyJ5Hdr5N6GeLqmSS3GQUnaN1Q0aG805J+3BvXThsoF
	oN2p85ZTYAiJNX+KW0Mk01e3rmDfTzbKgtJqEYrsM6xmgZP7ZxPqxekdF5hoR+d14JrgLPi1tuq/k
	WeZuj7BhbLLUSHymjg97lOQjOm0Q==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYZML-00000001jC8-2fnx;
	Wed, 02 Dec 2026 01:42:13 +0000
Message-ID: <c4d5915a76f96a9f68613510e4647e93f10e1b8f.camel@surriel.com>
Subject: Re: [PATCH 1/2] exec: randomize the argument block's offset within
 its page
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
Date: Tue, 01 Dec 2026 20:42:13 -0500
In-Reply-To: <20261023015345.1594514-2-brianwitte@mailfence.com>
References: <20261023015345.1594514-1-brianwitte@mailfence.com>
	 <20261023015345.1594514-2-brianwitte@mailfence.com>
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
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EFBB140002
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: wj4z7zx6qisdpfed3z5hkxypwnuzgfgp
X-HE-Tag: 1796175793-985323
X-HE-Meta: U2FsdGVkX18N/5toPRqQLr1xzZPDZCqm6oeBwpXgQp06qZ+c67DlD1LfuwMyxvTQgRFMl62h5IYbSrdWCNjUdCjFUp75JYfJl/OQqal1LEYxgy8ZMKesRYr9GW4mAPAkgy9xG+dLVjmZbKX5Fx8itzSZzNqTt5wp2SLCvr+gQ1uJM1CkhnGwPAH8UCRDz9l5myviWVWbI7B4c7RBHKxdNjA2QMfJHXVOwgRqv4SbgNkQPxWDNqwnbnjuzn/9Ez+iHs79lUmHLT8tqe/HLiQWY45kbaXkQzOE+pPeaFU0axWd/jcPmb+hNUyq/aYpV06coWImmPS3fMDFw15RrvxDG2Tbhq3bMc3/8C4WxTXOcjTR7Yx93qMMZiDwFHvqXNIW7zrXpVPTlDOLUyPVzu5z9jzO8kUThORd+TeRn7fjtbUDB6RQtnWJwX/icMbXzPRLY8F0EbQaI6eoC9Kwc36+VUOPOWKl3y62dZ7BklZL4tLZFq18/ufpKvJrSjXEIije5indlUrf+3bfZRA7sWWNNWX4lvuHGC0JF1ne/LW56Oyg2kFL1bDIoWPKPcdm2D/irVbFGq7svQPE8IqmFjINkLKWlVkGeoVpexoc+NO207ogOFx9WzKzuGweDaevU4taiIkJxjvB2E/dgB3QsY0htO+StdHacD3giNry2F/DgeKNVahJHJk2OSyOoytQ+ZBr43totZG+F63VdR9bLB1+9gPrfJj1BxbEbjmLA3Bbp86fuf8UFL0pazqzwxsNYZ1btZV0Ys2HmVQoIKZmui3ByhCaY8Ya6DJwMbn5t8c7W0Mb1TqXw/Ec4tEbSY6OjXWqUgg1A1OJxkf21Jj4vt6r/uX9cGDfhiRXS7F0GnUUK3dJ+8LvSBzhbB9U9tYI09SnYn2Lb5UY3ig4VxAJIYoc1YdFhl1wDaDjFTCAAnDYK9LjjY4mbe5hF1ZFPcFq0bg2xqa2fvfaRRC1auvSrG8
 6NvzLM8a
 z0ySqgYKPq/uQdQABw1okheKbisXEL6yGqwfXNaM3JxQbNTdTSisIhCk+ZexoXuHQ1I8Lwp5Hyd9Y5qNvgUHfp53scqLapRmmTmUTJRLv3h1MC+ETbMmRdCQMOQ43wD+i5C/1o6jCZD+CeWWZBiEEdjCx1nDCS4FqJo3lb0hVGVgwmXV43b/ZwZehhOHTHkHdDIGld0SKshQtIxgwYJ1fNllkHOhZZIK0sJ0Bejf8AUPotT831crIxhwOi/WoraZr+N9H8xz5+ZDmIIVZ8RJ1o6oPs+4q6IJu4U5Ivk/Bg8Kf9gwPt4pZ8W+w6MDb0aTZmVyUUNcrZsfLzFtVnMXWC4yWQfxQsamrjCsptpNQbHHeqtoVNCa44+32rgNmm5M/Q6OIsSH7sqEgugYOKsNa8k+TB6Cptxgq74YvZUut9GWFLyyGYp8nAOYs0qOS59QLWpqxtIwqm3d9Galw1XMm/+fS8B8SeQDIGWcwngYcgE3d9hReFUM6TuRp7GWFMMVpsgt25EjiB1XCLY9rTcIYShSzQypTv9E17vJarUJI5M9bm4R6vHD1ZrwAd2971p0BBr9qPPH0qdrOQtMs+lPGXrPlJrKXZx4oq9Q1g/HwRIigy6awhiqyEPtCw5ToGOPCPevzF+NKDvlFoe49XF1sXpQ01SWP6IZbjsv170//N0CAnHuApB/HR5T25DgQT6zJm2VAquGWxkvIIteXLO/Zu/E50kY/8zecC1Pgc+agbWm16k8njt+eQpdqnWLvZSEz5U8D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-10-23 at 03:54 +0200, Brian Witte wrote:
> bprm->p starts one word below STACK_TOP_MAX, and setup_arg_pages()
> moves the stack only by whole pages, so the argv, envp and execfn
> strings sit at the same offset within their page on every exec. Three
> execs on x86_64 put argv[0] at 0x7ffeee30af9f, 0x7ffdf3709f9f and
> 0x7ffc871e0f9f.
>=20
> Lower bprm->p by a random amount under a page before the strings are
> copied: about 12 bits of entropy with 4K pages and 16 with 64K.
> bprm->argmin is derived from bprm->p, so the argument size limit is
> unchanged, but up to a page of RLIMIT_STACK is used.
>=20
> ADDR_NO_RANDOMIZE disables the offset; PF_RANDOMIZE cannot be used,
> since load_elf_binary() sets it after the strings are copied.
> PER_CLEAR_ON_SETID also clears the flag for set-id execs only after
> the
> copy, and moving the strings then would mean copying them all. So
> bprm_fill_uid()'s set-id checks are repeated early, without its
>=20
I still had to do a little git archeology to
figure out exactly why that test is that way
in bprm_fill_uid(), but a little digging made
it all clear!

>=20
> Suggested-by: Daniel Micay <danielmicay@gmail.com>
> Link: https://github.com/KSPP/linux/issues/283
> Signed-off-by: Brian Witte <brianwitte@mailfence.com>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

