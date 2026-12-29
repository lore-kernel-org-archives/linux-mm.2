Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22A2C606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 00:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=W3B3p9Sf
Received: by kanga.kvack.org (Postfix)
	id A68D86B00EF; Mon, 28 Dec 2026 19:01:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A19A26B05B3; Mon, 28 Dec 2026 19:01:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9306C6B05B4; Mon, 28 Dec 2026 19:01:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 58AB06B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:01:09 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AA1F614077F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:01:07 +0000 (UTC)
X-FDA: 85595065374.02.1ABFA5D
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf20.hostedemail.com (Postfix) with ESMTP id 029831C001A
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:01:04 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="W3B3p9 S";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf20.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798502466;
	b=IfoJRwbcqIFfUAQL6Udykcoc1Xl8HSP/1EFgnga42jt5sik3ud5VH751o8+jBtWvGrvq1B
	yrw5OGxUe70J1ggxtae/Sw2qAmV8Szj6w3kV4+fCeonDgUjDqoobvedocSgtPvOdpbhzVG
	uOrYG2cWquAovUAbfvB53th33B+/JmM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798502466;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V6lULpJPZ46HFypglcgmA9DJD1G+b3zEZogeenWXZgU=;
	b=vCo7LRitZINNZlcxnxOTBqnL/7VciyMWD0hw92yELvaiYcc18cch2BoQBaYxeayC8AvDLp
	AKhjhKob9VhNC6e1MVkWHDXJWjKAYGTjsT4/5ix5Tz1fmg2DLUNBWuWYMCLhz3UJxbrE09
	n9vtHGscYG84WaylJALUHMx04H+bOjs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="W3B3p9 S";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf20.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=V6lULpJPZ46HFypglcgmA9DJD1G+b3zEZogeenWXZgU=; b=W3B3p9
	SfMmLu27kHQuud0rN1kvvwA8IjXFt6tVbibqKRZj4czvlUGL0iZ3mSdr0BEzWklVEoAft/zJSrOaI
	RkmigNGy1yUexU2QUUra32RhPBrDrYq1ofGeA7fMxLGLzAp/sCZLykxBSuAenD8LhkjTd6ezcGL8d
	qkESAmTKgQIeU3n79S25aaCom/SxoLp9wFKxX4FNcQ6t7HqmWgN//Nhjb4e6Rchggk2Kp+CpvuZEw
	rlH6WTdFZJfxC7ZKEv/lG4gRI9kJmTms32dpF65P0gkkH9BkK5cMEW3YpW5sPoeEzjI1B5xMtzACp
	UcrvDXnbL0UqZVZkjj1Oxf+1bJ8A==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.1)
	(envelope-from <riel@surriel.com>)
	id 1xiKdf-00000009s6J-2XFK;
	Tue, 29 Dec 2026 00:00:27 +0000
Message-ID: <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
From: Rik van Riel <riel@surriel.com>
To: Barry Song <baohua@kernel.org>, Matthias Goergens
	 <matthias.goergens@gmail.com>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,  David Hildenbrand	 <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"	 <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo	 <harry@kernel.org>, Lance
 Yang <lance.yang@linux.dev>, Johannes Weiner	 <hannes@cmpxchg.org>, Michal
 Hocko <mhocko@kernel.org>, Qi Zheng	 <qi.zheng@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Kairui Song	 <kasong@tencent.com>, Axel Rasmussen
 <axelrasmussen@google.com>, Baoquan He	 <baoquan.he@linux.dev>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>,
 Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon	
 <bgeffon@google.com>, Steven Barrett <steven@liquorix.net>, Suleiman
 Souhlal	 <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Date: Mon, 28 Dec 2026 19:00:27 -0500
In-Reply-To: <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
	 <20261227122107.169580-2-matthias.goergens@gmail.com>
	 <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
	 <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 029831C001A
