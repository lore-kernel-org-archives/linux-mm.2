Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DD78606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tpv5ZSfT
Received: by kanga.kvack.org (Postfix)
	id 43AAF6B05C6; Tue,  1 Dec 2026 07:08:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 411C16B05C8; Tue,  1 Dec 2026 07:08:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3280D6B05CA; Tue,  1 Dec 2026 07:08:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 103A76B05C6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:08:26 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9747E120E46
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:24 +0000 (UTC)
X-FDA: 85495291728.08.C86778B
Received: from mta0.migadu.com (out-48.mta0.migadu.com [91.218.175.48])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6B77DC0010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:22 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Tpv5ZSfT;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.48 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126902;
	b=W+3Ob+dGskmP1R/yQtrbkmFl+MZPKCzIea5T4OmdmQIu0bjlNTYBL/MC5ms+80PpPJBFw2
	Ii54t3d6Z1CdofVR2oRqpDdroOTpy2UoduSoWnSIMbZH7F/usx6OkIBzxRj40AWXPZQHCS
	vgxl3zYwqB7XM7hYYGhFbAwfuVCovKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126902;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zy+4PjrXvRTqWIqMEZPOsz7oh/L2kVsxrKmhHT+L2FA=;
	b=josNYpQnYLDQA3hc52FJIvrYUO3kuEFA1fnnYRtsW6FlppssC/2NNUk+4DITnII/DUhYR9
	KqLj8ajKmjAM/3QAcQrt01h35jxxzez/gn+nCE2xA2b4oRatoZIWWzxYJ5RZfy846s2Qsx
	UW6qkF3UGzsrAxwWzaPzUSbPi9NUnFo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Tpv5ZSfT;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.48 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zy+4PjrXvRTqWIqMEZPOsz7oh/L2kVsxrKmhHT+L2FA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796126901; v=1; x=1796731701;
 b=Tpv5ZSfTQYfVgumL4fropECrh1I8TvKIPvG83eytKXHvuYrpgccq9Pnjr4+TMFBjQxN2Sn4P
 TRFoMBRoPOgPLc1zfT71wbUeiVpY2JpFYwhZarTrixAV68pTRgt8yeLTBsot3J4POSMcbokXaPV
 1yzpb/2aPy44S8EGtqPR3vNo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4524d661c07dba2b;
	Tue, 01 Dec 2026 12:08:20 +0000
