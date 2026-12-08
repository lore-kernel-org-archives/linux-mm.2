Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74321606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8tPMxt0
Received: by kanga.kvack.org (Postfix)
	id 5C80A6B0620; Tue,  8 Dec 2026 09:56:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59FD36B0621; Tue,  8 Dec 2026 09:56:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48E906B0622; Tue,  8 Dec 2026 09:56:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 252646B0620
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:56:36 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9B99380C70
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:35 +0000 (UTC)
X-FDA: 85521117150.28.681BF02
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id E3C6F160006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:33 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c8tPMxt0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741794;
	b=w6C160XnSW4ob8yY8+mtcKXjSCHh6fJzlZoeAff+FuFFoob04yPmycd5CkWFctdGuyB9ss
	+WAXL9wRrAwj0mUeYWu0Tv1e7xKVnuRF4O4ezSmzfDFiA2Ptp7TgIfdonNUttQe3zq39ZY
	ZjXVYtf5sErVXROatkrToLQUxBTS7ZU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741794;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E1INNRc3s6qUrQt/cMtgpLB+oNERb0ELY0IiwgHrIsI=;
	b=DXJdkXx6xNynDfg2QhCNSCPCqZjoXMs5+oAXB36wtIVmmx/2rQByTTw+WJ6NToSEVb6SBf
	bKIw9EkWBbpEirjwV+OJHwecpNzywp+60TmhqplFshOpTtxO8dROl6l4Nk5Zf28JOX7HoZ
	9EEif3vH8CVcqKyDPvilS4hefnsxy9U=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c8tPMxt0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6696560E30;
	Tue,  8 Dec 2026 14:56:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800391F00936;
	Tue,  8 Dec 2026 14:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741793;
	bh=E1INNRc3s6qUrQt/cMtgpLB+oNERb0ELY0IiwgHrIsI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c8tPMxt0S+t+thhg5v+n6CO6rpWLIpChfmcJmW3Gik0HDvdsTcCE/mik+YqNlCS9d
	 Q7rGMyPTQNrwZmxVg0hdrSra9ERX9W9UI42QHNjM6L2sbQOPzTFQ1xaGj+IeFFkUG1
	 +Y3NPigOhrOeebbjEoQ11e+pQOEzPdYCWsOoEofhctvBmLpWOFj1GNoDSdmGe34OES
	 NOGCFTKd9gXEX4EsDgCU/QcbrZYhZiNH1y4bz3ieCuZ5ebYQtUzUfGLd4Zx7pAQj3h
	 hQJD0L+gRchwvzDohYXP1eBTA2tG27zphPWA9UTrtdqBV2YMNlFYZOyplk3qS+UZQg
	 Ra7WiPEJ7O52A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:17 +0100
Subject: [PATCH v3 25/33] mm/migrate: check hugetlb PMD sharing in
 move_pages()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-25-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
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
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2966; i=david@kernel.org;
 h=from:subject:message-id; bh=shqFMhEBca5kQPBVSmvaf5Lc5Gr38bbofa3WJ3VypZk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCUD3r6UWbnmeLXVKr+VufZTD15VClroLa2e+PpHB
 t/v4t07OkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjImWyGfwbLtvFksAZtXKNf
 eD2/MXL63S9OGuqxcncL7s299VQ8vIjhD88tmWiJKf1Xfq60WSxTqST8f5mP0UHB3IxES60ms/C
 DjAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: jnkkryqa1s96q3mhedwri1jtrt41ufct
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E3C6F160006
X-HE-Tag: 1796741793-482603
X-HE-Meta: U2FsdGVkX19IEPh3/IMZ+fpzFYvS3JXpqpjZoDHV6iuOkJGLeY4IWnxA6LfMrIxlYuQytR/xzRTBiNOOkNdTt41GNrBCfyc2jS8+Zt+VZZ4Q0giTliyGuUfHuupULU1S1P3SnI0Y4ZNbUATiqn+d2z2NL2jiZwdXph/W9o0R+U+m2AR7axrXi9D6SlPmi7XUUcWUhVZXfaCaokgCs3tRf62dFvp/i1OrY2xfY4DJjdnQhKu1lp0V4LBQAb25NkG6FlKnHbucgusvRSh1Fh0Vjfb/IkkiOSaTQsqSth8bpP+oigp88BykTb7j+Poe2ec7wPXufBmwmu7rA5i1M2+e/+IxvX3baLxrMP1Z9gDUlqHu02OQrF9D6ebCdFYgG232VJAJXsmDP4y4qlCzwADvhvA3e+KThbJ2OvuBE7NqUXvz9kpHiEPYD0H3GbBA6i5tbdD3ZykupFgjfes52++kWAkrjfkYN/pe3Ek7iDQCrLQbek41qpG/A3zYnTTeR57QXbRVGodYGmEAkgYoWB//VaLuqvAwohSVWT23fPCFIyiXyX0uw7X8JV4vvuiGra759u3lXGknCiWiU5cnIe74Y8O4G1lh95oCfQnO2gTe+2EYHQXOF6k8zYba4+9b4bSFkkK/4KzL5mBAv2BhqYEXMgHIYneGDTZ3B+gHHhN+3J5oc1xT9tw1gHL0Td5EpJjc/vdfcINkoB5qOzLhqp+yrNHGkNJjZuZv00HQLX1SKzXqyKWn0yBSF+ytc60ung0+Sr5lacXYiNRsLtipDKhfPvHI3maCr0vy/abDt8Rw8+qPRilAdE85LTmjBumL2nBCYDAqUpE2/8yK9SzjbFgFEm3w8ZURkN7FbLNcJKgGvW9VPUGaJNfQF0mPw11K6zWHQ89XgksHNyjmuju47FAdF2KkPBVPTVSqJWdOoKHQ4HTyHzoiYH56gfVHGiaiuqM65+QRoI2/TcOEkKxwS5k
 ipaXFRPC
 /CEIogbgBpElMnt3fYp29PRSzsj49AriiFu6jxVMXxeMV1QswdDDW0UHd/8Bf+nZ9nyMIs8RChNGwLHRvGUk9RyV/D/6pTV3gF4XZhlECBJ48PblVELf7V9yRx/tQJ+jPi7VnudvsVOO/A0A1DIe/TxZ2YkKYI/NoyOKGQFoOHh5I3oUtL0FD/a8b+cVLnef1eUEqJnglKp6tcG2hNAdL9rTPt7C2HOfQ8M5KkEQvsoVuz5MA4jOLPXVgbDji4NDhB7Dw0zR1nu4cH6xRIQI8a8OLGT+rAY+aIblkO3pPoJp5XZ1uTVSkXXE/fpQ5/MmuVgEL8vmwVRNFjmVEc/gTWaI+bYlZkVCHfR4ysM4px5y1anOktt/chyPzffvzHXVNj3xRHRdrwFRvVRSNnYGRQ1vytnVagMjmkcfWvYFfv3ZGEqnrOFtQ4mRcUPuBJLCFJHqB4MYRFZGE4XnTpnxWnSrOnvL8yuSaWy17vAS0vvld6ZtNA+SK2PBYyHHoHdUOLV9YPCWMxABOJnYn7g6VjSBb9G2VtkQPNyTY354Sofpc4vbgGDIJOwrSbAc8gsmbAFsHrD7P3KBTH3bsDERQHfp9tDIQaZdkfbcYn+dVOvs9PKmdxa88G5348llgDzTOqny1ceQH9NCdgO5a3cQJG/UqnmiMypopXtP7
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
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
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


