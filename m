Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B44CB606AC6D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkxDibMy
Received: by kanga.kvack.org (Postfix)
	id 03AD96B062B; Wed, 16 Dec 2026 15:05:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2DF16B062D; Wed, 16 Dec 2026 15:05:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF5556B062E; Wed, 16 Dec 2026 15:05:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BCFC06B062B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:05:41 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 41D4440E62
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:05:41 +0000 (UTC)
X-FDA: 85550926482.02.B51B11E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8ACEF1A0021
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:05:39 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IkxDibMy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451539;
	b=tqmR+9CJH76s3M2AimlJJblRqrdp8cNdJGZBu/A1dHngmgbWiMFWj/k9o1Zin0iyR4rzOg
	RNpG0Htdlj4ox8QRgp1bTFvYwVnFmJdVa/uC2T7FuVIb0guRoT45D4saZ8ACBGnUGgihsd
	NnQppVQUgwx/fNVmw7LSERP5Hg1XGBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451539;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eT8MK9gdFvt8uqQPwKMk9UU/YCjEXf/LXzjTy7tyKLA=;
	b=TiHYBcmVZ4splrU+6Cx/GlC5L73G8t2Zo8AzzmikayOWLfFLTSlEzfDSj9R/gss/7uYSnF
	pBfwmEruZ6lz1UMMIrNnDup3BnD00adXU3rc2Fz4wnhHtnji0pwj9dO6JSh0RcEBrBCFo9
	JKPw5T0VPe+zYyTNHrlfw0rvUC0UWkk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IkxDibMy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C50362ED6;
	Wed, 16 Dec 2026 20:05:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C601F01562;
	Wed, 16 Dec 2026 20:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451538;
	bh=eT8MK9gdFvt8uqQPwKMk9UU/YCjEXf/LXzjTy7tyKLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IkxDibMyGZJSa/elVS+5x4VkqkrFouQtaopBEL/a7P6ijgRSQGGZCuwNZwEI2O97w
	 SvKeX91NcGxYbGosvIkHaXRgm204aAYJ7o0vU4GPe30FMleW7p9I7xB+icsMdMbfad
	 IBE/0bFsHhm5u42QathRk4/f1FX5UWzRMhYOJMSFHWZeHOPwIUH+KZvZ2xW3NGisyQ
	 QLoPuaUGcSkDh3w2sqxgU9mPzEfMD4BM0YbGNTjsq7qmY44iz1Qg9o1bJDwrH3bYoi
	 j7ofrQ9G2d0ZglL0Y2YcT3rXmcOMpFtGMn0l6BZuNYlSeIzoktQfrAtx0srENa9gpF
	 mDL2drPX24yVA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:09 +0100
