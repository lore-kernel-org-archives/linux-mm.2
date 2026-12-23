Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2EFB606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1iudQKC
Received: by kanga.kvack.org (Postfix)
	id 6C0646B05BC; Tue, 22 Dec 2026 22:22:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 698BF6B05BD; Tue, 22 Dec 2026 22:22:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D4BF6B05BE; Tue, 22 Dec 2026 22:22:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2B7ED6B05BC
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:04 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9229E160408
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:57 +0000 (UTC)
X-FDA: 85573798674.16.3AB7404
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 022D3140005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:55 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o1iudQKC;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996116;
	b=AHioyXziku3K3O+Btwt6DQ/bM/GwFUOS8wVoLVZECSrVGWUhv/fYIhHCYZogZsn5Bd00Vt
	25U3eeFzJvglrwotNU7NwzeMS3y4HSdRxaMkXxcX9MQpH90QICRHsK60jIaez1L3Q8lclX
	pnjbC7B42OvGgPE+X2EeHR04Oa/hHm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996116;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TN2e65BGqOhIFdUH8HI1HrWg9hEIWMaM2APsqRHzkCQ=;
	b=eB4WfhjGSgEG2/j6PZa+s+Hcr1KALPLYfZ1FtAVX0Feo5vroQGdYtkC1HkJgut/80slxsE
	6pJalPgSvMcZBNM9Ypa2OH+4B+BPQS1yGIduWDWt0wmKzVdlMgSBODaLjrMy0gGPe9zD1V
	NNACgKcViS+D+TJgltfXt+Xtyo2m/Yc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o1iudQKC;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F9F660A6C;
	Wed, 23 Dec 2026 03:21:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C38F1F000D9;
	Wed, 23 Dec 2026 03:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996115;
	bh=TN2e65BGqOhIFdUH8HI1HrWg9hEIWMaM2APsqRHzkCQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o1iudQKC6RWWUtQJgaUBDDMmadAsxVLgtp5m1wWyuUBvwk4mCIDVkZ6KLdvlGumOK
	 xuvo18Ssr3giafSrfAmgdFu2Un1Pgzedtx0qwlx+Jwhl0Q9WR6FfSNNBGfwwDshpDS
	 myvv8VYTIo9tMdJZ5N/z5e5mJKYQYH5dbgy+I0rz2r1tlBONuU46eddCbtUVXqb6kh
	 KJe2T+CCvPP6Rp6/SEM86zxaQTrU/iuB4MhLhoiAH2X3SerIY+Qfgk4iBo8oRdSk4k
	 Pud6rNLErX+kR+qKJCIuYM39M45zcNG/WAozlG/mK7qaG4cv2f8JT+SwT2Pwsh607/
	 hLdUjMBStS8RQ==
Message-ID: <sashiko-outbox-285346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/45] maple_tree: find gap under slot 0 when window
 covers whole space
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3gg?=
 =?utf-8?b?KE9yYWNsZSk=?= <willy@infradead.org>
