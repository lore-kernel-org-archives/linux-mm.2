Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C8BB606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q841Uatk
Received: by kanga.kvack.org (Postfix)
	id 627486B05EA; Thu,  3 Dec 2026 06:45:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FEF86B05EB; Thu,  3 Dec 2026 06:45:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 514956B05EC; Thu,  3 Dec 2026 06:45:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2D4476B05EA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:45:49 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CF9001C36F9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:48 +0000 (UTC)
X-FDA: 85502492376.11.9F942AF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 228BD80007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:46 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q841Uatk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298347;
	b=De5wFCpjIw3nBTGv9LXDBgLEeAg868emz4otKCkwgHlhz8rTaRaLlMfxS8iofHQ4yUN8Wx
	zr4tgXdVX2pirSsuSKRsCdhZTc6oUMlB5CQzrrbokpwdJmaXLRhl8MTCV+f+GJZXVIoUq1
	PR64D025wD9KC1moywsgLh1qFL3JEUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298347;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fygo2h7HJv37hWPiHGUuyC56JqEK24QH8WGbsW+hnc0=;
	b=c9GXP3BwFYPoThUOZFfNTqlHQChWZkSqI5lXKS7GP+2CpqSyVf7n/QIkuXCyik3qIfqqgB
	KCTbu1KUadg6TMzr1SwodsxoLz7s2avm2zBVviM/KMCwMZ3mAJM4xX2eF4f+O3rxkzSD2v
	eok23lpOlD8zE2WvhhkzmnWwg8ntEfE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q841Uatk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 982856284B;
	Thu,  3 Dec 2026 11:45:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0899A1F00896;
	Thu,  3 Dec 2026 11:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298346;
	bh=Fygo2h7HJv37hWPiHGUuyC56JqEK24QH8WGbsW+hnc0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Q841UatkaQeXOTn/mFuvjFkskbN9m6DpyNIbu8v0Aq9hudLb3cTl3DH2gOy845MBq
	 9uaAcE4eOGT+LOhofmiPaSBccMLQh3ij40NZoiIMCAuzzKvAY8K5nVZsc5GgohYhYk
	 kwBnwZwS6C7tPvMEY+Y2ri9r/fkqQ5969BJF1ksAJdlgyIEiRavoO0Ve4toziHzWd1
	 UvMy12PDYc0LFvEdJyGGzrDWpLPx4tKOof2krYXN3pDtvImwZ6HT6+UCmgmkb2GUdT
	 7GaUhArA+1mLwSJJ1v5S1RxKZR8TRoLCtAlLeJqq6pLdWF0BiUMJ29PRyNoClKkXGn
	 /LjmPwGOGY0cQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:55 +0100
Subject: [PATCH v2 32/35] mm/hugetlb: stop accounting HugetlbPages once PMD
 tables were shared
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3111; i=david@kernel.org;
 h=from:subject:message-id; bh=dcMA7czxK0m22sytgjUJ2MeENM/Zng7Wat864XqhBj4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2o/CBUoqPetYT04q7z3zzet6RrOi06sUHc/t7Ut2
 oT54yXujhIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACbC3sLI8HEy3+UtjLfPpMp5
 13qpNz1qCLq43PDL67wvsUqdS9drnGD48aTsUCB/3ySxpatnNiocivjNpL5zxppfEzdPrp07oeI
 gDwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: hg5rhad4ynt3pjq5pctjfgkytgaq9bmb
