Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DEFA606A338
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lddo/RdL
Received: by kanga.kvack.org (Postfix)
	id AAC7A6B062A; Tue,  8 Dec 2026 09:57:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A84036B062B; Tue,  8 Dec 2026 09:57:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99AA36B062C; Tue,  8 Dec 2026 09:57:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9258B6B062A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:57:48 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 322C31C47A5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:57:48 +0000 (UTC)
X-FDA: 85521120216.13.D83962B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7A5A51C0004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:57:46 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Lddo/RdL";
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741866;
	b=e3pPePnqJiMBE4P3VoGmYA27Yyykr/0Zgup7Y1dEOhm3gkdE/tLNJkILPx5HAW1Pvu5USV
	wafb2fLBRE0RFCQ0p14E8MR1xo2w/zvWZH2fF0cPM1pCtOdqfXnymuHMYNnR5d63ojyr9W
	hEVZ/Bdp773y5N+xEpeQfAVs8vKD7V4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741866;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h6LRbYqNp/e2cU/MhR/9lLysyy5MR/s6d51otWb5eUc=;
	b=U4a0/ZItykOU7S7qiYwryMQteLa5kYr81wBjEy8oDuM8KaDZ2GqxeZbSgi9aDrxGzOludo
	70Bs7CZJnQQeQ0mSsNm+/xnTq9XI71TlA+zIW/lH/96Ztd0OqtAjHz9M46tCNvH65XYc9N
	fFLJJI7wJrSEH6SP9HoB8o0fUNr0p6s=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Lddo/RdL";
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF65F61D82;
	Tue,  8 Dec 2026 14:57:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41FAC1F0092B;
	Tue,  8 Dec 2026 14:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741865;
	bh=h6LRbYqNp/e2cU/MhR/9lLysyy5MR/s6d51otWb5eUc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Lddo/RdL82e/OFlMczTBBFHnsE/O5z5lVQiNKo89l7bJku1nDmteD2QuW2UTFyosN
	 Ohck7wxdVIiMaXr1nilDc0ZbclPMppbYP75O0SGOguryWe4R1RdHRjaJ6fx3Z0Gf6s
	 IW0mQDTBXavycz1LM9uy0LXFIgW7ZZ3BMTgjQQ1Tmme/ZBrSqhuD5EdgRUv1wEmL75
	 EBItPSknIdP88FjQJ830X2xuh2SR1vqufRfInQ+FdARrWx7PdwlgugdeB3ivii230n
	 pOAF+VVSFEHrUvkn+UWsJ5SVcuXLeJ/miOapq3dNE59kuJq0l55fi5Kc3kFWBxgG5d
	 FymuILGDdpkVQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:22 +0100
Subject: [PATCH v3 30/33] mm/hugetlb: stop accounting HugetlbPages once PMD
 tables were shared
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-30-c58829b0625c@kernel.org>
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
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3230; i=david@kernel.org;
 h=from:subject:message-id; bh=DwV6T254BuOQmhDkjlexBFgOWAMoiVN/z8EeCLW2x30=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJKWYN+3h/X+0eePNBAf/HUE2i/ff/nK28qNi1XoB7
 e2mK440d5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjAR57mMDKfaZ8evsr4a6LbN
 YZnFRxbOnF9yU8p57CXnG0p72p9NV2RkeHhkwsK1y/KWcK+7oWDJMDel0OOmxA3XsC+yp5W41Rc
 JMwAA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7A5A51C0004
