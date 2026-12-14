Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF3ED606A6BE
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIy1YhMR
Received: by kanga.kvack.org (Postfix)
	id B7C836B05C4; Mon, 14 Dec 2026 05:15:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B537C6B05C5; Mon, 14 Dec 2026 05:15:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F43E6B05C6; Mon, 14 Dec 2026 05:15:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7E8676B05C4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:15:00 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0B5CF1C444E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:00 +0000 (UTC)
X-FDA: 85542180360.05.CEAF289
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 43868180002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:58 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nIy1YhMR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243298;
	b=PPzc7zCP6JOtOi70Q3kNCBn9LSEqSsqWrAIvhtenqiPeFbKGRXqSGkvcEdI9RFD0FjPCzr
	dHWan/hbfiQ0fqSGGJL7MjFREQQIkf4f632fzHv6PqRzHKpvuTpdB3+25gJ1IySC0Bt6Eu
	1B/bBbzPx5QUOMemgQnvkkfj+uUoUgk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243298;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BTwlZeGeDFybi9U9PV6nArTTRM0koZBjgvgczfR8LeQ=;
	b=45MrfW7cR6J0Ijj681JILg6o9qZPylTjJsUy5M/0C3w2msJV5zPkhRI7qa/jbZNvGZlB52
	v2wmgbNLkc1MyasXKq+so3pHnMcWX3Zf/vYwQGp49Xc6WQuUSnrqSurK9qeENBTPzi6Uek
	NcWArvUW5QM7MjTlXwGQ8Ll4TYihWlc=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nIy1YhMR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F81E40FD4;
	Mon, 14 Dec 2026 10:14:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CE2D1F0156C;
	Mon, 14 Dec 2026 10:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243297;
	bh=BTwlZeGeDFybi9U9PV6nArTTRM0koZBjgvgczfR8LeQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nIy1YhMRQWDyZucVfnOiLnlIDE6/WJRVYjYub0tHiUN08t1WURVOiuLXnEjNwicnL
	 U2oRHaZLQYPdvsGsSUDkm/T82lkhw/K2t/XCueIkJ2gHdiaf9m8y1rk4+OStLo4JdD
	 VbAv9NlUW6Z6hLgvSOtYTxHLM3dryajaiCoinBBENEabXja2Ij6QYVKWVynENDT5BJ
	 gKwhfnqGDRJMxT00RRnWvv4FKqjraZvWNpq5aadcpGfMBCKZ2E3KKwWh3LtilzmMJ/
	 TcSZLwNMeZH/5XVtMoomh5gjHk/QWG9/KkXzX1lj436FQtgC+TVdqAcs1bU9WrcSt2
	 TIUgcF0XHqrJg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:15 +0000
