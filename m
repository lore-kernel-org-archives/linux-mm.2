Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61331606A68E
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QehKivZR
Received: by kanga.kvack.org (Postfix)
	id 76FA46B062D; Wed, 16 Dec 2026 15:06:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73F536B062F; Wed, 16 Dec 2026 15:06:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62DDB6B0630; Wed, 16 Dec 2026 15:06:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 435E76B062D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:06:01 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A08481A0AE1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:05:56 +0000 (UTC)
X-FDA: 85550927112.04.1B42907
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id BA8A980016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:05:54 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QehKivZR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451554;
	b=UTTn9LWeENbi10eEnUWitM6QivATgxt21BME2s/euHliBovfncKyHyGj/5LFbA1sSfSu6S
	KYEXx4Hw0MJwZ1BzNcSlGKf00uSufYuX4LK+IUdSrVP4dRk+B9BLyFnjDV2K1aZJUQ02LM
	F+4eC6JUOuSr4s29Z7QEIqjzO05vp8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451554;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WlifPOE7hEeatsqS4iogGQFp3U/Q1j0+03dB+gH2hyY=;
	b=Se7vpHmLLiaxIgBk5k3KshlmpRiZxx2inLw98jBHOVjvMga9UT6ErHCIU+u5C6Chwsxy1I
	jnLx6avCmR6Q1xtMGG4xYtaQj/pYIHk4p60yFLBg3YTfczDW489+hNncIi/n/WOOOEMlUP
	iCh2m9yfKDD3hzRclJj2X+gLHMbGfls=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QehKivZR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F1A1846902;
	Wed, 16 Dec 2026 20:05:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ABBA1F01562;
	Wed, 16 Dec 2026 20:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451553;
	bh=WlifPOE7hEeatsqS4iogGQFp3U/Q1j0+03dB+gH2hyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QehKivZRE269ab3wHPH5PPoyH71Mu1Krw68Oc029bKbfKfffnmI5vtfd8q3IAgHqz
	 BvPUofyUjkkP9v88w/BY/wiOcXOQ+BtgbxdU8CJEP1Vd7tAN4C5khkzVzT6E+WSKfs
	 8WUSRt6qC3bHEBHYfoAWh4hzCTmTAo/lVVfmgMnNay/9328aNrMJZzfk51pjwwQgdI
	 UJe06rjbw/Vl0jwwjYGSKzC6M7fNMQFRs8hODJwq3xpOY+zH5NLjwT98y0++9CmhcF
	 ORcgtSCQGpkKH24BuGKSxSO8xY+/8eccqmhKLDh9GMiUnus/HZNFwc/+lqceeWts3c
	 81C/KfAM25grg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:10 +0100
Subject: [PATCH 10/28] mm/gup: don't follow special PMDs and PUDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2975; i=david@kernel.org;
 h=from:subject:message-id; bh=SMP2VRccmODtUGVu779bbuJlcl9lrc7G7nLhRoZ0qXs=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jV8CT418VNYo330tN695yZPtq///vbCyq6Cbz53l
 jULOPB4d5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRXcsYGf7tOGc/VTjm9SPP
 nd3764pqr797e+M7w976U9KlXG8ji9sZGRqe7baLcEw9uVC54VKSqFKLwZsNrTYPX1/KtOuucbP
 WYgYA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: BA8A980016
