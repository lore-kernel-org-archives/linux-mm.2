Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ADA1606A689
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=EX4FBIjK
Received: by kanga.kvack.org (Postfix)
	id 08A7D6B05D2; Mon, 28 Dec 2026 20:34:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03B536B05D3; Mon, 28 Dec 2026 20:34:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E464B6B05D4; Mon, 28 Dec 2026 20:34:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BB0396B05D2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:34:32 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0CE8BA83FA
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:34:32 +0000 (UTC)
X-FDA: 85595300784.04.9D6F13F
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5D6A220007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:34:30 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="EX4FBI j";
	spf=pass (imf03.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798508070;
	b=FGxBAd+mSAy6vPO1/b2stvS3s6mK6Rl2YSDWR2+KAT4DL9q0fgq73zUy9vjWxy8XvSWPxT
	gdo0KxyDDB9h/PXz52Z+BzNClvd17mHQeGWSTSvLdZAtqaiKhF8nVA7xceipAUbfcU+r8Q
	fypDtnw9XvTTgrWloGVQF3Acl4faVMk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798508070;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W2Ngngz2JPXy0yxDpqZ6Y3+nlp3IgKBKQ85xMd/yDxI=;
	b=Z+w2UGcIDsLb9kLtPdOSNAIzuJrumjgWYjBuDkHbIsnQovYS9QNMJR/F2wH/QQjzZjzGLb
	Zy8czjPxDd6jzzGWHPo1pCygJwCGxscC0zw3lWcUx8InKgEhf0hGY+LnwHJcj3T/6ecL7m
	G8LcWCQOQWMWz6TXLkiDkGJWzw82VcI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="EX4FBI j";
	spf=pass (imf03.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=W2Ngngz2JPXy0yxDpqZ6Y3+nlp3IgKBKQ85xMd/yDxI=; b=EX4FBI
	jKX+jO+VkyGsjbcJWMYbbrjYK5QXdDqplpQFjwfwvFRWWy9fXUg0jWJgIfz1VOFML7iji1ujZbca4
	j/N37kX2yZnQexT0xdINKuRM97CvM3gQ86lt1ZcFCCsQigPq0YXkt9uhVeYVL75aK1wbtPEKtlfrb
	ycp+uJGQAOHlK3unF9VO+Cv5tQtz9bOnogy6g98B4Y2tx2HIQtMHBJDvYTDBAuUOB3PVfn7tBd1OW
	Zu1Knj2E0KEfQzU5c51t34b9IrkobfAsExDxTcH+HHbE3kMEOhgmva+1to6s9TPUrQzAgpQW2NQnh
	7ylyN7OJkQ9DAY0Khdh2lVG4+Bmw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.1)
	(envelope-from <riel@surriel.com>)
	id 1xiM6A-00000009sdW-3TTK;
	Tue, 29 Dec 2026 01:33:58 +0000
Message-ID: <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
From: Rik van Riel <riel@surriel.com>
To: Barry Song <baohua@kernel.org>
Cc: Matthias Goergens <matthias.goergens@gmail.com>, 
	akpm@linux-foundation.org, linux-mm@kvack.org,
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
Date: Mon, 28 Dec 2026 20:33:58 -0500
In-Reply-To: <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
	 <20261227122107.169580-2-matthias.goergens@gmail.com>
	 <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
	 <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
	 <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
	 <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com>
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
X-Stat-Signature: azeo69s38et9mcztsmhcy7ms33gbm5xg
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5D6A220007
X-Rspamd-Server: rspam01
X-HE-Tag: 1798508070-292469
X-HE-Meta: U2FsdGVkX18WsZFS6aGLgMLVn//H5Zxg7TKx8Vmet5hcIn61ZdloYPpFLVhu/z1OuVxbW8tRJwxeuI5cOpGyEwxrNnDpznTeFxbhrUMQjp0lKjcWBgtm0kXXW9CkxVHucNqBC1svarN74wunphDDWHBFMvesL7H0YTmnnohvYId0HYH8kZeWqkT2QOXPBLDmqFo+wWLfMkMGIYrxwLQ6t3wrVBOCXWJ9/BvB4869VzYRsKysox5Vk/edHAy6cAWv702foN5P0djeUCsPnVKz/zwA0cvLCP8rlgQMuWO+NzG7QNXQ87oXC6ZNxEIkM81qus/q5BeZRXnn6scXhEdPrN+O883KBT8X6t6dzLPJSK8CT2mYJooA30EQ1TTbd4IzorzoFewttsOidUQqs34wqE1GZOP/fhHKRexyQWKpwiOWvozOSW+FLr/C7PCSptApiGjJespWhoALKwSEGGUthKp4+EG59pKcrTtk1BDtxj1nImOKGCFtKhQD8/AXG/d9k0R96KjcUvo/uYVLX5mPxWL5aElT3biqtkGkKh+b6TY7nEPD+BdArd8EdF6/xPaHJsyvaFhSjYz1k4Ge3z/OnhdegZdnnIucQqpodmcD6WtQSsY5cGrIVGDlbC7Lg24oXXYRjiwhnGJy4JTiNu7zJPuVQuz85QGhDjK3sDJ9z5hzzm36IIgTZmmSzoSSGj6rr238oweCfOuuqcxo/UXvXXFxWTLPRMO5990nDFG0GN4THl+MAiRuFoL0CC+DzAiT1U2Ztho1W6SqmN5f+z0YUqYEdQ/QoLsNxSIwWzJK2g4N/+QJDYJsa3DD4Gx4nJS0fXTsbPQccZG2dwAU7kUtI6jaDNSvlCEogjEM+R8d9McGQAM6gxFyPZkd54C56hoC8E4RKRh/T6QpCmPjgxlVoxngOZJ11J8RG/4Ru1ZbA3U/36Y9iA7krsElf7NBkdOoXLgn0+BSKL8n1TbqsJ6
 l5lVznE2
 rQQ0grAkg10lO66fbbcrFsR++vFJhrwcivBwg/F8iNs/efzdx6bFFf/gIROexGocVer67hFWl+XAOrr5aqkKU5VmYgU5Y9lGZSpX8+MOWIOYUxD4HaoB6vk5NFh/4wBNsfKEbsj22D4tTUF/8sxFSF012Vbpmjkjv9wnz/n8ruF2bign2f99hNhyoXFAfoE4zZJ9ic6uUQYJ+RUR6AAb3zGHZZQX+3ta2RY2v63i2JuXpKbv8B702UFrVkiUUhuIT+/sP2jm3ENsE7PPXmQy1vvm4ACCL5JyNnhQO6x9XPSofgeYY/CpnDZGKCUhQnwtq2R37DZgCv6jrds4E2KTR3PXeiLV5MmcV2XVJglwagljMyqDAULMRGN/RTXz/TOz3Tdem0VWHzgfYSbhP7+xD5FGuciNSiRGeyoJaTKlvIH72SQ2UKpxKOSJaWjxN7CUnXo0QA+FG0qpqkvOP/0VI8ALbIeEr1jjuRFpKqSyTQCuoVZvXZ3vrZaEjQBzGwjBpuWwd5kHcj4mEXDvaJw2t5aDpIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-29 at 08:35 +0800, Barry Song wrote:
>=20
> That said, I think we might want to avoid adding a
> current_is_kswapd() check as well. It may not be worth the extra
> complexity for such an extreme case,=20

I suspect we might actually need that one.

The rwc->try_lock field also controls whether page
reclaim waits on the mapping->i_mmap_rwsem(), which
could conceivably be held by some task waiting on
kswapd?

--=20
All Rights Reversed.

