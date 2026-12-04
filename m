Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B70E606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=luhwiyjQ
Received: by kanga.kvack.org (Postfix)
	id 7200A6B05B1; Thu,  3 Dec 2026 22:31:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D0DB6B05B2; Thu,  3 Dec 2026 22:31:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BF436B05B3; Thu,  3 Dec 2026 22:31:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2F9DA6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:31:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9003F120211
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:31:55 +0000 (UTC)
X-FDA: 85504876590.13.72F3DD0
Received: from mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	by imf10.hostedemail.com (Postfix) with ESMTP id 7CFE0C0011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:31:53 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=luhwiyjQ;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.81 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796355113;
	b=L9bk4RNWBfTh88m/9nJk4CDyH28ocrlP3PZwW5NFHi0cavVc/cb5O3zpfy0OLVPDYBEJur
	2t12wQIi3MNx37fvbMO0CVeVNVV7bEHiB0YCCTL//nsv33sO94G33BOlUqBztfjwnq+wzF
	vPK+6R9PydqGqGqRn8mQAiguWmQl+58=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796355113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M+gTD/CbsGt3xyIlZPiXxrOyuacgpIJson7polo3GPM=;
	b=e5qo3RaQTeiF8oJXLXgLgIuNKSijS9pk9jRpBdw3Q63A6s83I7iRJpI1A1wl4gyhoj803p
	8xqQjcoGyd5ZBx8W436ode5PxNVio0dJ98wlP2F7ebeNv//t75vArebVEhBf4pTRE9k2EI
	wayDoUvdRTW8dYOhU/mBKAbLT2qzT78=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=luhwiyjQ;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.81 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=M+gTD/CbsGt3xyIlZPiXxrOyuacgpIJson7polo3GPM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796355110; v=1; x=1796959910;
 b=luhwiyjQh7IYrepVQAxDwTAim1AgUoszoC57di76UYZ3I+NNeqepJn0LAU+nqf9p02Cdy1P1
 VIX3YMc5pqcRXrW3JmiY+QSD6Twj5nSSLnAqj6xJskEw5khwqsnWvtzHV4plcJ4O71SJTBlQwXM
 MGix1ZXTpc1lVA6vMzoDbU8w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id eb2492dd86c59abd;
	Fri, 04 Dec 2026 03:31:50 +0000
X-Mizu-Trace-ID: eb2492dd86c59abd
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct
 pages since v6.18.51
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <2026-12-03-1-daily-reply-0001@kernel.org>
Date: Fri, 4 Dec 2026 11:31:32 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 stable@vger.kernel.org,
 regressions@lists.linux.dev,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org,
 Jason Baron <jbaron@akamai.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <9F38E45B-A549-43CE-9A17-092603573F87@linux.dev>
References: <fbf6a8b3-5e02-4661-93c7-eec45b243f16@akamai.com>
 <2026-12-03-1-daily-reply-0001@kernel.org>