X-Stat-Signature: ryon8puq4zzzuhda3bcr958c833edxhm
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797451554-862228
X-HE-Meta: U2FsdGVkX1+Fgj2S2z2txBou3D60EUuZwJyjz8/NnPID6jkCk5dld4eJ7Pn7MOwPT4hhuYyJlqf3b7DKM0L3xPxB7KmlRS+e/L52cnypwwnZa7gaV7tZ8B2KWy9ovcmqTOON4h9ZY0q79u0/5PiiUWsDmIm64Ct9CLMBhNu5IpSZTaXKqqiwFvZwfbLWH+Gr3odmiwyPq/WHPBTPZkWnCeyzBfRZNy+bSZH9KumLVN5zX3OiVRzWOrKB9nVCFKRUV8nxEAFs/Y/1UV93rnm0YOCC64hx/ZoVud+iSEnS94Rv7qhVoV3/wn2DiS+vAKHP0ccPPYk6kKlytSH3dn8So+2rNKkwwfPA2dopueLbgh6pAEWDXwTR1w0SPlJ1vmdz6hTl3JsD23LWTDmW4NTaMp1LZZEUfmyVEHMVuNUhy7aNtE99aRUS+/F57Nc5/Yx9hQ07tXIA1OM9AfNy/vRDNYzq7+vjKjhHAR1INokmoGIQUEYqrcASAobIvFQ8YVv7zqj6lGT1jYUna9vXFYV1hEhcgbcVEx1T3xxwz1O6OIjdCjW4Mn2Pfalr/0D9pBkU+wZ3mxmMVQ5c36mzS6NJ4pkILSMspD4mJXf5hrHOGI3nTveWEGQISKZU7qsctZ5EfA8WXtYBfsqaHLbV6oC8k4ao53XVnXtnJ0famIOdK2kJKBoob/eOCw5GXXSFptz1S+YCw5EAxVmbSy9P2wwxsCKnxnM1aGFoVcHZgsQNUox+vAYU/1/qsG04kQEgJbLQpcE0m+G8ydkgstNp0RiGMK8J+hyzSOZJZyCEQw/of4CwFH4ZrmBnfuWrnVWoUDLJp22X9LNYt2LHMqOUmYZRkgzUD3yGtF1zmM4Y64VluPUbByMkAlm5HsV+yDHB1XBU/53Ni5qq6JIAYKhA2Cd0J78SVz61pqVKKKRQ/7+sJ1yBdyiIo3NefvgZaCycoDrIpPiie/Gl0SNyO+gNGSN
 J2VG+HjO
 S/Q/iNzk8o57Bhk7/g+0cXEMrXhiq9xmAxQtRTad9tjhOYSWTYLbtarwc9HBzuqTC7xBRMosf2ulGvKVflLAiAUVsjRhYKYkJ07Ul9sUpmLqw07o5qGnYwqUx7wG1stH7JBqxEBAVxElJ+bBYSI9g7t4EZ48Y6Tck+b/nTLLuBCw532XZgbDCwNcRe1zZSIqviNaqXqZgTxmiP0elnlwlLCZca0elQ17AzgM0CJs7t0S5Yu2gOsX1HSV4osysWO4+UeKPCIqQPn5LQD94lvtPwS4bhmBnKvHlGUl6Jr9Vtmrl1lw+eIsgmoVp16xKSQlPyUSx01nANM7wV/J+dykRki+80xiFLW6pqpcbZ5CbfZDTI4a061MK0C7EkoXsfG8xn4eRzjIXZWBVGcYQ41dw2EaljJAFBGZW/5aRnFoHEH7OkS2CgxDgoc9BS2wFWyT/uLJm11atHcJXjC36KY0keiydDqtdUO81qI7351mApuuDTYgNCyqj7vdVwgV76k4gfSDyv5R2IWV/V9Av0cPDDTlRqMscnXkARTf6/1VuRPAqO6k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

follow_huge_pmd() and follow_huge_pud() are so far not aware of special
mappings that don't map a normal folio; they only handle the huge zero
folio correctly. vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() can
install such special mappings.

GUP-fast rejects such entries (special PTE/PMD/PUD bit set), but ordinary
GUP only rejects VM_PFNMAP, not VM_MIXEDMAP.

With VM_MIXEDMAP, as used by /dev/mshv_vtl_low with large PMD/PUD,
GUP can end up grabbing a reference on whatever pfn_to_page() returns.
If the PFN has no memmap, we can crash. Otherwise, we might grab
references on free or frozen folios. If the PMD/PUD spans multiple
folios, we take all references on the first folio, but unpinning drops
references of the other folios: we leak references on the first folio
and underflow the refcounts of the others.

Let's fix it by using vm_normal_page_pmd() and vm_normal_page_pud(), and
handling special entries just like follow_page_pte(): fail with -EFAULT
for FOLL_DUMP, keep allowing the huge zero folio, and return -EEXIST
otherwise.

This has medium urgency, as it can corrupt folio refcounts, but only
privileged user space on OpenHCL can trigger it through
/dev/mshv_vtl_low.

Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 00e61a5aebcf7..86a9447d3ca91 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -746,10 +746,14 @@ static struct page *follow_huge_pud(struct vm_area_struct *vma,
 
 	assert_spin_locked(pud_lockptr(mm, pudp));
 
+	page = vm_normal_page_pud(vma, addr, pud);
 	if ((flags & FOLL_WRITE) &&
-	    !can_follow_write_pud(pud, pfn_to_page(pfn), vma, flags))
+	    !can_follow_write_pud(pud, page, vma, flags))
 		return NULL;
 
+	if (!page)
+		return ERR_PTR((flags & FOLL_DUMP) ? -EFAULT : -EEXIST);
+
 	pfn += (addr & ~PUD_MASK) >> PAGE_SHIFT;
 	page = pfn_to_page(pfn);
 	folio = page_folio(page);
@@ -797,16 +801,20 @@ static struct page *follow_huge_pmd(struct vm_area_struct *vma,
 
 	assert_spin_locked(pmd_lockptr(mm, pmd));
 
-	page = pmd_page(pmdval);
-	folio = page_folio(page);
-
+	page = vm_normal_page_pmd(vma, addr, pmdval);
 	if ((flags & FOLL_WRITE) &&
 	    !can_follow_write_pmd(pmdval, page, vma, flags))
 		return NULL;
 
-	/* Avoid dumping huge zero page */
-	if ((flags & FOLL_DUMP) && is_huge_zero_pmd(pmdval))
-		return ERR_PTR(-EFAULT);
+	if (!page) {
+		/* Avoid dumping the huge zero folio. */
+		if (flags & FOLL_DUMP)
+			return ERR_PTR(-EFAULT);
+		if (!is_huge_zero_pmd(pmdval))
+			return ERR_PTR(-EEXIST);
+		page = pmd_page(pmdval);
+	}
+	folio = page_folio(page);
 
 	if (pmd_protnone(*pmd) && !gup_can_follow_protnone(vma, flags))
 		return NULL;

-- 
2.56.1


