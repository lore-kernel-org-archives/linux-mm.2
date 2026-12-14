Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B6EB606A338
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SmHTgrsd
Received: by kanga.kvack.org (Postfix)
	id B92BD6B05C3; Mon, 14 Dec 2026 11:42:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3E636B05C4; Mon, 14 Dec 2026 11:42:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2E9E6B05C5; Mon, 14 Dec 2026 11:42:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7759D6B05C3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:43 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CAD0640481
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:42 +0000 (UTC)
X-FDA: 85543157364.19.E8D5995
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf22.hostedemail.com (Postfix) with ESMTP id 0D4EBC0013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:40 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=SmHTgrsd;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf22.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266561;
	b=l2sESFQL++nMhBa0lcsPcEbMugPKyEC8s1eBqwC7LwFe8XYua/ibrs9fUbcnQqOGNiGkl1
	Vrx0FFrsEaE5Dlo/deLET+h6GDzjLnas2WTbXxwZCUx63pGoX9LvjZ7AUin/79bQHRt1xp
	MwUef6/ECe+g6+rujdmEPx8JFgYQGZE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266561;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0qqKE+E5NXPYb+HEImumfAQyvIrgQb4oy4HO9UuqPjM=;
	b=mAmG64A+Ocyopq/IBxahR0U1/z4x+lKv7A3X58jzMIkVxSAB+CnlXfa9CXumuPpCiAE6Zo
	h0+tMi4D7YEdvJXjrMhi+Nc1xdK0cowCp9CYjDU0IXrpNtKAPTDcXYVvXMACC5JMZY6pmJ
	A9RoqZS1D0l5Qf8XdQxiaMULOpjuNe4=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=SmHTgrsd;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf22.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 63847143D;
	Mon, 14 Dec 2026 08:42:37 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 869DE3F628;
	Mon, 14 Dec 2026 08:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266560; bh=p+HqxHPa+9VpbuHPw9QVVLp8nARIwAjlGbYq5UELna0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SmHTgrsdMk56WeuSuLxyxNqTWSE+hGA+Ygarh9BcVPV91nzrDVyv2h28798/q8kYh
	 gWVZhjxlMCVkD0XODOyl7M74OHcx8RLvnSu9u7Ee+QKJbUxWIN1ufSxwcy+ialPhW/
	 Qc/ED5Mg6LnzJodV0j0f+aAeja24E8VdUKn70C78=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v1 10/14] mm: Introduce restore_ptes() for reclaim rollback
Date: Mon, 14 Dec 2026 16:41:50 +0000
Message-ID: <20261214164156.176202-11-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: yaeecbhstphcpaf6f8xak91ehya1d3g6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0D4EBC0013
X-HE-Tag: 1797266560-205263
X-HE-Meta: U2FsdGVkX18bzCkNTaLAhPe3xcCKeWHPsYOxPU3kiRlGZrw2UNABycmbYd+PRshweVVKqzxlsjK9YLypoPGFmarOKhiDqn3D8zKTrz4WqCNadyxEaWXbINpk/K2pOcJheMVu4739celzvFj7cKBOkpg5MxWE9TIZsM3E1b3ZDjsVzVFZIJAz05O+QVko7AfETQNkAU59hqyLz8qBBMLAeOyAuRSyoo1SvdbR9mK3qfqJGZJo0gNnU6Nw3DrC/moH2g4XZSv0XtSX9Eb4zWgXfP26Rl/wEHNtvJKuhsw2+PdzDyrXd2/EbkAZuB26dZCiI3zGU/cKJXAOiOBvG796w+S39GHmCdkBcRVYjlRLoUz/35dvGJc/rGoCTkPgQyUlnIWYdLe0OifL3F4CjtWjompoVZn8wT505lsrK3G40SPHKqBfKgGKD2MYITNQplk8qTYzoH2OY7YEcy0AzTJlSHnJ4Z5fPkqMNVYnNeyXf+JN5v8Wu2aRohLZLuEHafdB8qwXO3AjeCloM3g4iSwCWFmIp+spgokXNhiSyVDzJ1bu7XS7vQz/PeQKRh04gxsd7Xf3Jga5pIIzaOzVnjaYE/GzPsI78IxQMy97B7DM6sS9FlEO7g0vjO+70mWlqvu1GmiztagcododF7af/aqQci/NMvzZL146osBNzTzRIub5dvV/+xoKUm1TaX5hUvY6dO0qbK7jRC7PAySJuZNS6vrjV9WQfU3b9iBC3HYRIZMyGHVx8wjoIm1btLR2EWN4G2bUJ/0dh88CObXdAtAnqDL7sCizVm2iq/xuqqWlpQmOMTBpWrb7Xa4umcPEAst+gdqS1y77664k7kn/Zvha4btDejelN1wrk/bppI3NaEv2LbMacoMivHForhU8F6gQTIEBqNvufSEwD3wSrFR4BHVA9A3VGxU5JofHy0rb0nlbCUJIjOVVfbyiUZkma7tMsJ/3ymXAcmnTlCpLbFx
 Lsw7bIta
 3lVKxYsvcvgH3brtEUx9U0B2zlYIaJVUgJsKav+nSFZ+ZwDJ85BuRIzrzfoqdfm4A5WD4EZP8rxGWOvmsGtCMPx8GADJgZGvNU53mbvZZrNkfI9sQeaUa5FlUsWMDy00cu2ctyIb/djmMlpD83Ac+WyYmXl5ZLaLp7U48MMTBLVly5cmyaO0YvelYRqRMROfvCKeWqJ0CMHeW042H1XawIknhqHtdS+mg/1NQqKpfSnsk2pCLmWOATK264LERzA0O0qktyKpnnz3PNfUKRyw/jqNkWcA3A4QgR9gDmGQ6z8X5oCvFGqpK6AeVwUQm1ACr4O+zmC22qfbdYJ475BQlYaZyVPLZph2RlJLx4+xfl9Xv+eVtYUmUc8DQZY3rXLm6W/xoLGpeK31zcVr6yCkzIIWt6Z66fF+VoF+YQqyCiu5t6QRysYUXg129+vysZLLdQw8w0H3MCUiXjYaFaovTe9ba/BJo8Ro0umSiEFxC2JgPre4ZjqWZR4wQoIdAI95oNQujPdJLzGbOnRuGSi1+PGg/Bef5vKtUeVlN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reclaim can clear present PTEs and then restore them under the same page
