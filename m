Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F3D3606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6w54dF9
Received: by kanga.kvack.org (Postfix)
	id 1FF436B05B9; Mon, 14 Dec 2026 21:58:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B05D6B05BA; Mon, 14 Dec 2026 21:58:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0779E6B05BB; Mon, 14 Dec 2026 21:58:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 953136B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:53 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 40ADBC0624
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:52 +0000 (UTC)
X-FDA: 85544710104.19.BA97C81
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 83DC61C0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:50 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U6w54dF9;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303530;
	b=aEdhIbXY8fMQ/GyUxBD/ftrO6shKamcY/sNwpr0w316H2mieE54Ya8NxgsOe3UO4TMpC5m
	Ky8X7dTtxZ+Dp1TH3Y0roWefIXbXSvojVpLelrUk50NTEREtZLMCKw44HVxll5Tbwhuw9e
	iZYdGYlN7TLUXzWJwc2d0vX/afD055w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303530;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SFfSkPJ+HOsd1nTuHyHZbgEgfdhJWqMlj3VOqw/Wz6g=;
	b=W0UEL29wBkKICBUd0hjW9dis0FaoLo987KZgISE7RdpimB2Mb8H7tUJiRVLA/XwHjP/ufA
	Ycr8F7MyIBNEznk+gaMROoTmM2oNp12Qa5R/W6/KMjoUEXL1zBOHeb4wV1Qaei60fhvcL9
	qTZS/4Mizi8QtEOzWJpWhTtTJtk5pVA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U6w54dF9;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D124C423E4;
	Tue, 15 Dec 2026 02:58:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742A41F00936;
	Tue, 15 Dec 2026 02:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303529;
	bh=SFfSkPJ+HOsd1nTuHyHZbgEgfdhJWqMlj3VOqw/Wz6g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U6w54dF9RUnmpZON1VNVE5Kv3bHs5mI/HOWNZPt8mbamAwKx+lYVKQTLt6elUY8YA
	 D6wLFD7sNlLdWVQ+yXCnf96AxN2jLv9/zppjzCDY3hw5bhoUHDj8IudENyShklgvUP
	 j6PBy6j4W29LXn4AYovaH3FDH3un2cE0O9Tv4ohaCHpa9I2JJwlKS70OyFFNI5OVI9
	 Lqs21AgsZRmSOpdmfLFHW8uqFkQ+VsH6yYMOCVO0xsStutgY2hZSHGUupgAZoofU7W
	 2ymEsBIjnx/bagFpHv9bxFkon+cDqGOs/sO5nb+huSJ1sc9MgJ/2fDtmneMwGZNWA8
	 W7i7/bRcBCmJw==
Message-ID: <sashiko-outbox-269859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 09/21] selftests/mm: add partial truncate with
 allocated pages HugeTLB test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, "Aveline Noir" <jm5905938@gmail.com>, "Chris Mason" <mason@kernel.org>, "David
 Carlier" <devnexen@gmail.com>, "Gregory Price" <gourry@gourry.net>, "Hanxiang
 Xu" <xuhx@hust.edu.cn>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jianyue Wu" <wujianyue000@gmail.com>, "Jinmeng
 Zhou" <zhoujinmeng@bytedance.com>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "Josef
 Bacik" <josef@toxicpanda.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kaitao
 Cheng" <kaitao.cheng@linux.dev>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Lisa Wang" <wyihan@google.com>, "Usama Arif" <usama.arif@linux.dev>, "Wupeng
 Ma" <mawupeng1@huawei.com>, "Zhao Li" <enderaoelyther@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-9-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-9-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:48 +0000
