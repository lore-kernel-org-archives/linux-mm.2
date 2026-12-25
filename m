Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6078E606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 08:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnrS9nVT
Received: by kanga.kvack.org (Postfix)
	id DE28E6B00EF; Fri, 25 Dec 2026 03:03:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D94256B05B3; Fri, 25 Dec 2026 03:03:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAC6E6B05B4; Fri, 25 Dec 2026 03:03:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A6E276B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 03:03:40 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 16C33A8BD1
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:03:40 +0000 (UTC)
X-FDA: 85581766200.29.662A5AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 7FB0A40006
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:03:38 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XnrS9nVT;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798185818;
	b=DnqEQ7GGRzL+RL1XERIBZbCTMDcLGusC/4elspai1WDqmuXgZbjYw6YiQimg5ycmtF7ErD
	SHSxF6oHyKCY3WhCOAZv8H8ILp+LC253Nua+Bqs9MdgsKBk4m9bz0EjBFNh4J2wlKpvJLL
	Qxk91ho0qBkklCRZerDnKupZGs54Or8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798185818;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jczihHw023/oPaQQ53ossg6YpwO4qMgm1Hj4VxVFj2U=;
	b=1CZp4Jre96MhhihC2QYtbage6nXRv8OwN0QaHvbOAoA+XK9KkFMFfMtwRIsbhZVRPUxUDi
	C84AsbC+7jdcD/aLjQRsyAjuWRBmaTtr6nIk44XzwlM7UGZ9SfV8i6PwHe1Roqche9AznD
	ZdWPRf1ihwWuhNaCiKqgTgZiKtA9irc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XnrS9nVT;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F396860CEC;
	Fri, 25 Dec 2026 08:03:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3C81F000D9;
	Fri, 25 Dec 2026 08:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185817;
	bh=jczihHw023/oPaQQ53ossg6YpwO4qMgm1Hj4VxVFj2U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XnrS9nVT2q8XzAJyVlpdYmfkteJ0yr/teblBo+wxUJDZ4YRove51jkuIPlFtIgL8q
	 X60J3g6n77emfsxKeinTbsojuPU+9zFUL1QjMNFnKwi+JhZ6Lhc/Tems3MzDLolzgW
	 ouof71yfsxvC/dhq74Q37P8O9tazuJwXxKlIgPnw1YqO/Kvx8UL3UdmIqlPJeP2Evn
	 ai7/Q0+TtmrJH5aHaCYfc8XiJH61dkBB9qWKM9YkG8pnr6FG+6Tr0q+h3bJmrUA+9E
	 iVddEe0EhwAq5ENRWWxZK6yhB5TegWdomS19w0YgB1OoAMEvlefonc8NS45CxQQ5i7
	 dswe5B1rz/jHQ==
Message-ID: <sashiko-outbox-288039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH -next v2 2/3] mm: move multi-gen LRU implementation to
 mm/lru_gen.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jinjie Ruan" <ruanjinjie@huawei.com>, akpm@linux-foundation.org, kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, mhocko@kernel.org, linux-mm@kvack.org
In-Reply-To: <20261224080308.2694585-3-ruanjinjie@huawei.com>
References: <20261224080308.2694585-1-ruanjinjie@huawei.com>
 <20261224080308.2694585-3-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 08:03:36 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7FB0A40006
