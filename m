Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C0AA606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 18:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFJs7agX
Received: by kanga.kvack.org (Postfix)
	id E3A9E6B05B2; Sat,  5 Dec 2026 13:42:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9C156B05B4; Sat,  5 Dec 2026 13:42:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEDBE6B05B5; Sat,  5 Dec 2026 13:42:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 975A76B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:42:28 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 98F398061D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:25 +0000 (UTC)
X-FDA: 85510799850.06.9C23B3C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id DCD5018000F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LFJs7agX;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796496144;
	b=FYTTmIKR0MMzf9UXb1r3XqmxgGFXGIcQ/i+jWABphwdqe2A/z8w3B8soLTj7RPVjScuemu
	y1Gkjjlv4F+CZMPk37sF7Br+oAlYj2Xaq8Sdm2aEnDMXKjfmzjhI42V32sJBoNPKRqfukM
	WwwADOYdGF3XdhD4shgdzi9Is2EkiIc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796496144;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zbjXvSS9n5XGGtjzQPiD0SXjfo0X07lWF3LMj3K9lJA=;
	b=e7WfKzki1ZN9E/gDfwr1+cBlR2YnWi/H2Cvn05pXOvkYDEAtb20nKQX038VuHI+MgKBWMQ
	1O/Zrb+b3rXuklOxonz3My7F/5KuqLMJI4AA0+t+Ncfl70tPhYHA4bqLBzaftbBtgNYxp/
	k6HD6hd+R4sVsQGH8yERPxlh2lb2yOk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LFJs7agX;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25D1243BC8;
	Sat,  5 Dec 2026 18:42:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681811F00936;
	Sat,  5 Dec 2026 18:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496143;
	bh=zbjXvSS9n5XGGtjzQPiD0SXjfo0X07lWF3LMj3K9lJA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LFJs7agXD8TUHg+1dWHwnbChqYduyEGPmxNrF3JreAE7x348PP/K0uMOYfqlFX7SR
	 LfiCJxf9+InLvkRHye2oB92fW63ByvKUzgsUzw9ClyX5wo1cNwGyUIG8Hi3BoAPyGx
	 LPon+WTHd5j1jo3KfnlGPuUws/raGdo84MAudO+PyL+RM/qdEQcQUEud+g6b9FWmFa
	 ib8+ouGAfIgNzFNmeqGqMTmTNSKFxpHYtak8/4GCMb1VXwShngJ85IJD/RFIZ0eu3J
	 IG0Tj8oGm/52ggQ6rGcJQCePOwul3CKBdTOFfePiGxYJtFc8R2XHQgdmTRGVJUI++d
	 AMw8NWodOqnAg==
Message-ID: <sashiko-outbox-251804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/12] selftests/cgroup: test cgroup.procs reads
 across a failed migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261204184041.1489976-8-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-8-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 18:42:22 +0000
