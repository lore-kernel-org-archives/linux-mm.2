Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B268606A682
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=fGMTb6VN
Received: by kanga.kvack.org (Postfix)
	id B17036B00EF; Mon,  7 Dec 2026 16:28:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC71D6B05B2; Mon,  7 Dec 2026 16:28:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B5D06B05B3; Mon,  7 Dec 2026 16:28:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6C1226B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:28:36 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 07C0A160AB7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:28:36 +0000 (UTC)
X-FDA: 85518476232.16.73EB35B
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf22.hostedemail.com (Postfix) with ESMTP id 252FFC0003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:28:34 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="fGMTb6 V";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf22.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796678914;
	b=n2/34xcGo/oySu6daT4gmg703lKr0fa7K6lohM6b4543f5Y8vbYa5J/nEYuKp0hx7zUUQ/
	T4Q3/D9gsqFFchJ4O3o1h7ImE6bEB7UJM8Dv9/plU4v/KuEWP9dvLH8fYpnWMNO5V/y0d3
	Q1kygaBmnmaicGJ3lkGGxfnoZsiNyw0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796678914;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dJarFmKXpdkDw7KOkMkCNvKQUNQrzzdrmEJo7XfAI7Y=;
	b=edr4PpHHzMyo/84MqMKFZ1jpzB4K8g4XvOHhEq9UeI5jIvem0CFT7x26HtRHgPGRkhlOLM
	UtM3ruVgaR9ocmWIDOfZFgTutxKmK8dotfSMfuJxsQAJLa/aEpGvkS+c8QnWwYHfdR6t1T
	VyjcXEzNQdWzBqp3FIBFG+n92EQidLI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="fGMTb6 V";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf22.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=dJarFmKXpdkDw7KOkMkCNvKQUNQrzzdrmEJo7XfAI7Y=; b=fGMTb6
	VNT6YR19zI0Lts5C4dhDvZEihW+ieabIHDzud/kMbY3y6V0z2OeIOFxNKkKSaJtVdfrRp6+9iAdge
	pT1fJ6Os6Dbcp0s+++w0oL0ERPykSYiBoIzukTIzFfQjfS5TH6q/NPa5uIOMPdqaFa2ij8gpPaZ3i
	LOJjvm71JHkUrr0aplEw86Zi0aZnIY/RklJCBPlFvAqB8Xmx3jK7X1xls/M2lI62/He32o8LZcg5P
	U0PT3dYQkP0+2iD7RElcKSdu9i1NULNVj96XUYSuw2aKCTd99PGg4TK1NGbpxjc3pqxtGMo01T8LM
	y3rEVbpJxbLcpLplHiUeQYl6umQA==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xagFS-00000003D9d-2Ov7;
	Mon, 07 Dec 2026 21:27:50 +0000
Message-ID: <ef05f74cbd98a30415b939d9d7e60c33be291f16.camel@surriel.com>
Subject: Re: [PATCH] mm/mincore: use correct swap entry for large swapped
 out shmem folios
From: Rik van Riel <riel@surriel.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Hugh Dickins
 <hughd@google.com>,  David Hildenbrand	 <david@kernel.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka	
 <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato	
 <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Andrew Morton	
 <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
	stable@vger.kernel.org
