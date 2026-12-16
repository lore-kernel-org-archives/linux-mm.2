Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99DC7606A698
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPc/z+4v
Received: by kanga.kvack.org (Postfix)
	id C25DA6B063C; Wed, 16 Dec 2026 15:07:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFEF56B063D; Wed, 16 Dec 2026 15:07:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AECAB6B063E; Wed, 16 Dec 2026 15:07:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 92A376B063C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:07:42 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2D6131409FE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:42 +0000 (UTC)
X-FDA: 85550931564.22.E603D38
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 4EA1A2000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:40 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fPc/z+4v";
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451660;
	b=cdReuagN9iEZsmwRO4DPz8dn2PuEcSVyCdFQMaOYwNegreFtbJH9h0jtgVO79fn1VUbpEE
	H9XImFDOMQNmDhNGQRKbt188eeXY02fp5y+Dvgw8Yy04kP7/RDlsfMFlxNx3xtmCZZ57Yw
	hAkgArt4ONz3ZxZOh10dvnLe2q1jUGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451660;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P5Tp3pvqncehOM3avae2KQJApkcJpPd+hNWWC79G8Ns=;
	b=BnPasXd3s6Wml2fD0CcYT1vPM//4zkmv0QkiWcrozk9PRp+2ZiVBdACzKFE9wYmcSqCtz0
	KGQLQzFhzoaN/Iwp8HX40WKQwNjJ5WlTFLYHRkt3W87bniFpm8ptpt/SZw9sDnukMLH4SD
	7G9rvv2B4jIYlf21LcBA+KCyHUc2o7U=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fPc/z+4v";
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C8F045942;
	Wed, 16 Dec 2026 20:07:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278D51F00936;
	Wed, 16 Dec 2026 20:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451659;
	bh=P5Tp3pvqncehOM3avae2KQJApkcJpPd+hNWWC79G8Ns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fPc/z+4vfPibNY1pcUcQ4+jMMCGgKwlxNM8NaP/nQYgfWR4lLqxsX7bsqSi7Ki9xK
	 1GgDVYo0tiV8WsJrWWRuPEPfxBuk0HFChXnpyRs4WceCXqIWMp+DGmVicHzE9XCLw4
	 d91a/u+/Jibi1HSB3IbMC+HECqoFpJPOTuTv/m0QPiTd30HVFOqXEMHXkrBajGqkoI
	 Ziyqbs1QJs7AdpXgeiIVIBBxvFdWQNOqbXSOxYkM+4VY5JfgUzdq+/J0ufqO+QSsIy
	 c8kCoj7usYSVBWiYSvJE6j6oVKAzCnoqnLTupdd+/bMipgkiuYLSuWlXfDeF47LrMw
	 jJ3rY3wW2Dc9g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:17 +0100
Subject: [PATCH 17/28] mm/util: don't copy a third page of an unaligned
 folio in snapshot_page()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-17-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1635; i=david@kernel.org;
 h=from:subject:message-id; bh=E/neAHBCV1SIL3jm4e2lBxNZmbD1gUuwQVxDF0ePjc8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUoayhLrq1keuZ+RmBZ1IO71rvlknRciv9stJNfc
 zNdMWZBRwkLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABOp+MPwT4U3J7SaN37ZpeSm
 +gWLXG88YA2SaOOW4r2mop/pc8dFh+HHYSOvyxzPtv5ZGiUw44n1NTPLad/idhb/PJS3fM3Rz2q
 MAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4EA1A2000A
