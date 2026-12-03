Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98B58606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlF8bWX6
Received: by kanga.kvack.org (Postfix)
	id AB9E56B05E0; Thu,  3 Dec 2026 06:44:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A90516B05E1; Thu,  3 Dec 2026 06:44:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A6F46B05E2; Thu,  3 Dec 2026 06:44:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3C4866B05E0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:44:50 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CC5524060E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:49 +0000 (UTC)
X-FDA: 85502489898.02.9B3A80F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1688E20002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:47 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PlF8bWX6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298288;
	b=ptELNZ/ZaBdUCxO4YAqdyfUPX4Dqhhg1g2l3PYO1ZInMR6y9qtPpAFOXlTkjCbxaYOlybW
	Z+jtMZ7jPL/ImooaqPuc9g7nA351n16EXFIY/bTXE0gj5M4PXCxYR11VCEeD9DevQvQlbA
	VC8ol8FxN5mUTMzA0xnRmFkbPhI4OS0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mZpBmqbQgXgMnTQ2l4D3Ajs1IvGXdBhBJX97XEhXrFw=;
	b=M4QGC7kTTwP9c3twNEqF4cJ7QMRerrtZiaAyTaXrmnnNyLYwKV4TnvqqJw+082IxCbPz48
	APUkD8/ycqq8fNBnj0fXp92erBvJWa9hAWJiAuAXhGnB6tEWXUsSTDXzatYPIV8RJJVgc4
	9hFihEYsStiluCo89r53H2ns8OXhoFU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PlF8bWX6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 98CCD6207D;
	Thu,  3 Dec 2026 11:44:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C92F61F000C1;
	Thu,  3 Dec 2026 11:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298287;
	bh=mZpBmqbQgXgMnTQ2l4D3Ajs1IvGXdBhBJX97XEhXrFw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PlF8bWX6KA8tuoSbtI857InBgeKKdAO9f/JiWMGijnOKCdLv3lKWK4qKQDWjRuTmR
	 7Q/akk8qZk8K3NfUPPFN5vDJdjm6JPG1QCyC7gjGaudId3Sm3ailSVKiNjVh322WAp
	 PmM+4NcB7Yai7uXb61U7XSdY+8vNe23fN+OPCxM82WrRKTdINniU0goyrC1ty5sr90
	 hipqu8+Pt2oYLY2JQ0Jb/OvgRc4pKtnCDhfPQhjTtvKx69AyduqePVjgbmJdO8lSrP
	 AWL/6H2S/sQPlud+gKNByw/ah05pTZwLlnWi1WfuyEa7Ex9ZisHBM/b+uaQRKYuo2V
	 X8xfQk1uknlXw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:51 +0100
Subject: [PATCH v2 28/35] mm/migrate: check hugetlb PMD sharing in
 move_pages()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-28-9bbeabb555d2@kernel.org>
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
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2908; i=david@kernel.org;
 h=from:subject:message-id; bh=LCKF5BA45+5q+zlGMmgNQ58xhaVraHm1MhKbZUIdXxE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2rnvNwmGS+v3KmxWcHX51uruZXJpri3V4q4/T8E/
 eS/U7Oyo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgImE/mL4X+5zS0jkpH9m5T7L
 qUdfKB9JunNo4ZycD6waaV+6Di0ysmFkuLe8IPJKn9CPdU+MWCPP51vp/J3+6zHbulKD2sYLPjL
 2vAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: a8gw3cbjyimxzp6dymenhx5fnwaec73r
