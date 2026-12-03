Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 105E3606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcqZY+zi
Received: by kanga.kvack.org (Postfix)
	id 38B1B6B05D8; Thu,  3 Dec 2026 06:43:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 361FA6B05D9; Thu,  3 Dec 2026 06:43:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 252686B05DA; Thu,  3 Dec 2026 06:43:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 08BEC6B05D8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:43:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 85D2EA81D5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:35 +0000 (UTC)
X-FDA: 85502486790.08.CFA3D76
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id B1CAB80007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:33 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FcqZY+zi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298213;
	b=yCStGPMIVFEkOV+t3u4NLXXjiMC7NilUsPSCFCK8cz9CviFt165xNOKFJLXPD6Agl576Jt
	cnOrRNXhwBvpyrnO4GEvIOU67GkfIGS94Rnw0MZaYURu7baWXvyMnV+gzHcvrZHk/jDNb6
	HvOdm/T783fN/uxTihsFZPM05L14nmk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298213;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jIS4A4m/+l4GLxKvteYs88qc43Ql4IlqOsgZqRYDFsc=;
	b=NPLHay70NclrQeBPHsaZotAMD1j6pvsJH135HJGp/DJ4/2cJmHlPrRr7LQPICuFXB/aEoj
	/x+n5h3HjmOOdIXZWNb1cLWsaDeyge8jHJhiGfZn9SthTzc9Bryv6Jmyg8QJWbZTwTL4+S
	rpVuRmbDJ0FXoG1zkE42KKch8V+FRB0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FcqZY+zi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F1FF344D21;
	Thu,  3 Dec 2026 11:43:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD281F00893;
	Thu,  3 Dec 2026 11:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298212;
	bh=jIS4A4m/+l4GLxKvteYs88qc43Ql4IlqOsgZqRYDFsc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FcqZY+zi8JnP5IlxpnQg8SGAXl7Ytl3EMX+RDtrf90rpkz4Zl2W4xoKnYFFRXxZe6
	 3Lk4clxAYgiUxuCKZK39goyfB/f33EOx6Kf2YVj4XhKVdbRPgPTfH3+Rxi/z4ujZY5
	 cIvPSP3yUtIGxZRdZfbEyqNVnx7MoGY5TI+xr6mgJkF2OPGKaOnVot99aL3J54z4De
	 YIkPvl5wSglinNc82SbEe1apz6cspqPbWkNI4r40Ewbl0NGp9CXqpNFeoWFk8Oodgv
	 iO050dvmHzWJn0LwCWxeKoxjghAt5L0K3MHnS7a/47Xqx8FIgKPqb4JvgJzWKS3EVa
	 X031il16A05zQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:46 +0100
Subject: [PATCH v2 23/35] mm/hugetlb: check EOF for UFFDIO_COPY and
 UFFDIO_POISON
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3854; i=david@kernel.org;
 h=from:subject:message-id; bh=Oqf255v2yjn28iz7x2qDa9mcSbQKpNXiSR9XwAQSr/k=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2recDqceqcn65x487yVpt/0ntr7ht/8YwUmOMTd6
 Irh4xTrKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCL/Chn+cCyXiq9suur3MSW8
 KUsquqtuwqLpJ76fu9J6RXx/0/Ztwgz/S65wudQcf3bH3zgtICFo5emtKzmUztu5rrr99rfZ+v0
 HuQE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: B1CAB80007
X-Rspam-User:
X-Stat-Signature: o44waoxowbiedwxnyqg9apazkp44hc77
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298213-647616
X-HE-Meta: U2FsdGVkX193NcUiOjl5tYYe9TLMHQHQQ9LOcOYzNEKQu3yXeJ5c+klFDMxk2yehuV1JH1/ggwzeg5Ys819Q7XM4GDWeVbOZ1f8+1LppQm5uQuVpMexUo4zYOAzsgFbBBkDr+QSEcop62eyo+hE08u8nlwpdDstttdZXO3K20xDtct/wIT4D1QLd2NMDPYpgA9gdVMWdgRndOLdACsdI7Y52PLFvqoe6wRdsxyb85bp9Us6ISpit0FI4GP0YuINTC9aXRCl8KaN58NkLH/D9pBiM8UQCPfKBnXEDvahjX8+cnncDRy1BONBhPT88IbAMxWOH2r/+AMGxBmIV1GQbwWT5NfAqOAynHTg0FOuiYah9ewFayvxv4BEECuEGA4gDTNJnngK+wZF0/ka0hjAfcC13NkBeaVc7iOA3MLzKu+fDaSmrnG+pFBWp/7krX8qiMqrGj4rJSc/R+lt7Kgny4MVXmS9LzHjUpJvnXDzrlKKiw10cODu3T6GqIaqwezXeiLwHDLs007lrlLvVG/w8ZG4v9fwOW3+LEtiZJqwtXxj8R9ZtbfzFCMZj0xpl0A75OLe3qsiKl3jRuZLigPDD5IDE0b1pRfSxhXjvTLIP4mGa/Aj2odBXEZIpJxzza2/kXp13MVdGcQ7f3ofEUFpaBXLSsQ7Wnin8DDBJlSAJiwPQj1L1WUyUmg+Gg/4lifsILFK1wd7LES2OKjMxaS8ZRBwU5CKSnSqVrU1Bb8endekzJNlmwa4UmOFhPRC/QtYwy8En0T28aF6dJjYVZCbrQYxkXsfgTnLSKE5wZZlx9nkShH/Rr17ZuTUHbcaNL8VASDxluazaj5wnN0Crxx/ZP3gsJoMn21n9Wb3DvrEJYBS+NZoA8UEzuj61iwY36Wa/RiISqKjg+fUqNpgYLd+64Rb2ntht0lfXO/+ywi8VUGsW2Qnt3DvxDW7qDTQrkzmihNHJ8l7UK46901CDTWQ
 ZbNSZGJo
 omaNai1ZptHadtwI3RL329UC/dQ72eb7K4TWiPt3nPygCIvIVM5ptWz1ctnwIeQz/7vKoPn1fF8O46S4NGaBeaD/uORkpqaYts6wdiB9HJAZR6AGNX1ew6+vR0A+crsL14XgbA2WmJDFHIE6Xlk7vQA7Xy+ccuVAwNHqeLvp0171tcmjAQxHchwYyEpRB1efCdsYtuoYNnnlDcal12xPadfERiwYDjhNtQpUADEFnGiD9y2sbV9OZZeTu57lm9gy9K7oQyNgRVnu8pQF1AGQRUc3bbbJJJzgMVRnWiSefeSnBtwbvpOdKZbNSNB4CIryqfjD9u/w01FIczpEro27qR1mgypkaUDQIRNVY2fA5DNCecF49gTGbTiNLsR3PgI7u95ImI/jbTnMbXl/JU5re8gOpg7jGD3P4eHl8oGKSasD0/upAXOvEmi81NOY/Q/rxxhG+CH41PU8GiMyPH89ev3pMS7s9KT4ZgJtCAM7VPg/UOrDfyM31VVZhDYAl9dkQ5BoMZ0RdtEr/es/DdpZbajl0EbhCdPuaj4dQks0CvkLdui2mFqf0rdwrXupGr/shmXf6MQt28abAm/4ww+0l3IiO1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When UFFDIO_COPY places a new folio into a MAP_SHARED hugetlb mapping,