Subject: [PATCH v2 07/13] MAINTAINERS: remove inactive KSM reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-7-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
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
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=748; i=ljs@kernel.org;
 h=from:subject:message-id; bh=DmgNyFPL9q/w7GaQfoQEMOltoHUuI7/7Bcinu09xLeQ=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzrIbW+WqfLMeSItyb3+/Jzd+2Y4r34799HLyfsk7
 S6Wz3Ga11HKwiDGxSArpsjy/Iv4/iCRsHmdF/zdYOawMoEMYeDiFICJfDRk+Gey5Vcm9xXJnR7C
 B115cq6vnrDmmGD7DRbn74eNHz678qmfkWGzffqyritC7bLHeB9+mOF4U62m1kt5h1T0+7vxElZ
 7p7ACAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: ktx8n6pcomjitfmyzi1b4xcdomrcgtqp
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 43868180002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797243298-167883
X-HE-Meta: U2FsdGVkX1/EEJ9B77W23jm9eQclQaxmuZNKqkWjI9r0gXX/ABtvEQ4XhROEBlYoXJxpCOXQgC8sM8oCaU1FpEx5PUjAtEGMMGoYM+RE1VeNy1L7PAGh//9vqM2SVw2u5TIoLjSLiUBqVFxNZIFfV+YCd/P0O3+3VYjFxQpaeKORA4HE50ynhr0HHqXRHNH8ygwLBAT6RY01BxQshPMCOpENbBKkvgmRlmO/0pEDdZWY76pG43W6HFCi+8M3rwjRGUjHsc8WQH5uCyTDlR1Qr/O4E8rzoEhAU6o/3OJq3FNLsCUHuWRPpG0f27fnSc40leNEapBxv7hIb5t+WbTisxyGCcKN9tYtA7clbsmGZsSkEkPwEnNco15to1HL+wOKWVgmLmvQUZrTN+ECoWg55pTsNQWhi4BU25F44RJqx0sRALuBdjtGshfFEZvuZktVQjyVTugZdQC7jCXVnx4I2ibWzOQ623efKLVtPX+TfijB4ZrT713t82yNns1SVhcXTjJuS6CbxAsBucYww3R0lzMjQQ4K44CYo+4Ec6GB4IMYlCesPbsP7Ob5TP+UhC2dvmwqy9jLV8hvDZLLyDqSdkwJEsWtO5/Fsq7FiPMUCjKcAL5CdTa+POUKdKq8L5XEvFa/DJb7o88vuvpixs80sTa69SuocwXRyPX7BD5X5Q4d7dxVlE33flMbnKyBzF4sTywjsjPFwrpbuyu6NqfRBl87+iIbZmX4DQMB6LGPJk4yVOcdXmkLxRU9pppaCzMnDkA72YgKWz5GccqVdFCcOz3FJilqLEMKwiopviNpYK1ZQ2NGxmLJycb81QgcTVts1+eEuquY8Qzwpc1HxM6CBLfdZ/7BeFUpTf7hFRZwx23dOyzpyaGsXefsF+yoQmuZ/cAugxoIPLTh2utraRMkzWLJE/gyrEqZ1rjn6kmbrbYINQgshinkwDQ66o/6EZGjYLXzo0p0XdZbRODhIR6
 RplduVcS
 4qz7clNqfHMnfKparRNbK5/LNOLbA70jGYhTo12XYNGk7f4dD3Ii1BvySRLFFkcYsAGxpeakS7AB0yIiMNdrCXr2389GinMxHXNmGI9YUEtSx2/XzILmurf1chHOxoh5aygErTczXFh8qXSxVmytqjtyVJkVJgYxRSeGnDeatuCZulJuYtCt9jo07G1Hsln+DYOox8O1Fcl1YP6csh0mwUEkZ5dlsXY6YuqxM/r547KLBeTlOKyb1/m5EBShQXegwWQd5350/27awwNd2AORwfKnDLOugD+QOhXXYJzQpcR+Z1syq0SBdVV7HQRANr5Kxhtc/OeNSAoqXxTwsJcLDVtUIGzRmBd/Eoo1yTpBfpNd8Q4N8LUEhoas0w5fhcIWm0kpAlNG0177vqDJMVuIQEovSIQCHpQlaXL1K9OXqU3e9pVSegDlHE302C/tGifm+pZC1Ehw4Y7DIQCmrv+PR+b+O7ETY3fKOqVXwCBHKiLG3D9Joo5JMGEGN64BWwYkEAUFP7ur0Rs3fp4oU74lD6JkInK/KX3hh+J+vdHfaQCJeiXHtgr1YT8ulg7UBWV8Y7m2s/0bulciPKdVRlBNcUXogbOFdVKwoIfG9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 118 series touched the KSM entry, drawing 483
replies.

Chengming Zhou - 1 reply.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index e7569cdce0e7..8da1cf9230b0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17576,7 +17576,6 @@ F:	tools/testing/selftests/mm/gup_longterm.c
 MEMORY MANAGEMENT - KSM (Kernel Samepage Merging)
 M:	David Hildenbrand <david@kernel.org>
 R:	Xu Xin <xu.xin@linux.dev>
-R:	Chengming Zhou <chengming.zhou@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next

-- 
2.56.1


