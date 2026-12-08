Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91563606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=URAj6QGS
Received: by kanga.kvack.org (Postfix)
	id 6EA276B05B1; Tue,  8 Dec 2026 07:26:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 673EE6B05B2; Tue,  8 Dec 2026 07:26:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53C106B05B3; Tue,  8 Dec 2026 07:26:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C6136B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:26:15 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B5994140B0A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:26:14 +0000 (UTC)
X-FDA: 85520738268.14.2A5D801
Received: from mta1.migadu.com (out-80.mta1.migadu.com [95.215.58.80])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5C55B14000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:26:12 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=URAj6QGS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.80 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796732773;
	b=piyPXVg6EQbZKVVCIzT7qIJc34ZYQOlUsqwDWKZbOYIUYdR+3RtVepFqS3gpodvwaT/GaV
	3E5rABA44JMRRn4pMfYCxCZrdNB39LEliIcGlQ/vnrvftBnwDpKfahn/z0JnkD9NdEItvF
	FF1LROejI72gmLguunEDCWL3f0rwn/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796732773;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hF3TNq55dpvfNIvR8zQz/u83QDFV1BG5mLir+LQpj3k=;
	b=BhJfBF/YAnYLqJxxF44N76i85nYFgR+sDumev9IdpJv1mrj7QHRnl6YUJzXymxflAwcswl
	5wEDHzHYUuBCRVW+R5vcxg8lzz0H5BCCiSmdECOmY5/rqvd2Tl+mOfpe2Hez8102dKQETg
	a0TTN6bLfwLHcc1EyckYc0WDUK1xE5o=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=URAj6QGS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.80 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hF3TNq55dpvfNIvR8zQz/u83QDFV1BG5mLir+LQpj3k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796732769; v=1; x=1797337569;
 b=URAj6QGSBtdFesFT67TLFd8Y1HnlG0wrtalhrWo0fDoKlMyafH2TJvhhGPi+pwk7bSxXUS5j
 kQwMsN8ZPaSFYZ9o8OYfJi9wnC5H2TJ4IdVjquFxiwEQNRt6Zu0hRZug7se1CLJppdcx/7CJN08
 yMZF50+Y4E6wCdKpiP0kaOSY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9b8e1837a1a1e87a;
	Tue, 08 Dec 2026 12:26:09 +0000