hugetlb_mfill_atomic_pte() checks EOF under
filemap_invalidate_lock_shared() and holds it until the folio is mapped,
such that a concurrent truncation either unmaps the new folio, or we see
the new i_size. For other file-backed mappings, mfill_file_over_size()
checks EOF for all userfaultfd operations.

However, we don't check EOF for UFFDIO_COPY into MAP_PRIVATE mappings,
where the new folio does not go into the page cache, and we don't check
it for UFFDIO_POISON at all.

Consequently, both can install an anonymous folio or a poison marker
beyond EOF, even without racing with truncation. Accessing that range
then maps the stale folio or reports memory poison instead of raising
SIGBUS, and once the file is extended again, the stale folio or poison
marker remains instead of a fresh folio getting faulted in.

Reproduced by truncating a file and using UFFDIO_COPY in a private
mapping or UFFDIO_POISON on the truncated range: both succeed, and after
extending the file again, accessing the page returns the copied data or
raises SIGBUS. Further, artificially delaying hugetlb_mfill_atomic_pte()
before allocating the folio, while another thread truncates the file,
leaves the page beyond EOF mapped.

Let's fix it by checking EOF under the invalidate lock for all
UFFDIO_COPY and UFFDIO_POISON, and holding it until we installed the PTE.
UFFDIO_CONTINUE maps an existing page cache folio under the fault
mutex, which serializes against its removal on truncation.

This has low urgency, as it requires UFFDIO_COPY into a private mapping
or UFFDIO_POISON beyond EOF. No need to CC stable.

Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
Fixes: 8a13897fb0da ("mm: userfaultfd: support UFFDIO_POISON for hugetlbfs")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 37 ++++++++++++++++++++++---------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 105cc2840f988..a23d36e7b8e93 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6559,13 +6559,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	bool folio_in_pagecache = false;
 	pte_t dst_ptep;
 
+	/*
+	 * Check EOF and keep truncation out until we mapped the new folio or
+	 * installed the poison marker: truncation unmaps or removes it
+	 * afterwards.
+	 */
+	if (!is_continue) {
+		filemap_invalidate_lock_shared(mapping);
+		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
+			if (*foliop) {
+				folio_put(*foliop);
+				*foliop = NULL;
+			}
+			ret = -EFAULT;
+			goto out;
+		}
+	}
+
 	if (uffd_flags_mode_is(flags, MFILL_ATOMIC_POISON)) {
 		ptl = huge_pte_lock(h, dst_mm, dst_pte);
 
 		/* Don't overwrite any existing PTEs (even markers) */
 		if (!huge_pte_none(huge_ptep_get(dst_mm, dst_addr, dst_pte))) {
 			spin_unlock(ptl);
-			return -EEXIST;
+			ret = -EEXIST;
+			goto out;
 		}
 
 		VM_WARN_ON_ONCE(size == PMD_SIZE && hugetlb_pmd_shared(dst_pte));
@@ -6576,19 +6594,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 		update_mmu_cache(dst_vma, dst_addr, dst_pte);
 
 		spin_unlock(ptl);
-		return 0;
-	}
-
-	if (alloc_pagecache_folio) {
-		filemap_invalidate_lock_shared(mapping);
-		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
-			if (*foliop) {
-				folio_put(*foliop);
-				*foliop = NULL;
-			}
-			ret = -EFAULT;
-			goto out;
-		}
+		ret = 0;
+		goto out;
 	}
 
 	if (is_continue) {
@@ -6757,7 +6764,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	spin_unlock(ptl);
 	ret = 0;
 out:
-	if (alloc_pagecache_folio)
+	if (!is_continue)
 		filemap_invalidate_unlock_shared(mapping);
 	return ret;
 out_release_unlock:

-- 
2.56.1