X-Rspam-User:
X-Stat-Signature: r3q55ih7n38qx9hnw5zrxh7ruw8jpmrp
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798185818-535488
X-HE-Meta: U2FsdGVkX182cwCTXPxNRNTuA+AMTj/2AWunTFnRDeZxc3Ij+wkQLNDc+SJ6uTcJM6fzCsvbRIu+Ouf3OJBXo+de79FN1l+f3kgSzsO/crkeg5VqEVa2Hz8TaQOXtfDjKWMt6eBcs//m0QjGtX1Y2oZh3btr64u3QIIGR8uAlrQ7rapifsbR0AXuzDTmFKvA3yH8gC0+hHx/6fVkKtXGyDzba3uq1M4ccvITHEbhO9Kh8eBSZle0mGbryQStG/kxHFY5q3U9XnXXKbvlN8w5HxUp8T9s2KyjoWJVda6qpkarD/9zgOOzBXQLamoAAfGnbWBt4aVzZjmV+rJfj1aMkMeEYPv4SbNK79WWz6/UH8LAvc5CFAxtxw9Bp2GQWK6C58ZEh8jYfO9TXt1kE0OP9YnsUgGMurOU3oFJRMzItYMMI4EwduAtOG+9l8mbUfq7RWjk7H4lpKD6pk3Pi+b5FVBi3mVjrvUVsEXZaK9l30gqKKFXCfyutimh4u+4/vTJGwT4W9WmPADc9LvG3q0yr75Wubu10pXMCydNy3nsh95k2RSCvuC/D3Y+7ioiR/9t+2W5ouP5uZH82u7QMGUm3Ouf6e8zhsHp0ALwCM319e30ysqq9utGq1ILm2CVrHawhnsnnT2GkzH79o6PPKSkoS9LD5h/ykpIR9xcP8el/axF2qZrC9PxTRBkyfmsbx6WO3H6bFhBixP06IjMX27ixQ+y8z4unu+O+RAMUhKGGlldkr9+YIph665of/w0WQ5xcLNr5q93TGBRZd4aZb9J2Jg5J03bmIme9Dc2k74KdZQj7AtyEKsuh94pDtn6H9s87t4w6SCdU0rmHj8eu/TFsdmcHXiWbiHokDTDx4vXqkmxekxFeWvob41ARZRdL2OrzbfC/DggfX12NLlvzmvBPPy9eIUCpUKxdVeQyP0sDDfZyaRD3y8GqayBX5lSX5JWJjSNe7XXNGGOuNVavIw
 Jx2D95Vz
 SP9r1RYyr6vUHedODehftOWP3Jx2HwTN4mh5NvT1rgfEefKDvwPhfMb6M8U4r1vs15WvroESNPoPbfPwI07gI5+ro5pXFCemIf0dmQhidTCHdrPecFYElnRWspaVZp+T5fZb096+QBXpRDeKFKKgV+Sn2WlcpGRWj2QlCz4ZpcKAamZc6aYs2wZUYBDCdq9q6zw5HRnuVMVErGIu/0M3NN0SfrZSNeIjvwj5CaDF2VZC3rl7l3YiDCLt38AluLP29v1aWpSFGnuEkuMxnIFmyANA752H3g0NbcBejLyyx+lTym/EG9lJMXQXbPdAlyEukCWFvNqzvznyTWCzvJUSDym41ihgRE0eVSwE0CbHu+MhPQe4sVxMRTI0NQ4Pkg35g09lTfIk3OcgL7VWDJsUlZYPQGn6JYTtd27DqGn+xaPaioJqcWiCHIjCoHR9Gqbx+WuM7FVyNBo5jtqEKtZortnZ0JClOleouSYkIDS2+dUoiNFqqD9aus40D03xwpNnCuG+Nn2z5h1iVtLqCkokY/u45tPvOArvg054xNn6vqvDsovY4Yw/0wCpU9InJ+X8fc/ogxi2NrLn0TAmP54oCMqhhyoCeA9S34xC7jHQXa/GDTZuLg+DqkwK5SHlmK7V0kskuHzvoIoh8bLoeZpieISl+oz8toUOTP1mrtnxWz/PZpRlWNnMzifrQMd3q5vMHuUV7VnYjf6FETRrkbo30XQ0Xuta7a/A8nIW9/wYorMlDdzOcWAVc3is9INoJGxA0G1DgrDuCxKOE26IUDDBw3ql+qtJKGIN8+c0RwCbIHK57RWrofpJB0L8xpFQcrkVXJNmL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing mm/lru_gen.c kernel-doc directive in mm-api.rst
--

commit dfde5d97d6f1d1cc4128a383e30124549d1909e9
Author: Jinjie Ruan <ruanjinjie@huawei.com>

mm: move multi-gen LRU implementation to mm/lru_gen.c

This commit moves the multi-gen LRU implementation and its
referenced-count feedback helpers out of mm/vmscan.c into a new
mm/lru_gen.c file built under CONFIG_LRU_GEN.

> diff --git a/mm/lru_gen.c b/mm/lru_gen.c
> new file mode 100644
> index 0000000000000..4d90ef2b5784f
> --- /dev/null
> +++ b/mm/lru_gen.c
> @@ -0,0 +1,3767 @@

[ ... ]

> +/**
> + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote i=
t.
> + * @folio: The folio being accessed.
> + * @flags: The type of ref: FD access, or mapped access optionally with
> + * executable access.
> + *
> + * Used by both cache access (flags =3D=3D 0) and page table access (fla=
gs =3D=3D
> + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> + * Context: The caller must keep the folio alive by a reference or the p=
age
> + * table lock of a mapped folio.
> + */
> +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)

[Severity: Low]
Should Documentation/core-api/mm-api.rst also add a
".. kernel-doc:: mm/lru_gen.c" directive?

Documentation/core-api/mm-api.rst currently includes
".. kernel-doc:: mm/vmscan.c", so moving the four kernel-doc blocks
(folio_inc_lru_refs(), folio_reset_lru_refs(), folio_inc_lru_refs_walk(),
and folio_inc_lru_refs_isolated()) into mm/lru_gen.c drops them from the
generated htmldocs and kernel-doc validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224080308.2694=
585-1-ruanjinjie@huawei.com?part=3D2

