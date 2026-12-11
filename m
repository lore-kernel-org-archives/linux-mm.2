Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D140A606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 10:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URW4eqCx
Received: by kanga.kvack.org (Postfix)
	id 162106B06C0; Fri, 11 Dec 2026 05:38:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 112F66B06C1; Fri, 11 Dec 2026 05:38:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1DDD6B06C2; Fri, 11 Dec 2026 05:38:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 77B1C6B06C0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:38:51 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6B956C099F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:38:50 +0000 (UTC)
X-FDA: 85531354020.01.0A040DD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id AA47710000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:38:48 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=URW4eqCx;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796985528;
	b=fzsfbQlRznr9Y5w7wtNgcsQ+VpOsqVycyCbOX8AY1WQiLqG2aJ7O9ekTAsuI68zm7qzEI7
	IqEJDWXsxPZizTbxO3V0DfJ7o5iNfoyH/+CqIaPQ1BBUUpSdUWqOoJ8E2QgcDoCbBheSRs
	VZeix3N9VwFpGFqMxak3qcxOtSL3+XY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796985528;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wq2dy1mYRs0n5DQ8QIe213gmL6T9AqsJn4lGuGBuKkA=;
	b=5QzvyJNmJ9h5slAdE9v/nKv96d80Pj47X/aNkU4oA1IUXlXtV39ZiLnfwUtW5kw6/FTF5G
	dUfFXAgosWGpW27b41KF8DGoA2yLkI3evdBqJh51LO9KCCTVeKe8BVtucnXkjJd2r/d60i
	m6/FOM2nTsyum9EOX+5ehXywUlSzPaE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=URW4eqCx;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDDD7444AB;
	Fri, 11 Dec 2026 10:38:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192441F0093B;
	Fri, 11 Dec 2026 10:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985527;
	bh=Wq2dy1mYRs0n5DQ8QIe213gmL6T9AqsJn4lGuGBuKkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=URW4eqCxGaT18cDcRoaPq39XRsjy4NktSH+C1JDPZoXd1npLIwlj6KCco+/hdYGa/
	 nMBGFAARXQwxNPWVQu7GJMTv6FbvdfRSS9mpV/TSliulzeZ/T6EX+h2VPq+8wYA3rW
	 E90on+75g/qA0uiOVVr8yJ+VXBUQYtC0WoqCJLJQb0Y8hb1tnAiWcDE2uPsaa6Gb5R
	 iL5dhcjZoRkBzt908Jo2kPveyeNKP1NHxoDBBzxrOJ1JYYXBaMQieeIyPaFS7zqtyN
	 SifPi/OafzZPo7vHK+UeKztfnuS9nQE0G/TWDwlaWuIY7sRdFTfxDQ9JP45mtTi5zd
	 C6mvU9yugEItQ==
Message-ID: <sashiko-outbox-263120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 19/65] mm: add folio_is_common_memory() and
 page_is_common_memory()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-19-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-19-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:38:43 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: AA47710000A
