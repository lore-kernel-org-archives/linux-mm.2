Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C348606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YT+vwW3q
Received: by kanga.kvack.org (Postfix)
	id 770C86B0644; Tue,  1 Dec 2026 14:02:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 721C06B064C; Tue,  1 Dec 2026 14:02:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E9016B064D; Tue,  1 Dec 2026 14:02:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F295F6B0644
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:02:48 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 92DB91A092E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:02:48 +0000 (UTC)
X-FDA: 85496336016.14.A8B5C6F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id CE56C100009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:02:46 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YT+vwW3q;
	spf=pass (imf05.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151766;
	b=hn61X2M5W4MMgajszhb1epKGFU07eYbl5t3Q+YSMdgKGdhwYAREe3SThcNecPanwi8SFNq
	abuegu6MWo4kypCcjtrDkFikVZDmMacif5yJkWmgGstp5PwJVj85wKvD3y6J7L9axw9i+E
	DY3SIiTw2ulV2xU2xyo4mXUl+zmpIP0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lR40CeyAlwYSE4KsFHjcRFZqLsxV/+sPZkIbDVzicyQ=;
	b=bQv+OP1sV9pEQCcXRhumWYQKfXClEwL0B1I5ML5/5UqO28kI0LkCFuk5Scq+LGL21led8q
	uEqJM+EJIbd5+y4V0pgqMT9eVlCD3V/unnlZbl3JhDxD+kDONBdD9j6NOd9EZe+xiPoi/J
	y282yXVng9kE4hv90+Ml6wmRrltYqyg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YT+vwW3q;
	spf=pass (imf05.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 64BEB62395;
	Tue,  1 Dec 2026 19:02:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44EB91F00932;
	Tue,  1 Dec 2026 19:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151765;
	bh=lR40CeyAlwYSE4KsFHjcRFZqLsxV/+sPZkIbDVzicyQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YT+vwW3qpaH6trFbxq9TwKWfZyHCZJLqz3ddiiqUdHm/KFLgMFoEpECf4Tw5zb+xI
	 CoKopvGNqd0ZEZYgxnm7J69Ndn15ohPyT34MtWikjBUbfi9TNS+EXHrGtFlhpL4nKu
	 7SWSDo1WTO8Js/r3pr/GNBaj1szp8/9FEw0LzxHtWwiW0mhjkwV3uerZAyDZ2X2FwS
	 XkmYY/OxvBhc28NXx5yMZLDZR4MhIOVbqLSkT1rK9Q3+ne3jGlZVIn5ge4i4AfL7j2
	 x8nRtoqEIgoTvoCSEriRPJMFP11demUZPRQt8TpO7Cz8YyP8y8Hfvbtguwg2V9PRLU
	 bSj5t729AbcSA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:07 +0000
Subject: [PATCH 15/17] MAINTAINERS: remove inactive mm core reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-15-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=749; i=ljs@kernel.org;
 h=from:subject:message-id; bh=PPLLJWsZvkf8SFV/hgMsTWVvlUXwYKgf1hSfqkhtc2Q=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf7ZrK8WnCpwI1nN646dNaff4W1zLrgI1U66JpmRO
 +H/h6a4jlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEyk4T0jwwwuzSPFz5/U+SR8
 ndxQOlE8XvPza87b3OuTety+Lk/x1mX4n61/y8A8onS/4cNTNaZmegYbjgosS/5xWPytjt5NuaW
 /OAE=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: CE56C100009
X-Rspam-User:
X-Stat-Signature: bwh7w5rdfk7h6gp39iy8u1js356zg7ue
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796151766-461549
X-HE-Meta: U2FsdGVkX1+JSLSedLRmuPf/aSws0QdNX2+5LHil1m7Fw8nijwajoKaUdx//7jtIFqU87Gy3VJkE77Sl9n7n9yz/iNkVcOV83kycETaZ0R3wKa2PBofKkC5hh0gEwovp8yL2+pUybRKWt9Cr+CoMub6deEPYulDDag8LZxbd5yMjY6OcgHzVoLsSexIxjGLfFq505yG/rhdj7I2HWfxbRrQOlhhQy5ZMDPaDAV4By7G641fJlULoqtthVUBdCdfYZkVg7WJVDZZK5l/DHtdM6FYrNozNzj1K0gfjMwPjvd5XLhp6TpRKVJVlp1upLftX0NZ9qu4TOpwn6LsaxYUTYTZMnHABsvQf+2X0vZ0kkF6eYrL5qdF37IbdvQ+ikO1uFbubtjrruWmz2dhXT6xqZvG7f/kE6cXlE6oXrzP7qLPFpQedZoC/bZVPhDjJVwb7yOFwYgZ059svcBMBvHDW8RfcZiEWOvXLzDR8Sy/mC5PrQwF+xtRzyzyp2uvstakgsTgMQjqI6LEn8UozWJJwYD/HSgaCBKXaXZ5a4CmYWWtM2EfDvA0oFeXU3zVtUejha4ScI0UKjB6Jl5MuFonS4MtSEPMWhS5uJiBw3wNpChWb9sY1/+f5jkXisGV6/L6yMC7HT9FYXZSrY42umo4B9M5aCmIsQvkAmOodoja7TWE2E/+vAQPXjgj/0DwwrMX9LYH6eNwq37bvzM7V+ltZwIZz4/q5DdBLnLjDAz7r4B4j6CRuh/HKGeRS3EkzZtaAiZHwE+yKaTutZLQAirQN2YIxw8UyLGrsE6t3s0Av+47rJCEKXCzwFyYmMfF8732pCsTP3YYkINa+W2iM+GNoyJxTZx/qDZXt871oFATIhjwm53fMIMJlAGjezaGcPZweadsCaHTrgPK5MO3cXyML++R1uC1yhEKYSBQ3f8IG90hRrgHGtoNQkFXs2PRacsmeyb1vhIDQy8gtXuEz6/R
 2bcQevI8
 vblb2N2CvMNGezbNm+8+HAT5j8+pZ4rBae2Fpdev0tIb9YQLWIa0MoW1AWXf5FNjQ6J8XpNu7+CcEBBi5hlyI/ReEeXRnlCGnB8u5Zw33BjqCzNro+SEPzAHnqK3zJGPRMT7mOHQk53EKzcj9Y8wOLyalgW8b1cxjAEjJmNR7JiIv3p3pvdMqs/vIs+ofOaY9DtrkUfaDzZb8OIh+TY+n3gpbv/N8nAlfNLakLfmxsxx84ZmEZcgnRnZi071w/aD6iBIKwD95kXoWlXpGfWeYu2x2MMINd0XKrvdv62Y31NRBrWBkv+0lZnMTt9yyw0JBgqxodBpfAA3g1+OwT5ebEd/74DebIOnaq4mcKHa+6oMujxYgFGiJxAcZFRT5t9xjf0Odx0Tgz5gFa3GcJCdNlRdgSbz/3OgBFr/EGNSpRjsKNzPV5znLeCK+vx8AANc1hO5/r1gnKcREyTlZb+nw/D3Mddb+2PhnU2kJos8WOCScegEq3vzNHQq5GW01yjYoUayO9xlty0vJ1O56dGLNKISjZkFhJqcyj0ZkWpyKOA3GK/ZmkUcZAncK71oB35oM5QrFTzKyhh8WQOXDQ7lvvnchNbOTLnnYKNxpUhNcEVNK/tUwLMxEb0ZXJ6PpilFw8YhhiSQIpdl3vT32ql8uuIaJJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 1,636 series touched the mm core entry, drawing
7,115 replies (974 series, 4,149 replies over the past 6 months).

Liam R. Howlett - 39 replies, 12 over the past 6 months.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index b96f7e069603..f0f7b723edc3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17494,7 +17494,6 @@ F:	mm/balloon.c
 
 MEMORY MANAGEMENT - CORE
 M:	David Hildenbrand <david@kernel.org>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Vlastimil Babka <vbabka@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Michal Hocko <mhocko@suse.com>

-- 
2.56.1