X-Rspam-User:
X-Stat-Signature: ijof315wxw9j4i84n1hq3hrb9s1su4cg
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741866-141262
X-HE-Meta: U2FsdGVkX1/0edKY+xKy/qFqFsJepd1rKvEMT1anZpVUCimB5Nh/biu9ysJVJAPSwpVaFs9mohNgShGfVwv/Yzg+L/tQHmnGfvSw+nsxGe2lW0wRvEjGhBoXkMz+9YGVuwssSKr8SBd1YTxmzTOpuRUGdcoMwi2FRi2CyLHvn123Wb6RZtWwt9To2pEaq2cbyaFuaVkmaGxp6+jWZbCIxLkPGnhlWGDL9m33rf1QXA24tda4Ol2++Hh6MteJPWf1G6/bRxk2kpGGU7WhVmExrzpzqP9a7x/wfViuuQF0hbJBd+h1yDsFFlOk8P2nH+XGXrr4y0vCeQWX/Wfyoel3dUGNUz/6DS1WEjEz9C7/h5my7t6Zh5TS/5SrqGyuk2MuJX8oTXVQsOAWpVVOyQbCy/dW5f3thB3jRAAEgWUAUE4y54nwPbruTEvglbRVns6h9zW5m6BXsIFP4Vmz2sptYBD8JN8sQtcBo68hIvVJIQbns8T3146/kk1B+6VmHQTv+gK27VPfxMdM4UY+U1d0t3UOKmMULAmuXcYsJCEmjZWiiuqNfcq+xdWOh3gz1GtOFgK5zoT6EropGsUvhgzCkXyUvBtFZUNSOOXkQCDGyVr48dfaPBxYBdWhz8PeKV5tLAQ3XFIsyGo0F2eRwBn7D+0Ct5LxGMLJTREQPX+frhFkFSQF3gbRrEsHH7jzJ0zMbeOmFhPgg0Saoy+abikNOHHwE4f+mf3oGcihFiWv1Bk56T6QIY8owB96LYM/fJT5Hr5pDmk4zvNVnkGZnnrDDkqleOv9dFzOXKw51fReQPwEpdr/HTMWMiCpXil3O1Vi5emGFsictHmW7RZV/a7bHRQF4qLP+lFc1fg12Pq0irebRAiPGnG9oJIaCUlXmr0KkISNP/Ufs89zRBuVMc9m3SkK8PX5OqQAAeIo2h1mMTRXlCglGWte/u2wfeUjP4aJpsF8Gy2zBFjf5YKGAXM
 pb9aoMRV
 Zc/hScgUeENYRZePQTnbxbIp2s+BbSN0oDFqU42Ge5A0CDdzIanaKcsJz1T0+YB7RUPTuPYmBVmX0c/pXoG8ubYCc3FS8iX+94UMm9DyoF+ju4Zd+n3Re/sg+0KO1ghz6aaDdTTPpKt7FAajTUMWLoFm70xouHigTcL420rYagfU2dt/57RU/oi0w+l9cbCYbtzh9rDGwjn+ttnkcgb3tajSdaw/dpUAt1fTJ7NG5Q1EFTMoccDETKxr/Fhrr1fKZKC5n8pmmOs2CuPnq2sj84nfNbhsjSfJU9tr64/5aFI/s4CaGasKseQEpIHJKpvZjN4q3HgzrMfbBgbAkQUm9x+pKVFqfRsLPGy6sDXdp6yoQUGVSoN/En7u9Y6yWhr+7hJcC6ZqxvW0WYUdxpLnV2g7+aCFypJwwf/bwE44ozPNxrKybgSdpWL55/O3pEQgk5tjdiqL8QQaozU1O/0fxVi3hhJyHY57QNmWcAWdbTK66flautvkNQSxVtMguX9AbRCX3e4V6/9V20femuuWShwI+H2RZKvxexZWqTTnFp6eFkPztLEqBy7zUsUhrgR94zMGz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sharing hugetlb PMD tables can leave HugetlbPages in /proc/<pid>/status
too low or too high, or make it underflow: when (un)mapping a folio in a
shared PMD table, we only adjust mm->hugetlb_usage of the MM we process,
not of the other sharers.

Accounting this precisely is not worth it for a statistic, so let's just
give up: once an MM shares a PMD table, set mm->hugetlb_usage of both
MMs to LONG_MIN / 2, and report negative values as 0. Later updates
cannot realistically make it positive again, as PMD table sharing is
64-bit only.

Document that HugetlbPages is 0 once a process shared hugetlb PMD page
tables.

This has low urgency, as it only affects a statistic. Let's not CC
stable.

Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to /proc/PID/status")
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 Documentation/filesystems/proc.rst | 3 ++-
 mm/hugetlb.c                       | 9 ++++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index bcbcb41814d96..8696359b06498 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -268,7 +268,8 @@ It's slow but very precise.
  VmPTE                       size of page table entries
  VmSwap                      amount of swap used by anonymous private data
                              (shmem swap usage is not included)
- HugetlbPages                size of hugetlb memory portions
+ HugetlbPages                size of hugetlb memory portions (0 once the
+                             process shared hugetlb PMD page tables)
  CoreDumping                 process's memory is currently being dumped
                              (killing the process may lead to a corrupted core)
  THP_enabled                 process is allowed to use THP (returns 0 when
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 670f98cb95846..38e081f60a691 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -4768,8 +4768,9 @@ void hugetlb_show_meminfo_node(int nid)
 
 void hugetlb_report_usage(struct seq_file *m, struct mm_struct *mm)
 {
+	/* Negative once the MM shared PMD tables, see huge_pmd_share(). */
 	seq_printf(m, "HugetlbPages:\t%8lu kB\n",
-		   K(atomic_long_read(&mm->hugetlb_usage)));
+		   K(max(atomic_long_read(&mm->hugetlb_usage), 0L)));
 }
 
 /* Return the number pages of memory we physically have, in PAGE_SIZE units. */
@@ -7346,6 +7347,12 @@ pte_t *huge_pmd_share(struct mm_struct *mm, struct vm_area_struct *vma,
 				(pmd_t *)((unsigned long)spte & PAGE_MASK));
 		hugetlbfs_pmd_sharing_inc(file_inode(vma->vm_file));
 		mm_inc_nr_pmds(mm);
+		/*
+		 * (Un)mapping folios with shared PMD tables would require
+		 * updating statistics of all MMs. Instead, give up accounting.
+		 */
+		atomic_long_set(&mm->hugetlb_usage, LONG_MIN / 2);
+		atomic_long_set(&svma->vm_mm->hugetlb_usage, LONG_MIN / 2);
 	} else {
 		ptdesc_pmd_pts_dec(virt_to_ptdesc(spte));
 	}

-- 
2.56.1