X-Stat-Signature: e4rcbpa5jwaicu7hm7j1tbtussdfu6h9
X-Rspam-User:
X-Rspamd-Queue-Id: DCD5018000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796496143-491399
X-HE-Meta: U2FsdGVkX19Y5wEMD7OTTvYfynkb1hDHLAH/cSI9ePunQUJYnIz4IlTogPn/KcgTTeryB7KddLpCbQIfzij/I5lxmajkErToSuA8X9CUdB+AdNGi0Ng0Vt7vi0oTTpYqjM3GPOIR+nOhBNGwSEOP62XnTnKfa6MydbVyNDjoQCrHFqcslsrI8Ig4A4quHBpI1vK5nVj6IWJbpmwOynfGL5xRL+uadVdjWyjssHeHWwGTnjRQfwexF2ybT1/7deTVMsC/eYs4r6m9LkdMIVFoY8/+3h/fKn5LK3dFuFrfOQDs08K11PKUNWWakHw7rmuII7/g4pgoi79XYmwJ83VK4onFPnVE7NGaOVgsWUQOBU18nWg7xDb7DHDDoJByTwOi2mDV4uRufDbR7vwri1wMkbawG97ebN4cneNJjajOeDU20XQu1pKuZ33NUaqKjuICShLSoU3jE1EGJugkhzG/3IEDiGKEOcSOyQLaRM1KuHTPRADuwuRVONu9X4rlf3+65+z4sJGQvNsihjSuCLFYBeX6G3564xwrmfs3GQBMik1sEJIyLWhga3g6NO5lGpsEW0RMC6EUFk/nyHEyUmsE1EovbNSOcqB/4C7WBvTjc8Yk0f3/UEZAO8UzVDgm8a5OM/GeDhRmrPF4u+zQIpy4EjQibstZBV/iq8dmXvlgmiUrpjIhmjfByt7ckPpGgyOfEtO8cPVEfyygbeX2bTljEs1s3c/51HEJ4XPyvpnO3z2w6Q6PAe4hHQm0D4dnHHwX2hI60YU5X2z1A7JCRhW7IzTWq5dLNdhMBZnrA5drzC4FSnT6F1VHHvY1j16efdDImPXGWsnIgKwnae02t3OncN5QRBpmN1gWvtKBAkU3Ap59NqcVvHga/l0P/hgxK02NKRgVUOiPtc6Jv5OvJtS+cqzU+c+M0Lw8ZFdOf0Pp9qkiJXYQjKtMAZrnsHxzAimVUmv31tqQNYsBQG+cGGr
 FjoSj5vB
 BoaiuLnCg7UFfR7UHvwmT29hyYs7FCSf7893YPm8yTArmGw2usGxBZzU4d9ef4B14oJKgy5IHebx39vhHrOKMiDsaabMdcWUuWGvUUDvJQSaQGr4kTlu7llq2boaL8d0niNCi34W9tUQMzG4y8zkQKbrMxR5NKOjJxJYubDFeIkitRNqSxU+lQvFRug8aSlOhPB/NdRozj9RX1B+ZDH0/Q0N+drzYKei1VzRAOm/VOtBimIUb+qZC5TyoUKeiskNNAzCyN8BAgj3jmWEIjLs1Ong5JXb8dE7yCs3viZtX2p0vxwji01yWGL5DNjVvc+wpTUObhJqC9AbDM3/rRg61eBUGyf2u0E0M8OzdlfnmFZLZnr846pNKj7vgdjeM0xiJ9sQ9jbu1Knodp2S6hX6Fy6pTdRdjRZ/H4OzQo1zfuCbBeuFmTOBsMO4DHIWiOIcyUsDlu0BLxbnYSXke4tmGNDVf3W/Q/M+ZU8NurVvkDu7TcpS6DTSu353kKabqk4CWrfIH6IPEpNwzek4xf9g4mRAWq3qufcuc8d/VOggTDL9/AEcU4flmnKzqP2lcIcd2iUCNmvQzlmORIM7N5i7js1YrBZ1a3wWCCX95WP1oljhYt9eEnEx5JRuYva/DHejNnLvmV6aZA1Zf/AO9lsCoqVvRwDR8SYzln5CZlGqh5zmCoYTc9nftBLRmv3FYHBGB2cy6EaQdsMBl3BvbUioO1Wohx1ATg4Ds/oqFr48TlyRjXMbl2ib5lUVHczC9lgssAoxdLoWiKP+MJ93EUyjEOGiaXNkp5+/PI/ut
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/cgroup: silent skips in
  test_cgcore_procs_failed_migration()
- [Low] selftests/cgroup: 256-byte cpus buffer truncates
  cpuset.cpus.effective
--

commit c61d3720c208c370f51165c85f1c8abc0144a52d
Author: Shakeel Butt <shakeel.butt@linux.dev>

selftests/cgroup: test cgroup.procs reads across a failed migration

This commit adds a cgroup selftest that reads cgroup.procs across a failed
cpuset migration and verifies that the target process is still listed.

> diff --git a/tools/testing/selftests/cgroup/test_core.c b/tools/testing/s=
elftests/cgroup/test_core.c
> index 53592bf309fac..01c268672d6dd 100644
> --- a/tools/testing/selftests/cgroup/test_core.c
> +++ b/tools/testing/selftests/cgroup/test_core.c
> @@ -739,6 +740,158 @@ static int test_cgcore_thread_migration(const char =
*root)
[ ... ]
> +static int test_cgcore_procs_failed_migration(const char *root)
> +{
> +	char *parent =3D NULL, *full =3D NULL, *empty =3D NULL, *cg =3D NULL;
> +	char cpus[256], cpu[16], buf[4096];
[ ... ]
> +	if (cg_read(root, "cpuset.cpus.effective", cpus, sizeof(cpus)))
> +		goto cleanup;
> +	last =3D cpulist_last(cpus);

[Severity: Low]
Can cpus[256] truncate cpuset.cpus.effective on large systems?

read_text() stops at max_len - 1 bytes without reporting truncation, so
cg_read() still returns 0.  On a 160+ CPU host with fragmented online
CPUs, cpus can be cut mid-number, causing cpulist_last() to parse an
offline CPU ID and unnecessarily skip the test.

Reusing the 4096-byte buf and checking for a trailing newline would avoid
parsing a truncated CPU number.

[ ... ]

> +	/* Without a failing migration there is nothing to test. */
> +	if (cg_enter(empty, pids[2]) !=3D -ENOSPC) {
> +		ret =3D KSFT_SKIP;
> +		goto cleanup;
> +	}

[Severity: Low]
Should the KSFT_SKIP paths in test_cgcore_procs_failed_migration() log a
skip reason with ksft_print_msg()?

main() only prints the test name via ksft_test_result_skip(), so skipping
on a cgroup v1 named hierarchy, during cpuset partition setup, or on this
probe migration check leaves no indication in the test output of which
prerequisite was missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204184041.1489=
976-1-shakeel.butt@linux.dev?part=3D7

