Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5055A606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv0RIzD4
Received: by kanga.kvack.org (Postfix)
	id 745526B0680; Tue,  1 Dec 2026 14:00:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71C8E6B0682; Tue,  1 Dec 2026 14:00:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65A186B0684; Tue,  1 Dec 2026 14:00:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3FE6D6B0680
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:00:33 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D077040FB5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:00:32 +0000 (UTC)
X-FDA: 85496330304.12.879457D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0181C4001D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:00:30 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mv0RIzD4;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151631;
	b=mvZLGENi+7GkdMT6FYi05EK0pNl7ykRr5obPd+T5RlbF5jwcfUgB6Ip2dbhgMYpvRCVnDT
	iayW4JZwUn940Z3gp6JdwKyH+nIUJAZaifmqE1alwuhnv6kPx9aVf5GbRf+Gk1KmxIz07s
	Og8uFcv6AQsmf/FvjLt+xpZoF4YgnRI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151631;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U8GIfih6rSFZ+2EwyvpnbKkgdQf4mV0SnR1MZPkcjnE=;
	b=SN/af6ugwVvotuxzgWXVjrltFqps2YAB1NgE2nq8cpfq7J61/4c7TVvdiZNMF2vVQ2t0aJ
	hF1DL7zngQ+FDBcbEotSX+qh/xyUnN7CzELEwo+wyvDxWjBh33hNGTdQT+BsO6YrFBn3Rt
	IV4RuU1vFONmPBGFRgF7NvOcUGfma1A=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mv0RIzD4;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83D23612A2;
	Tue,  1 Dec 2026 19:00:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B6B1F0092F;
	Tue,  1 Dec 2026 19:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151630;
	bh=U8GIfih6rSFZ+2EwyvpnbKkgdQf4mV0SnR1MZPkcjnE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mv0RIzD4GHMOdt4+VrmRPLxlvavo9nzgYMvNSGMTEU1cBwzc5mLTgiSNFBa8p+R5h
	 3BrbskUoIOqaBht1ilrw1JzG8BSW6KLbiw5HYM+eucBNWdr2k0k/KirPyWo4x5jwlF
	 PxnOopXuYFRBub56O5MLqjOpQqEx97047vSgfDrH5OzZI8TVXM1l+rbp4eBVNfeNft
	 ax2qYvmBIFr863cwdnvBhMGR9H+EpeDPyiTObU47wim0GLFSX+/BKjBMUq8pmnZoye
	 xwF8YJZIbrgM3syMdX4oLrI4HU2Xiz38JLcdeuy42F9kwzVEUo5FKV9ZX+xe/8vaZX
	 Io/XTPkN6cPPw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:57 +0000
