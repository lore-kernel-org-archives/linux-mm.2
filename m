Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B9C4606AC5A
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW12GtwD
Received: by kanga.kvack.org (Postfix)
	id D5AA86B062A; Wed, 16 Dec 2026 15:05:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE2EB6B062B; Wed, 16 Dec 2026 15:05:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF8FF6B062C; Wed, 16 Dec 2026 15:05:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A009C6B062A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:05:26 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1EB94C08D7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:05:26 +0000 (UTC)
X-FDA: 85550925852.25.69F189F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 635174000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:05:24 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cW12GtwD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451524;
	b=jzLChyazl8y41iRUaHcXvWZaKM9oZxFOb68vz18UlexieE2HcvF3lVqITgqZsmsGGyuUb7
	LQSokkNFdrgwE+sFP8Li/v0IzY+a3eE1uqts9jJwgQyniozCjM6WezYV1H6oIPxYKB2WQX
	rCO5mPR2HXmQbhHw1TE3sdy+16vVqBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451524;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rEkhJLHRjm/peNaQPA6kENCPd78CVCV1pSboTWnijao=;
	b=Ns16735kUaLFgKG1K5HqAgD6IReFG3lpI8aNSNNx6ibfki3SDuyj/IUpx9uAZCY7GWyQ51
	7uem0nk6Z03cXIh5QN8QoZIe/SRW1DKpwDB6BvZPq2JE8o+9mQH6ppdKtuzLM8MZuFFWH0
	JCwjK3RIX36kmKPRiGkIWdAY13TbxNQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cW12GtwD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D9888620AA;
	Wed, 16 Dec 2026 20:05:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584031F00936;
	Wed, 16 Dec 2026 20:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451523;
	bh=rEkhJLHRjm/peNaQPA6kENCPd78CVCV1pSboTWnijao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cW12GtwDawUKvjwoW9CeUWqPnzd5rf46Ca7mk0EPjPoYCnB7qZuQwsLBDuSftAbUs
	 1uCrgLcXVvEC4GMmwzvds17dBdNBdaZqElwPdjIGZv5vc0b2yywyGZ/mBz/2BVLfij
	 mwf2drIowyRNUHHITu8nm+rvXQ2t2eIWzyJvtBOAe0qBmZGt/rmxbICx220mjw9X2B
	 6T070Chnz7ecZ9JnmjCqibyc6YDpQRIueNfpQwqi+A1SlgliiotQn0swCekTB2hv0Y
	 trC4FnnwhCRBf/XgTyMkS4cN2WS19rONtCt5HWWqvd1VoFKJEHrcd7IT0qGqAmgvJO
	 QGACSW+pcl/Iw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:08 +0100