X-Stat-Signature: gdcfwtcerfeayurxkgh8swshkc7wbom9
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798502464-198350
X-HE-Meta: U2FsdGVkX18ri+TfulIz97/icEuRlgKl9N0vm8WtTp2ZyyTbzA2ApmD5nYqJFteg/7kZ3x/ff9ps5MsDB0ru32GPjN8vKoiUcFIqKQ6s27F1qh3J0HeSpTo3htgdoz6awHykVb9I0PPhegFMtoe2hMt9zpkrVoP7jYYTZPDwKEgmoplTQzOM+26qlY8NaUgbgisgdKu/CZNj/3g9q9IP/Ky/md/gQMEs02vMTLkfQGwk5hyfu61nQ4YWO1fqJyK4LJ4yxFLSwYS3nSgoUPSB7NULXNXfGzyGbcg44YSr3gq8/LgdoyrWHJawmy7ssSzSfc6kRm9Qp60/yX+mxUYEi5l7RM/hSF8KutEwZfbMHKzjz96caTLiIq9FEDGgE7lq1mugwAKD2buxHgztK5qaO0cBDi9l6qkP2hvXTAjI+3XQxZhh2HWsAg8T5yD4arrQp3wGouK5+C7oe0cndrSi736Q7xSO+Cxk+wzGSXPItKE1dhSvfAPx/oa7X+xSjSbG1z4jyKpjQ0cG3EoyhNFfKbrLT2D9rQLZ1rgAtKUFlKOn+uFNGuxoHuJmVM+3f7iLCoXX+mw2HydcrJXqfcnjQqPNk/LghIZMe6yA7vmV8GS3gTMQLmEwKlSholrd8gEpbVBra5AOHMh+pb/zTTg7/gmYY97Swp30jpXpuVoHGnyrZHtbvAuLj7WRGNf+qiI7pXeIVN0qH+qSg1ldECBMvFhRnI+6K9Cnyz5B3tSiiLlPAF8lz/5Cfe/nbilkATmIgoVz+CJYp878f9eZdd2VF6q4nOshjA6F44+9Roin1Qq2mIMd0iJvXEfrseBgSx6umfR4EGiayKMUVDDiQH0YD+5/PWFjJyWCqFC8wkbCJVuPJYS80wp/32bo9ZtKpEWuz6WiydHeoqVQMUC8Ml+FZAxPldXFhdkWmbbk011pV5MvQGabFH+rVsNGqEO/wX805McE61gJjEV7pFYROaa
 RITObYCH
 F2QiBOqJwRRYkBlvPOz3N1KdFvRwX2JPtdqo6iff/cpBl9NY0jSpZfYwy+uwUhHkfImjTABSEp0jopnCAvufZ69aJ7px0SPhaw/JZ3h8rXwlX13eMpME6K5EC17VBphGoL5C2AsNF/K+cht75Iux+olz+88uBjgr0o9jHdPLEKXMfGVo71TH5T/xzbwzqeUhHxzafS6JQ2AmF20MytTXtndLj8N5bGTNuMZ4+Va4W5Xu8imJs0rGxJXqa+IuaMDAwMRzIYemIDyKQqfU5LZSZDa+YKMIp40PEiKDFqKOLAW9NHKHRljZNIW5fhYnwkB+NmV6Has3nTF+FgSXtf3xOQ4NrpTC6L/uCIGl+xXSrF66eZze9Jdjzzy6MnW2WLCTcwiAU4TZFaZ1HgJE9AKtYFKfMy4QOJqSElgQUHSLdmNG2SrDlQxTHyj5zRNZVxWNIvUk5K4JjeTT3NIsjq9fgh/9rjwJQuuBIjHiVY51Z24PfnbaAsqsldKTEBXZfMAlAVapY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-29 at 07:54 +0800, Barry Song wrote:
>=20
> However, the fix might introduce a regression in workloads where rmap
> lock contention is rare and we would rather skip contended folios
> and quickly reclaim other folios. On the other hand, adding a counter
> to detect whether reclaim is stalled due to rmap lock contention
> seems like overengineering.
>=20
> Could we wait for the rmap lock only at sc->priority =3D=3D 0?
> This would address two concerns, at least to some extent:
>=20
> 1. Unnecessarily blocking on the rmap lock at priorities 2 and 1.
> 2. The potential impact on kswapd, as pointed out by Sashiko.
>=20
> Would priority 0 alone be sufficient to fix the issue you reproduced?
>=20
Speaking of rare, how often do we reach priority 2, anyway?

The kswapd thing needs fixing, but priority 2 might be a sane
threshold for switching direct reclaim to waiting on locks?


--=20
All Rights Reversed.

