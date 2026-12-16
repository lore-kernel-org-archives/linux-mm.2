Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A8FE606A686
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5kN0PH6
Received: by kanga.kvack.org (Postfix)
	id 78A5A6B05FC; Wed, 16 Dec 2026 15:04:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73AF86B05FD; Wed, 16 Dec 2026 15:04:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 602C66B05FE; Wed, 16 Dec 2026 15:04:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 24CDF6B05FC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:02 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id ACD6080B52
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:01 +0000 (UTC)
X-FDA: 85550922282.12.4263C8A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id E5BDBC0002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:59 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a5kN0PH6;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451440;
	b=T8Y9uWPW0b9tfXVteSn94qo8TXyuQHT7Tz3btd3B0NbZwPxcrCSDXUvbdSl7TFJmJ9fJ7V
	Kall3xXMYYQI64/PZR8HgvUYZbRgD9CAWIwl4z6bBFJgZx8ntFknQLBGS9mIxnSzb6e1vf
	vngNsMw7uySDkWP29GnD3TiILCHEPGU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451440;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z5O6U+ujkWlj64cqx4U8hnHfjaJ4M2AGKSTnJBFx3Xk=;
	b=GGORWp3CsdZAHQB56VkeWAMIOUqwxeUXrTxtaJ+7BXvEPe7wsMbcv+P9vOVJuqWX+HI/vf
	CTjcEhAHY3yL1F1GBjuYF2YwledM+Oye6TMLl6zhOlZxhh3pW+EkmsV5Vsj91yRDTVRhQJ
	8vVM9GQ3d5PRRxoRj71NnYNKTh+hZX8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a5kN0PH6;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E9F4862C8E;
	Wed, 16 Dec 2026 20:03:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A7E1F0156A;
	Wed, 16 Dec 2026 20:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451438;
	bh=z5O6U+ujkWlj64cqx4U8hnHfjaJ4M2AGKSTnJBFx3Xk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a5kN0PH6sEJ36iMD92bBBktcue6aGiXuywcbhz8bZxQoCv6MWv0XJtS4J4G65OD8z
	 qZWBKc0Ivb8K3z+O9ouAx6dKinVPLW4UpYgY0fXcfhpJPLeJQ0V8JH3/latRJoRcZJ
	 btY+zr2I3umQ8urALpZpk4a+R2nCkQrVFFfg2cgBewnsOaGq9sY9XAr+6yrHOO03QM
	 JE4P/MauzLnQCGRwcht7q6s97PewkFnVWL7D8d+DylMSeAzq+yOi+J+zlrYXZEI8xn
	 rGwCGCQluxRenDWpzrlBlo8NIgoQrxj9Yn7mbSDzuJ9pdH3kR4s1KMcxlCaAS14JYu
	 wFTdgNf0xAOrg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:02 +0100
Subject: [PATCH 02/28] mm/migrate_device: split PMD migration entries of
 all processes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3886; i=david@kernel.org;
 h=from:subject:message-id; bh=k7D89dhoHXHU+YOaytIAfzr6uNXfbeIQ6vgPWPfo9Us=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tUXPxOvOCMcsUxBessFkbnNC3aZF2RJ/ZgTu+Lne
 fWZ25ff6ihlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAi8+MZ/soXtARm175+WSP8
 +H1A6O7/O9ZIHD/kLnQ+yFc21CX++wpGhudCbt/v/cpXbxEKDZM4cYjRqul7s4bN1blmzkxHOK/
 3MgEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E5BDBC0002