Subject: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1312; i=david@kernel.org;
 h=from:subject:message-id; bh=whWbEvDdEXlzspfbOdlTXYdZZJas8aEQ3W2OQskx5ZM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tVz7Hvewhom3F5SN/P87NYs9/IJvwqvBedmZl8MC
 hb+0G/dUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwETiPzAyfPuWY2KX6CGzrkRd
 8qv4+sn/nPee+b/ipej9DqaWXz9KlBn+aT1Yvzs52P35nOkCpwR+/LQumSL2qPGSzoxfu/2Nbbm
 WsAAA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: ejscesfw3t74syzm5rgt7i7nrg53se5r
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 635174000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451524-25049
X-HE-Meta: U2FsdGVkX18+rTsIX5BtJS1gKJsBSDZkuu+/Ywqztcpoqib3x0asN9/obczerN97blDPLeFudWmPX0kkvnwNDGtidrt2Ynhmk+teVvG/q4inTHK5ip37RnJhy95zVaOSTrYa3/OWjz05gzadspt/fXsdTooEXguLjDU0C7oqAPoH1uR3lP/QCrUJ+IyjsUo4uj/5RgRbYO03dzGXUW4pzDmA6TAaKYPjz6wxqlIEWoxsIAfjCfzYEnOLqm2t6NPOEq1Tb5bowFH+LIja+CdznO0zekRyYeYV1Gs/z0Am4HxZxjuMdDxEFsSPTFQ/M9RVwOT/8NrH0RJ+aeCeHUPwseHu9bGFyXOX1CqjsunyioUi+VbnxAR7cxexXIVpaCfjRLAbccIaMYTIGkKOJeIp3z8UJqCUmE6zdPHADK8X3+uhwMi3d0G4/Vs0OuyfxZW7Wsj84+IkLPOBIbrVMSTjMqoxhjU787K/mX+K2FcjQCWxgvNFEpnUn1SvWYaj+EWRxPdJtDypIcQnhuHvJ3wkKFEtHUcOM/Lz/DnubUifriky6RVy+hF+jsQKP1lgSEH9NM5YspwyMHGjYkQ+IGdDDX3U2TzvnI/UTnqtogrGxhd6SFdEF5CbzzOqaTMQ7xzDPWjuWVFT7Qy6wPRRE2sPUe4mFzkJkOJAio9JqnZFVfaVwSluWwzWLZpIButiu0JuKmd4ViVIo+M9zXfT27dMxLNjDfbFnnb1616SZUO2qKFZYYVsRvpoqVGNRf7KI+N1ODpYta7YaxvohkbaIky9LNHxr/P5Lh2Mioa0qeC8pxNd+hKGnTxnWqZwLk00lBtlJc6h2vmz1fpRnmtXMuuavxS19OhPuqx9aXtD8Yti9rvAth1/XtVDKKRh118ybAqxlRwp3BF0+5L8ExnsPUGs030yhNyvGT/kaavQkLoks+J1qKb40pF1TMsgorca1rnEVneJF8oxr1vJPRyJ+BQ
 +KCNeRKY
 ilZx6LR+RAUmIfilhfhkwSQUNFCNLdapUwdmVfH4Xgtz4B58T62gQAhL9Jc5i8mSESknFPf1zzgZcnRFW8tXoYxkwwXXKPc7j1nkb2JNo2Wy42IQnTwvDuJZzw+NCLnBlWAivXJ9O3AIaoOz1Go44p104n0kRFgmhLTVQP64dwCI+a6HuaOMENK3KCzXtl7FlTU8PGyDx1Yv9L6Dz0R/aDxsyTxYLf+Lmi5uvMI5Tx2jkyO2tBuDhohZ0KdVNPHqeozZNhqXQUuyjtBXJf3LKmyNE5WC3sQ/nvIsR4hgbMR7K+xUlmDhY25/DFmj3xcutU4XCXHGw0rHb+hQCPxAgSNgcQRt4LAuVQpu/aEZUPD32xLJ8MPefAyaN1JTOC5F9LGdG/lEH1nZPn7YBPuVM2pEZwoJaEklo60J+LVL+0TgObn9q3Oak8yfkrqwmPEpVKF6ODV1tyx02/boAqxiXVwhod8ex1T0DTwJdlbzJyBn6wsSo7c6w/Y/+wKg5E9m0R1jBIi2QDKOknh6bBEj2Hs0UEpnbQgDk7tZthUzdCykFPcjjQC1tQSkWD5f7eFfwhNnBD2+UVuEcF+a0740FPpA2qBOYbEprCgCp8ggq8nmRZxpYjOE+FDjq7A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

move_zeropage_pte() installs a new zero page PTE at the destination. If
KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
zero page counters never get decremented.

UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
move KSM-placed zero pages as well.

This has very low urgency, as only statistics are affected. No need to
CC stable.

Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/userfaultfd.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 4bcf18a2188b5..8f95f866311b1 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -19,6 +19,7 @@
 #include <linux/userfaultfd_k.h>
 #include <linux/mmu_notifier.h>
 #include <linux/hugetlb.h>
+#include <linux/ksm.h>
 #include <linux/list.h>
 #include <linux/sched/mm.h>
 #include <linux/mm_inline.h>
@@ -1455,6 +1456,10 @@ static int move_zeropage_pte(struct mm_struct *mm,
 		double_pt_unlock(dst_ptl, src_ptl);
 		return -EFAULT;
 	}
+	if (is_ksm_zero_pte(orig_src_pte)) {
+		double_pt_unlock(dst_ptl, src_ptl);
+		return -EBUSY;
+	}
 
 	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
 					 dst_vma->vm_page_prot));

-- 
2.56.1


