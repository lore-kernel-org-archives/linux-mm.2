Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD081606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbkFTT2B
Received: by kanga.kvack.org (Postfix)
	id B9A7B6B05C8; Thu,  3 Dec 2026 06:40:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B50CB6B05C9; Thu,  3 Dec 2026 06:40:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A39036B05CA; Thu,  3 Dec 2026 06:40:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 814296B05C8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:40:20 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1B454120651
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:40:20 +0000 (UTC)
X-FDA: 85502478600.06.3EA4795
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 40C4C10000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:40:18 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kbkFTT2B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298018;
	b=o7/8/3uVtM1jWUiIj8XGbpGi9g1QBuOllUCtSJ6qqbF7GDkcA64iWO2uC+0OJK2z6Y/7YO
	RiQ2Ea1xNgu6QWrqbVTIKncOFefJDQ0MZX3ARNWQlEksrm9FHI56g5aVqQyP3Xmn9s3bB4
	8P60+aRha/2WHN3T3/rTQSBRh4t8PYY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OIb+PACEcOgimgb3OlVuSbPfgCj4+C0i3eodb9jq6W4=;
	b=Yk9BZsQ5Ynue90SXS9+5135ezdLX99MTVw6P3UEPB8S07tiecsc092Pk3x8EN6Q915hlSh
	c60q47s1G0dmSoP9GADmr5vuI9PkIcFFG6l+oehIZ9FCN2GiqjaPIeQuJQamdh27RilZSG
	icvdln97QsPIkt62wCAnoM09+wzDhQE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kbkFTT2B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA477627A9;
	Thu,  3 Dec 2026 11:40:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF26F1F0089C;
	Thu,  3 Dec 2026 11:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298017;
	bh=OIb+PACEcOgimgb3OlVuSbPfgCj4+C0i3eodb9jq6W4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kbkFTT2BPfPhsYPC1G9+XOPGfvtkawJEVjT6GPdzaE8xS9mL2MfHhtbmS8MEg+pt6
	 i7/cWT6MZby6diXvamv19nmWjvWinErb3YnP8LchXf6aM5ZYME2rvTc4PjoCXlrx2I
	 8as4rs3ukPYUrCK7erkw3daLOOUEjD2vLi356ItMX3a45LhdcS3JFOCb56r1Rvn4Vi
	 JnE5qcXYi7Eaf//rT8VQszCaMM7bsyKKxYRNYKuBPPNEo6mB90pguvaY1iSU4tr5Rr
	 RTvp3rGeil1/LjiFPq3dmZocR+WxGzmg2JCIVdAXy52bMlQuKim6dlgVJXXbbKET6K
	 WgdoE1Hg1oRGQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:33 +0100
Subject: [PATCH v2 10/35] mm/hugetlb: wait for deferred frees before
 failing an allocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-10-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1522; i=david@kernel.org;
 h=from:subject:message-id; bh=Yp7Dauh/8BxzvMvAtZewc2cQnMIcvWWPw934jg3Fhh0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6rm7ii7eOvuTgPnF6qvPt62OcLjWJVen3BPJHrum
 q7rb9zlO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZiIrxgjw6Q/srfjm/m3T4y9
 tVz05m+394Uh+Re2Fuc5sxmfWmyUPp+R4YJUwU7R5xuE+uO43379W7v8YsTXn8829Vf7vcjbPXv
 9P34A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: dwa5nxq616peihytdxnhkggb4j11tnrg
