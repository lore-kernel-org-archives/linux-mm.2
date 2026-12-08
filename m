Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09007606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rp27uLEy
Received: by kanga.kvack.org (Postfix)
	id 25F646B05FB; Tue,  8 Dec 2026 09:51:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E8DF6B05FC; Tue,  8 Dec 2026 09:51:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FEE26B05FD; Tue,  8 Dec 2026 09:51:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D98766B05FB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:51:07 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 70F551C3B1F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:51:07 +0000 (UTC)
X-FDA: 85521103374.09.8AFAB3B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id A644414000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:51:05 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rp27uLEy;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741465;
	b=1vmY4DDr3jtmRXntNA5hiPVV096/X/cLfK6GNn1c1E7r+pedoHcF8G57fcZQjcttvwlSzW
	v5/WCyQmSyNdx18RgZi1kVikfvEh5+2x2U9PPR6gc51BbSZBDHZ6xFHT1gbl01iBEYAzce
	779Mja/kwh8Im/NwYS4Bc0ZUWVHFDs0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=014ZwZnJQNqN+TyXg2n8wlQG+PSZxOAsQdX5Wjj7GlU=;
	b=ju3trQfagvCTHOB3uXcf5OhvAJu1sb39BdfDIB0hXwjFAs0uruU8XjD0lS2+IdteeQ/KK3
	Bz+JFVE/JKLhL3FC8MKW9jEtWg8Fl8km1slsdsONHk/JCRj7W8UUnBNYF+k2iyzVTXtWL1
	qcxaUwqZhubD7tuMkgZXCIziBR75NcM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rp27uLEy;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D36E6261F;
	Tue,  8 Dec 2026 14:51:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C26F1F0092B;
	Tue,  8 Dec 2026 14:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741464;
	bh=014ZwZnJQNqN+TyXg2n8wlQG+PSZxOAsQdX5Wjj7GlU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Rp27uLEyds1hFU1Lg4WDGAomFoOzLCemY4VXSbhwEVbp7L2Fl/3G7bA0ZfgCuVoIA
	 qd7XN/JQMRqr+Os7uhcDUV4XfQyTQ3NcrRyE7ppah2Pzif3uIlcf8bCX0PybVfDVZj
	 8lyVVvTDK24xGj8sBWH0NsYlBGdbpKDd9c2mCkwucO2jDGwrTv6k7LQB6EgsYgjFW4
	 HqzYwQ1qqKhHulK15UlV9rfTc2+T3dnWBkwRC4eFVfEzDsKNY6oetRHCZYNEu22viX
	 DJk7lFEtxH+D9ALISYEW2sfdcd3wxC6nR2v90B+tYSlEPnIZsYtrks3F/ThtAGutnK
	 0s+TpmV2w3Kag==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:55 +0100
Subject: [PATCH v3 03/33] mm/hugetlb: restore the reservation when racing
 with another reservation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-3-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2533; i=david@kernel.org;
 h=from:subject:message-id; bh=U5AD8/Ri2LZcfSAiMOZ+k/Me0d4ACsrMnrkV8EAvJoY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMUDcurNNv6126+/Q2/xS8XqrzYnLz1VZ+B/Z3Lq5
 qQihl/KHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzkqxMjw6NTjndrSpcmJ1s9
 uWpbfPPWfSd1falLe/ecn8J37EPm9CBGhv5/62V85qtcnnfg884pjMvCS5Mtah7uEtgabF1yeKF
 CGw8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: t9ekpnec5fgra1uoynzr4xmxojcfgbrb