X-Rspam-User:
X-Stat-Signature: y7iqw9bohbc8e3r11rggsb69bsd37b3n
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797451439-307652
X-HE-Meta: U2FsdGVkX193eZAvo4p3l5e+EzIGQSuZ1uYdYtjzQ6CZi0jZkSAM0sPg/ejYPXXSSVyUSsjVoAcI8SUnlCBegyAs4SFnk2m8JbzG85EN+9IbKfX0JfB5xEksKSzn388E4AvcfNOBMzUCDaBCXTrrXqkEB1tKOkeLBFDaI/R4HPBaBZWZN35ffhyF2K+1bKxUtTk7/PgGOSQbPL3fa+1//wdkVOvhmbTODazKiNuGpQhJjqCDIhIjKlsLSpspzO5NRoOBR6MzqZI/T/eQZTyvfE7amD8CORUNFJgEdkPzg95iRNztcX7s+trobe8EnxbDvtzKhiubpYEHZcVcBV4QuTpOPN6osBPEaUUl9C/ey+U5/cLEBpHxqbqEWxEVMi9VnlHpVLAKcSb1AX1GCM1HGMvNJHpsXAbo4pNn+RYiFSFHN6TaENVD88UloVUPBxzj8dgAHMLsJDJN2gUAbg1cmf0HuYP/AWYGPkJz/UQdCZo2oRIQDrf0EyLczM123irHyXQb5qsDqgQ2IVeOW0z5O6SzR+w+vb6OC8wLEfh8G6bQQWVFM4wDZy8Ko1m0u6aq5eFvmGJfCq1Uf06prsh5xBfBTzFwCZ6Za0/rso1pxG7Y2gLE1TE+i59LQFIZgClKUAtV+TZnVNqwaqCsmJGSMy54EFyT1CESHPWO0TE2/DBizQ/YnJ5EZDrjL3xvBom8A5tcr5ao6i29zdL3870TIp/fdzTaD5ubGLV4l0Xf9fMYzR56+DbE/qiHc0U3d6sTm3IunzKxHHxkn8XAPl8CCgGYFmHRweeJIb1BL+2BfPAY9bbj7L5eAcKoNPuKnbmKN9Q5bNABSC2B0mJcBjTXTO8PLK5vZy9OvrSA8j8lPbN10hqjLPm1mCt2MPdpapPKudc4r0WQtaMHiB1ykPutUyOr1dPoNd5eAwC9wjMwwkKharh+DjJHYU+cZ3/gAyazyFtQ+ILCmrQNvB6OiDo
 Rg0gCqZc
 QUBofgPoaqi+9fQIuft1N3+B7eXn8V0S2Dbi/revwFxJ/hDIi2oNHgO3A/w9AXk8Kx34pRoLTxjvy7uOaiI1cigFukNQmI6Ikpev/ZCYbNYcJDtK1wrr3Ug9tv3vYYjxh3tAeP8f91P1LnsnuA6h2r0eLzZMvUwTWnqVvrKYyS5cQgePVIOAL9TkBWeksrORCA4iQ4FrOf0XsgPwSnHfCXgD6yoxWALvScP99vUD6q5YbgYOCIS3HWUUFz3bRCKXDiKF1ulMcVerxsBjxWVvwSblkuPYbaafyZPjnOgQE6v8gFyvEx+382SO4k4yhgtgIazaFGR/nJsnfaIBElGDGiWGs+2pq4ZHIreLBANInbBRh1QAGZ68F3zwGGYvC0lj5OsiKWplGMdnpd92MEjHSGPAeZBzp5Wdcm+1hWAr0KaZ1FFWLb9tBcvmJ0b8DQ2twO/S3aesG17Mus8Ya3V+G/PuF0M7eWJNjY9yAB9t0pHiOR2GLJdabtJ3AcqKsN0ofE4j/VdJjKbt4mf7TIGU2Tg8jkOE2WsZu5TbFk4hy26NVQxZEydxKBzyH+7N7xTGv4qIk5LnDlTQd+Duw2NwnsjgI0A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ordinary folio migration allocates the destination before unmapping
the folio, which installs migration entries. If it fails allocating a THP,
it splits the source folio while it is still mapped, and only afterwards
unmaps the source folio.

Device migration, however, installs the migration entries first, and
the driver allocates the destination pages afterwards. If the driver
falls back to small folios, migrate_vma_split_unmapped_folio() splits the
folio and the single PMD, but leaves PMD migration entries in other
mappings in place.

If the THP is shared with other processes, for example, after fork(),
remove_migration_ptes() then finds PMD migration entries with a folio
that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
remove_migration_pte(), and installing a PMD that maps a small folio.

Let's fix it by splitting the PMD migration entries of all processes
through an rmap walk.

Reproduced with test_hmm by migrating a THP shared with a child process to
device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:

  kernel BUG at mm/migrate.c:377!

This has medium urgency, as it requires migrating a THP shared with a
child to device memory and failing to allocate a destination THP.

Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index d59413d92b089..c7c7752657298 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -964,16 +964,33 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 	return 0;
 }
 
+static bool migrate_vma_split_pmd_one(struct folio *folio,
+		struct vm_area_struct *vma, unsigned long addr, void *arg)
+{
+	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, addr,
+			      PVMW_SYNC | PVMW_MIGRATION);
+
+	if (page_vma_mapped_walk(&pvmw)) {
+		if (!pvmw.pte)
+			split_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, false);
+		page_vma_mapped_walk_done(&pvmw);
+	}
+	return true;
+}
+
 static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
-					    unsigned long idx, unsigned long addr,
-					    struct folio *folio)
+		unsigned long idx, struct folio *folio)
 {
+	struct rmap_walk_control rwc = {
+		.rmap_one = migrate_vma_split_pmd_one,
+	};
 	unsigned long i;
 	unsigned long pfn;
 	unsigned long flags;
 	int ret = 0;
 
-	split_huge_pmd_address(migrate->vma, addr, false);
+	/* Process all PMD migration entries installed by try_to_migrate(). */
+	rmap_walk(folio, &rwc);
 	ret = folio_split_unmapped(folio, 0);
 	if (ret)
 		return ret;
@@ -995,8 +1012,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 }
 
 static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
-					    unsigned long idx, unsigned long addr,
-					    struct folio *folio)
+		unsigned long idx, struct folio *folio)
 {
 	return 0;
 }
@@ -1166,7 +1182,6 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 	struct mmu_notifier_range range;
 	unsigned long i, j;
 	bool notified = false;
-	unsigned long addr;
 
 	for (i = 0; i < npages; ) {
 		struct page *newpage = migrate_pfn_to_page(dst_pfns[i]);
@@ -1240,8 +1255,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 					goto next;
 				}
 				nr = 1 << folio_order(folio);
-				addr = migrate->start + i * PAGE_SIZE;
-				if (migrate_vma_split_unmapped_folio(migrate, i, addr, folio)) {
+				if (migrate_vma_split_unmapped_folio(migrate, i, folio)) {
 					src_pfns[i] &= ~(MIGRATE_PFN_MIGRATE |
 							 MIGRATE_PFN_COMPOUND);
 					goto next;

-- 
2.56.1


