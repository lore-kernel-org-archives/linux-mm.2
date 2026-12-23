Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5929A606A338
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn1gJgC/
Received: by kanga.kvack.org (Postfix)
	id 0CE206B05C3; Tue, 22 Dec 2026 22:22:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0316B6B05C6; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E127E6B05C8; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 511706B05C2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C2C8B140557
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:09 +0000 (UTC)
X-FDA: 85573799178.05.C950753
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1FD1A140013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:07 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="mn1gJgC/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996128;
	b=7NPKrFVZFDbSWXB7xA2ec+b1u9RjKtpajdRxuVoCTQS/48lnvNf1E6VZ5ns82twaSaL/TQ
	vssXvOoIT2YMLMoM+8tSkrF3buYZTzSjn0/AMqVRwJrKGobzLwfV7NBUldBVphpbvtsqNc
	czfkIYDf0/IwPKNJrh2g3N2Ig2HGWdg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996128;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Jau7Z40IGnh+iAAshrXn1cPKn/4fLTKMLiuz2qin14=;
	b=K2+XGG+wUbxla+eUAzKEr6AWufl6x+3hx92dmo+r4uuFpaFbW53k/q1//6BItmkDeZ+tDn
	lJmyBj8a14s73pePYyL9Z+0+SruafB6UTSiDC7BxdolbBu33EwHFLggft9gjhz517eLMaK
	mCGC/1RHBYdlqMC5n+NOD6ccXtdvUB0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="mn1gJgC/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE45C402B3;
	Wed, 23 Dec 2026 03:22:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8862B1F000D9;
	Wed, 23 Dec 2026 03:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996126;
	bh=+Jau7Z40IGnh+iAAshrXn1cPKn/4fLTKMLiuz2qin14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mn1gJgC/6ZtrOH086g8xvCWRSuq831UfkrDoy0uvZ3NwN3Ed070vrsOFuOkF3u3aj
	 ChYTWyFCTdGCbfvd+VMWVPgEcoyr/h0p8YsW5XE0p/ZOVA1U7D0PHhlaqVhpJ0VDSG
	 s8gVtFqrESiGzUFCKiPv9LZJa4/Dn9oKSNiLXd0aHvO5F+S7SkMknr9RxnNOuj+Vzi
	 jl5QTcV8ojB9Qeq6r35+CNU3p9ZxTJbB9e4+ZK2YKaVVLFwlHTLSMW6MH9E+2xtF5V
	 2LTWZbBU7decIVWkIIAx52cAFFIw4lm6n1CVcjRmEhUyk9uuY54sxkYoMYrVga80jn
	 khvi6nCZhr+Kw==
Message-ID: <sashiko-outbox-285370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 32/45] maple_tree: set ma_root/ma_none status in
 mas_store_root()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3gg?=
 =?utf-8?b?KE9yYWNsZSk=?= <willy@infradead.org>
