Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2715A606A337
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SxeMioI2
Received: by kanga.kvack.org (Postfix)
	id 076C26B05B5; Fri,  4 Dec 2026 01:11:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 000906B05B6; Fri,  4 Dec 2026 01:11:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE3666B05B7; Fri,  4 Dec 2026 01:11:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA0646B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:11:41 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4F7191A0245
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:11:41 +0000 (UTC)
X-FDA: 85505279202.04.A614E0C
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	by imf11.hostedemail.com (Postfix) with ESMTP id E911C40007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:11:38 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SxeMioI2;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796364699;
	b=TW1frudshBSFLq811m7PI/h5XZctjSjzn8hs7hPQtFWi4F62vVB3dU2opTZo5mfcqJWjat
	WumrJPfOnwzpCqtT1VjV/HGPR7RspBCuUpYRr1/JXYwR7pj5apwu4jVXHuoHbCLPO7PqJm
	jy26sq+sG21U/V6kJpNCxBWisl8woQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796364699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4kOCzKdWukWq/0RiPrWDMDsLbNgdDUcMmzxmfV/qzak=;
	b=CNRjwSyxF5+akqD0fNMnQXVqArpWi16G3bLSEunXdzJ70hPyr1dZIKXIRzxlG+IkEjSGlv
	z54YrlGsA+gmExnU/Nm9WnZr1gXln2H1ebehS+m3tY84iuc45pi7tw0aAS6riYs2QqWv5g
	O63BLtFGXKLIzLiPB+11V+QX2hGkLc0=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SxeMioI2;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4kOCzKdWukWq/0RiPrWDMDsLbNgdDUcMmzxmfV/qzak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796364697; v=1; x=1796969497;
 b=SxeMioI2hqjXA2yzxwY4yJ+pU92LhLm3cHfWhaSfvZf+HV89IducaS85Dfgl/cCfwMKqd0eV
 67ufY4Ac7Tl+mDuUngd/ZeiGPSmZAJSEG+QdpzLI55jDkqIqGEmAufUf8l97VEoEz1xfXEpiKIu
 2ZHrA2uV9YZOD2R2lrSo7S34=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 237dab307d616922;
	Fri, 04 Dec 2026 06:11:36 +0000
X-Mizu-Trace-ID: 237dab307d616922
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 11/35] mm/hugetlb_cma: reset hugetlb_cma_size if the
 arch doesn't support it
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:11:10 +0800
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
 Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <FF628144-DD72-4D37-9417-C1118D410BE0@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: fzn6qhc1jgtj68uz7zijqef63pxggdmx
