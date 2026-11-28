Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 915CC606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 16:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=WMVs8/AN
Received: by kanga.kvack.org (Postfix)
	id 86EA56B05B0; Sat, 28 Nov 2026 11:37:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81F246B05B1; Sat, 28 Nov 2026 11:37:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E87E6B05B2; Sat, 28 Nov 2026 11:37:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4498F6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 11:37:19 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0C4FF406F1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 16:37:18 +0000 (UTC)
X-FDA: 85485082956.27.5F104F8
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3880C40003
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 16:37:15 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="WMVs8/ A";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf11.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795883836;
	b=FxKelU6u5jukS3eW0/gNLW2Vtg0C5ilWS/0+MMAhTHa7IBiJEBNnAQ+dOVbM/h7VTypkn2
	LV7fU27Mjf4jCvIEDidetUOnSBxaizzTao3EJTDKsJF6ZldJhvPCU5ODR8im2agHy8KmHj
	LzUeT+neMaFO1Q86y0uTYPdf0hIA9ms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795883836;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PSugv26hSO3nTw6NP1ZPqYzhL0ju0QuL8ubdlysmRtA=;
	b=lsWBUPes6/+qegCrG6b5b+Smrpjo/SgYCtbGt3CIw4fcsTtlVjpbJ1ZVoDGdmQ5ZxyBWwV
	vBLrK2phaOiEuSVKkvrX0qQ+voMRcll8sWCFEaBz1j6NFlHFGMp08B0xnoN9EYxELjojwc
	elwOdp2q70jswucg3DMnnN4NaOntIn8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="WMVs8/ A";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf11.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=PSugv26hSO3nTw6NP1ZPqYzhL0ju0QuL8ubdlysmRtA=; b=WMVs8/
	ANOYQcyfhELxIlejfN5uVVKi6Sw4zQMSxcLSHs4v0gNDa4QkEvVcn29dlMBmryYm4A+fEgRCzqMiC
	+C+MDnZE7t7fNFK4NvxSTD7m+PPD0n34IUYoSXw0AvkKoYuhFOSvRwodV/ZZ5m4nByGgFm1ZsYJ73
	411IMYy8dh1NvL0WElT7jD3xvzrxlHZ6VJKJYpONBvICT8xR5MKvgqHyReoqGrS9JXsFjYeRHjM0X
	/O5apS5r1YAB27LqRARXDOQEg4X95VygSU1aqThkmiJ3AWOXPQ7j/+KYLi3ck18TjRlUOW8dwpyi8
	szCZxo23PIOl4VJpAMYdjgF+mNlQ==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xXLPm-00000000T6n-241E;
	Sat, 28 Nov 2026 16:36:42 +0000
Message-ID: <8b372e6dbcdc0d8cec43b832fdb94971deee9c19.camel@surriel.com>
Subject: Re: [PATCH] mm/vmpressure: exclude costly-order reclaim from socket
 pressure accounting
From: Rik van Riel <riel@surriel.com>
To: Xueyuan Chen <xueyuan.chen21@gmail.com>, David Hildenbrand	
 <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"	
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport	
 <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko	
 <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, Barry Song	
 <baohua@kernel.org>, "JP Kobryn (Meta)" <jp.kobryn@linux.dev>, Johannes
 Weiner	 <hannes@cmpxchg.org>, Jakub Kicinski <kuba@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 28 Nov 2026 11:36:42 -0500
