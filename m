Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40536606A687
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkO3oHq+
Received: by kanga.kvack.org (Postfix)
	id 6A69D6B0638; Wed, 16 Dec 2026 15:07:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67E456B0639; Wed, 16 Dec 2026 15:07:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 594926B063A; Wed, 16 Dec 2026 15:07:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3B3746B0638
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:07:11 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 982891C40F8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:11 +0000 (UTC)
X-FDA: 85550930262.16.E342EBF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id DE8ED1C0016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:09 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EkO3oHq+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451630;
	b=JvoK9YxWp0Lg0rYZqsizQM4uummwlO1iqnaa6A5L+6uqpP5vJerHvKXt5bNkj8tVMiYv57
	DpiDWHQpg60CkDaK7xxl4MFf8UOQyR2zHxgSXesSjHEu+M7MLyf3WtyXKnfpbCcb0w3Oie
	M7h47XaqyE9MpjHbGtKaaeg25yQ9yhg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zV6tUj1i0pN6t688UdlyuKs4yaz7xQJ9VQVTltKnoGo=;
	b=CJKKA6KwOoxHilpbya11a2B3Ju7AUsiv5ltWOarRjK/DxOVH6C+4cGwWFiA7rSoM82p1ml
	tPmfdSQRtUi87Atzk6+FgsET9eVylS8SCN//j+d3SQDmd4ZwEgpXp7IdL6fllZzFpUkj0P
	btD9BBP91Kc7syrGBfdJP2w39fi91tY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EkO3oHq+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6550B601C6;
	Wed, 16 Dec 2026 20:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E871F01576;
	Wed, 16 Dec 2026 20:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451629;
	bh=zV6tUj1i0pN6t688UdlyuKs4yaz7xQJ9VQVTltKnoGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EkO3oHq+HAo9joCZuQKidFqYxS0imLTJXkjktFYEmf1XMuWhfWZKRmig/CLGWTW/i
	 MINbzj8q7uYtoCsswIiDREgLufyb43qpTNRoF+4CSh1GnJ78gzCRBat36K2ROt2s2T
	 P0EcVp3T5nsmT7X0GZ6rrRaYc26/3LhjdIhR7KPCIhDi4Dv0X7GV3tfxEFNJVifiYM
	 r9stZdrc7WhTtZgxz/hDaVqGIox1QbpgzrFsGomThJWpcsA54cV0Um+JB1tdIUod2o
	 SL2P0J2FqEVapsJMYNn1UyunV41MLobnu+aKpXlxBNNDFNkpVzh/Wr44QKYma67y5D
	 vx1+QNDjBw+/Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:15 +0100