X-Rspam-User:
X-Rspamd-Queue-Id: E911C40007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796364698-77626
X-HE-Meta: U2FsdGVkX1/NTZLb8vvH+5hGVDxoqwV239rrhcUXKX+jDQZnJqvVJV/4qswjsfABv8O8LhSmpKVVsz2LnbAMHXscMNsnq0sADwhypFE8cCuVmUJMFS6k6j2Z/SIuSq3S5UlHDfNgJZ6DP+KYWrqc7Rnt5lwn2kROhKVXsKDi3IpzJc0eDE4IR2iwred3EpCehwZcHEtf2hoNeQW52uV7MmvUfZj5N5PyxC6ES/izUH3qUO5tEqZV6JiKzZW6BNO8nDL/xaRGnwMJFPrOggJdsGZ8E3Cmtb9mEW2p3Tb99s4fppPRP4kEDqBs4/X+9iVXmllofqAeh5gGooCDBIs4PYRC62j/PrWA7IG8S2/tffQFn2flQc5NTOPc8WQmA11ydju9vPYNZNhg/+ZqqHZF29EltraVEIpiHJQLzMmC3GX1xKqNVyArDTxpL9GHmc3S1Z/Of5zUmCs2PjQsOo+0eEg0K0MiCfhlPB7EKpNf43lobMbknh/R/WnAdce7tTlrDlYaTUNtuocxFFXrl6SKu7qGPV/mV759xI7FR0Vg9CviiGTi+CpSB4QJmDLgwYHZ+nZ06j9Qxs2GzJ0En7GmIrY8nMQf6WGiXfHFerBrbECzkjR5grVYAVyxYaCToJByn0G+NawGO8ZoLl7NVDmqV8ANJu4O+IzKUGZ7D1XTlns9y5iKcxpNFCbpr5O79zYWcKSzacDrFxumMav1gugY23KzD0xX1jcojy9zkN7K56JDGk5oEYCtln8o2q8ZnA4Rh/8aCyCMkJU251tqqm0Mo33BLeRoW81CeY1HkZC4ZXH3fFyapitrAcgyqpQ/HtI2VCHIHzYpN2f9eJp01bFXzjnuf7kKBwgD9N0YoQJTOMwFjTpjJwloIdoPez3tuagfYW3CJ06Xipg5j+Xc+SIb7/g85eFGey1fCtsaV72Yk72a4RBaOLrS4NNAPWkerUlO9C0QtjH3McMDdzNGfww
 wkw0gImA
 Hed1Jl56ccsMB17k1vyG6Fessr8x9XvfVsjkSnFU7XJExGxfwza+Eqp35GxGf1H+6l8uylBCB2+N97ki6NEhKbYjMBl8ymK/7c6U837ln98ZiNScruHXkJWAcViOHUtqzePXUJzMZxUGTgncEfRYQWetoxGYX8h280DXDd0lryxCw0haMDXLmTdz3qeUjgIUQ1NZxfSgNdeCZB8Kl4GER8cR3BLPRLz/rWjTwtc5TkzuG2wH3RXTJ7e5HlpIxzFhnV50KWBrV3fLOjiOxQ9vIt/bFnP8PzIf/8w1cR/kapFt/0192yEnozK9i0qK439N8xjEGB03Mzo6PkdThVjztS/pOOvc5DjHgPI8zJMGgz95NbRr1VUpvh/AFnzBSHvtu7VpXA2R7iZ1vIrDfykdsBhNefOaMeUbunLJHgpxJQXYX7/dikKsf0300D1R5EI5Zx/AsQcvd9SSlbeJWUsy4WyqOyy5phUmcWjAtddLijRVq898FQg+1ONT6kyCUL/lC+LyR41NQg7qgutZyKhvsPnFFEf//FmRpS3GG1zfCEd3Ao5wg2j2C3URonWyY74yWLXIfo2be++p5AFW+sBdciglmygbOanyVEBDfvUgK0o2zF46mA21HEJV+LSkwVOZKtYQbKB3gWwwL6CcrdQBfz5PLqQ==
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
> With hugetlb_cma=3D, hugetlb_cma_reserve() reserves CMA areas for =
gigantic
> huge pages. If it ends up not reserving anything, it sets
> hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
> the hugetlb CMA area exists.
>=20
> However, if the architecture does not support hugetlb CMA,
> hugetlb_cma_reserve() only warns and returns, but leaves
> hugetlb_cma_size as set by the command line.
>=20
> Consequently, we skip the boot-time allocation of gigantic huge pages,
> which matters on architectures where gigantic huge pages are allocated =
at
> boot, like powerpc with the hash MMU in an LPAR, where the firmware
> provides 16G pages. Further, we disable demotion of small huge pages =
and
> don't clear hugetlb_cma_only, so gigantic huge pages cannot be =
allocated
> at all.
>=20
> This only affects architectures with gigantic huge pages but without
> hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU =
in
> an LPAR.
>=20
> The fix is trivial, so let's just reset hugetlb_cma_size like we do on
> the other paths that don't reserve anything.
>=20
> This has low urgency, as it requires passing hugetlb_cma=3D on one of =
these
> architectures. No need to CC stable.
>=20
> Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if =
cma is enabled")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


