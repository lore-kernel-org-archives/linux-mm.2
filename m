Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69438606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 23:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGft9DPB
Received: by kanga.kvack.org (Postfix)
	id 9C2B16B05B3; Tue, 22 Dec 2026 18:17:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 972966B05B4; Tue, 22 Dec 2026 18:17:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8127F6B05B5; Tue, 22 Dec 2026 18:17:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 44D786B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:17:29 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B54431A04B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:28 +0000 (UTC)
X-FDA: 85573182576.01.3827A4C
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf04.hostedemail.com (Postfix) with ESMTP id D522F40010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:26 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jGft9DPB;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797981447;
	b=Hsg6djKzPSfFA0cpIOc0nktfse/5mxnUJUyU5y6ReMLEAanleJOQtvCZUCWA1a8q+RVQUS
	wSTG5Q5Bbosz9vARy9GK1jtaavylyl2c3cc13PKLuPOMZ+UtBGRirLKKdUvXOUiztSj2YC
	Flz5aGaVYM4HpadJgo2kAalDX6Cqflg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797981447;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EPj9SqJZU9vJSh59cfoWcHaDtxJUOttKTo7/l7eJ8xs=;
	b=xuh2zOTB9WAApLkzPHKGDfa0Bw5dJl9PWqqkEMHbAgCfVEfP6dCe9xflozevIdPtzX5Cvg
	e61Fh9FrnbowFApryF8XyFMLaxlZF4YVssGSS0N+3zwOdTQh9v5uRR4GkFkoRmEknmMOCF
	sYops4rF7/dVxBda/Uh//RfPpYrXEpc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jGft9DPB;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efdb556955so654647f8f.3
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981445; x=1798586245; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EPj9SqJZU9vJSh59cfoWcHaDtxJUOttKTo7/l7eJ8xs=;
        b=jGft9DPB6HRgtjGIGcQzjGzq0EmWAt5YzUER6t8IR4/I7lUdsJ9pFZclYSzmfHQ+na
         vvHqgSOU63Q9ybSJC3y9W7UZDDTPfHd1FOmhCOO5snGtTnWBVitfm0spS7Gm5nV56MlW
         Yoii7jgpVCMVrPgCGzAiTwleIxqtkw0PzKm0YuldYd1hE3zXe0pWWLTUvTugvt0YGY07
         osxN7UhgsAtpu9mohE/KTYxnOiYVmGO4CCwe4sE1h59rnd8ixayH7bbRvqlD7PamybHC
         g5dAeav+uphVWofazrU8w/6j6EOkQQpqZHN0Vp4hrEgkyXi314m16aT/mmL2q0vOZ9Nq
         6/6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981445; x=1798586245;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPj9SqJZU9vJSh59cfoWcHaDtxJUOttKTo7/l7eJ8xs=;
        b=phsdXFdesurn51TBsI4GtKXzuWuEjHbFCmtUP2Z/ReLpVpW5fvtKXBS+v8BHw/QlXd
         NSo+4C25DAbe2c5bcN32VXZyTYQopBIDGGOPfpOH0m56sP9wH4R3PC5yKt+KzIIAObpS
         80Hk2olFK0L0btE8q7PT8jxxkFvXZ2iztnkqrThGI4LCVkTG6eLQdLunAlVPl81AEwSH
         W0jK3MQrI/ruA0RNQBzc8bWEyTpyhubSNOpUG3VZ9nhi6jOftmSBo2CoqIXj2oqMnV3g
         F3CvIGybeDnsJhEI4LfRnDnZqKeCd7QU+nq1aH6m6OQsjeUG7LHbA0IL7fgR4m0jd6jU
         cFGQ==
X-Forwarded-Encrypted: i=1; AL+hErH1AammdQNGCBgK95QYAwhLdk5VtWAjM+auKA73KjyFpDyr9t3M4Kqqpej2q3QFBjBAy9waMygNNg==@kvack.org
X-Gm-Message-State: AB4q+uGXhSuvsIxIY5s6Xr7GAGLT+B4J8DPOknGi+XI8c3dwMwNuj2kv
	5GcXG+VXbwvl3MEscN70dRSSBb69u4vTYVNDQVdoxEwdR41uED7nbxF1