Subject: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=940; i=ljs@kernel.org;
 h=from:subject:message-id; bh=e9g6aUU4SQSh+dcKPCqaZEe84eYsTY9DxNmDO1I6wYM=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf6cVVqQoOyQ1CO7xG3/5c06fddfy/Q+LZm852vjm
 rs2vM7mHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZjIaT6Gn4yld9/8PdX//f+R
 N1ETFhvpCevcuxh1NvXRun+lEw9N/7aAkWHdHBH2xVN4LS5v2JHokLlEqzy67K2iWJFhwYE9207
 cn8ENAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 0181C4001D
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: szygze7yunttpjgm7gd7iymr5ow16iye
X-HE-Tag: 1796151630-739034
X-HE-Meta: U2FsdGVkX1+j3FXb2dgeV+kiF2Hllt0kuo48ePhlopTiOxIpFhewJxItdETWpUOl6TmPM4ol6CLsxzCWMoIRQCA+32d8Q49YgPRj1U4/yQNArPHs6pb3Pg8MK6OnVoy/aWn+LhmTruxq5UDWghKrkI6FeAleqXkv1qpfq8w9Jia+M/lfZBhYdNXd1F/LrR6zv7yv4Xw6l25bvSDSJADFg83O1hYFpXi4o6fKWg/8jUehUNF587dyMB735XIrh4EEjTcg3soOO6xRqonO3uCPaWPrqaKGHNh7Xw+xDxKkqoitYXlZOts1c8p3WpUdCddH20mLAYmFd97HJ/+/ddKEZhx33zNhC2vS0lCzrcn+M38Z2cSbyxX00ArueNby1mP19/ggmq66wcUZ+xDC+mJ55pS2R83OwygV4lcKFAvyP5u54FBD7mMOlBSjl8PN3bTpTXSDpjYp+zPbYZOzVbarbYXyLa21rysheMAoWWCqXdnB15lkvVfofYNxMoO7LpJtbE8/jKC4aOWRucVfSJ+SEC0ETpv2Uf4a7nnOcfESb56C0NFoLi3kCDHiS9H7FafzT6aUy9vkh0jlBfw/55t/wrLKoEll8bwc2N6grs5FBPjevn7MEcCwV08xv5Ndm3ebcMR0/dedIt58Pzmr4OfXqwaE6S9tJQO/d9CsXPsrLM1p9y7uJSxJNT0qlqhy21+EQJPID1AeyFZOxcXLxmrDMMIUjlxQCDZnTtMHjnesdj0q7uaoLDNHGd2xbtE8ZAu9qeptUNxwXhaQFfqxUf4Viqz9OdgoV2lfXTOggjScme7P6bUq40Po7H9P4z1nQgf5nMWYPp3Z+3tnsETOJKB1Yxa0RPzIPisUM7NdrHm4q7/g3R8Mx/gMgVEXJx9oG/HQbTwz0a21I0EAcDZiAl6GCS9YWxP6Gu4RAxe7LMYQK+rEZXBRscq84s2vvIe9X0je4uPH+GlxxAXNquAqIGN
 ZomFgLJB
 uatOvyxaNNjHcAdh9NHDslrn0JPCeTFsrDoitmFVZZtefSBjcCtHFNhXjMZUG1yBoZhBQvhUIha6mvMF71WCKwaFdnW7yXytFBBhtxtawWDSAWmGh0EOGAysZpWtN4fbnREeV9azP+Kqutl3NZi58l+f9cNRlYPVShPE4SuRF1OrA6nGPksj6fLnKGXdAtsOFggUhopbJY6srbUbe/LQC5P6rqv2YHFJwwXjIakh+S4A4INCXvt9VqrfambV/s02DVAcwohYF+0/Pd4URCRbfDnvB1e8uSEzdGR4OUe/6FGYZLC9Bhh3ML9WVVneYKSFQIpAdeoaAWh45ywqkpH5adFIZI7opT8fqRs2nNA2JKdO1UE0fhzrYIF0COpAPHgregYi9g1cZ81r6ax4dck7y65d1msx1eh6K8pMC3Dwd6cCVl21V9jmeADmKS0MPL9lQwARpTWC8vRbZiENmeNhLA885SGR4T4t7yNtgY/Bc5hemMlgp8x76Rdh0SzuCc3J/7ZJW3x8aD14cVvBCt7aLu4eUomJ1Y5n2Pv5vC8PzKHLwyNHX4grGxoVWq5uddoe5zSY07ZxTUNsfyK9ZkfP/u4wN4Bn8Nm0Kfqo7n3aQTQ33OecClGuloZr48kJ65tpxZlEHmlkULd47cVu4DNujgCnELeYCEQTsfoQUZb8llJsGProxidE7u4eDFXfwXUx9SXSn9j2Yydd+QnALsUbCRcbfLPWhPAutx50nEAAq3ahAsfwY3xN02lOjxw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 282 series touched the migration entry, drawing
1,328 replies (182 series, 772 replies over the past 6 months).

Byungchul Park - no replies.
Joshua Hahn - 5 replies.
Matthew Brost - 23 replies, 3 over the past 6 months.

Remove all three as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index e5163bfcc858..64d95ecca4a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17644,9 +17644,6 @@ F:	mm/workingset.c
 MEMORY MANAGEMENT - MIGRATION
 M:	David Hildenbrand <david@kernel.org>
 R:	Zi Yan <ziy@nvidia.com>
-R:	Matthew Brost <matthew.brost@intel.com>
-R:	Joshua Hahn <joshua.hahnjy@gmail.com>
-R:	Byungchul Park <byungchul@sk.com>
 R:	Gregory Price <gourry@gourry.net>
 R:	Ying Huang <ying.huang@linux.alibaba.com>
 R:	Alistair Popple <apopple@nvidia.com>

-- 
2.56.1