X-Rspam-User:
X-Rspamd-Queue-Id: A644414000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741465-245926
X-HE-Meta: U2FsdGVkX198VtkcwhtDgJsr+FqKlFeShHo+gB7ATF4oFSPikUHVupC4A9sN0mmyPUCVIwv2xDTONrXhKZbOqPOaTBFSiAuSXN6eMxqDsNq7MZTveVYJpmt3ssJwa862d/MSG8tGY+h1yGImbsOiMJAFODG97rbXHl56eVnFHy94Bw/CaC9DtCpE+9MHV7uERc2JfJuc2OllUN9uZoh3PG+wZtf/omk+yx+5nUUsf80AQCWkqxs+iwoJYN4D/mIXPZ/eaZ3HYU0r2JbGfvRIdMAst1FVJCskzlrQ1UNll9PrMBEsYZ49JlR1QFPSN3ZexWldUGd1WPD+6w3kVuw+rmbxT/eRdH3iMiVqontZX/05Ol7Sk6b2PprGt563/cO6RzjwqeagvzMMO+pz+jx+UwCFccGi8QD1Ic0DaE7WTg53Pk975PKUBEwzH/M2D9/JcbtvlYGuXIMzfzu48WDZ3kkYVbC/0lD42bK1t3McRxrDrwt73+cO021TwttAY9s+IX+1Z/lyKUCl9M+giLZ3FPnLrzRSHDR1QbcI8nfXjWcOodB2OXJYilxntUXqtHrUN8FPakTmXWTxdORmHIE3Kvd0nbKY/tvYXo6dUidVcswRTQpGwSOizpNxGgVG/XvvsLsZcd2s2gbC579iOFRRueA4mF+S5g68bTENctuQs3q4k3P5urMMWUGoMxRpvbbM3oxojDXTFcKV67vqV5bGmFGHiAngE6roRHCa2gwKtY0vljMGA/ON95kcTtiWAxzDnJS2AuLk1gV4y8B2CZ3L5ea2Qf7qilcH4/I5+TkBU0+Ko6CH8fDOZhCJjd1p3wBDnGYGbO7+kdXTwSN1tCPwrsw1U1mSvm73lsnF+sRuOHDsWm3jdCM023xCfRXHapmDGFXDNQBphgkLOnbKKechAlOXVeEwliQrH7ScAP0bP3fdZzVRwcloLuKBgmZfTh4m15L//rkdM05/CsKdXCO
 6jkgRpSj
 yeV9gdOsBWTFd2X56MSVlWUYSmYycHZTlN+ELFjGSecA0QNoyFdiFFArrKOgE9dRZDlhp/03fpOmtjTwqVHVso67fEIwRNkyWeDqeGlfjMy0fyNUk3mRbgD3AepoWv82Sl/1xoZLz67aOF3+IbeoU6aKO/S1CU+Oy9JajR3FTBfY+6g8JWyVRlOC+chJ8eiNGzdxgUEiC/11d0itlEzJIL4tNs7GKVs23iUpBQNVaXBMAGH8WYCnJHnLMC2z3AXg0pR4Jqlmxi2NobzKSDPXa/wfDmcim3s9otZsCPx6Lsv/g2kgVqu9w/DEFbd22SGYGlUzxreZ4XPYkeUJ/Wkm7rtztrpM45Ekd4ofK6/SXChG4j46a/RkCT7ZepUlgJZCasY3/I5CJgrdHURVGEXbDhfD8tiK2OMD7msLMUe5P6Yo24nnbkjOvSeKlWhiaa2M9hOdpOunJB9XwAxvqy06fNxCiKPPjL2CrGA/qe3YqemRW7jTE9Felc2THUAVaO1sjoqw/jQEHOp4ZkeMKn0g9AQI9eM+GN9MPsfXhADMwh86jYu3/nL1TIOmVxw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we fault in a folio in a shared hugetlb mapping at an index that is
not reserved yet, alloc_hugetlb_folio() can race with
hugetlb_reserve_pages() reserving that index, for example, because
another process mmap()s the same file without MAP_NORESERVE.

vma_commit_reservation() will then find the racing reservation in the
reserve map after allocating the folio, and we consume that reservation
instead: we return our subpool charge, drop a global reservation and
uncharge the cgroup reservation of the folio. However, we don't set
HPG_restore_reserve on the folio.

If we then hit an error before the folio gets added to the page cache,
restore_reserve_on_error() assumes that alloc_hugetlb_folio() performed
the reservation in the reserve map and removes it, and free_huge_folio()
doesn't restore the global reservation. The reservation of the racing
mmap() is then gone, and a later fault at that index can fail with
SIGBUS.

Reproduced by artificially delaying alloc_hugetlb_folio() right before
vma_commit_reservation() during a failing UFFDIO_COPY, while another
process mmap()s the same file: once all unreserved huge pages are in
use, that process gets SIGBUS when touching its page.

Let's fix it by setting HPG_restore_reserve, so the error path keeps the
reservation in the reserve map and free_huge_folio() restores the global
reservation. On success, adding the folio to the page cache clears the
flag.

This has low urgency, as it requires an error after racing with another
mapping reserving the same index.

Fixes: 33039678c8da ("mm/hugetlb: handle races in alloc_huge_page and hugetlb_reserve_pages")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index bf2265bc6eb71..fbe79ae4c0f3c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3222,6 +3222,11 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 			hugetlb_cgroup_uncharge_folio_rsvd(
 			    hstate_index(h), pages_per_huge_page(h), folio);
 			spin_unlock_irq(&hugetlb_lock);
+			/*
+			 * We consumed that existing reservation and must
+			 * restore it when freeing the folio due to errors.
+			 */
+			folio_set_hugetlb_restore_reserve(folio);
 		}
 	}
 

-- 
2.56.1