X-Gm-Gg: AZFdTZeHXjqucj9SYVhJv7H0HJh3bSFx8YKw0S/eF1gckxESCaFf0mf4kpGok73xjkB
	KRKOKIL1dFnYRHnDrIFEhP9gD96nLyV3BRoTBXMOM22KazHxGsEapQF6dUAKRIa6APL6MY5t1fA
	xaNUelTH69LQ9j9wgBY6kr6f+aJNfariOyeNcTxkpAQW4armLdB+OGF21jqrffukAT4hTZCkajN
	Nl1ThQAdM71SxngyjU412R8lEe1k/YNzNXz4jhzXAVqqhNqAkddJ8SornLCr4FToD5Dt9Yq0WYX
	nMDG7ZtL/Dr4ohN0KlF57VEZ3Og2vQCjvfbwJIJaFGEmIe8GPjSP6upjFGqxBg8LxfOFiITfVPG
	LxHq0cztr3SRa5uzBNe6RboPanz5Qddmiei86t6k32v8ZCvSfQ0EwpvwsaK4T1szp0NexanGMSt
	arbJ4N1Z7IazhnAB/TvL8g4x0nWjoIOkMdUtYiGqmi5x86lc3Hc/kwnYaOWiXDbeYHcwC3Ka/ez
	Dran9/+LBVk2kpPajQF9//t7ndQ1zByNcTSWPwP7nzreuRbzw9VLqYQq4QbEpAOhfm4dYeiOeR+
	l1fevcBpJkQE3KTXOeSWiMkIRts2NEEWSgSwT8FEXUtnEW9Hfs93MDCYV8ihnMpp1ILQB47mBiN
	XvbmMBfmQLPcyq+ghfcKMZWNeSF4i5EiTJeub9Pw6ezYWfzkTWem8HxL1vXN6bX5WcMn9kDwY87
	jkK5tMBUzV3Fo1zuZ2MpN8YrRkv694Y8rCe2tRWj1B/lxy/igZ9fwkS7KE61Qm5Vz6mnMPF43Fk
	p90S0XFg2Y=
X-Received: by 2002:adf:f00f:0:b0:4ef:debc:4030 with SMTP id ffacd0b85a97d-4effb7a5b2bmr5243816f8f.7.1797981445469;
        Tue, 22 Dec 2026 15:17:25 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18771863f8f.37.2026.12.22.15.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:24 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] fs/proc/task_mmu: split smaps_account() into PTE and PMD paths
