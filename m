Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0B5D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdI3cdZU
Received: by kanga.kvack.org (Postfix)
	id D15086B061C; Tue,  1 Dec 2026 14:02:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC4DE6B0622; Tue,  1 Dec 2026 14:02:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8D2B6B0637; Tue,  1 Dec 2026 14:02:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 92C6E6B061C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:02:08 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E9096140FAE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:02:07 +0000 (UTC)
X-FDA: 85496334294.12.82B5CD9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id E8ECA1A001C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:02:05 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UdI3cdZU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151726;
	b=EOOs6u1DzDTYOlgQtfy/SsAGoWd4ew0l6zKvzaqgLRqujHtzt7o1gPTzp83r0NE+OZBoSQ
	tKgGpQjQWFr9CqrEl6Fec+p32v/VQtSX8ZvVufs/3sbaHOmzy0z0fA7W70weX2Ot2yXsHA
	z66BT2x7x+8fFyzQDK7aGNcv1tWb7g4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151726;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nd1tt7t9gPdNPZwfO2yooVvbSQfOAXleMkkDRkYg9lM=;
	b=ukCERja0GggB+TLE7TQh4TnL1Y8MZ1DKgInJqXwQBvZQFcXPvdAVVVKMGq8gr/5/n3yo9K
	Iw193xUf543ejA/WttB0392QFtHWTwtl6caIZfkS/apfmuJ2Fy6qK1nvxigr2n0HZudSaA
	djyQGNB5a2ULR3SqCs9uzE1sfpvnuIA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UdI3cdZU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2317640BBA;
	Tue,  1 Dec 2026 19:02:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 585C41F0089C;
	Tue,  1 Dec 2026 19:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151725;
	bh=Nd1tt7t9gPdNPZwfO2yooVvbSQfOAXleMkkDRkYg9lM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UdI3cdZUmxzs1Bg/2NivAkC6pK2OF6VeO5BEYEUz9YNb59KCKdyZ5Mw8BVoFVjUhu
	 Sx5869EHFQq7lKjz74bBr7heRYXzh9y6Xqz28SbfLddjimTqHpiOSeAOSKtgwRlAWG
	 WkogtSnwDA8KyXIPRvvVMF0PTX871omMABCuNgxNTN1SfqI8GAgg/boqRPoLHiaRH2
	 Wp5RHOkAxizxWFjht0ccgHhz41OD1JfGP5H116KRz2hIHrDCGD45v/qnW+nIWtq0YF
	 R8YZwkW9LNTk6PKgRh6VKkDWgtBYgD00kBxr8UTKbHmrVmTB/WyywOHEe/KpasqiK8
	 069ATmbZuY9fA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:04 +0000
Subject: [PATCH 12/17] MAINTAINERS: remove inactive THP reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-12-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=924; i=ljs@kernel.org;
 h=from:subject:message-id; bh=41eotFnGb5VyzlW/mglTQjCqpYY4iUWPF/TUsa0mpF8=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5Gnbt7w/WIMq/T3Bh5A4aqduWYl/aJli/W1Fi2p
 CXXBSl2lLIwiHExyIopsjz/Ir4/SCRsXucFfzeYOaxMIEMYuDgFYCJp7xkZdre1Oh98+pRvX0GW
 dPthJee/tq/5jyVu+OBtVexXJMcUx/CLOfJ3wJL4zJ4f+ZxlJbmpCy+VVVtZCYScelf5g/3oRVl
 WAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Queue-Id: E8ECA1A001C