In-Reply-To: <20261222031645.121343-9-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-9-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:54 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 022D3140005
X-Rspam-User:
X-Stat-Signature: okttki8qorcrogdotoz5bfyfpeupy5xe
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797996115-836165
X-HE-Meta: U2FsdGVkX193Q70NbVJxR7PPV4G4QQGckBBE0WZfCRUDYTC+6TUkzyYGIfBTdw4nxZZLUr/IBxakfRJCjegwA4f+WZxATIpJ5xWzxBW/AW9aJatLf1kfilXEVeceYex7frC+H2LQVyFLT/doPUhj5T9gNTw5/O4m5hdlaI5IetLt/e8SkeKEgZWIIsyEkrC4SiGvpH5OC/pUd6GELv0bV6tN4y+exVPXpR4ZL66A3y96m6GEgbTkgTbau32R9NrlO9LP8iYYiU9nnxDaxd8O2m1Q3wdvuBHGCdVjHpca8GCrHehItZSj7Lsg0LIVxv2CjdSY91NF0qeQnroV6Ew623gZL/lMKm+qMkzbholdVhnn7jWf8/5nhbuclHW281zTDJXjuqqxwSPWEFmAM6rPNBa/wAxsWuLI8X02bT5PUtj4n8sexw8UhbKCY/VsQpIpJOhx8lDe6wu3gFGktHUwlCdPCzKu157em03Di5JFXUgnpYru7EpiwXyvPhqvzqlLKhE7Lfu01t8jnmlapMO0tn7pQdU0rT2PrdID8j5APOMGzegwMhxqF3Uvcf68hTSjHpJbPLSQuux1BIpJfzMnEWdHWJFTyrBV8pmY3ZfsU1LW5ea8hXrGGCgT7anQzJZnhuznIRyxiKE6mJjQCMnvF5oxPP86VuezrN7NSc8BTdwHdtn6Y1qUpTxuysiA6Uz8IfKLQHiP4Qzq5Eeqr4ofdTZjHkbKqC01LFD1fn88t2uFwD+fL4sHV8un6Tt1Xq0xSgyOJ22AE1Ea1FjD7kycdzeIRFrHsPFJ+cwDspUvrjDA+0zTLD6pVA5urOoI2rbKKnC8S7/Cxn35uhuNE3Hb8UEBXhLxK2ze96pTn6cH7XLgwI7E416dnRnmyyvLz+P1LuD4HVDMlxgvJpqNO2MNylEG85ee2QXp7/pfV0wwcKR8us6zQExNemB/4EEjKRZ7XdiJ+A8QswW+fMhDbmr
 UEUPZAeI
 tOX8etI8XV2PomHqF36RsdX5icagBzIBiLOg19ZmNO0pY0VN2hD15YcgjsTIcJZwuJOm45BN+dOija5txMiixtYNBRjEfhgrRZ0y0ecLjltijYP3rN+23ycfRt1d5I8jGL3jg3XEOUl8OCjFdzdOWmZapOe0EBmL+4ZnAiewkwVI27zlqDts6+7wExsZ2/sqPeRJNF/EIcmKLnEe/pPrqFY2TR7yTIcrh4c4M9F6c7FSApl4NEfLIAGaRi0sXMCZcTC+nG+O0grYhJLN9u5zaT9tkIdQvTG/0+2SgYEabTF2WXmBk8yg0BfcsQGH+vLkIqfZFEIaOgmDlWN6qHT54cpvBIDxGgzuHp8VzplKFo/SHaxNwWerq8ECLhWl0rVfiap4C8Jzxx7A8sBMC7tI2c8aajYJu7sFz4f0vqH3nQSCVO0QpwFW9H5y+RhHMm2zAGli+DMRUsUMY5nwIXhbE/RBinOYYmnnzIILGCNT5VoPN1lIPdXnsUEMi25/8YO5V1uCLDGdXVcrm+yLYExNgGqq91NvKRFc4WqtSHBeEWhguvnbmEPUbXE2sQSXX9mRvTKYbzFhmPXwfOUPCDOFxCTCnv63BpnHmEivSCseP5j0CKvKiHrzVN4cJTq4Q6aX5tlKHPkJwZjjL6fInB1FyTVM35jFr34vNBqapqpIe+keJ2jJw3Q84vGHkzT9ydnxw4eHHsbANQh4aF2lsHAkgR+0KQutaK7gp+EX3E3yPIVp1me2k1lW/2e4K/0B4Pqnz4xZwTMT9XSqosdDvf7/45i6D42kI0QybprtA8xR06gtVtEdsAhDH1lLZn4RdNUAfi1Nk2BGbJdm3RHqNY7WZaBaJwxa+u9xascxmiF3tBv1iJViSD84p/G/0elBBxZOM/G6/rLY8qBSEnijfZ5+M7QYfNPx55Px7bW5sTmSXQZOXxbNQ7Jbj+E2zRrB9i4438k1N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: commit message inverts mas_rev_awalk() bound check
  operator
--

commit d05a11717476c094bfa3d1e0777b738784aaeebc
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: find gap under slot 0 when window covers whole space

This commit rewrites the reverse gap bound check in mas_rev_awalk() to
avoid unsigned overflow when mas->last is ULONG_MAX and min is 0.

> Rewrite the bound check as size - 1 > mas->last - min; size =3D=3D 0 is a=
lready
> rejected before reaching this check.

[Severity: Low]
Should this say size - 1 <=3D mas->last - min?  The diff in mas_rev_awalk()
uses <=3D rather than >.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D8