X-Rspamd-Server: rspam03
X-Stat-Signature: cira6xwmh7sxbn78kqtnwb6y5fx7sga7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796985528-919393
X-HE-Meta: U2FsdGVkX1+cdOqmwZDL4d8U7FR51NC2hTIVSOl44i4e+dHrLtq8usqxsznLcMeVnfXBeahe0d3E7chvmHUA9uY/xemiAUHEIAnW1URVj10Rt4q8s4x6FKDvUWhs4+eazNj5tke9Jwx5JoSQaYRT8IkOEaPVUn8IeyPtZbKW+KyaAA9AaQZr6rKFZcAKeHS2essda0AkLx+0gMuAyY13vNqyzCf3c7Us5WArvozMIDIWnR+PksDklLfus38Daa92KxPK1nnLs2UhLbfhl32OGmb04vc4+H4BVQoreDARd6byYdkK/nqCSAJfl8oysrIbzB73VqJruwDycJEuyYFcwQ577cmG77FgVy6648C2vv6g7W4+EwDdeX1OYMIR1PTszLmmy5c2LtHugTZvKEtqVu5GfHmGb/pj1kMFmfHceO4gZN84NO+s8+e8shSx2wkU/SLRJMdRG/yWPD3zxOk750g1VEbet7SgmwPOZTyOW7DOMFkNPyGXCkfd9LnRoRCoAEjVhjyzspWIMMpobdSGNFICSeEE0A47Co1VmDhkJUVrT1ttG3NNzU7Ynhu3/ReHi3rEC6E7Bkx5Q0+LPtzON3+QddLWd4Wt7lG/Jb+966iPYWV2Tm1ahiOuAdT0y6kfeSGIjYxJd5/HWeZGmPHHTPHLVX0JkwAlkfkBbq7jEU7zEC5lRHKOVrCcv93G1GoFM1Y3KO57x/sIww+IVwc2RuuAg7T/wDDAYHPsrKp3IP4DOLUjeOi2sLuUvfu9vIdpbGJhWhXnrHGO5HtFhyWFtBLnDne5X/GcD6QnR2nAriWCDa0QOPl6tFENxT75RQQpsVF+uizmB3Q2GIHR+F7POA/fggCefX3HtxGn3apfJ+jIRWx7jIiaK64ZIGW+w9KwO+7w9IXD5oKk1S+c3xSTFi7Sjrp0Y2UC1ZDbeeg2+XQ2w5wFCEUb96m5Jx4rnVAcIl0qoyqFxCh+eaMZUsn
 bAzjQrP8
 mSGmbkcwbRJwyboY+JrfEDSF2lWqsKayOu/Kq9tCTWh02yJ1rZ6KdGhNU5FXF9sLNrjWzVaFgtdtHuQ/a79WVRKzerbL1h54NJPhAVzz/NgvjWtGG75bSiWK60ei24eKvqepUxHaFdQawLN9x8IzmID8O7e0FMMa9+Psjc7oE4vh+yfSdFg8Uog9HAl+y9HQwnDpInlyRnV77ITRXjEzshEC5qFvIeDT8PVWwAxYKIh+3L6148dVB1lRZtATEdloo0L5IId12Xn3hlRqZiAgn4nXVpvwjMp2hQ51Oes8ZODdEgq3dQLS3LnqIBdHvMKWU+rz5Sp2h5Tk/aJF42gny9hkDOndenWtkESoh2MMDl85ECN4knsF23QXGA/bPzS2D6VZoZgR5Jpb49g5oPbQyg4hQwU5eIKzerYuYyPKtuy6yO1Hj/Bq+fnKUT+LRHKu+NjL4YShnETBeFNMVljuo/QT2c+bPwT1tP3b7YpGQUQz2zEaV/aAmFKniVUUqEVpd3AgKwaJHsDQ22z/Y2I4VJthbZ0pu8isxQa76wQIc20zWX7VEcF/xAj8TaxhIXykb3c/13pxWDPEyTfJc7fpJQA+9Jw6DMMdivPUrGrkszvj3tps50wLpTqWyqgUZGVtEdPXPwCnoXuhCJbe7Lt+ZK0B6bHIDpoIhIbjpYwjX25nC9bg5sGY5gToiPi/LYbnzELCkBzx84sLIkv6kE9hw3W9epfwf/jEPiubZyzE2BJdJwPKnlIAVr4D/q7R+I/w+EFq4W7gtBH4YM/lXMSfOazZYH73Ht2W9jbRgCJvIS8ZzvXSFmhWmRGp+jluLM2MbgSRB6Ae7GxSGE5WlZEGjlJXqMPEyPyCQPXxJBS7a1Hz49pZzUC+qy3+HSvowWzEeRAN7X0tSolbxUoqdJoHeauDAZiz6UfEf3nB9jPQFSwwvTAs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: folio_is_common_memory() and page_is_common_memory() omit
  const
- [Low] mm: commit message references non-existent page_is_zone_device()
--

commit 793868849cc90188a7e66f798661696774b6283d
Author: Gregory Price (Meta) <gourry@gourry.net>

mm: add folio_is_common_memory() and page_is_common_memory()

This commit adds folio_is_common_memory() and page_is_common_memory()
helpers in mm/internal.h to check whether a folio or page is non-device
memory on an N_MEMORY_COMMON node.

> Add folio_is_common_memory() and page_is_common_memory() for those
> services. ZONE_DEVICE folios are never common memory, so the helpers
> can replace the folio_is_zone_device() and page_is_zone_device() checks
> those services already make. Following commits convert them.

[Severity: Low]
There is no page_is_zone_device() helper in the tree; the page-level
predicate in include/linux/mmzone.h is is_zone_device_page().

> diff --git a/mm/internal.h b/mm/internal.h
> index 1503ae305f756..c584651a1115b 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -66,6 +66,21 @@ bool madvise_free_try_prepare_folio(struct folio *foli=
o, int nr_mappings);
>  void node_set_memory_state(int nid);
>  void node_clear_memory_state(int nid);
> =20
> +/*
> + * Common memory is available to generic MM services. ZONE_DEVICE folios=
 do
> + * not qualify even when their NUMA node is common.
> + */
> +static inline bool folio_is_common_memory(struct folio *folio)
> +{
> +	return !folio_is_zone_device(folio) &&
> +	       node_state(folio_nid(folio), N_MEMORY_COMMON);
> +}
> +
> +static inline bool page_is_common_memory(struct page *page)
> +{
> +	return folio_is_common_memory(page_folio(page));
> +}

[Severity: Low]
Should folio_is_common_memory() and page_is_common_memory() take const
pointers?

The existing predicates they replace, folio_is_zone_device() and
is_zone_device_page(), both accept const pointers, as do folio_nid() and
page_folio().  Without const, callers holding a const struct folio * or
const struct page * cannot use these helpers without casting it away.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D19

