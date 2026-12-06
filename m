Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5176F606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5hQnY+9
Received: by kanga.kvack.org (Postfix)
	id 753846B05C0; Sun,  6 Dec 2026 13:24:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72B1F6B05C1; Sun,  6 Dec 2026 13:24:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63FFA6B05C2; Sun,  6 Dec 2026 13:24:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 49D316B05C0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:24:17 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CC228C05F5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:24:16 +0000 (UTC)
X-FDA: 85514382912.15.2DCD655
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 214E6140006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:24:15 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P5hQnY+9;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796581455;
	b=clkPTpk/fYv004KL6ZiGmzbc+PylYS2aTs/70aT3IgbVG0EJSCMpNcNul99C/QHwMaDN4w
	J9CUTA3oZF/i6mX4i7/6eECm6VK3CCkODurcmKkj3yLaOM/xncLTZwpVwfeVkvfpD5BYRi
	shHNNiHn3l3FczaPfVhOJK/ERBcIAtQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796581455;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9yOXKnslgGjlJRdvLlQpd3kctqiM975K4YyLRF1lZ/8=;
	b=nWTr+Npb8Ic6c04z+ESu4ZKg/NLb2PaMyLxVm7FctJd2fjZcxNvgabpXQzRNPhH4gb3CY8
	zJU8EH6NFCw1wJ+e72iZakup4hewuj/BNCJSpY2iO6nanArBWtS6WrqLS+7XrgfRhJn6EU
	Oj7X9h3/AWeHResP0UrLI5boT32zCLs=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P5hQnY+9;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 473DC43091;
	Sun,  6 Dec 2026 18:24:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF2A51F00A13;
	Sun,  6 Dec 2026 18:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796581454;
	bh=9yOXKnslgGjlJRdvLlQpd3kctqiM975K4YyLRF1lZ/8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P5hQnY+9sWAYYwiKkvOw6366faDCTZyR6MkeInK7TTLi6XloAGNBNo852Vm7OS1wb
	 BFkYfLIfQ2M5bjxyCI6w1IVX4g3dcpbdFJ+ozYLY83samUqVwlnlcdqr3wPEa5RvCF
	 N8Rt8aD+fbfmERsgq4Sy6+2DVOVVxBCsrLHy4HFpYsbZqG21dXYH38uGFp+cGNurJz
	 a/ny1SU7S6ibGKdomeVFhjE+LTUYrSBpFGSAfVOYoCfl6OL8xHRluV++58gALv49dy
	 sCweOOXQA+llnQb9200lmudBRDXLEbP4Tmvh7bohkb6Ds71OMl40LeghhIq8j26fq6
	 96d7v0+LNkk9w==
Message-ID: <sashiko-outbox-252699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] selftests/damon/access_memory: disable THP for
 deterministic access pattern
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Enze Li" <lienze@kylinos.cn>, "Shuah Khan" <shuah@kernel.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261206181216.85373-4-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
 <20261206181216.85373-4-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:24:13 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 214E6140006