To: Sasha Levin <sashal@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: parwz7ghm6eok5f38mne5ztx4o1nockh
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7CFE0C0011
X-Rspamd-Server: rspam01
X-HE-Tag: 1796355113-571912
X-HE-Meta: U2FsdGVkX19kjE8ZKnECvB1eCW5dbHte/WB9eRisA0TRlbXYwVyj6stPV23nURBAvYSJwO83fhwYH1TT8WQ5Z1GVFG6cxeBjUIOrcwBELMsClRN9qws/4uhfRhh+XT+dtoSo9Z8lrw8OubvQ/w+KCvMZkSHtdJdZaBuBPI8+W3vBxouSBIK/DfltT3wJDlqaYYnvAejDmLRBIysuewHcRvFZrCHUmlDh9Oen9tQ89R9L8PNhHBcFfAqwhgqBVwlNiSjR2djX94//v6JJQ8IJ7NRQsev0YBVxFKjMBhQ9tq1HAfmtXS9a/q/k4itI083La7f6GIlZ5LSMgNSWk/O/I2WTkF0wKjUcMeP4J5zASNc2X7LdUh1K5eCfp1qap7YgHlklh61iLt8y8HUhyLqPq0Y3OLY9ZdhO988nIzVaRzMmKHPHLLGaQ6wN8e8QN7hh43pG1/x01UPBe/Gl1Nm9e84Bv3QU6ViEiG2gVF2thtWULUFfcEWUHd5PD5Nes0AS8/VDUGDB132E/LN1J74wmI0FA0O9cnN37BXKpwh1W1gapJ/Q6qcSPBcQWbbtfQe9P7UAuBLr7jcERwz5eCuZ5Lt4mmsE7t7gjrq5VTdCl4qgYPC86Z+JilQ7PoRqHHcoboh81kOusvEHuJm8aYsI7mmZvpkWCF2Cb7pnugK70RX3vyoYOFLD97IavlawHFzlpAgvvsdhZODa5xX/7qNvXkolegaGa5VkZdjnDgaeo8w01y+ZjQWkWj6VxpuGXs7+Zlsfh3pJT3/tub9x4b8MpkHHoLb7cdps9wXK0+jt2CpF77+klEcXiKzjWMbArmO4sgXj4+qdkBUEx9+Ln7+R1T53ETyyrGDIOPL0ZqhtV4px2fM5aU8t04nBmjKU9pZmxgvIVNwuNOJKVm/PijGiro1pWO1w20+/2Q0blI0oNtCSiin1eWVw06LCYstTGv8sRZblzPekMveiWx5o01Q
 8w5KCsso
 +mzW162DH68pOYVw0cc0nC2dVD3d9Tn1gt1vhsHNrK6Dief6Az8oobW2d8LNaqFjDp7HZIPwy+zde7KChNl4UgeTcaPDJ7AdqNaYkb9n7zR/d6pIcfI+QS9wapjwlr8hUtfe3XEJbMVV4Uca/GP8xNQ0bOSopSRt8IUxCje7OlgkeJnq3iUzMAuJu7f3purLbYXL8FlcU/qemj7JEC6n85qsQqfI2vD5gpU2qstLQv8Q2AIYikh6PCiq83HW9+S5d0HLM/go3CX7KYCs2UjdZYFa9hGtzqBdbtvC82XZIYEVHswBNr3AValNHAENhOSjL3QH5O1/661JqGVYEBiONiWvJrHcGKn5PoZ6ULlpWRhO8Gvx1XQSqvEvB+Dc4NJZZtOlZfwjxH8LjVu59gMZGyhhi7QhGMY0h3B1SSKJ9Q4wT9f2I+c5VupRXn5pTyunmtGCclI88z2Z5aWKUMf7iPnBOM6jnuO9gDFWLTBZpWGq38Ee0bpaye52AEA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 21:47, Sasha Levin <sashal@kernel.org> wrote:
>=20
>> I've tested v6.18.66 with only d73f79d1a2c2 reverted (git revert
>> d73f79d1a2c2), x86-64, CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP=3Dy with =
HVO
>> enabled, booted with init_on_free=3D1 so the page sanity checks are =
on.
>>=20
>> The reproducer from my first mail now exits 0 and dmesg has no "Bad =
page
>> state" reports. Unmodified v6.18.66 reports on the first run.
>=20
> Thanks for testing, Jason. The revert is queued for the next 6.18 and =
6.12
> releases.
>=20
> Muchun, given that the revert alone fixes this, do you still prefer
> reverting the 6.18 and 6.12 backports of c0b495b91a47 ("mm/hugetlb:
> refactor code around vmemmap_walk") as well? If so, could you send the
> fix that b1b7c045e808 ("mm/hugetlb: initialize gigantic bootmem =
hugepage
> struct pages earlier") then needs? Otherwise I'll queue your adapted
> c7bde43f6daf ("mm/hugetlb_vmemmap: fix incorrect vmemmap restore in
> rollback") on top of the revert.

I checked both v6.12.y and v6.18.y. Commit b1b7c045e808 ("mm/hugetlb: =
initialize
gigantic bootmem hugepage struct pages earlier") does not depend on =
commit
c0b495b91a47 ("mm/hugetlb: refactor code around vmemmap_walk").

Therefore, we do not need c0b495b91a47 or its fix, c7bde43f6daf =
("mm/hugetlb_vmemmap:
fix incorrect vmemmap restore in rollback"). Commit b1b7c045e808 does =
not need any
additional adaptation after the reverts. Thus, all we need to do is =
revert the
latter two commits.

Thanks,
Muchun

>=20
> --=20
> Thanks,
> Sasha