In-Reply-To: <20261127-socket_pressure-v1-1-1d3a60c1dbb7@gmail.com>
References: <20261127-socket_pressure-v1-1-1d3a60c1dbb7@gmail.com>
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
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 3880C40003
X-Stat-Signature: 4g5miyx3hfhoioqapd794t57a1dzqib1
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795883835-2353
X-HE-Meta: U2FsdGVkX1+NbTIt+YsGznakrtSqGPHXBnGyvJqA0CV+TKsYK2Z6y4sSP5EZbdUkLmuZJlOWFOhxsg1JcyytnzJ8jmOND/fQ64cG+WJNzvNL/k+J5gyJEyKCylOBg4JiS8at+3MNwhBDNQ0Y64Fj3I1hETuguONd58Q3nCrdnukUXPgpybk0kE1d5HMjgvWwkaHSj43sj74Cuqpc5FubxBgPhjOdQZ7Wzn/6aqWmpJV2zKkMN4Lps2zRNRE7dgep+9DVaaai0kpGUJ51LXIkAz2t+Bxbvq4G5G6EB1q3rtHgGeeUhGQJ07ltqhZYgPhYKFTlGnTbl0Mjn80jRe0KyvsfsV+ceeaVnEu5NWhOd84IWy3fV0wCIjUnRmCuyOabq9VQJYNinsatQWEzWVy8cx3NNMIboqIiwVlg0h4etJw+/5lXUZxDNVQdjeKxq1Tw4pmT9TFhBLwzw4d6f5RkUyuDr44NZlIWKo+p5sGwAoQRn3TdaWp0eDZDWP1UtGKtJZo49+I8uqcDT51hYzOWz8mc1LFBCw6SdMWC4jIIQEACTCaZ4D9wKhmcRPnajRaFfhuTdp9s8ZoLXfPoFTAyDoirDkkOlkPiVke5WHk4mS50rIvMSAGF9PDhdn2nI3kvzfK8xZpJBUd+0lwrNAYnzyC4LBmhXJrzc4zik1XP5q9oK1y//nDKTU3KXQ/Cvx+dUHBUtjh2fmOpX4Eo5HPATWnCHPHRy5rYoNNP+xo5Ai+qC/yiFuGqdCIaT6rb7pkEbSgUMSm/p/ZEFOhlpjO52hyKGrmbqkBGbf2E2ECTb/Ld5f8aTWVWjupRLUDHOsHUjd5IvDYEYXxVOHJqTTZ7DYSQ2Xud3fwnGuGd0Bv2Rk2vLCUAXP6FWVJpYReGgDuBMgLzDl5BJ53nKIUkL8Ehj1fJAgFB0srpuw4Fbj5RkuMEi7YRkEC6s/8zXNNGY4vt+oLAQolIN91S4tm4arL
 1DLSM+lC
 3IlzHihVWZSR3FChfHDdiQAsWrHUpsI6us5tSZPjVlK24AWU6EjpkFFSxFtXyvas+fG6IefFbIR8BhmjDqn/bYy734KQlMPE2/W4O7GzmVPtr9bbzbYxgR1K/NOZWrVp1/Ps1NjSUgcO710B2xpkSVosgiBWTRjsHrETLQEMDlBcoS09ye9sxkkg2X4XwGldeEWHEjtlxtMv9YBAAjnGgUZxbSoq6ZPn4efSkQ4GPBOddhCmnt8BYVY8YjVatIYgGjg44QaTm+wT3acNZsE6dE4ydy7K2tHM69PhxkoruMpSziCoKArU/jbY7qLiRZPbfG5r1bbN9GiEsPnceTRg2c65U0QdoBdF9ZcMBL4/N81JyE0jw7ZFmg1mOYweAS+qxvjTq/q5bqvIwjxxXajtNaTA+5wLhtYnYLgHvrcq6kLczAwGiFcSvkt6paOR+Q7CYVgAHeEuseeZfAVZfmf/rchfmaVLuTNtJrGsGhdxhSxeyhmU7VSpOEx0rrhc1WG6wU8uUGP4XbpgBVgHcgR6KyPFJs9OKzHYtO9NjQ+FUDGuIDobjiP8tZBhJegdpmd1/kuyxmveAPnhrb9NUcBQSU2/EhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-11-27 at 20:27 +0800, Xueyuan Chen wrote:
> vmpressure() accumulates reclaim statistics but only checks the order
> of the last sample when closing a window. As a result, costly-order
> reclaim can still trigger socket pressure indirectly or discard
> accumulated low-order reclaim statistics.
>=20
> Skip costly-order reclaim before updating the counters.
>=20
> Fixes: f2a950170f7a ("mm/vmpressure: skip socket pressure for costly
> order reclaim")
> Signed-off-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
>=20
Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