Date: Mon, 07 Dec 2026 16:27:50 -0500
In-Reply-To: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
References: 
	<20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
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
X-Rspamd-Queue-Id: 252FFC0003
X-Stat-Signature: 9rs1dmyxod8owgs563cxf9xmb5kpoxta
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796678914-416104
X-HE-Meta: U2FsdGVkX199icLSridgba/3asPTDQ+8D2YI/ESoyLF8fUUcYA04kDcURNCSg040pR+2ysPC7LLv5bGyFKti37F0VcqyZrDYQYE3VLJ3KymNEXD6VkZIktT0odrC7E9WImOu0hxd5+ymHOOTwUE+zi+bxpsNW6c7d8axKwE/QpKbaKw17uaulRgyoyy9FYm1WxEvv52Pjst8+CZ0+G0LkeHCn8qUjsbTHQy8/GEkxy6EZz5cIpVlmDbGRei6B3CiNAyQAKk10JUJQHB6O2GOqWpxlIC8c/0b1fTIosHpcA94n2e3j+KfMwLUb514nAi6AodyWqGoooegpHYAJVbKZJLKkJdYsHqGLx/sw1LBZrwHQWejOXcpdEl9+9XCZ4SRRsCSHQmyaaTGHYux1NIsQSGroKGmz8hv+AjfsEogya9IKGJsprBaHNKUvfCdZHYMEVnhN13T3aH4QnCWV/M/437fO5xohIBquUuPGgEnNpOk1YA/gofbBwltYDpcQPtxg/ztpdAdPBbK7Hi0qexF36f+O/eR5TqDmdOUElKKGzrZ5O6ePQOdNFcaPtWw4n82DgqJIZiL9Rxdv0ukn1Wc5Jmb9ZYfGE15LVHgiWyW8Wu5JVOr6E9Kx08Z8Kfde3/koLk1LE40xNudTHSdVdtjLWOaclJ9WfyZp6iiUeuN1I8AmakgSLXWglcfg32yew3nfS2Ff9LgEPja0VAUdxJiYbFTp3STlIbBRkuHfH20qRSNmp38XpY/ofRNSyI5DiOjbFmifSnwXKODrjJenofob5X6XtE9HMHfTVlBtgkwFgH23kl7PKuHMZ1GB31/dikjIo6E/WM3VHnOZM5gMnidkNoRYOAIJdBXpBOAh1C5dzw4FI4Ik8sx7H9nQSWNnPeSFz+m0bUhTqQZCTCEjNIMwIY/jnQSKmtC2IoMsIpayb/ShFntunQTVBeItc+2zgkGZN6fm2SNiBHb5cNgYB9
 Ufck+Teq
 7T5p/KTayrTu4CYKSPlfmyz92bXGH0CPR3a1yhoG3+UA0Bclf54iJQipuCV4X1p5OescjpLIF0544SrcH0k1Y6327yZdNjRBSRGNnHncYYwXRNXpp5nTD2slRWbu8qvbamDay26qibWRQBgr9l/u3NksUlLk2LeGc9pXlMvqyh/GDXjvUGzqoQnD1oFt48FiAXG7D+0sHqZUbZhagOUemOavsOAC0HzT70W78wRfVW9lgFUHoIBh3dkI6V/yrjxeA9cjrPsroRbBLrJ9iNh2nJaMEAufiujK/IYetcnRAHfagQqEd9oxm9GCPbwoAqphMgBMkPb6Oc7D66HtVdwbQLLGdw3EMHkm4MjZJ23R5i2fWF3PXPgagXcXyAhA5QjaZWoQw6CYWz9t+HDMWK8swk0sBcJVgAG+RVFapRGBiceYI3UCwV2lbUFWaAd4nqfNTiHZRwrABXyJq5PRydp8fSiMrEi4X77bd7lQ0lK3RgpKFJkT746DZC5LOKNzukSYQb63tnm/WJQTBWlGuRArACO1Cq2vX/wjSDeYfyvSHc/YXpIEjjoRVfOX+WOcWk75/a5KbWiS7UdCH3PQdPSVmUfjAzlnj731LbaWrpmz+12LghNE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 20:16 +0000, Lorenzo Stoakes (ARM) wrote:
> A swapped out large shmem folio is stored in the page cache as a
> single
> multi-index entry, which however contains the swap entry of its first
> page
> only.
>=20
> mincore_page() as a result incorrectly looks up this entry for every
> page
> in the folio's range and checks the swap cache for the first entry
> only,
> thus misreporting residency.
>=20
> This is an issue as the swap cache may contain only some of the
> folio's
> pages if it is partially swapped in.
>=20
> For instance, madvise(..., MADV_WILLNEED) could read in only the
> first page
> of a folio, after which mincore() reports the entire range as
> resident.
>=20
> Fix this by introducing shmem_swap_entry() and using it in
> mincore_page().
>=20
> This function looks up the entry and its order under the i_pages lock
> and
> offsets the swap entry to that of the page at the specified index.
>=20
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Closes:
> https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@g=
mail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>=20

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