X-Rspamd-Queue-Id: 228BD80007
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298346-290967
X-HE-Meta: U2FsdGVkX18ZZbONxNmYuFWr7RZOniTX1CVM8Zkjtgurb05E9dTTjmhaaJUYwT6mtk6JFeJ8svEmLxHRBFKmaN8MFeb9y9Cj5nwdLe56ivW4VoUtZSAlvpo96WKud9LO1hHaMQHWkrw5BZaBlRfZjHxceK9WTMX75dzK+CuHOsggh6V0IViBc5EPLl46upITXiKZYGHE1pKPwQlj8ihin2CQSO2O4VJjcvWwDBH3j0k4mS8WFxJetENuUQ7/k2r+vcSTxaZYOPso/tQ/aOttBn9Bo65ZjdaTFHzPKiGfftTXOqSMx91ujuJLUZRu99KWWpKtHDYJh4+EiyNVVq4ex37OULM62c+Ow9UKI8kiEUaqaV1XGKEBoVry5ttmOqkBT0YaZ65sbnHMA5M6/45GTEJH9lIpegoZ9yCzLghQahpCxUD/F50h8BXZfCaWW4rrJIQCDOC/I3I3dWlRNoIMv1CHL8n53gVwKNgkFBiriLRgFN/M3E7wy3IXOonvzgB+CzVUcioMlAeXyNrjTRjm7p/nrTIwy9wxs6m3f800lNE3s5TNU3FG0gmHTddJOH+woORXRut6Pkj/ev+aKo/GWYwwxXfMG77+VEaXPmmZOzMFJdx78uyrM7wEukZze13yjYnMo8r/p+UwxRaucLwDYz8kqemHqyior+A7DO4gAw7/i4RUiUen60TUr2grevXalDanxvDFn4H1GMgVqKtQsCkkHKqy6h7me2xGRFzyM06VOw2x/7XBifKLWYAcvbIaWYcfmuW6WrWOr7hPBj8TsdzU6Naz8MJgXDpu82ltNI4BQtobmpniS34hXH1vL0pWdDRbKiFnnGxVfgiA4dR+3Kete62BR2l2rfZWhD2JEdboZoTkuflHlItwrEOZ8LcvtG1Y7KXdruyDEt498H1eVeObmnKdZAXhco1Dza3DEwSYOIbolT2buujPeLG/cUsyu/6en7WIdw/SD1IlSgZ
 VOJ6MHe3
 Aj2fyy0AKGCQGNOXxlFFoKNGUY70iwvumi3z49pE7l2DEcksAd1/dlpFhX9+giTMeBWGBCtM5bbdd7oKBBMIT4+dbPfjIY+ERo09SpHqe2H7i/mV68H0TlU7CYxutnq3Q7GN8wMnDDBBY1HPUn54B/KxEiABa/IZqK4vi/DKgT10XogPw1MgEhoJfo4pgfYItlg/mFw7jqIsarN7vACWo+hZdJiASzc07s5ZgFROz4ppC7Xlv8GK4b17k5cPpdhEoMNQBEeZ76sR2KGLwQXJcFjiaeLe3yFEbveFge5jg/TIexNAXiZSqaEYUoPxF2P2DB71rg1GpCwZI+uNSs9iPDruFQ79pH76Smmrso/cmioarzSRlWbc2Hve0Vp3uH1JE7RZSvucwDKnZUws008uYbq655e5eEmgrYQSNx7KmSLfJW9CERMP1Fkq8+ljNiW3uJlg9SMvcfw64oaQv1yc6EucPZsqGclrzS+miNTmJTNiioCmMXIV496iIF3XHoEN/LEqSFksU5IuiGCTpHkIgVJH/XBR6/PxjXc9B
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
index c1fbe66d30332..9c85fc5790f3a 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -4766,8 +4766,9 @@ void hugetlb_show_meminfo_node(int nid)
 
 void hugetlb_report_usage(struct seq_file *m, struct mm_struct *mm)
 {
+	/* Negative once the MM shared PMD tables, see huge_pmd_share(). */
 	seq_printf(m, "HugetlbPages:\t%8lu kB\n",
-		   K(atomic_long_read(&mm->hugetlb_usage)));
+		   K(max(atomic_long_read(&mm->hugetlb_usage), 0L)));
 }
 
 /* Return the number pages of memory we physically have, in PAGE_SIZE units. */
@@ -7349,6 +7350,12 @@ pte_t *huge_pmd_share(struct mm_struct *mm, struct vm_area_struct *vma,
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