In-Reply-To: <20261222031645.121343-33-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-33-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:06 +0000
X-Stat-Signature: qurofqustectxqw6xf96wdnd8c4okwi7
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1FD1A140013
X-HE-Tag: 1797996127-645378
X-HE-Meta: U2FsdGVkX1+qpWp9a92EtrNCA/vJdseNl07vmavotdG3loZoCwhXoF5diHKTdheZdTd/U6P+pyeldckjspqGMjKdHuekTLKCCX9g1iulQn3yQNRn6f8gKQwK/p4q8tL2A/FdoQ3uMAXufupaULb7vO27wqlUV+r4HBbI4DfU0SrfOme6yoqKWPbpEnZDV/jVHIRNF6dfY+WAfg4rD933D+iIKK3Er4zehpLMJHjFvT439ml225cdDPCtiX1od2jwFbRg3t8kDEcVCBiKRN1cr8thNrxkyPZqa9nJB39Qa0lU03jWnyXo8txuyy14bO+k9nQJBJ6q6ZEQ1Hz0GKW2Bgjfx6ilSKG2sgT3zdPWnqMyULrZBulIsOFmFfLbOt87Blo2fs79qBAZ1IiqhxMnn7ZpE1xRpKKRro1nANeC8xy9HWQCVHuVJjdLEPw0oLDZEIuvD6rWKJ+RwIb84+z02qmA/XZ7TqyTlofMVvR8PodnkPKnWczQyDM8wZG8a7NCtkybddPgsyaV6ZU4M7touPaGvr/icwLn02drH2iVFd+phuXUZJfYbjGbjb3ikSWEzWX3qFDHm31RTxavvwWjax9ZNC9YaIT2fexa6WE2xGC7cGa06qfAaV7etd9nbht0ZsHVYF3GCP/eRght16YA644Ngbo80357yKd7VcFBJWImbtX9lIh3H4p5UnMP1iJRYFV0EwjBSieOKDc5F61CmfhCk2zDyDw4FoALg2UGIeVtOgeKKNyDJ0sInm9is2rgYcd+j53Bj1/iWFM8uGpsqBWuwLAEm2rrSVZK+TXmOc6r+wBKHLbMdLEcruSsm+4HnmPpZOV5W8hxTWOIq8wYb6oeU3++baqmdH2CYpZweMJ62HgJoEb2hnLd3TTrnU7ZUqnEauGy11EOYx8zrjzsEsnBpkYAwupkQlTmPWGNNM+w55BME12LE+hc2BrIMz4MLbusq2eQyPEI4NIF9MY
 0ecc5HxJ
 TXxcKZJeRUulLx20HEhY7k/10eMYEAYorR76eb06+AkcDVOb4lGmWXsxF9OJLUFPSsEVNeANEuShR+XZ1z9UYCA5vuv0EDVDtmkhjnCgzz7/q92woxcX0aZ0Quyzkxhz6r0tHMIFLE1SpA4NOmy1r5vSMufhqCv/boX3rq0edjbNNb8lb4z0XTB6VDrrqKGkdCVcjQ+HnA6BmMUIUWqogd1lgz+ZRgLNXD9lVb+V1zK6vDkiRmIVlObaQmryVy9Lt6qDNu7ytN9fR5Ei0rVgG9FV1YdQDGXVZohfg/xXD1IhZmpZ9obRXA4G5/fy8aBuZXQRkgQPQQRjSHY2wvMVpN7WMW/XM/SI5cVz/yr4mc9r5vI//g0rqCGHIC79VHtzJnYqM8SzpP/Z/ABmUKPgPJeQ4H6oonsH5y1AzDtKFUyBozltvgJlmL4zsPiQkUauKzJtaMJBNkLLukakRPnzz7dUQIinM5n3uglAMCnpkDsIaxRUsRwe63T+3NUGbs7x6DbSOelRBpE8W0Q03oYazJ0XShk1/+K1SHREJvICwovBmmp5ctqexB1Qjes+oYYi0WajfMizAcaDUPZHb4TTKXMwMGmWHp1KerWgdpF4kZ09eOcYVXRNa2utgM9KXqPZsnh1UTq9cgb3fZcwaquHHtuB6Oh3RYPLKNVACDu7abrqnfs8vshiQNE64Xai4aVKE8GmdbzeqHQdUQwJHfIMBwaDo2eo4WNGT+cgTwgNidz2P2G9tCS9so6E8M5IUEz727j5sK9W+AgI9vSSS37B4/JRkK0aOZy5TH5Nqem+84eAIuuku4yLL6sl1vI9G/a/PdGbRicBT0vfszgVXz1kgrmUqlGw/tPulc/0M8nULSRbXCRFIGNAkiAYXRQIpjtl7V/OzFvDqJ1ik2OKDTIULA/xkr0qWinJ9I+0QzEIfY/kSEBk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: missing Fixes trailer for 0ea120b278ad in
  mas_store_root() fix
--

commit 6045e0309a4db1c393b2983db56fd4546158c9e0
Author: Liam R. Howlett (Google) <liam@infradead.org>

> maple_tree: set ma_root/ma_none status in mas_store_root()
>
> Storing a non-NULL entry at [0, 0] into the root pointer set mas->status =
to
> ma_start instead of ma_root, causing mas_store() inside a loop to rewalk
> index 0 infinitely.  Storing NULL into the root pointer left mas->status =
as
> ma_root, breaking follow-up reverse searches above index 0.
>
> Set mas->status to ma_root for a scalar root entry and ma_none for NULL.
>
> Fixes: 54a611b60590 ("Maple Tree: add new data structure")
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

[Severity: Low]
The if (!entry) branch in mas_store_root() that leaves mas->status as
ma_root when storing NULL was introduced by commit 0ea120b278ad
("maple_tree: refine mas_store_root() on storing NULL").  Should this
also include:

  Fixes: 0ea120b278ad ("maple_tree: refine mas_store_root() on storing NULL=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D32