Date: Wed, 23 Dec 2026 00:17:09 +0100
Message-ID: <20261222231710.319374-3-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222231710.319374-1-colinwsnm@gmail.com>
References: <20261222231710.319374-1-colinwsnm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D522F40010
X-Stat-Signature: 6d8fbgsdangtpsmd3dnqphzmfwzujnzo
X-Rspam-User:
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797981446-38858
X-HE-Meta: U2FsdGVkX19zPlD5yex7JcntRoFh0ZY5mUTBEzrhKLUovpeyAMhhqZpOr6bCAcuHIbrT/novGToqkNutIVrVWtP/CozzphemfTJhPhF/fmorPAf5YMGRcmL2JJVj2l4KyOj46UtJ77lv6YVnuL8iTByAkrJQAVTvl347dBo0nOuI6ChPDPpZrL+Fft/t7DLmshQcsDRMRaI0aYjhu7XqmdKTYSKmvyZ1HWHc7LRgMylcZmECl72HuLHqmL2Pj/xbFd6nyEnghyKPowDW7KkQS9xMzO/u8ZWuilzP3azDOWNzlug4Jit5hba4+CyJ55LbH5WqqeEeNIpazJeIbaQOIYiB2NjNYKQHjS6Heb7EEn9QFOIW+2qGqhMkqynr2MyYjYPZhllZYE+x5jszRPw1b2d86FXJ0tDyy62hsWFptRlt058ArUUbfvKz9l9e0DzXwdU+HqapXu264ht5VEMbnXkhDVmuHGSs6P1xKDzI080LcNstgEzTp6BTtk/glDHmn9ZJuLGoInwdJgRADMlQpZy9f1GpWVRwQ+OLt2EDhyXl6VixCdY8kf777vD2aUPTXDqjtHIVAwmq20v6Q71GW/3HVhexeRt52sG00eEvDCpGTtNqeSG+JS1d0WSMgNTo1kKpPMUYUyJiWZKPdOnMQyCqXqMzQmVVYk/RN/09DupKuOnTDXjvRsSTTIBxnV5vVuvXhp3UyZoC+nHOqmtlwQoWrKrdSUsAz8hPB7NNxAeqm3ufiC8Ve+CeZyBvgfDVoToiy7WjvXtbFgtg52uUnolUzJAparbWvcnN0f6QPeZcIuk4AMbTcnZFhQpVxla2SNCyubItWOZ79r6L62RyLkV82P+IusXcXy1TFbBFovM5uRYwTHo+uEZ0Lb1KoWo7OuygJnNeYOJFANDqJK4xDx55NWTg6zbo2vydJDg+8czV8lXCoBRd13OmABezh0lvEHIQ7nHUN3q4AehXFM2
 KjtzrHnT
 QUPvQ9I5j4k4PBzsZQURBUvjUSTWq97Cf6ZIxnDgHmYqYa7CqWsxGfCkNi/RieMJl0y07Gms+277tGXU1uOecJKjDryMnhtWDWza5To6C+8QGE3nzGqxJ69yY/o02TFiglKu7V/23lcg0Pp5nTJCgzxuwk3plIbZQ3RzdXAXV6NXa51+5Fsb8vRlL1sfi9wQ1wwyhWvinrybQix1UeD6w+7nK8pwRPEKCPuvo9pURsEU2LPOzoHJadmBMfATJlhkGfYKtrWHkD2Cseh7LUZgR4Tj4sGqGHNqK8lVZL9BILCY4hQtWrYqt1i7F2Pted9pcHS+pGSFPIPqZhu++M8EXghpuEj2UROTSjJnJ2Bdeico85dJZW0xjkl72q4pKHcy+PGL3K9uePPQ/8T0VTNDDuCXOqtpDkPcWf7Mxj9iCGuqq2G+uUf3dhrVeQ33mQ93DFlxlLFzC3l5DtAZkQi8UcTlGZgcdMGbIf+RQ1aPLdSarNTHH4R1HrjvO89K5LFCLE6vCFUq+oETMlXI+C+//mtDJa8G4hD+V8NMuDmYZH01Hn3ej0CPLfhVhBQd+UQ87HefcNSZe/RXBVNsU4zBXpNKHBhIogZqJxTcVO198RVrHg079Q771F8ZPXIwX/MmrHuvetWzCwFfvgUeBds8PK5p7716Wx/oHLxTi92AjzkP0GzpGqZg+Q3a05PIBqzluZwcnP9CWOrB9gA6J0ZMIWQPLq7U0TWl0ZdEWZHhX9zI1XdyY4EBREDC0jJQbGp2BvyHnJae+h/vDmK8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

smaps_account() serves both smaps_pte_entry() (single PTE,
compound == false) and smaps_pmd_entry() (PMD THP, compound == true).
Because the shared function carries the compound-page loop and multiple
smaps_page_accumulate() call sites, GCC emits both smaps_account() and
smaps_page_accumulate() out-of-line.

Every present 4K PTE in /proc/<pid>/smaps and /proc/<pid>/smaps_rollup
therefore pays two out-of-line call/return round-trips (each hitting
return-thunk mitigations such as AMD SRSO on x86_64), passes
smaps_page_accumulate()'s 7th argument on the stack, re-tests
folio_test_anon(folio) across the call boundary, and executes the
compound-page loop boilerplate for nr == 1.

Split smaps_account() into:
- smaps_account_common(): shared size-dependent accounting.
- smaps_account_pte(): loop-free single-PTE path with a single
  smaps_page_accumulate() exit, marked static inline alongside
  smaps_page_accumulate().
- smaps_account_pmd(): THP path under CONFIG_TRANSPARENT_HUGEPAGE.

This lets GCC 16.2.1 on x86_64 (defconfig with XEN_PV,
STACKPROTECTOR_STRONG, MITIGATION_SRSO, THP=madvise) inline the PTE
accounting path into smaps_pte_range() without __always_inline
(fs/proc/task_mmu.o .text: 27843 -> 28195 bytes, +352 bytes / +1.3%).