X-Stat-Signature: 8s4sdb7a5zmxphkfjwpm9owzgzzw87ad
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 83DC61C0012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797303530-993592
X-HE-Meta: U2FsdGVkX191n6Dh/BFtfUa9BWIko0oY3bcwtMFV68Gq1YL7jswxxHpoYR6cMCJCFZuL74ySXuAx7DcKod/B6gkqoL7uz2yzL+H+oHA+BQt1kAPC4EIT7tWNiJHmgThDzmSkBK4/goEWjZe0VSZIPqQI4lKTD2rWKdKwReO1vVx8HZgU1TsCMM+z3JWnaTRDJ/R4SFnnvK8qrPp2+hIatKhWlLIoBtPWzYq3CbbPOnmWRckEporWZq63zg4HVzkcVrMFxi0W9CukRdMMaggIXwTJUgyUElJ64MTRZG4T7LtLMAJp7EOmeJYFnSnxLsGWkg2CgAoZ2SQwYOKlZuLiS9Cf7EV0bQJQi5UTypME0dNyNhhBFpDXdPfCaGcjFtidDB8r5Mrr837/aMX2dB2TMzzhWtk9CjMpi3g3pbf/dgGV7eHS1o9Jgz56bj6hgTZh2pS3trVA3Z6lDH9WYZ1qwwQ3TbUuDVrCCOaSTqJOoGOyIgwQQpm2JXAbmcnZAYqi4CG0NXFkXWZyXE/Mj6cKRe9I8YXdOlFIZ+BSZaH1mlVAXl5RCYUcL8W5vj7EmicV6PE8fcewQ4LwmzjSHBHpDpvkn/SQWXEKEF1mo8OVLh5UCtYI4zbPjaKmCAhE8XNvXYkwg22CJ67PIU91sL537bvDKtYedj9ueAlEHKV9T70IT54FKyUZLzFlR6HQdkpB2NUeD1vKirMzffeCNtyzcziNlLf3gMaKS9AnaxhNExa62ZOvrDmD0qfXIgTarUfEG4Lspze0Qkb+SWGUBaRnzCqDKPuVNEUMxDfw9/zteRGCW9LEH10Lo/V5RLQcW4L5uD0qydwH2/x0CecJ56qDc82D12yRot/rxdHHirzSWwcL07KX2FaPYufWVb+wUzPucU1Hbu0EKc+FnJIe/kUlbR6rhcCoZO3n2CjqBqgcpf2lCahpck6qm9IQPeHHk7jdCJomiHRvqDrsn9h+2he
 L3DF6sT4
 NRYGz7hc6PFiOeShmotipWU4zkVUkyifN0hmTsM6JH9H+0K+0W91Hc7TlS19ci5htOFBXGt1eoh4uzHUmg93oPdWnm5Aqy+2cYz1ShRbLK1JGcI1+BeZSdvruyaAy3XYZOphpVYSROE0P8HQ7OkO5BlxLF3RsgL1VLVXpRL+DdJSlLm9v5nTnaWWPejR6sCmrhsW5OSn5T7NCH5+RJ5z/jx9V5Iwt8WIVHGxEyNSvINc3/ArInD74+iVbYSM+OMUugDPCjI99/7JYHg9dIfD/sljnaARv83DJSbxaVXPjRvKtcgmvSECNVNQbHo3IY3auN5McIZBjZiR2KA0eYtznaFMEd6G5GWRnjmUsrAq/6/vox/KIGsPf47oHqsiIHeqbstqZM7V597GKLbo3zPkZgFfXolm11FGgWFu/bjomk/0QDjLTZLSW20G1CICEWonHanAwt9Tw5x3jCKWekQUaN6ymceQ/aNe/C0xv1NcfjVHoTv7OfrucGYmJnk1f+glypBc8Fw3vi0sMtS0ckNTVDZjg14u0RDqrf71Iht/+ZgyFYRa/SM+6le8hFaEDEX2puW7h2JRocv12R9IrDVIxtWH1csp4Fb68xQdsyaEab7ZfDucDTv23o8Mps1nZwYUwAlYWQdHm3RFMoKpFRNm/1sn/DykhxhNyk3l5Q/bM+BmIE6ptb2Ik+f3MKUMmM9xLvR9HNkNg8MzSeCbLtsEL+INvzoK/+94FtRCRTG5ClprwbXq7hPbuuBkoIBLSWl2R9X5ePDod6viIHmDBSiIve2OnmYy7SlyjQeMzSKan0WDHvcNBa3A2gI2k/N5uJrHzfE7AklVHLf3UfBCdCtgquPLdgOPWC4bJKmvViJILGAwpHCTZczcfFcFm7zb+KqHtcu45KDrEFHjbW+I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/mm: partial_truncate_with_allocated fails without
  hugetlb fix
