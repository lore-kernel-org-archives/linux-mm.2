Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5308C606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Uy3ogdd1
Received: by kanga.kvack.org (Postfix)
	id 771896B07DF; Thu, 10 Dec 2026 07:04:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 722066B07E1; Thu, 10 Dec 2026 07:04:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6386B6B07E2; Thu, 10 Dec 2026 07:04:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 401496B07DF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:04:58 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BE687160512
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:04:57 +0000 (UTC)
X-FDA: 85527942234.14.CB4CB91
Received: from mta0.migadu.com (out-205.mta0.migadu.com [91.218.175.205])
	by imf31.hostedemail.com (Postfix) with ESMTP id 978EE20007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:04:55 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Uy3ogdd1;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.205 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904296;
	b=YGXhJHu7aXMNDDOhNTP4IJ75Hsv9V6SEPCroYkdJn+iJmEZ/82WxK+Vemr72nzyYCEvfoj
	8oWKaKEguAjETOe7K8fQHSqr/RBFPPokV1I8IzQDX+MCyZZxUuELvacbqIN4C4CAyjPtbC
	q/Rf9BbNJXI27wiP2SmVTaghnLk19go=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904296;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d7vbSGD2Vo9aWUWVnpENTMaB6Bm+m3n3WIT4zBDiTzE=;
	b=XhV0FlZYaujJSWTlrKme5NR+GwMIPeLOk5M8WqnJkLnwXuqcJpD7RDVLxo8v/XZZShDTRo
	myJHi9d5dEXwjBa2dCfsz5aw1xsudTqRYxqrQVeAL+aCTiOZWCzQXcD8k0qi7wL7Mi7pE2
	yBibLlJBYjWA6GerPzE00X66cYGXgos=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Uy3ogdd1;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.205 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=d7vbSGD2Vo9aWUWVnpENTMaB6Bm+m3n3WIT4zBDiTzE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796904294; v=1; x=1797509094;
 b=Uy3ogdd1aa6XTyWfNsKPwgu+Sfqorxn4zawdkMqyKDEH1Bz6tZwsI9Tn5D40+gIOnnvN//s7
 ulu2S6jCoiqO+D9vGoBzoOd24veoUknwZm2K0mBP9j8k99hNxFlr0BJgl7ZcTnZd+SESZ0uMjSJ
 NTJs5wK7Ovq7TiZV4Snpskwc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e9632840e6af4397;
	Thu, 10 Dec 2026 12:04:54 +0000
X-Mizu-Trace-ID: e9632840e6af4397
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA
 splits and mremap
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210115704.148916-1-wujianyue000@gmail.com>
Date: Thu, 10 Dec 2026 20:04:38 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 linux-mm@kvack.org,
 akpm@linux-foundation.org,
 osalvador@suse.de,
 David Hildenbrand <david@kernel.org>,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <20C8ABCC-7BBD-40BA-8158-97DC89A09CDA@linux.dev>
References: <20261209004300.110088-1-wujianyue000@gmail.com>
 <20261210115704.148916-1-wujianyue000@gmail.com>