Benchmarking /proc/<pid>/smaps_rollup in QEMU/KVM (-cpu host, 2 vCPUs,
AMD Ryzen 5 7600, median of 40 runs, on top of the preceding patch):

  workload             before      after    delta   (mitigations=off)
  anon_4k_priv_128M   0.859 ms   0.568 ms  -33.9%   0.235 -> 0.171 ms
  anon_4k_sh4_128M    0.892 ms   0.599 ms  -32.8%   0.252 -> 0.200 ms
  sparse_4k_256M_50p  0.891 ms   0.598 ms  -32.9%   0.244 -> 0.216 ms
  shmem_sh4_64M       0.452 ms   0.297 ms  -34.3%   0.124 -> 0.098 ms
  pmd_thp_sh2_256M    0.396 ms   0.123 ms  -68.9%   0.149 -> 0.110 ms

Google Antigravity (Gemini) assisted with profiling analysis, code
refactoring, changelog drafting, and the QEMU/KVM test harness.

Signed-off-by: Colin Schäfer <colinwsnm@gmail.com>
---
 fs/proc/task_mmu.c | 140 +++++++++++++++++++++++++++++----------------
 1 file changed, 90 insertions(+), 50 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 876fddc7afcc..1c58b6864228 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -834,9 +834,10 @@ struct mem_size_stats {
 	u64 swap_pss;
 };
 
-static void smaps_page_accumulate(struct mem_size_stats *mss,
-		struct folio *folio, unsigned long size, unsigned long pss,
-		bool dirty, bool locked, bool private)
+static inline void
+smaps_page_accumulate(struct mem_size_stats *mss, struct folio *folio,
+		      unsigned long size, unsigned long pss, bool dirty,
+		      bool locked, bool private)
 {
 	mss->pss += pss;
 
@@ -864,19 +865,13 @@ static void smaps_page_accumulate(struct mem_size_stats *mss,
 	}
 }
 