X-Mizu-Trace-ID: 4524d661c07dba2b
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 07/21] hugetlbfs: don't zero poisoned pages in a hole
 punch
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261125-hugetlb_fixes_2-v1-7-db27fd2f71a8@kernel.org>
Date: Tue, 1 Dec 2026 20:07:46 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Mike Rapoport <rppt@kernel.org>,
 Mel Gorman <mel@csn.ul.ie>,
 Dave McCracken <dave.mccracken@oracle.com>,
 Andy Whitcroft <apw@shadowen.org>,
 Adam Litke <agl@us.ibm.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>,
 Lance Yang <lance.yang@linux.dev>,
 James Houghton <jthoughton@google.com>,
 Yang Shi <shy828301@gmail.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Wanpeng Li <liwanp@linux.vnet.ibm.com>,
 Andi Kleen <ak@linux.intel.com>,
 Kenneth W Chen <kenneth.w.chen@intel.com>,
 Hugh Dickins <hugh@veritas.com>,
 Michal Hocko <mhocko@suse.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@logfs.org>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Michal Hocko <mhocko@suse.cz>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>,
 KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>,
 "Kirill A. Shutemov" <kirill@shutemov.name>,
 Sasha Levin <sasha.levin@oracle.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Wanpeng Li <liwp.linux@gmail.com>,
 linux-mm@kvack.org,
 Jason Gunthorpe <jgg@ziepe.ca>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Andrew Morton <akpm@osdl.org>,
 linux-doc@vger.kernel.org,
 stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <97F45CC1-8AAC-44F6-8EB2-33BA4822FF20@linux.dev>
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-7-db27fd2f71a8@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Queue-Id: 6B77DC0010
X-Stat-Signature: 8jcajz64tsmwuafdyd5pon4gz4z4kyb1
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796126902-497247
X-HE-Meta: U2FsdGVkX1/6BLWeNiGEHneH9+IEIUt3m2mKrOmXkGQ6BEr/4RqZmvWTelbh8xYwb43BPi2oROfNuog3tR52JSPa9aelbXeSuKrbqBiugucXsAA4eWEiqw7JBHdVAny5TmrBpjvj2sZnIOkShXfR3FhjMv5GjzcwMkUGR4Zj2ztOvT1n2SflJT6QlTHsMtw/PbFRR7ZkMfFoX84SHUjY84+WLCTEal09SkyFHJymby0c4yvUd3jmXndIooUOk7QQz6R/SJjuI1HyPQZS9rvndqMf/3ot3lLf7UVe4rCLGaIhBcGKDAlRKu9A/NdlpLwNqvdcAwiSFKfu4ZUF+jGKVHshXWjLj35e7SkRsk4AewY9SKLtpcAYnH6riYBu+HYSrxzlQMk4TAjmzNy2Gy8FUSwYj1k8yt+mJiFIFsvJt597lDM0yCYVA0T6mAhur4Jr9X/PGiqMvt0delCQ16v3UzVzNdIRxwLvhrBgLCNcimSGPUR+YQsz+kg/fxiYWT9W41iIa+cnyM+tnZ2L46XbSxARTxl2N4Povfk9p+CMn2uLxjOKLJ7OrFg7NyKQaqrKIusLKROYKx7jHXUACCXnEZrQMK6z7XvqrGqMzq/IeWFRDWZAJIDCvljzWuFQJ9dtwemlgBHPGT8QAkCWJ03T8lTZuRjipCzYgubKxgBB04szeQBNuOvLcqBJckGGiRLIRv14fSRzXCfdxP1NKrWy29ym9JbGR4lgC2v8Xl3d1fPlpLeYrQdMVqUqNRDh2iAERotyJ7ijijP9SME3YuMCMo98KedKY9KTrJJaVoKRjCt/T8sNcUsZOjfAlsPaUCwUaC94YmnS0ieg4uUq3smQil1SsH4lBDUY8LA4y5PDZ2DRcpWnVvKd4ef4oO56BdarvDHSRvuxNIohKD1ylNUcB/WxvJ2ws3BbM7O29txMxiF6Jlh9yzST75xcFTr1xBQQp/l/pbOON2wq+Yrmi8e
 Xt5Pdygl
 Y4VkpigspQhRP6E5NjCH4Y/dLAbemGM/+JlIcxBEBbrrwT16cEgUkgESl3NhXkP8VEzNYfdHhW6s9Mlvx/tJ3ajtNz3C/IU/GfpWD/znOZ2tmpR89BUtN3q9szVY648D7EUoDvfnLCTg2y1FwNJLWuy0BYXAJ/8EiFDqsWfI6k21KKbwovwdTAd7xVvwVJV5TVzTD2B/NBwdwqgeeGKF/F9odsAIVJ/yFrFV60/0zkq0DjEUMElTap3wXuxtOxNGe+OHtL4nxPW+RFlfwKyQ03K8yZzmL9TQSHOA/EMgRdG5DCPwz87laB/Gm3Fa2KxUjXIALx8/AmEAGumXZ89tXo7OT1rSI4o4R19AyS5YOi6dxhgtm/Ug+uaZQZr6DzK/w75YNZaU5eze18F6/HW8dyvTxBPSYCFuLbFnFLpLWv2itUTbha2SWy/8Wd94dm0YEi9qLfXy6eKmuEX02/vKGt9lGUbwuZ1IDAEi6nc5gfJ+cmX/J/3oEjpKLoTg/ArEZ/PO0NiL39NG176u9wzxrPwPJ8/2zqbdGuUOPa9IprJvyviUeyhzc7/THWlzGs7RtFbtGhwLlV4LKdefbKyTpKHRLJ6Dh186hkHF3PSMxTy0QgdU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Nov 26, 2026, at 06:33, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
> pagecache"), a poisoned hugetlb folio stays in the page cache, and we
> must not access its poisoned pages.
>=20
> However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
> unaligned hole punch without checking for poison, which can cause
> issues like machine-checks.
>=20
> Let's fix it by simply not zeroing poisoned folios. We don't really =
care
> about their content: the folio can no longer be mapped, and read() =
only
> returns data up to the first poisoned page.
>=20
> Only zeroing the pages that are not poisoned would need more thought, =
as
> we cannot reliably identify the poisoned pages; that is future work.
>=20
> Note that a folio that gets poisoned concurrently, after we checked =
it,
> can still be zeroed, and sync'ing with memory failure handling is also
> left as future work.
>=20
> This has low urgency, as it requires a hole punch on a poisoned folio.
>=20
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from =
pagecache")
> Cc: <stable@vger.kernel.org>
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