Subject: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2616; i=david@kernel.org;
 h=from:subject:message-id; bh=lw/UQteH2uZMKUPXh0E5Ncg2jNSo+va/Pob8fqVPaOA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tXble2/dGDBTqcqk/7Dhvfsrpgc+XXK1MCs/OzTb
 2tWqOQVdpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRT0wM/wwu8DVYnYgTL5mc
 9C+0bs6Sqte/Bd48eDdzx9uq8ikiv0UZ/nCYHJ6zg9/kfPwEmb1GicqiCmEb2g63H4pILeI7znF
 zOSsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: b3fk5fn5w3b3cqsw3uniu1oxyjccraai
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8ACEF1A0021
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451539-547991
X-HE-Meta: U2FsdGVkX1/9AblO2NXVtt+81mAKYQgupWRfmRCv//0QyJhJ5vj6vdBEmK+h3WH8ZW4y7571W2giqKGIZOzP4QcERJ/uwKMZlQlclEPV/aJdQWxfSmpHRmeR5REu/VDUimCiJ9JvktJMNDcKKNxRHRWbjmzqRcn5E10zUV+CW0gcvS4A8SeUzNN4YiJZ/uH5ix+vHebWNuR15NDWlSw7mSZ9qmA/zYFpKaDBAitli4F2nosx3hyvOgNsD6di+EAS1nNAcBGsIQZ1TLkcWUzRJFuktKK0QSdhVilMmfz27Nc7EDpO4dX2XGSYiXUwZNYLY/V/HFXkfGgFe6eU9dfRP0WOimQXrmjZYrZZPyxom4q/G9TshaxcQe9ZfezEiaC4uqFaNPMiqpw+xgwh8XVbogZYG0yIKthdLTO6ZwlL2MzgJ55GeogvZyDNxdD3Dx3G74++7Uv35qZUiq4tqMk9lONolGV0YZTq4Do55EZkZ21UXnVryCRgTohDlM1qylrKXY6WYKDqXVwDNIai3agBIS9z48+ypf8GG3ESuW9GfKLZRvS3MdfVjKdxsctzSfGFpKg/6zPfmHwZfghgqabsSkEeR06NN9LgA0aC+8Yl6N0Wl3ttxRs3/WQbY7XSV8fYe4lx0eKck2HLmWb+qnK6Rm2vJUuS6xcQlFTXAQzL+pmMMVk06Py4HhZyYrOiHxLgRFDSe1aN9r9TdmLdWpXxBt6sQ3ocs2R6u+Wij6UvSYJM/JYq0SpVmQhbQ5ATaNVwRdav0HFf456goUPDPRgG3Yye5xLBJrWRnwqjd/KwDBUPhjnNwtmlTnn5J/m1KvEFcSgbWRC0Z0VyflC21MXSl16nDIUYQA8ADqTPPo4MTBGng1nb/NsZZZI89YTlksPmlMo9om5hV/Ek+v6OOFbCXM6unCU4wYRMc5JMj3m7tTC+btfyX9LCMVgd4hLG+vY0s8uPDIvVP8WE9B3B+f5
 TUI1gzir
 pqVK/JvG4M37xl7IfnQOH9+r6HnjR6DK+sWMSGFMFKi9uvlOke3CBxOJ6kVV1WstABt6MDErvP7gkU0oVzP1VVKZUmLMuBORYC5tk/BqfWd4acXiNoyFzoAKCRTpZ6xnZudXQVvjvLvtXLbnUAA9uNJLLDk2TrGlhQNX8n1lsg+Ye3SqekV8CCoaQxqBNWwavSzTugWJUAPQfxpT0rPDoJa4mTLO8A22xvWmC8uJhXBbqZdDDut6qK3ffT1Swvzn5QF3RAGijwK+BgJxLT0lson8BK9/IVuLnfLQABwt4ltMu/rJMLtZn0g9y/HYgyDvxtDZRGuMv6OECP2+c796t7gvPgRkI6IU8cDTMEqw08bPa0mlIZf2gSBcc+6EWmG17ah8+dkpAe+KQCaE93r9uUqq0eMvXLiLE/NmcR4YUnP69j0HAdODGyQhEl8vlsRpt1FlSdtuZO4swHf2+SWJJ6P9TWVpRpNRLLR8Ca2u1dUGtDtZ8soBmvHam45h97ughugdYrrZVUVyuUzjR0bruH+2rh6MqpTkJnlhp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With merge_across_nodes disabled, stable_tree_search() inserts the stable
node of a KSM folio that was migrated to another NUMA node into the
stable tree of the new node.

If it finds an identical KSM folio and the migrated folio is mapped at
most once, it returns that KSM folio, so the caller will try merging
the migrated folio into it.

However, that never worked as intended: try_to_merge_one_page() always
fails for a KSM folio, because it has no anon_vma. While that wouldn't
be the end of the world, cmp_and_merge_page() already removed the rmap_item
from our stable node.

Consequently, the folio stays mapped without the stable node tracking
it, so rmap walks no longer find the mapping; it can no longer get
reclaimed, migrated, ... Further, the KSM statistics will be imprecise.

Reproduce in a VM with two NUMA nodes: merge two identical folios on node
0 and two on node 1, zap one of the mappings on node 1 and migrate the
remaining folio (mapcount == 1) from node 1 to node 0. After ksmd scanned
it, pages_shared drops from 2 to 1 and migrating the folio back to node 1
fails.

Let's fix it by always adding the stable node of a migrated KSM folio to
the chain, like we already do if it is mapped more than once.

This has low urgency, but let's CC stable.

Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/ksm.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index 251aa801483d2..58490a1a0e5e3 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -1975,18 +1975,13 @@ static struct folio *stable_tree_search(struct page *page)
 			new = &parent->rb_right;
 		else {
 			if (page_node) {
-				VM_BUG_ON(page_node->head != &migrate_nodes);
+				VM_WARN_ON_ONCE(page_node->head != &migrate_nodes);
 				/*
-				 * If the mapcount of our migrated KSM folio is
-				 * at most 1, we can merge it with another
-				 * KSM folio where we know that we have space
-				 * for one more mapping without exceeding the
-				 * ksm_max_page_sharing limit: see
-				 * chain_prune(). This way, we can avoid adding
-				 * this stable node to the chain.
+				 * We cannot merge a migrated KSM folio into
+				 * another KSM folio, so add its stable node to
+				 * the chain.
 				 */
-				if (folio_mapcount(folio) > 1)
-					goto chain_append;
+				goto chain_append;
 			}
 
 			if (!is_page_sharing_candidate(stable_node_dup)) {

-- 
2.56.1