X-Rspamd-Queue-Id: 40C4C10000B
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298018-690135
X-HE-Meta: U2FsdGVkX18E9sOU6Z6h7Z8rTh7wkDPli+kdFqCk2ZIqQtEj3VbFTJCxF/sX+xQwigHBd6WmhBXmO3p6Y71QaFcy8Z+az0RqzLwmcDjL5bcVXa3EVaWI3jWPhVn9JETIYyOvvQ/Qb49HNezvfWrpkd/aOaRfyrq5cb+GYzsYmoRuF5j2UNEERH/lXTOlfYjzX5BCq0cqqq36+KG63wDsuAQldpcN7aCezAX/Aas4AkuXisdxb6yy7WbN9DUUBmcum8UK8XQQHzd/okQ02WJ/BOwFBB10r2wmHoN4cIO1psfbUYNugg/SWirgOZvKqrWyQoW91sEiENdnAvINwWS5yzcZ22n3u9ABFumtjCWA8qZwbQGIaVtAlCrBxtSLGBERvzKhZnyeW6egLoXiBK9YxpoKKOz8cUl5Lq4eJDXe6Bb/pkOirfsf4aQ1CvKqDpfpRe7nx1Sd8FQeFZ6sXRcEIRBeBY0XWLuZHncglAzIFvPJNbtGZoOXnBb30xT/zEvm85FCWQhZ5s3grz4tQ8OZnD7cWCG8PbLaz2eFIQlFB9wFY2gct2dr+bJoU7matm4Rdnqlr9FnaEb3ViMFPlxsV+KFvAv6QncN16QElZaugt1TNDzMP2p9EfiqQcEaJv/zEc8aIw7gM0zw6a5VMerRsR4aBBD0KqEK6MPikePN9MymfkPQrYzd/OSxge23Vnf+Wm/Gkb3lBUDORNK1WtUTD8v0dmrsvlxxG9aF0nufE3nH3KSl9bGafKAHvd+WRapH31DfuEk5pxbD7t6zpDgnzuOrMRSffJc+R6rM/VTGntYbT/DGw4tSiosxVsIqB8IFtdygTy1M9cUwoPIormYeylIgpB0TVEjj0+7gim9saSgJmqNfH3NXNxdWZ07pmpvZexCJwiNOdpAS+ZsDhyT5wT7hMzv988AaH2SwwDlkzy7Kos9XaI7nsoUfQE8Fggus8XTCDW+u6Sk+IZ6MvZD
 qQjJdC0w
 P+aUe01/KT37rYLnWWKNL5F2tbG/0Tp6dN7cF7lH0FUFk3Uqi+eoBjG5gtI07gWGyyhtiAE4vRGK18ccEtITpndYvH5lNL1TDNHgzcoOv2ba6VmaQ4VULRR/lCl4nZqIVsxf16ZZ0YQvn8rOSnS5a7EPGlvQNslLS3PWFnkdZsFtjHqvJXUzHPjywf4fZg/8KZlDCtZQnWFpPGhYevQkj8bW8GIRhbH4BNBP4wXxFNdbf7bJPfJuTrGqFpOmfgT2q9rmJGu0uQZcABXdjimpMd6OTcAGsl8pKl67/9jvjfIRo+1R8kCHG3erEr1cpvhCahBMYn2ubaZJ4fUu1fnayYEYLyBnJJkZeFeMdFpTxXFGpyTMn3RSWAmr5jjQefEwRmW5VN+6tnEx/N32xyTFoJZW1qRsNnEgVYRCubJja20ZlRvZgi2foxNp3Wr6++NCHL+VL3fhHR8B99F5YX8WMGN+DmqHdV/YSzJJWyzxesFWF7fb9OzDmNRGlmfEwJ7czJpzl4kxBY2lzq82DPs+6DVp98wFbSBpbzXeY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With optimized vmemmap, we defer freeing surplus folios to a workqueue,
which restores the vmemmap and frees the folio, or adds it back to the
pool if restoring the vmemmap fails.

However, until the worker has run, the memory is neither in the buddy nor
in the pool.

Consequently, a task that unmaps surplus folios and immediately faults
in new ones can get SIGBUS.

Reproduced by artificially delaying the worker, filling memory with
surplus folios, unmapping one and touching a new one: the task gets
SIGBUS.

Let's fix it by waiting for deferred frees and retrying once if an
allocation fails while frees are pending.

This has low urgency, as it requires overcommitting surplus folios under
memory pressure. No need to CC stable.

Fixes: b65d4adbc0f0 ("mm: hugetlb: defer freeing of HugeTLB pages")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 5984377160d37..d7ced61b4d2d4 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3218,6 +3218,9 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 	};
 
 	folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
+	/* Wait for deferred freeing and retry once before giving up. */
+	if (IS_ERR(folio) && flush_work(&free_hpage_work))
+		folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
 
 	mpol_cond_put(mpol);
 

-- 
2.56.1


