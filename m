Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA91D606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=h0Cs5Dm7
Received: by kanga.kvack.org (Postfix)
	id 0CC3D6B05B8; Fri,  4 Dec 2026 01:33:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07C956B05B9; Fri,  4 Dec 2026 01:33:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E86B16B05BA; Fri,  4 Dec 2026 01:33:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C63A46B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:33:18 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 50C101C3399
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:33:18 +0000 (UTC)
X-FDA: 85505333676.26.F7E5AF4
Received: from mta0.migadu.com (out-121.mta0.migadu.com [91.218.175.121])
	by imf05.hostedemail.com (Postfix) with ESMTP id BE9AC100004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:33:14 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=h0Cs5Dm7;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.121 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796365996;
	b=IRg5xNhqPX12h/lGMZ5W9qekIgvIrlPw36QtM4bsHLs2n8qAChwG01mBZxboVUe1UuZzcr
	PEqmLY6kYyfPRpymk5IJdQW6qEdP8jC++YTj/STtsiGBYtm06uk5VlvNwUbUOVWTua9Bij
	4bEgPgDBk1FbU0sTNTo5mHDSxIphOwk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796365996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qf8sVPsekorg3dcPfDDAm34p8cXmMEFKeqLxHBb3Trw=;
	b=RYwZiNhW5IBdMN77cMVfo+7jq5oTt/cOdMHlqzt/bSO+4PtcikENSF+R6RFXqIhcusUEd3
	Pe5in7l0Cejz7Zh2/A+FAElGBGO2I2+gI1Jju+1UMKDa98sp04YfKe+lh9LoacJkTtnl4u
	JvbMHmS3qhVTcpCqYXMGfIhT37XRlcc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=h0Cs5Dm7;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.121 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Qf8sVPsekorg3dcPfDDAm34p8cXmMEFKeqLxHBb3Trw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796365993; v=1; x=1796970793;
 b=h0Cs5Dm7NeS75TsCdHNWvTLq8157SDZ+srMAcLFtREIt5GGNQzkh4G2H/m6T7Tn1eShWh59G
 xzaMOU8EgKIxC2Ft6JXBxEO0la6jfii01wHY/1HkT3i+T2kH/C1N8lIIwAH4t1+0XSFiGcLYINL
 VJZ88FrViX7KZrdK0BnDL3FI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 71b091847c13dae9;
	Fri, 04 Dec 2026 06:33:12 +0000
X-Mizu-Trace-ID: 71b091847c13dae9
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 32/35] mm/hugetlb: stop accounting HugetlbPages once
 PMD tables were shared
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:32:48 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <77794FB4-129D-4080-8E19-40558AA0A9DB@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: zfwimre1b9fu4f3d8ycnao74wn8z4thf
X-Rspam-User:
X-Rspamd-Queue-Id: BE9AC100004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796365994-898363
X-HE-Meta: U2FsdGVkX18FjZD8hMYRFb12N/n0i8FyLSNeCZ+fGi1s32xv6fcm7uEpfR+e7KAo3a6cA6GkcxpWZ7E+qEFIKjE09nxIe4NTnP15z/xRSnkx4y5z7sRMBx8LXmwnT0ZKxR8B4KJ4mI7O9DikPHq5aV4oyaWVI1jPAFLGd8Z8zP1Rk944Pk8hefImApTlxaPe5/5uOALRG1xl8Mqa+8NSgzYFCzLOcVpqeffGiEiD4c7PAk+YZOxybUf3oIJa/JNT8APkNGrVrf7Lrs4Rtuqo6Nxv7RWLPu21QV1SGd5My56ksR35kdis3+g7bqjiKahyyXE7rdxy5lAgI+8ZEhTE9gCFkeUnmabkWnCRkrhUnQfPwCh9dFRC97x/XMlRUvXgH3H9y+OV4O07uFigztbBvX6X0rf+A8bnZdmQ4L5JtGitm9eV9cXfWzMRSJRYNTS1iwviQBT8syQeQcfdjFa0aPy03+Ouw8GHiaWxYYt4Mf9LOMx6LAWvdXXLxGeZo8OjQfBYUOy8UUCarSkA5RrEjLfaGv2FU+sq/M20U8HHgEFTiUW5mcGLMuuWNLv+h9lZLNJLB4RyRPnT55HgNJePXesMx6VkhsZJ9hW6OZ3uCX0AzFUr6vDl13OkSbeT0Qa+JERdnZyAmlmh6h9XqQ7qcFzAyI/FCtyzGMDiS9Z4DMrs7R5GE4qn2TSFlunD4RzFGRVB1YwXvE8MoGnV4CYK88BrwtCwbt/5jBWuhKfgJA6xfUcecTgvWqrYB6q4uMnJf8B2Me4qK5+JRYpKRcUrYIhATiMVWqzMn39HD8TNIFobjNqvIwvPKAqtED5YQIDUawTS5o2c3IxqCvHcHvwb095cIRa8QY7OeLLCtf32grgxeGT6r0A1fb8oI31fhO2iQcupo5M9ji+V/Q2FKRgmnktB/vmcr5bSC+TPSxg52LKk48OY5OT91R9Vo1e+3U2s8vLjqO+mCh+RP+TE88F
 EE6qYxZL
 mhoUIKriLPlKt296qZdJjm77Jj7jSTlHFhaB+aIIo/vx83gbjPg10v12GXd2Qg4AATxTv5dJyRyDPaAZEO6S6zVjDUCXgkluR4156RqOzUFSlectBPdIN6HsKFVcQlwYKGJ299SS78HVTrsHNTWgdwUMCtXTNKGqB/T+ZYfCUIfuGI/iPlYnlnReUr9QwEJzCz9eqckc/UQHJtzGr/GuYik+CjjPyWLAMnmuo3NyhQd+ie7dPp+bH6xxKiDul7es+JpK1r8rnX515rsy4gXb7r70+nrmfhEqTOkYdl40/5tEqEci0gfiK8vbD5k63CibM2M+iILBnN0bApD66T51HpAKeVeVtXLrvuh8ynom2tAi0Fx+sx8Jt8DeokTs8+/6jp3/5vMblick+x7oi3gXJL7p9khRt18h0FJ3Xp6Sj56D9QODTAS9qV8ZFalBh4/u2blNI7wfKTK7Vtro1/i7Enilum0qMGnE2Nc1T7ZjCih9YWX0WbyJslYp5eK2Bnq7Sg09WCKY42xr2tk58dxx6/MoXK3daZ0f0ttTP7ba4PRVmHrgtdeXBVQLQWsg4jhzNTAhICzqdxqoNP+14EM10ijEAd8TeQgKSF0zuMSvS02hyEWI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> Sharing hugetlb PMD tables can leave HugetlbPages in =
/proc/<pid>/status
> too low or too high, or make it underflow: when (un)mapping a folio in =
a
> shared PMD table, we only adjust mm->hugetlb_usage of the MM we =
process,
> not of the other sharers.
>=20
> Accounting this precisely is not worth it for a statistic, so let's =
just
> give up: once an MM shares a PMD table, set mm->hugetlb_usage of both
> MMs to LONG_MIN / 2, and report negative values as 0. Later updates
> cannot realistically make it positive again, as PMD table sharing is
> 64-bit only.
>=20
> Document that HugetlbPages is 0 once a process shared hugetlb PMD page
> tables.
>=20
> This has low urgency, as it only affects a statistic. Let's not CC
> stable.
>=20
> Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to =
/proc/PID/status")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