X-Mizu-Trace-ID: 9b8e1837a1a1e87a
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] mm/hugetlb: restore -ENOMEM on UFFDIO_COPY allocation
 failure
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208113446.10842-1-simplemessager@163.com>
Date: Tue, 8 Dec 2026 20:25:55 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <01B0CC07-AF57-40D6-87C6-3DD72B8E1A3A@linux.dev>
References: <20261208113446.10842-1-simplemessager@163.com>
To: simplemessager@163.com
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: eyru1g63nukrrqdhs1ibqy3wftp6jamw
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5C55B14000E
X-HE-Tag: 1796732772-718904
X-HE-Meta: U2FsdGVkX1+09cRrwPyHKm58ZnsY00iIWgq7U+mhN5+vFzrDABEQ2npWlzi4770JANxC/KSnYs6JN87dzOcU1d1GrxMMfB96+SP0dMe5SU//e0avAqHhSRQXp+jPemrT8jCo0+QF8iCWSN+qLXsLUIx3i3gjER5Gzd6FDkAF58J0+oZhZahTb+ftZ3hrp8u3pnnKeXoZpesKqndltpM6g1iYWQJACmW6hFK0n3lnfgCkE/PO97zB7hEg/5twmtrlptO3stpJXEdNzpgjJyzURKZI2zqNMyZK9+vh0kCsKq6DzbQqsytJDybF9LsGY7Mxd6g9yJfUjPRfo5EsPRqo9XiSiOxjbb9N6z2aGMng6F6y41VoArieOdePpRKgp7aoV/lVVSFax4C7ppTjvkI/ovlqaCUCUBP0GwapsaLf2yfD4PbC+rjQ+IG7ALM2dJRZ0rVETMTKJclR5mamkeg8cbCCw2UF5qYerCrLQhTQBlQcIdQEty4B//BLO9cX5KiYkySc/NpiayhaohhfmN7MQwP7c7fdjtB5Oi2tY1pyXQbrPlsTNK9+rhtIyn1XpQc5uy2gAS18teFxybkaqkAUZCWWtBJxSuIuBcVGam54Q28eLKSBVKAJx/l28/iJPnk0TMDBlvPgD/wHc9atvmh0ZwRM/xxjQ/Dhzv6m7roghAIxJcdGEuhT1md+QK2znn/Zobo4K6ZI3sG8Amtq4/3EF1BupldcZzAyZnUUdGG2CKKV6GzjcFLPjEVRosAKbU9NPgVae1CVEi3rKF96o+OH9XYvmtJMwpcxjPkyRCX4l9d/YaokA9WNppK8IJ9KCbMjQO/Qia/F9Pl5mm8A/TsSQwT3I0D3pMGjvya+j0i6+00NAs14VoghW0Tm0/r3/JgMN8D9Xk/G56Sl0vJ2nYTIFxI5JFdA/ogc8SZ0pGBacudWnuoMjYqnNna9o+dN638JGe9aWOGeQITiI53GuKO
 gcWIqB36
 qBv8+G2vobrZ12nzCZC7SsXJbx24plrPDM4uOiFRS7wzLfah3jFeHsk3YAiZN7jaj/TEzb0LpCOABB7A3n6tJB4Z6kdWsMrvsC5Sp1JYoUTH4zJx2bdCpunrCxXGn/9O/MNwEGl4sH8WC95ouX3l2b2Q2KRUhyBr+GMZYD0coNP4DH5EXtBycDv1qpniCKwOEQOONQSPpcon8tk+dzpLHGUVKNOr9+xFA7Xry+5hm6k/hvHVuREa0KIw74HIZu1xS3Cor2pCerSWSGOkfUAM+HPqcEzlnQFhhHJDk5xR9XAdR38DCqQB8uqPZLpArXT3zMyFXR7IZi/8KZCns9haadYGx4lxfn+vTMKHHl+q7PjqMXzwWXh1Bdbcf2Eu/qOY/dJ2WI8LnyS9Luh6UzP9Uwo79ISLHp+o5Hj+vzFdWoLiF2DuGYrG/CuuWSpl1bg/KEulH/AnE6vRGZeVK3JDDZuRCuJeM935kij+ZAYj7BI/d24aQg/r2+/1Q5R155mT+ZMGnQ5ZHD/9Mwk4sjNkRaRNmqF0bbuw+35rB8LruE+V8NqgUu45sQRDcc8LxJF7pN+g5wLAaDef73CVCjoMOjBj06jyVpbhtU+M361I8uQxAxSrf7mDtMynlKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 8, 2026, at 19:34, simplemessager@163.com wrote:
>=20
> From: Mingyu Li <limy83@chinatelecom.cn>
>=20
> Commit 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on
> less hugetlb memory") accidentally included a diagnostic hunk in
> hugetlb_mfill_atomic_pte(). The hunk uses hugetlb_walk() to classify =
an
> alloc_hugetlb_folio() failure as -EEXIST when it returns a non-NULL =
PTE
> pointer.

This is really awkward.

>=20
> mfill_atomic_hugetlb() calls huge_pte_alloc() before invoking
> hugetlb_mfill_atomic_pte(), so the destination PMD slot already =
exists.
> On x86 and arm64, huge_pte_offset() returns a pointer for an empty PMD
> slot as well. Consequently, the diagnostic hunk reports -EEXIST for
> folio allocation failures while the destination PTE remains empty,
> instead of returning the allocation failure as -ENOMEM. Userspace
> userfaultfd handlers can then misinterpret an out-of-memory condition
> as an already populated page.
>=20
> Remove the accidentally merged hunk so that allocation failures return
> -ENOMEM again. Keep the uffd-stress hugepage reservation change =
intact;
> it is the actual test-side fix for the racy allocations.
>=20
> Reproduced on arm64 under QEMU with an empty hugepage pool: =
UFFDIO_COPY
> returned -EEXIST with the destination PTE not present before this
> change, and -ENOMEM with the PTE still empty after it.
> uffd-stress hugetlb-private 128 32 passes before and after the change.
>=20
> The analysis, reproducer, patch, and testing in this commit were
> assisted by an AI coding assistant.
>=20
> Fixes: 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on =
less hugetlb memory")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/#/bug/linux-7c419b15-b76f-4716-a7e2-14621e77e469
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingyu Li <limy83@chinatelecom.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