X-Rspam-User:
X-Stat-Signature: b8fd1wqhei9unzafjdz7sqscngjgbrxk
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796581454-243646
X-HE-Meta: U2FsdGVkX18l2Bxji0Cz3/wDtK6HrZ+Iav4FcBqTm3Ivf6M0TtXkCdNJ8ACw7H2shY/QzDWvAmlFtsMObXxbYsqbRiAK6gXEBtF0epeC+S9HE//R/a4rYRnxh1TUIsB4lgsgIHN0zUT+QzTUYLPD1EZncTgX7+iuxZqsFlEsPsxrJItoN00sZxMpkPjk2PfV3Md1GoelAf5PH2Hmvlip2l/EzJnbC6T6S3IUB6I3a/krtPRzNYJgRJ0fxTsiyPLMXnKrb4mLI0RXHH3x5/fOyjzDhK3/VfJrJb01PaFuGu+6lRTyDl/FyqCV/n6KPzLcqDT5dzhIEEMa2Wy7Y6hE1kQPGpKAKIQUuyvJallSHr7P02AqUBgFvL3ZlVtQVvEWvff5GRL2kfHi9Kf/BfV8V2MWUKv6XCFfWuAlGWEiczat8ZuADcWDqlaf2W4B2p7dj0jHM4Uv9UqsXpYTFS9oqAsvpFyk9RUTo7jwlqkRB3WHpAe1qj86VsLmC++qP4aPjmZzev/kaHou2gr4Z3P7IHVRGNlanRY3Df9LJLnH5pQv1p/bm3EkmQkuC71KXGTTntBskgcrNOnn4zMUCl/OrMB8swnXL51mzQ3MJBidss1LGDQ4zgZ5fwzNPbs2NKhQ3CC8dysOlRv6aCRf100UoNvuD4pir7Le8M1OI8jGsbFXTscD0XYaPfMncFzfBHeOzaY9L9UVzjUssehKRwPxV5niruSHpel/OWLkrSXdkW/G0QzaxvFAVUnUQL8ht+5kD6HSHyMyyEYwS91ePbeH+Iwt6JFllkdKDA+GKpZhD0twTNaLCL/3If3ymxjKRz2MAaVw7iNgVVenhtndBpYcL4FwScqTHak//AaMEVrU6EDM/oB7QCf2GFEQECYIGjl3IiM4cCr4LR9b9Uqk18XEocdc9JrNTpnmNi5mA5BHFAl8W5fPEeWcjEJ2BFDkhT7Ml6Ws56BpXcE+RcN0MkK
 zKtN6L9B
 es6mZbwo7kdUSdk7Wo73uGe5yVH4rMjYtt49TCzXLLzTX9SY4MMXIs2KXBCpyNIreGMuNEwE8K7A21qtewssLTr5WsNKTf9rboPvkmAK4n3kmPJcWOT17O3necgbJb1gKVEYCwHnQYbfzHkoc8FoTFgLF/LkWF3YZPYDVd8XwplBbF4FvKSfENw6yZIWOUcnZ+WGCewz+sHDrClgiqlC487YV1nmvTB2olKFYKrtjSyhRcyID8XBRgiIxe8miOBQgT6c7I3zz8OltVvThwX0DOfibK/nqR2bTmUb5qRDWAZGHF9RReEFj86GvQYtF2hA1PfxCT+nos1id4+YWAQjn71c5b0duJ/hWWCrLIM5bxzL9t0m/ypNj0dBkNGu2Iz/sH0TL9kB1Um36XZHX42JHvW9J/RIDlp2xbww1516Fjq2v0qcUyHYocfpzGCBHLLlQLOdTrcE55wUpe5NfXeU0UvegcnsIbL6pLcT6DwCXxtls1lIsZFF06irFISzXTIkcleQ4oZPFNXbWtPH/p7FHCNrUmkrQ7DG2XUiyl9RITKWt8/wQpPiLF8hWrh+o+8BVQbAPQydAk6dAO1k2Vb+TiKrvIA5aS5+D7FXGAK0PhJH+/Ziwt6VAPh1pRLe2NVZmPToiZGd77oD0v+kBmQvc+aA0WuUjmqgC3QSpb+VGAjUzRn3EQOpjqtjN4QbVk5vquuxslErfqpHjbLPz/wo3Eeo2PQkDKOig12cpi6mfeiVyDlafvS9/8rKT4dYIeuf9bsagtmcBXR9Jr8ivTspAMPRrnUiVWxbk6jzakiG7fuSEUqn9ecxkepejW4Oo6mCUNZSTdx9L98eYORdKGXf6IIWoWgZVi2FOkOGk1Qg65OioxcU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/damon: missing Fixes trailer for commit b5906f5f7359
--

commit 6bf6f489d2324f25bf5fcc8b2ef7665236e72526
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon/access_memory: disable THP for deterministic access patte=
rn
>
> The WSS estimation selftest always reports zero with a 100% error when
> the system runs with THP=3D'always'.  The reason is that DAMON clears the
> page table Accessed bits but does not flush the TLB.  If the TLB still
> covers the whole workload, the CPU never walks the page table again, so
> DAMON sees no accesses at all.
>
> Commit 891d206e27dc ("selftests/damon/wss_estimation: test for up to 160
> MiB working set size") tried to fix this by making the workload bigger.
> That only works with base pages, though.  With THP=3D'always', khugepage
> turns the workload into 2MB pages, so even a big working set fits in
> just a few TLB entries.  TLB sizes also differ a lot between CPUs, so
> there is no single working set size that works everywhere.
>
> On a 4 vCPU / 8 GB x86_64 VM, the test fails with THP=3D'always':
>
>     50-th percentile error 1.000000 (expect 10485760, result 0)
>
> Setting THP to 'never' makes it pass at 20MB:
>
>     50-th percentile error 0.001758 (expect 20971520, result 20934656)
>     75-th percentile error 0.002734 (expect 20971520, result 21028864)
>
> So make the workload itself predictable: turn off THP for access_memory
> with prctl(PR_SET_THP_DISABLE).  Then it only uses base pages and DAMON
> can see the accesses no matter how the system is configured.  It is a
> process-wide setting, so one call before the allocations is enough.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> Reviewed-by: SJ Park <sj@kernel.org>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
This fixes a deterministic selftest failure that has been present since
access_memory.c was introduced.  Should this include:

  Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_trie=
d_regions sysfs command")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206181216.8537=
3-1-sj@kernel.org?part=3D3

