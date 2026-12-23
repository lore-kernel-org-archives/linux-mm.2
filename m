Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E6D3606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPr5waRT
Received: by kanga.kvack.org (Postfix)
	id B06536B05BE; Tue, 22 Dec 2026 22:22:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADD806B05BF; Tue, 22 Dec 2026 22:22:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1A6F6B05C0; Tue, 22 Dec 2026 22:22:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E7F06B05BE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:05 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D6B31A949B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:04 +0000 (UTC)
X-FDA: 85573798968.14.5407EA1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 411862000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XPr5waRT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996123;
	b=blNTooF6S0O9AUMzrT6QsQEE6cZszZGqi9w2zIyhRxunkoxwkV9H2xPVKukrOL8sZ5OBcy
	yj/mBql8rmYr9l9SWksqkFJMplIXNzzYr0mRAv0PTVDJ+yEQo97szKSPTwmdcqSzHpi9Wu
	PDG64z83fKOWdEBoECD/WHK++1DAjZ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996123;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vzFuDGP3tCV/BD39UAmVp+o2///akbTDBmI7m20ERNY=;
	b=V0ZHxjkeVAHbKfB4NwlQ4vg/vgj9g+UmBziJGxNN84xaPYDhOnOHZjvxNHG/QXndwQIpyw
	sF+feNkSGsgZeaktbtflsYHLOGdsSs8jgOwsgqY3J53wh2gM6rgO77tW8W/1wTl3YaWEiB
	PgYfjM1xqwALKGow2yobYqw5CwHbmGw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XPr5waRT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D698B60D2B;
	Wed, 23 Dec 2026 03:22:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500761F000D9;
	Wed, 23 Dec 2026 03:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996122;
	bh=vzFuDGP3tCV/BD39UAmVp+o2///akbTDBmI7m20ERNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XPr5waRTx4gzIqQZUTGJwVJvvcHTh4sOWpu1rnLbEyjcfeO6Z9GvwDtpagDdmqI+G
	 8/XK3q7KIuOwUO4IP3/7CFM8Pkwt7ftapueM+HtLNm69GEzYLdIF1AeVckDKrPHxbR
	 Nz4EeKuBH6yM0OOnx5s1h7tvRUhnVrN0rd+emXQfXrqyqxX55hdbdEdQ+vMN4XmT7E
	 fDEvZaau//NtR2AWgRfbUXTgYlmS7JCUgZM4+2EU3sfBhsvl/q2FqOKyl6VOYxaJRx
	 fIlDzxXlkhKzDgcBZawQuH9zeBVu3mG8KsoebaKhrGMvj4zm3EPBKRCir3JlL61HsV
	 RGenBU5iXZSBQ==
Message-ID: <sashiko-outbox-285357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/45] maple_tree: empty tree when NULL store covers
 whole root leaf
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3gg?=
 =?utf-8?b?KE9yYWNsZSk=?= <willy@infradead.org>