X-Rspamd-Queue-Id: 1688E20002
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796298287-970384
X-HE-Meta: U2FsdGVkX19yxW70+YPRCEZRniDG78ZMAVFXlkwNFYc0ptArtTC55uAskkCUi5xx7VYeq6rO+P9+a+sZtolO6PjYqJv8RXUaI/tzVeHAbWq2Nlf418RXh8jvxUOx0YO/Og91mGF0sf/b8y9wmYC+xEoM2U6y5dXvL1ZcmFCDlzmCX9eLo2GLziwRIqqutqrUNtzLtqbOHcxsCsAg/G0GtABRaViSbh1iqqzVkb7cfizr6CtiM05IbUOjf3rmD4rPY45nLRsNyN/PsDuN02F7xZFUUOJEQGlBxCEeKmXSu1/ldnyxnKZ8mJZsl4MiVuL1Ycsvd8g52pexfsVkNWQYL/QNia4eGP9okIS2ARzudOAzf2hmha9NUnRGNWX/LgtPAM1iCWxNV2YrJIi4YWirckKZjC6sex90jd04XjTwfZs8IjsJZDo4jhCD1yLKtF518WEjmh5DKs2+OJ1idcPoo2ODcKZ8P0vbOWLgALcFlT8nUUBQUyO6Ggdzk5NwfpPl25Xj/FLfAlB/AA7GKlSO1Gtl3eBOn/1qH7YhbAdi3B7ycqK/gPcVHxKk3v9dtsf+lEz2+oRWdFC6WyojEQkkpW1+ggXchQyJA1QIg92kX7pWsv8X1uwgAqQ2Y/dXqOFHZH4vZJok/OAguwzYH4pI1EMhIkNt+SQcZoWdGBM92E9ddncU3bo6mXWSDpWOr6VZRgFfH2a+FLyuypwNs9IBtB2foJj2VGCe4D++pf21+C4j+3L9zDaWubaULtTz5gbpk3cUNpZn56lYcSwLufOmEE0KMyCRChj94ImrX2lmMuUYB+CmFklL3NcAe5nSoG/SKv/6NGkr6KmEr5pXPvF6KBa0+pdOJonjREpIVhVE2H9uQW7ffX0lFFMbY89aGLT/sAyjvKJXBDekAaax2HxXnKctlkjozkIL/97XctErdqnECjOAwNH7gjtH7XBPEA7S3jsp4FNja9uxGBJeN74
 xkz26FWH
 QqBrcfUhFvuZUeWgZFN6+nmbGyygDWO6KErabcxB/yLN8Daiz3gIi9BCbU65VYY6xhJivToQPOBvM0Hf6FIA4kxU2xBiZdexkNJHRqh4sao2pnQFxTEH53iVs1MXX9QFNtwHkM88h6i4FBGrnGj3vAW3T8mYs8ULy8ONP7Q2sTtJhYPaW/ZsYZ6OWZn4dVs/TL4waCfSGWh4O1z+LSHPpgZ2LfH6ZVP1Ksi3YiofQL7V/+hwxKELkWZRnLlnLVj3Y3iDV0KXV+VzTvAK8hVcZweLCf3Yv6morJYxPfavUebsCz0h/ACy3GEpI4l2DlFuSwBxsTeS+m8rlMGccGlNuqtIKAX9Qmb0fckFdB9Qt+psOsIj8TvLuQOjatu/RU7fbuGBtxgk5ZCYAYlcgOJDkcjTiKPKJ/0z27NCSBaMm4HPSei4FnP2IVzdS2tI5Eim7W927Xb9/x4CvFd2TvgE0MF3ExvDkATpor2HlFiN1EZb/etAFO+a2va+N2I5I8Uvxjkfy9+JG9MT5YGJ9Me6KEKl0JcLk6NH2neoEKw/ZmcGEzaps0MGU7TcBFYKDlHGqX9A0jo+mKgK0JVo3eBY0ZM4BzFbiPsNYc2G/9feyV9aRpPTU4mmEygxz7gU1u23SkyKh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without MPOL_MF_MOVE_ALL, which requires CAP_SYS_NICE, move_pages(2)
refuses to migrate folios that might be mapped by other processes.

However, folio_maybe_mapped_shared() does not check for page table
sharing. So move_pages(2) with MPOL_MF_MOVE can migrate hugetlb
folios that other processes map.

mbind(2) and migrate_pages(2) already handle PMD table sharing since
commit 73bdf65ea748 ("migrate: hugetlb: check for hugetlb shared PMD in
node migration"), but we missed move_pages(2).

Let's fix it by using hugetlb_folio_maybe_mapped_shared() for hugetlb
folios in move_pages(2). Such folios are now reported with -EACCES in
the status array.

Rework the code to have separate checks for hugetlb vs. !hugetlb.

This has low urgency.

Fixes: e632a938d914 ("mm: migrate: add hugepage migration code to move_pages()")
Cc: <stable@vger.kernel.org>
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 0430197fdc04b..194d74152e8e3 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2279,8 +2279,9 @@ static int do_move_pages_to_node(struct list_head *pagelist, int node)
 	return err;
 }
 
-static int __add_folio_for_migration(struct folio *folio, int node,
-		struct list_head *pagelist, bool migrate_all)
+static int __add_folio_for_migration(struct folio *folio,
+		struct folio_walk *fw, int node, struct list_head *pagelist,
+		bool migrate_all)
 {
 	if (is_zero_folio(folio) || is_huge_zero_folio(folio))
 		return -EFAULT;
@@ -2291,13 +2292,19 @@ static int __add_folio_for_migration(struct folio *folio, int node,
 	if (folio_nid(folio) == node)
 		return 0;
 
-	if (folio_maybe_mapped_shared(folio) && !migrate_all)
-		return -EACCES;
-
 	if (folio_test_hugetlb(folio)) {
+		/* fw->ptep aliases fw->pmdp and fw->pudp. */
+		if (!migrate_all && hugetlb_folio_maybe_mapped_shared(folio, fw->ptep))
+			return -EACCES;
 		if (folio_isolate_hugetlb(folio, pagelist))
 			return 1;
-	} else if (folio_isolate_lru(folio)) {
+		return -EBUSY;
+	}
+
+	if (!migrate_all && folio_maybe_mapped_shared(folio))
+		return -EACCES;
+
+	if (folio_isolate_lru(folio)) {
 		list_add_tail(&folio->lru, pagelist);
 		node_stat_mod_folio(folio,
 			NR_ISOLATED_ANON + folio_is_file_lru(folio),
@@ -2332,8 +2339,8 @@ static int add_folio_for_migration(struct mm_struct *mm, const void __user *p,
 	if (vma && vma_migratable(vma)) {
 		folio = folio_walk_start(&fw, vma, addr, FW_ZEROPAGE);
 		if (folio) {
-			err = __add_folio_for_migration(folio, node, pagelist,
-							migrate_all);
+			err = __add_folio_for_migration(folio, &fw, node,
+							pagelist, migrate_all);
 			folio_walk_end(&fw, vma);
 		} else {
 			err = -ENOENT;

-- 
2.56.1