X-Stat-Signature: tjne8kceaw6o4nze151bc5774m8ezrif
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796151725-198875
X-HE-Meta: U2FsdGVkX1+0pkn5PTXP9VoYUqEiSc1Ue+mx/UB28ZlOyE2OleEPwpXdcV7Wt3Ib1mwaEbRm/oLXhD01bXoD96fNfKaFl0NJpH1TRa1ygeNSIv1KuaACqph/KMS7KuxbPNjHIih7uLTS37IYzSQCjwCzCtwpPAXeimB1k3qY2DVKwNNPBALA4h6zsn9eENdTbVChTjSNnpVwQ2v/UdU/DdwOMhoLftbxcjnh8Q3syd6Tn/+elZEatPVUHR1LS6Rpfqyz3QDFB4GYGTvKPMlahTXM8EsT1CB+6UNOcNkr9LT1gGxpl+1PjMiQJeJw7JpBzUXNSPVPXLSwVWtMLjQNkr8rWUTt6FLDXnmTZkin+yEFUaAxGabAtjPyPEENmSaSgDNAigATjebPiPbn5m7gs9C9sAGfhen62TSlRG9jUArTtUzcQ23eci/8rZK9tMYik1IkkXsj4GIAc4YlHLaUmBol+xP9WN/badDUx+LsWyadDCdO4no/8EPazZvJFFRYIuGDOvnrgsWVJt/oHuGxZ4bDUuaWFsBmoduSJXV/rEhye8CVKsQNbmrcPWgMdVqOJmFwrA0PrNrDr5OVawn29IlZkSd74gCYpC+SAG8bWZXwLgdAxIGdJCp++OGqo1i55rM8E4TErGDoQ+ZWFg/BwBEkakuS14wVGk3zT2hGB3sp8XTsEZugslUDqpZgRKe4HSAv+ko99gHIQaE1h6esIQ5XnXtyaozBAGUZSjY1ec8XQ+9NP7vliG83ntKAcM/rm61GTQgrIizGr4HOu5g7XaB/GDBKCisGXx4o60hBJ+mo+xk5JpKzOsxbYhV0UgVTN5BMgCFMIGJ66cLNPZb3XkHa9z+2nplqFD/i6bsaCFTkBgXZ8Z1ccWSEr77IWasTAvCKlR6ze77ilKW26DhWcl7vWHho5wTNJ/djz1zwmeKPENok4OJBSHupy41ONkw8jXapaSWjXG/M+2bXyhD
 xjfvCzo9
 mIQhbPeg0pdc6KfxLTNRFTaL5hDAWDSCmTJmxtgQQ8m3eV4n9VkB5sQJ6vYPBVF8zONkwcau41B296S2vCCi8gSQFTIjwHShDyKsPoadyra5gzSPp8T26zodljXDFlbHP8YRMKLaqibnYgjAM138sYQ8ykZTwKsVBsXxRQS0Uk7HchbQHmx/6t48+6jufsca/XnoU5XNr9LpH/YICdx0MBPyD9BxYBTtDm8maTgkxBlS+2sOvtsMWHtmohhk6JmJx/9r6SnQOc3vzMBpMZLeMo1nYtK39Z9/Mr3etZAR1maR78aAPEzvqKUSciuEYCPl9ODnLYertM2EpVqkItkfCjm//foVazsRxRFgMGqtWL4j+emadIxQsfC/FMR18eRZZI2RF2kWRyonB+7tsQACyCq7BnYmeYABM5ZURejkq1+20qHS45gpwZHgVOh3O20aN/VhJFO3IVYXhHwm1kwhxL4+8qnV1pcW58dkbNfIF9nyA6ND6gEafUM+GQjKkX3fXHoJs2QuSfcEecEaQ0xk4Ed5vmTi1X91U45fM/dDyr9SSNNH+BmYSs13+qQvHizAMWHDj887Ef2CNqghQHs15T6XIhbkCL1tlDlXj8nRvZcUfDsKlGSisXQPjHQAukNmOgjCyoHrCNu7yKVi8xLunVpehJwRby7SR6YwrHSrXqE9tVP5vFpe7fgEvGxF6hH2N8YQ/zOOrEb/XgBkS3P/ENmSdVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 624 series touched the THP entry, drawing 3,696
replies (389 series, 2,180 replies over the past 6 months).

Ryan Roberts - 7 replies.
Liam R. Howlett - 10 replies, 3 over the past 6 months.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6f41e4cfb8b5..c0419f751b9e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17891,9 +17891,7 @@ MEMORY MANAGEMENT - THP (TRANSPARENT HUGE PAGE)
 M:	David Hildenbrand <david@kernel.org>
 M:	Zi Yan <ziy@nvidia.com>
 R:	Baolin Wang <baolin.wang@linux.alibaba.com>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Nico Pache <nico.pache@linux.dev>
-R:	Ryan Roberts <ryan.roberts@arm.com>
 R:	Dev Jain <dev.jain@arm.com>
 R:	Barry Song <baohua@kernel.org>
 R:	Lance Yang <lance.yang@linux.dev>

-- 
2.56.1