Subject: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1639; i=david@kernel.org;
 h=from:subject:message-id; bh=MffHPtN2h8jH2+Rr8uyP0yYF7MjxrfKcCsIm3Pb2F0k=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUonVSawXfJ7eGPQ3tFlFmuTWrY7lV2uHSrhlOqf
 VTpjaVVHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzkpynD/+qP7Vv6PeeFZjod
 kLZqC9JesLjga7fwxCVzq+NvSApIKjEytGy1KfP8ZZykx2V7aqFrpurDL7x34kVSA8Wjlz9Tnru
 aBQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: xydpbrd36g6zs64b77zjwoo7gdq9bgum
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DE8ED1C0016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451629-658514
X-HE-Meta: U2FsdGVkX1/o7n3RjvLhZYlX/9cNganiiLBMgT6+TrKPuyj/YrnEDjwcrUYpIz97mia9NZO05n7ARUFVwF4X/frZGtaudwheZcmyrQOygpygwsQzoD+MXPnmP2fZo0KkXBmv5jKcRD/PZl+RJHlO40mscapLy5adQk31uCs6BxIlf67ZoN7MKIuVCgLB+gEteyXEqGzPKi2ggv8Kd3QNgYAAuR7bxcyNKxBEDgS9nFSg9xhuKldAt96I2wcbW9dZ4Q4rKpPmPu0m0vGW0DN7ragFUNGYeravT+5kj/RQRLibXwj8DuMg1E8QzR09CdACgds+hzLcENOa2QNoITvyf7+AbPC/YKDwyPk/7oXBTphlIfzWeLjuvcE+HlQtOsaov057+TPpqHiT0EAco5KEkDBAsLDxVSm2CM+qAREGCp0E4DLUYL8rH35yGZv6ZqtbazMw1MqpbdbJr1gspFz2EqsAcwY5jqh5HbEoxephF3mgBWVdfkWU+9bmLXDk7L13EmcxIwN1hNuGcRff9ig3p9+XcSlYusTzy+N2XG3M/dsR1399dl0eT0FH584WsudFIIsL67HbWrSawK3SKU1pZt9ER8aCewx9CqLCFsRuzWOZGhhgGR4D+Ig8qzwfT/X/2qeqLABgBKVjcEcUEb6DcmOrZ8Hml7JvXHSTTiyZmBhhkVj3jBZ4uVLDLEj3MYbzljlpjlcD1J7RPVKFX4Z02LuTFdP2GwgYIMOBmMsWcQr+fM3o4a8nyZcL0S1p+9e9Pej23wyl2vFh6l8pbJPULk9R1b2T2MK6r0TEF3eBDBIHkRHWLhWVQU1iUvbRcXvTAiwWzRTxQvfce85n+/vY4F4O26eQm1Ehswb24bWu5yohnP2Ct1qMBpRvuT8MAgDp8Dvvk8Q/8GHDMnoeK2K0uB0xDrQTAUbNEOy+YAvQU2mJjrHrQpIg7n7ZY9nxSYC4jyWWKp//Lw56dBFl+yp
 eCrCeXb4
 +NRzWJhMJ/MILSS+/BJqmij3QksmwkDyyOa0mEgBJ0cx4U6a1bw2o8F7urUlx1Dmmlpdjemk7LPeTBL+cQuTJJ7qIU+vn+9G6i4w9am1Uh5crJjQ6y3hITTDq2KQ+Qvrd4CDgGPpNqaG7dIwNdWfDel/KI0LgpsD0sdtLO7AbAqAGz7ndbBUXmXYmANNzJucAqVwQuZoSvIhpE6AInhVFnDFH6WpZ08nN86GM+SRWcNiZsXtwOXjbzbAIoFx32MzZ45GB0O72BFuUd+2Bz+EtrrXaRd5W4g22ZZaHkXRPDA38vvwwbqePqZO5Bp7bHdxnNU3+3wRcDpUMR6d+VrTJUuUPMXV//l4yeJGDHU0crymXYrJ+1iei3p52EYVXjFvOzgYSs+p6q47o1rndY7OkesoJa6SW165P/IqQJ6E/Zs+7/Py9Ee+PjIw7n7cDrVoLjEc6d+o1UgQziasAv//AfzifDI8RHI72DfSqTjS2HHOgayXgl5H+Qar04z/KutYiod7pls8tuI+TUjiwCe2Xzo2muAIqIMQftVbyWS3mzKLxXWfVIX++5VnQQNnoWvKklA6zcw+ppHoyKwBvQnwaVxHQPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When mapping a THP through a PMD, we must deposit the page table before
setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
handler relies on that, as it will use the deposited page table once it
walks the PMD. Note that ppc64 has proper memory barriers in place to
make this work correctly.

However, move_pages_huge_pmd() sets the destination PMD before
depositing the page table. Consequently, a concurrent hash fault can
dereference a NULL page table. An unprivileged user can trigger this
through UFFDIO_MOVE.

Let's fix it by depositing the page table before setting the destination
PMD, like move_huge_pmd() does.

This has medium urgency: it can crash the kernel, but only on ppc64 with
the hash MMU and 64K pages.

Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5cc21030aa6c1..49660d86b7df2 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3076,10 +3076,10 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		_dst_pmd = pmd_mkuffd(_dst_pmd);
 	}
 
-	set_pmd_at(mm, dst_addr, dst_pmd, _dst_pmd);
-
 	src_pgtable = pgtable_trans_huge_withdraw(mm, src_pmd);
 	pgtable_trans_huge_deposit(mm, dst_pmd, src_pgtable);
+
+	set_pmd_at(mm, dst_addr, dst_pmd, _dst_pmd);
 unlock_ptls:
 	double_pt_unlock(src_ptl, dst_ptl);
 	/* unblock rmap walks */

-- 
2.56.1