To: Jianyue Wu <wujianyue000@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9pogjkxngngrrr87eagdukoz1y5z7o5c
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 978EE20007
X-HE-Tag: 1796904295-696108
X-HE-Meta: U2FsdGVkX18KQHICsiSwj+jMqOEzjaoBmM+6nZSJt/DUvSTzqI1LaQ+7YRowUfS7FOe/m6ewuc1BA1FNAny4c7Rk9czQrrjgSp0Kx8zBzn2zSpp6iylYGN6WmsHqVxmGA6RsxQ9shx84Q0Td9ktbLcErrDVUgnCsmtgvoXX84TJYAdtlci4RI2cQ0+e0WaUDAupDHGE+xVHCnjs5udtC7lqlNdTLnF1bRzGm3ZH6AZ35jp0Urku0sougJMxxxUcikC/3m2p0ZLXVkUDkk+VCTK7Onml8dIg2lAlorAL+LxHx0lAgWHYV87pTeV45kNAnrXGKFfVY8lFC0gz1azwrb6qtcDNkOSMY4N5yXePfmB+C79wGOdIW4dVTwtSi2OWBHn/8MTan+GRJeNynz+2SFGUkesFVAMDB+cLc3bRBkBv0i4Aaf2fuUWiXwuej1KRRimfVQ2sniatxSvvA8ZHiY9ho+f/DdK6WBttAy0gsfmjh3IR8gumoofcNIwD7CY28BLGgNucjoGtpBQj2mRZuo26WBaxmscncsKuCbG0ltm9UHuAUgYxbVMr1WpJA0UTjYL0kL0tXuVkdHicEO6FGDZTM+gsbsUbzFerck/PCw2tyJ4qJw+U3GqlQ0K5XoLORWQdDJ7a48x2AjyGfZBGSusQfaYpTkM5dWPH5oQhehoA5UOEfdM8SoQfhiBfL1KA2dpefX4eC6gw+h4TAz+GW3cuSrDwXNnP1trTt8MXrvEUMxcrB0NrPrWA0gTwUyDLcii9lrs+uwTOTlio+vaizyvrLX8dWsYEMvDM3g483KYMPtQHg6mFxvfc183RL3slYpp6yU6Ewm0Cd0Mq20WIZoTQFUVHx8+b8wku+ax9Po6uyB8olnpn34CH576xY8R5ylcvu0+Kw61n5jWb+ESZmAqZE5NwfZRqQEDyR3MDmQHVyVxQNRfLWCqiDAXmTNd7iY2LfI3Pk33yMWtZvzks
 VZZhlolA
 vwLvNsfhWyERvS7wPuz7uSR4t4RkcaxZZVM9QuYkb6n7PKWdH4JeH1MlER6DkDy//Ymqjz9OaaTg3Zi7GsmUin1gpSVQb5Whel+uqbhns+cw//819zHWQQLa+2sJpXzuTH0GfhAwnNlnOWoF2uzLnEegizZyNOCb8qiyp50NtXgqHwQmh5vTP5n0HK15ZDgdcvRhNGKoddLEyRxtbCGXEMM/z1VENz4QUGt3JuYz/WIqyOxXfNFvnirGKMXlIXx5YIxpTFxcGkg6ngIvF6kwXZ3WJAfUy8Hm7zEIzueZnDeENAZ/yy4z5Ea9LhY6RXA+NwtqCVOe7HbSN0LHng8rm5hlfsXEKs7KMMFeAP3I9FLukmJmETknFnyE21oXrFNKp1V8j6bAbya6G2lD/6jJLhb80Vjc8sRoxFhdunFCKt8jcpFfqxwJCxhGra/9MUjAHTHsxFOKgsISBXh3O2oqDdm1JEN1H0xW2jZAkqQ+OGAovBmEKGute6NLglVnW8cnPOJvkXsD/6ztoBpYcPVhB6yVSgz4u7p6/8T9tX8cEsBAJlXYFv2COCg/0BTGb9Ir5AwdMLt3MiO2G6NpzdNofUSQPW26Qlh+NUFrYHp2zmVUMzuUniITun8tmuA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 19:57, Jianyue Wu <wujianyue000@gmail.com> wrote:
>=20
> When the reservation owner cannot allocate a HugeTLB CoW folio, it
> unmaps that folio from other private VMAs. It sets HPAGE_RESV_UNMAPPED
> on those VMAs so later faults fail with SIGBUS instead of silently
> replacing their data.
>=20
> A VMA split copies vm_private_data before it takes the file rmap lock.
> If the owner unmaps a folio in that interval, it marks only the source
> VMA. The new VMA can cover the unmapped address without the flag.
>=20
> The same problem occurs when mremap() copies a VMA. The owner can =
unmap
> the source after the VMA copy but before the page-table move. The move
> then skips the empty source PTE and leaves the destination without the
> flag.
>=20
> Both races can cause silent data loss in userspace: the affected
> address remains in a VMA without HPAGE_RESV_UNMAPPED, so a later fault
> supplies a zeroed folio instead of failing with SIGBUS.

So we need cc stable.

>=20
> Copy HPAGE_RESV_UNMAPPED from the source VMA in hugetlb_split() and
> move_hugetlb_page_tables(). Both helpers hold the file rmap write =
lock,
> which also protects unmap_ref_private(). Copy the flag before =
completing
> the split or moving the PTEs. If the owner unmaps the folio later, it =
can
> find the destination mapping.
>=20
> With a widened race, both VMA split and mremap reproduced the bug:
> after the owner's failed CoW allocation, the copied VMA lost
> HPAGE_RESV_UNMAPPED and a later fault returned zeroes. With the
> patch, the same interleavings retained the flag and the fault
> delivered SIGBUS. Successful-CoW controls preserved the original data
> on both kernels.
>=20
> Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process =
that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/bug/linux-b89ccaf3-004c-438f-993c-41b1dce2da11
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