- [Low] selftests/mm: FIXTURE_SETUP(accounting) leaks sysfs state on
  skip/fail
--

commit 4d16ad5fcb296a9e1aac70bfab9523eae7c6c9a3
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add partial truncate with allocated pages HugeTLB test

This commit adds the partial_truncate_with_allocated test case to
hugetlb_accounting_test.c to verify HugeTLB reservation accounting when
unallocated reservations are truncated while allocated pages remain.

Link: https://lore.kernel.org/all/20260907132055.26696-1-zhoujinmeng@byteda=
nce.com/
Link: https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-use=
d-v3-0-38aae9b5ccdd@google.com/

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index df7951aee4c6e..8902fa74b1725 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
> @@ -456,4 +456,49 @@ TEST_F(accounting, destroy_mixed_allocated_and_reser=
ved)
[ ... ]
> +TEST_F(accounting, partial_truncate_with_allocated)

[Severity: Low]
Does FIXTURE_SETUP(accounting), added earlier in this series in commit
"selftests/mm: add basic HugeTLB reservation accounting test", leave host
HugeTLB sysfs parameters clobbered when setup skips or fails?

kernel_init_system_state() writes nr_overcommit_hugepages and nr_hugepages
before checking if the pool is clean and returning -EBUSY.  Because
__TEST_F_IMPL() suppresses FIXTURE_TEARDOWN() until setup succeeds,
FIXTURE_TEARDOWN(accounting) never runs on SKIP() or ASSERT_*() in setup.

That leaves the host sysfs settings modified, and subsequent test cases in
the same run snapshot the clobbered values as the originals.  Restoring
the saved values before returning on error in FIXTURE_SETUP(accounting)
would avoid leaving the pool state changed.

[ ... ]

> +	/* Reserve 3 pages, allocate 1 (2 unallocated reservations remain). */
> +	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 3), 0);
> +	ASSERT_EQ(action_reserve_pages(&self->sys, 3), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
> +	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +
> +	/* Partial truncate drops 2 unallocated slots; 1 stays allocated. */
> +	ASSERT_EQ(kernel_unreserve_pages(&self->ksys, 2), 0);
> +	ASSERT_EQ(action_unreserve_pages(&self->sys, 2), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();

[Severity: Medium]
Does ASSERT_KERNEL_MATCHES_MODEL() fail on the min_only and min_and_max
variants without the prerequisite mm/hugetlb.c fix?

After reserving 3 pages and allocating 1, kernel_unreserve_pages() calls
ftruncate() -> hugepage_subpool_put_pages(spool, 2).  In this tree,
hugepage_subpool_put_pages() skips used_hpages when max_hpages =3D=3D -1 and
does not cap refills to min_hpages - used_hpages:

mm/hugetlb.c:hugepage_subpool_put_pages() {
	...
	if (spool->max_hpages !=3D -1)		/* maximum size accounting */
		spool->used_hpages -=3D delta;

	 /* minimum size accounting */
	if (spool->min_hpages !=3D -1 && spool->used_hpages < spool->min_hpages) {
		if (spool->rsv_hpages + delta <=3D spool->min_hpages)
			ret =3D 0;
		else
			ret =3D spool->rsv_hpages + delta - spool->min_hpages;
	...
}

On min_only and min_and_max (min_hpages =3D 2), this refills rsv_hpages to 2
and returns 0, leaving kernel resv_hugepages at 2 while the reference model
expects 1.  hugetlb_accounting_test therefore fails in run_vmtests.sh and
breaks bisectability unless the mm/hugetlb.c fix lands before this commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D9

