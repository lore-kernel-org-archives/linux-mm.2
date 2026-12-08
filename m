Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F5D0606A339
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=nJuH9Iex
Received: by kanga.kvack.org (Postfix)
	id 43A276B00EF; Tue,  8 Dec 2026 00:19:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C3306B05B0; Tue,  8 Dec 2026 00:19:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28CD06B05B1; Tue,  8 Dec 2026 00:19:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 03FEB6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:19:58 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E1109C0B8D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:19:57 +0000 (UTC)
X-FDA: 85519664034.14.CD91933
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf08.hostedemail.com (Postfix) with ESMTP id 32280160006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:19:56 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="nJuH9I e";
	spf=pass (imf08.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796707196;
	b=05Ikaterjjwupjs91b2GiUq+2tKnpHBM6Kbd15T57eaZ0WVvJpWgg+NC6uacafGQos4fmt
	Fn9FeXK82c+C6hc9KCIy5t+8vJMXoCQOGY9hjdtRI5cx2iifNUnzf/fshMUJMQOcmpYDeD
	YvjPt7GglXZKUF89G1MB4/EVF7WhX18=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796707196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Nv70cUAVnjFlklFDyethfBw6yca7BF+WgXKq5wlmmM=;
	b=m4Ej/oD9GocwOZb7Z1p1FGCGeoN1tqK9Sj85nifrXNaVAarEK7FOAgxvuOET7FGDZOJmXP
	cOnYkxmITawLdmHapYUsJ1ReOZnieAg9sVzrFkKQQghOTx9GJLpzJaCfogJocYTFXnWW0F
	e7pIs4SSSo5WhN7zxQnWnKfj6/WzPjM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="nJuH9I e";
	spf=pass (imf08.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=0Nv70cUAVnjFlklFDyethfBw6yca7BF+WgXKq5wlmmM=; b=nJuH9I
	exouiYMTk1TaDgKF+eCqHrwP9KTloyy85B3JeTq0GKNxwzqboiH+kDmwF2jdJXexw6t+xIrrXfp6B
	DCbCAtHl1NFJO8MssNVsJjrA3xqXHROcDMsHEbfhzYpS2C6cSDmykvD4BewiD6YQKUUeEhFU05Uxc
	Ra7FqDUCAZHpp/3RP9Dk5oe2pXRDGhOtuXqZTZBughb9ur1G4vU2CWSozlfmlTWKdsbyWYg+DlKwO
	4/05XetGSt37HGO79S6g/qj0IwLZqmdI3V1nkfEHIWhpFKLO9ueA504daI71DJUMo/bMw6GLU6uW1
	9ISKxgGVBvW//2m68ubaJ9+YD3nw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xanbg-00000003GQ2-2UjZ;
	Tue, 08 Dec 2026 05:19:16 +0000
Message-ID: <432fe201a7ba7b259891c591145d6f41db45e79a.camel@surriel.com>
Subject: Re: [PATCH 4/4] mm: page_alloc: convert a whole block taken by
 compaction_capture()
From: Rik van Riel <riel@surriel.com>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>, Vlastimil Babka	
 <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan
 <ziy@nvidia.com>,  Dev Jain <dev.jain@arm.com>, Qi Wu
 <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan	
 <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Brendan Jackman	
 <brendan.jackman@linux.dev>, Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,  Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Date: Tue, 08 Dec 2026 00:19:15 -0500
In-Reply-To: <20261207182441.2810512-5-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
	 <20261207182441.2810512-5-kas@kernel.org>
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
X-Stat-Signature: d9bk4wht7co9so5x8mjra99rf7pgh3xp
X-Rspam-User:
X-Rspamd-Queue-Id: 32280160006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796707196-265832
X-HE-Meta: U2FsdGVkX1+d5BJxeANPJlhRQe+I1hNvZwZLQ1w28WmYLJdNXcp/ncXqtHr+KWzlJeImt469yB/q0s9z6xaMl/rpssX89IdLq6EIEYUCUeMgI5IF3FOnSn6Wpq+53gv/YYDAkXxnjpGD5pdffW7DQX4aB4AaVEcc70kiwA5/ufdA/MxpXkntIiOpDCaXPjogFyReVTs+tN3Iec9Ul7uoyVWn02jR72Vsoho9ke03TOzeLevIXhd5JPhuctr8hhQpTd6RmhG6b7UwEC5MvePEwbjHoRSUuFf4p0eh4rMzBWLbE//OTrsB05J0o9PjCHMX2LvvUrnr2INZGBAqofKfb9FuCsFtYfxlPmde1asuv1p+RLk9SC8Rajq0PPoovt/Oo5hizNE17yFu2L6zixwKJG2gHG3sujT514qOc278yxA2e7Lm8StRU7kc+k2ilv8jsAqRZ7okW+xhseYC5OTG5b6HmbTKqvHxRogtDz8gmgAiTBWO7rzsK1ysWvrPVE0kbLiw9D7eipdph9ICvtR+jlZyqwpeF9F/fvySKsaGjTwyDH6eKh+OcIRXTg6okFWYsTC6ksPP3AAkExymaO/ZcLcEMBzwprzyio96L40HUeJXvcOjLkDmsK39TSOCWpF2dbJYh/90OIydG7CUByudoX8wH1NtFQKTVSEXpYgsMdk7JSPKeyP/rpQxen5+urby/MQQgBt7dMTrX2jRN6LQ7ZCi20TknTpc5aqhbAY/HBFHaBKCvE/oRQXeUgczq+EzpIb6yHvYDswkrw1RCEwNCntmgk16XU83+A6lqa3EIWg69ZqgM0Cur+kQ5K5n/Sc70Ae3erFwzViTrCVlqgrM6Z5ecRKf419tf7mtPzi5sc3BedPw2tSRuCHkRhwSjXRIC6Wkl7H8V92eqYV0wsE+He5/uURoYtxkOVmkMgKlgH60YlyGQnH5QpoedfomPmRHUmertjTGmAWTWF4qw3V
 qPmC9o7c
 IWtvlheg5FPFIYZ9xMVhe5JOXQW7omZm9sZk9PDy+Qc2FFxur7IX15mTgopXxV5/TqX6hQZl9vopi8QSDVvgYkN97UvFPnEkpnqShGTIxPSpVWGfVUCSLny86H3GEwHJcNmpwE9futhicqMDXxTXRoFvDFeT44wuoqIg7YRS61g9gwR3JbqknTlkEmP/ewN1Ncjrw36NCeUNjf/tf0LIeTagFixapruPGJSbg0OgvCyN9KHl/cm9Gwu03uOmz/CijZgkWfCP3I7OURY6GOz6Uabh1Xz3QSoEM6UqwthsmXZhEAMPYjKQ6dtfFWYMcOWWuOp6z/nh07qO6TRMZ8k05IZApZX+qp43j4Je6numBeg6ktZwh3jf+w6VbOQfTmvpL+tiZdAXImUdnc5hxN0wiqwIoRENWXRkFFeb6fQSCk5s1DLaDSqk1VnMJHzZdb0GaYKDMU3+3lMYOjKoxmJK+cfzf88Q5ACawS462TNfhTxE7efHD1AYrb47KkIgILMQwRPfchT5Nbu+oIufUuLBkvKKhqBUi/yz7fDNTRoho9/0y4pUA+2EKy26K+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 10:24 -0800, Kiryl Shutsemau (Meta) wrote:
> When the freelists give a whole free block to a request of another
> migratetype, try_to_claim_block() converts the block to the request's
> type.=C2=A0 compaction_capture() hands out such a block without convertin=
g
> it.
>=20
> That is harmless while the allocation is freed whole.=C2=A0 A partial fre=
e
> puts the pages on the old type's freelist.=C2=A0 A THP that captured a
> whole
> unmovable block and is then partially unmapped returns its pages to
> the
> unmovable freelist.=C2=A0 Unmovable allocations fill them next to the
> THP's
> remaining movable pages, and the block can no longer be compacted
> into a
> huge page.
>=20
> On a full 16G VM with slab churn and defrag_mode, THP faults capture
> one
> to six whole unmovable or reclaimable blocks a minute.=C2=A0 They take 67
> to
> 171 such blocks a minute from the freelists, which convert them.
>=20
> Convert the block as the freelists do, for any pair of types.
> HIGHATOMIC, CMA and isolated blocks are never captured, so they are
> never converted.
>=20
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

A step in the right direction.

Reviewed-by: Rik van Riel <riel@surriel.com>
--=20
All Rights Reversed.