-static void smaps_account(struct mem_size_stats *mss, struct page *page,
-		bool compound, bool young, bool dirty, bool locked,
-		bool present)
+static inline void smaps_account_common(struct mem_size_stats *mss,
+					struct folio *folio, unsigned long size,
+					bool young, bool dirty)
 {
-	struct folio *folio = page_folio(page);
-	int i, nr = compound ? compound_nr(page) : 1;
-	unsigned long size = nr * PAGE_SIZE;
-	bool exclusive;
-	int mapcount;
-
 	/*
-	 * First accumulate quantities that depend only on |size| and the type
-	 * of the compound page.
+	 * Accumulate quantities that depend only on |size| and the type
+	 * of the folio.
 	 */
 	if (folio_test_anon(folio)) {
 		mss->anonymous += size;
@@ -892,51 +887,54 @@ static void smaps_account(struct mem_size_stats *mss, struct page *page,
 	/* Accumulate the size in pages that have been accessed. */
 	if (young || folio_test_lru_refs(folio))
 		mss->referenced += size;
+}
 
-	/*
-	 * Then accumulate quantities that may depend on sharing, or that may
-	 * differ page-by-page.
-	 *
-	 * refcount == 1 for present entries guarantees that the folio is mapped
-	 * exactly once. For large folios this implies that exactly one
-	 * PTE/PMD/... maps (a part of) this folio.
-	 *
-	 * Treat all non-present entries (where relying on the mapcount and
-	 * refcount doesn't make sense) as "maybe shared, but not sure how
-	 * often". We treat device private entries as being fake-present.
-	 *
-	 * Note that it would not be safe to read the mapcount especially for
-	 * pages referenced by migration entries, even with the PTL held.
-	 */
-	if (folio_ref_count(folio) == 1 || !present) {
-		smaps_page_accumulate(mss, folio, size, size << PSS_SHIFT,
-				      dirty, locked, present);
-		return;
-	}
+/*
+ * Accumulate stats for a single PTE-mapped page.
+ *
+ * refcount == 1 for present entries guarantees that the folio is mapped
+ * exactly once. For large folios this implies that exactly one PTE maps
+ * (a part of) this folio.
+ *
+ * Treat all non-present entries (where relying on the mapcount and refcount
+ * doesn't make sense) as "maybe shared, but not sure how often". We treat
+ * device private entries as being fake-present.
+ *
+ * Note that it would not be safe to read the mapcount especially for pages
+ * referenced by migration entries, even with the PTL held.
+ */
+static inline void smaps_account_pte(struct mem_size_stats *mss,
+				     struct page *page, bool young, bool dirty,
+				     bool locked, bool present)
+{
+	struct folio *folio = page_folio(page);
+	unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+	bool exclusive = present;
 
-	if (IS_ENABLED(CONFIG_NO_PAGE_MAPCOUNT)) {
-		mapcount = folio_average_page_mapcount(folio);
-		exclusive = !folio_maybe_mapped_shared(folio);
-	}
+	smaps_account_common(mss, folio, PAGE_SIZE, young, dirty);
 
-	/*
-	 * We obtain a snapshot of the mapcount. Without holding the folio lock
-	 * this snapshot can be slightly wrong as we cannot always read the
-	 * mapcount atomically.
-	 */
-	for (i = 0; i < nr; i++, page++) {
-		unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+	if (folio_ref_count(folio) != 1 && present) {
+		int mapcount;
 
-		if (IS_ENABLED(CONFIG_PAGE_MAPCOUNT)) {
+		/*
+		 * We obtain a snapshot of the mapcount. Without holding the
+		 * folio lock this snapshot can be slightly wrong as we cannot
+		 * always read the mapcount atomically.
+		 */
+		if (IS_ENABLED(CONFIG_NO_PAGE_MAPCOUNT)) {
+			mapcount = folio_average_page_mapcount(folio);
+			exclusive = !folio_maybe_mapped_shared(folio);
+		} else {
 			mapcount = folio_precise_page_mapcount(folio, page);
 			exclusive = mapcount < 2;
 		}
 
 		if (mapcount >= 2)
 			pss /= mapcount;
-		smaps_page_accumulate(mss, folio, PAGE_SIZE, pss,
-				dirty, locked, exclusive);
 	}
+
+	smaps_page_accumulate(mss, folio, PAGE_SIZE, pss, dirty, locked,
+			      exclusive);
 }
 
 #ifdef CONFIG_SHMEM
@@ -1009,10 +1007,52 @@ static void smaps_pte_entry(pte_t *pte, unsigned long addr,
 	if (!page)
 		return;
 
-	smaps_account(mss, page, false, young, dirty, locked, present);
+	smaps_account_pte(mss, page, young, dirty, locked, present);
 }
 
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
+static void smaps_account_pmd(struct mem_size_stats *mss, struct page *page,
+			      bool young, bool dirty, bool locked, bool present)
+{
+	struct folio *folio = page_folio(page);
+	int i, nr = compound_nr(page);
+	unsigned long size = nr * PAGE_SIZE;
+	bool exclusive;
+	int mapcount;
+
+	smaps_account_common(mss, folio, size, young, dirty);
+
+	if (folio_ref_count(folio) == 1 || !present) {
+		smaps_page_accumulate(mss, folio, size, size << PSS_SHIFT,
+				      dirty, locked, present);
+		return;
+	}
+
+	if (IS_ENABLED(CONFIG_NO_PAGE_MAPCOUNT)) {
+		mapcount = folio_average_page_mapcount(folio);
+		exclusive = !folio_maybe_mapped_shared(folio);
+	}
+
+	/*
+	 * We obtain a snapshot of the mapcount. Without holding the folio lock
+	 * this snapshot can be slightly wrong as we cannot always read the
+	 * mapcount atomically.
+	 */
+	for (i = 0; i < nr; i++, page++) {
+		unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+
+		if (IS_ENABLED(CONFIG_PAGE_MAPCOUNT)) {
+			mapcount = folio_precise_page_mapcount(folio, page);
+			exclusive = mapcount < 2;
+		}
+
+		if (mapcount >= 2)
+			pss /= mapcount;
+		smaps_page_accumulate(mss, folio, PAGE_SIZE, pss,
+				      dirty, locked, exclusive);
+	}
+}
+
 static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
 		struct mm_walk *walk)
 {
@@ -1052,7 +1092,7 @@ static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
 	else
 		mss->file_thp += HPAGE_PMD_SIZE;
 
-	smaps_account(mss, page, true, young, dirty, locked, present);
+	smaps_account_pmd(mss, page, young, dirty, locked, present);
 }
 #else
 static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
-- 
2.56.1