X-Rspam-User:
X-Stat-Signature: ebyh1dz1mt4isrtxakhn3xuaf8x7gka3
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797451660-133619
X-HE-Meta: U2FsdGVkX1/7iDaLBD/qDip/TUFipmwTLfPQb4Fs5Bmt1FSRHKPLB8VjHUyEeGdj07Ub8XQMBJ7KFu+gPkHk8SvkDoHSA/aJSebFwIwYEh4Ojm/arXfV2ei8Pa2Ft5Y5HtdEhn+zo6gGDZx2B9Qsw59+riUXXysgqIgOJ7fYT296bpbkKsiOLdtfOPRo1s5SWyqaP7Z669aFiZ7M1wosx92QVDrzNAsW1iz7CoJThLNInO603mvl42NGjVdx73fhSHdSPHBdAyTZ6NaTO7Hmpf6p65tcSLz0i9lx5vgc2lQLkG8t6aIwzzm9b/Ac+HFPryjAS3G3/g/4NYqfEYTYL+7ZC/0ie1qii0yTRuJBpkXH7r4kkamDhxTvN4TBGxUTyLTf1ABtsW8UjqsLdNlPR5B6SYP5QCgYwbNdJKCA8ruNav2M2dKqT4t8lXZFIwMjEqdhDEFBoO0qMQ48468NOZOAta94aHqhRy/eLwSvqRxgfDRlAS9+1G7Nxl6ddklUkcCsJQ4k53xFstrZ0W+397zsYG8tgnlSTL3EnCC51nUqKC9OSYzS5BbhfFVFT/KsOiMfpmmvV8RevML9m4xsBf9qMQaZUlsM2aGP4eWOY7WzND7G1WstLM2T6xD0k/uCLUOdHs1YkJdJcWkMtw3nBEccTODLzHOQfpaEd78+/Ol5H9rn3ckKDHRdr8b5UbkdK4k/Mu7rgXyNPZAYXldtnysk4Ql4Uo6kwMk7wuePaJGl00gyFbauBm7796i13x30mz96lgbMcAMayDYEQvGtRfu35XabzQxh3VLaH+kjtdMg2GesFpMZ5mg8XMd3t/8uvM0QgHDluLw3rnfeEYnlRHZ36NB+eFfrGZ1PVc25HpVKyJBi4oXBQoF+XrdaQg8dxEOpdYPDod+78nUA7UwTg0siyPGOX4wGa/Pp6Lqg/HiGYy6uPar4epUdNbRyPCU6S/tKrQtJI+RMqnPaN2X
 Eqmc4QQt
 851YJSfMmRVEtO06a8tiTJjvSJE0OSBkLHASv4cxEyzI/mBPs3TMaaF3U0pK31hoQtRAnulJqny2C+KFCYLuiXndpyQmFd0X+xoZlVnlV7d3o6hjUh8NunVLDkeUYNval/iTS736jBhlE9u3kVaoON2NGjVfheQ/KNBNNBf6lpnftXICgZHAqOe7vOe3T57AgVc8ye3ccLjwoj79RlOVcQE3ubWy1myOVZXwjC5U1cSFub82Y+rRX6qzVia7Sdb4VqvKpMCeYFLWDGYCcGlvHHhEiD2BmSiUzSLrj8N5Sbop4HW8rtoMUTKRsBPcLdGoHxOzkwwIytagwS/PIe1OXz7Qm+5vASfpv73cw7sOAdzVqcFEBp/MbUyfwi9fus62vgLRM5nsYh+v/KrWhvKRIU5b1Lv4ih5NtkmPbRB/AqC25bwHxmDBzZc2u4oeqvJ5mldYdiRNJ3Aw7K/uqNBHy+iBeI1ardai5Bdo3C6GT9xucCWW3P51m4YodPD33MrpmLBU/4qqlt5BgEiozGjbLUpFDa0BpROk16Td0aOFkN0LmDthQGSkfp/NG6JbIJsYY3twZ9+izilWfE2YxIrLIVl2NpA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When splitting a large folio, __split_folio_to_order() reinitializes the
second page as a new folio while the first page is still a head page.

If snapshot_page() copies the first two pages in that window, the folio
size it reads from the second page can be garbage.

snapshot_page() then copies a third page if the bogus size is larger
than 2. For an order-1 folio, that page might lie past the memory map,
for example if the next memory section is not present, so we can fault.

Let's improve it by only copying the third page if the folio is aligned
to four pages, as any folio with more than two pages is.

This is very hard to hit, as it requires snapshotting an order-1 folio
right before a memory hole while it is being split. Mostly only debug
mechanisms via root trigger this. So it is not even worth a Fixes: tag.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/util.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/util.c b/mm/util.c
index 8073af6708fbc..ef572bdff4a1c 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1438,7 +1438,7 @@ void snapshot_page(struct page_snapshot *ps, const struct page *page)
 		memcpy(&ps->folio_snapshot, foliop, 2 * sizeof(struct page));
 		/* On races, or when freeing pages, we can read 0. */
 		nr_pages = folio_nr_pages(&ps->folio_snapshot) ?: 1;
-		if (nr_pages > 2)
+		if (nr_pages > 2 && IS_ALIGNED(ps->pfn - ps->idx, 4))
 			memcpy(&ps->folio_snapshot.__page_2, &foliop->__page_2,
 			       sizeof(struct page));
 		set_ps_flags(ps, foliop, page);

-- 
2.56.1