In-Reply-To: <20261222031645.121343-20-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-20-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:01 +0000
X-Stat-Signature: ztq34mu88yddaen49ot1skkpc19nrx8y
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 411862000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797996123-464430
X-HE-Meta: U2FsdGVkX18giU1KpENXPuVTzXvZxYpu8anGnMgeJTDL4+1FbolKqVl5nryBre2eS9xW9q4RahQBcSlz7KzJEHt+RB2P03MJXUZmBDO/+pQPPtazPoPnfSKLGhu39bIz1xhrCbH1NC/hBbtQbckBL5o50yuqzpIV1FOBHiQLLIoHiUDy3cQeXuksIKyfiegDokU6/bpG0AZKduBUDvATYL/0MfBaXuv9kT00xDhIZSDI24IADDyg617iXbBGwlnTjrJv65WiaF4bv6iPCtgUgu8G4Eb3PTYM8TOce184qBCo7ZkHoijLU/myBNzYPLjMEf3M64Tp+wocnxfIs26R6341eJP4mlSrKTZLdUMgq5QQEesSqmJxhFyRY+mciGXB/AJD/udCFIon0uEWuibvQbUE6oKg6plVxeNz5qNJKF3Krm7KI6Qp90zAGGlwCT8TKfmZpANF6m+kwityiHs1kwAA0vdHD/2uqPcAvi1IQXh/o6WbBF81NUP7uUDK6dm++fY3IfIaG6aP/eWrHUDpECNBf3pR0ZQpt9ynCjxHlK1J+b0Qm5N6NgVqvwt0tBIivPy67XXnWIGap1uH+iNxemYsIAnIMQ+6JUnbxZFrS6V+Zg7uJrAK1Y9fVKHXiw9OZNgXHX8e81f6TJB89F/GLS42PPel6nDM5zeqjE9j2jN/4Rvp4UxqS0XWcqSOSAh1PRr5TpL1fsFGzG59EsznPKbmQ5UzcH4FOYQH98Z8MwCtK2sAsioUrmDxpuTC7jS8H0fYAXCtLaKo6qnuYx4dQgRvJBq80Pin0f+VOvrkTxQoIha85rNlPraCABkXznyDdeGYhNOGeYdNN6VBUrwwbiPuAYvobq5OOX9gOm6CAMJK3HipJrWt7mDGsIPwQUvOA7MYw/tencpXhKuVpS3cMUN+EtMUOPGAhjOR8R7dY1xCjehpKs09/TMmajS4gu/Gok0Ifs+7StWDPy+/aV3
 fYrYmwhW
 ba3qTBTmFBnYGY165+LxKgRcjILz6gO1W45QZ7kAzUGqlDSZMJAdZl7TqcA6NnpP9bKDKNpqXmByF1vZOwV5hx9wa2YDdBdMLpIcAmgpVi6Cys2HX6eq59RAbcodIGyWIvxVsPmBu7oXoeNLtToCjVS6gFUjinKze/PVv3KODD4XW5sqO9z7kGXYfmo5pIAgNMezbIU2thl6A1JbtYNVsV8PO50VgB7rU7JwMtAZdZVnpJtEJYuAMa0b/RGVS7vN3Uh+euw/bx/tDgFaEcVPDY/GvBUwVBUBU2BZlhSj9yPtuH2vXRf8QinY5IwMv1r+A6rUddMiaDKp0zfub8EoHuahBh4rSnvkuLNkOGrwyZBr3eLQ7BXeH+GjgrnLgLR922p2zVFnn4UfOB3SRga9KPoW1EDeVoXarIj4WoR65IYaNYFLQ42586sbyUuJNZoQ2ILObY17qQ8lHTHunEJMciS1OEhPODiexcppO1QOsqYdrHhycsP33DLYhdWFBc0b7jm0JwzfomYdWJNNEnn9bYRrCV8sHyQCxcFMcCq3d1DVS1HmJVBfplfU7U8rRoL3iiSoM0lib4ZGG6sdjzJf56+szg/4Z79EPdnMOXwt9dyh7CEFt4EQpBfc4RK+DcuIw8iKJPUIrtB3Fcksa7MEfwl3nwqf+bF9mNFmQyizb55h+eddVLdCCwoe/MzQwDaRpS81LbnOE2cCpD0rhoUbTmvDtUTEjOVL1eXkfaj4++gnMAaU0dZI72XD119YiDMyPMEIQ1wq7Yv/PALs1XBIyQsu33VoVsXEKgpe65lDUfF4xX12j7BqtFNAyypDTxMmgx++0UJhFOhLQ/Z20RsR1w+bIOvndPkDFWvzDekf4VAQWBKeQA1EqJ3P3JcNMUohEds1lqkXngqNjZ+AortkpsDZgPOMJ26Q6okUrvbPwrVTcWDs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: Fixes trailer cites wrong introducing commit
  54a611b60590
--

commit 7f21b402bc6e66b58d71f1a225217a4c58c47d80
Author: Liam R. Howlett (Google) <liam@infradead.org>

> maple_tree: empty tree when NULL store covers whole root leaf
>
> Erasing a single entry covering [0, ULONG_MAX] in a root leaf matches
> wr_exact_fit in mas_wr_store_type(), writing NULL into slot 0 instead of
> resetting mt->ma_root to NULL.  mtree_empty() then returns false and
> mas_empty_area() over [0, ULONG_MAX] returns -EBUSY.
>
> Check mas_is_whole_tree() in the NULL branch of wr_exact_fit so it drops =
to
> wr_new_root, and skip preallocating a node when wr_new_root stores NULL.
>
> Fixes: 54a611b60590 ("Maple Tree: add new data structure")
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

[Severity: Low]
Should the Fixes: tag cite 5d659bbb52a2 ("maple_tree: introduce
mas_wr_store_type()") or 580fcbd67ce2 ("maple_tree: use store type in
mas_wr_store_entry()") instead of 54a611b60590 ("Maple Tree: add new data
structure")?

Before 580fcbd67ce2 ("maple_tree: use store type in mas_wr_store_entry()"),
mas_wr_store_entry() checked !mas->index && mas->last =3D=3D ULONG_MAX and
called mas_new_root() before mas_wr_modify(), so erasing a [0, ULONG_MAX]
root leaf already reset mt->ma_root to NULL.

The wr_exact_fit vs wr_new_root ordering and unconditional preallocation in
mas_prealloc_calc() were introduced by 5d659bbb52a2 ("maple_tree: introduce
mas_wr_store_type()").  Citing the original maple tree commit directs
stable backport tooling to older trees that are not affected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D19