table lock if unmapping fails. This rollback can leave old translations
in the TLB, so give architectures a way to restore the original layout
if the architecture supports multiple layouts (e.g. page vs contpte
mappings for arm64).

Require restore_ptes() to match the preceding clear and take its
unmodified return value. Default to set_ptes() and use the new helper
for present PTEs in the anonymous reclaim rollback path.

arm64 will override this new helper in the next commit.

Fixes: 354dffd29575c ("mm: support batched unmap for lazyfree large folios during reclamation")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 include/linux/pgtable.h | 27 +++++++++++++++++++++++++++
 mm/rmap.c               |  7 ++++++-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 8ea9c4b8395c..231567806650 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -930,6 +930,33 @@ static inline pte_t get_and_clear_ptes(struct mm_struct *mm, unsigned long addr,
 	return get_and_clear_full_ptes(mm, addr, ptep, nr, 0);
 }
 
+#ifndef restore_ptes
+/**
+ * restore_ptes - Restore a batch of PTEs after clearing them.
+ * @mm: Address space the pages are mapped into.
+ * @addr: Address of the first page in the range.
+ * @ptep: Page table pointer for the first entry.
+ * @pte: Unmodified PTE returned by the matching clear.
+ * @nr: Number of entries to restore.
+ *
+ * Restore the exact range cleared by get_and_clear_ptes() or by
+ * get_and_clear_full_ptes() with full set to 0. Pass the same @mm, @addr,
+ * @ptep and @nr as for the clear. All entries must still be non-present.
+ * Before the clear, the entries must have been identical apart from their
+ * PFNs and young and dirty bits.
+ *
+ * May be overridden by the architecture.
+ *
+ * Context: The caller holds the same page table lock continuously from the
+ * clear through the restore.
+ */
+static inline void restore_ptes(struct mm_struct *mm, unsigned long addr,
+		pte_t *ptep, pte_t pte, unsigned int nr)
+{
+	set_ptes(mm, addr, ptep, pte, nr);
+}
+#endif
+
 #ifndef clear_full_ptes
 /**
  * clear_full_ptes - Clear present PTEs that map consecutive pages of the same
diff --git a/mm/rmap.c b/mm/rmap.c
index 7fb38703faa2..aff7ab59ebc7 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2390,7 +2390,12 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
 		} else if (folio_test_anon(folio)) {
 			if (!ttu_anon_folio(vma, folio, page, address,
 					    pvmw.pte, pteval, nr_pages)) {
-				set_ptes(mm, address, pvmw.pte, pteval, nr_pages);
+				if (pte_present(pteval))
+					restore_ptes(mm, address, pvmw.pte,
+						     pteval, nr_pages);
+				else
+					set_ptes(mm, address, pvmw.pte, pteval,
+						 nr_pages);
 				goto walk_abort;
 			}
 
-- 
2.43.0


