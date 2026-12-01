Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95EAE606A330
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMPgJdux
Received: by kanga.kvack.org (Postfix)
	id AA10E6B05B5; Tue,  1 Dec 2026 14:01:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A523C6B05D9; Tue,  1 Dec 2026 14:01:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9406A6B0628; Tue,  1 Dec 2026 14:01:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6F7AF6B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:01:14 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0ABDA1A0666
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:14 +0000 (UTC)
X-FDA: 85496332068.14.8B02677
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 21FB440016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:11 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lMPgJdux;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151672;
	b=gxxz1Eh6bi7MPtRfwqX/tKaKZqMhKb+OXc1WjW1L90oWKflCU3uB4SRiLvn5HjwmHDXf+t
	li6WZLVJOnf2+BBtiYzel8XwygcuVoSxaSpT2n0efWVHmAmfaHo5uqAVHJsaq/vtJCU3LW
	VZ+jiaxb8LNYHX7Xy/DGnt0GBTBK2QM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gG8uNZeW/W29JvHO9dBlMQdt09cuxeFDupNPgB7U4qE=;
	b=cf6UMpDgROfEUlnlS95XLoTkcacu0yyXpBa1NyQKugnWwsGcmpse4KqYusy4cZMy37okcN
	JYglw+5wmo9ZFyQvHPwSsZRTdOaGP1xV/mIThA27035me//MD1Cash+KJDyjE0iY9QIizZ
	KMwAIXCmGwBXJOxOgUU6g+1SjbwgPow=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lMPgJdux;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7E48A61D8C;
	Tue,  1 Dec 2026 19:01:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150231F0089A;
	Tue,  1 Dec 2026 19:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151670;
	bh=gG8uNZeW/W29JvHO9dBlMQdt09cuxeFDupNPgB7U4qE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lMPgJduxwvahmRvEA2mBKavdfs9Vv7fxrYoaXT+vJY5dR8HsdDe41h5fnrufLRCJk
	 AtMt/9bAf4yQrUN4ZWIU3oSlajekqC8S4mr3Wk845MJiJ0gOrK0EYNNV3/FLH+0PHH
	 kqemaqDzLXY152iTNhWS84UDgs66ioGz7lZINU9JLlC/cxgN9c7VdX6/jLKlWU2Gx3
	 rFo7i2yhK2Z2Eyog2URw1cLA0C+MMKkjHE+2Hd4l2eC1SEl4LNWmHd2vUCRRyfUN7r
	 10LFvDRiVj1XcCvmRP8DCAbvUoBJW73Uk8iNuiZ35LhncHuU4tM5Og1VGTzizY3aca
	 T5BZ0cRbA0OhQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:00 +0000
Subject: [PATCH 08/17] MAINTAINERS: remove inactive KSM reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-8-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=748; i=ljs@kernel.org;
 h=from:subject:message-id; bh=a0l2F3zWIyccYef+UHJhQEUmGF/WyrdubNe10uSwveA=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf68UKzsuPlp1Swut6lz9n8xPlZa9PfzaaGoBVpng
 sQL986f3FHKwiDGxSArpsjy/Iv4/iCRsHmdF/zdYOawMoEMYeDiFICJuNszMpxfGnCQQVRNOInn
 X/4+p58fF50JOnQ3TvC5RfvFM680H6QzMpyUb/wydZpJg5bS2bccqnu1ChOlK+66y003yIj5eX6
 2PRcA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: r37h1gf5rdizofn87j1owq1zmmbthekk
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 21FB440016
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796151671-582248
X-HE-Meta: U2FsdGVkX19cmHQv7OGdSE+/SdmOS+gMNgiPYDjJOS+s+Usqm/Oom+X+L0vqPFGQ7/tl8YxprFvkwvGtNDvWPM3yVqyP2ElCWbvn80wrZoQ6kn8Ym5CKGTHBOaUbc/ttIil0qlduoatf9YiZrf6QTuPZRehciBHbUfL/2RSW7ws1NCFts7AxUkdHNPJrmKgXD9WUrFIwFPD1dyVkeILnVLXDZSEVFTQKVYzbqTY8VcN3Giou+8uzAcrSPShdOcbPJiC+vJKvHWo3lPChSkytSKztT7fpULzz0upS0CzC1KcmCSE6tznk0WKqarCT00jYM4MzUTs/k8qSf+nRhRNW4QWq71K/I+AJoq9t4jbPariTw8YQEezc+eye+BFexjtB0TAEcdOd/jv498QHrbM+fUo1gnqpvpI+yYJVH8EiDhgsC7fgB/K4dUwhWCWSN1rzCVr6erjCgW8TTkxhHggUgN47migtJzlAywV+x5bJakeLf6GPvmz/Ws6N+uGHzUDN5pqh3u9VU83PIGJDgYMl3B9x14SJQEArVRBOTOjBrd8gabFtcnW1A2hTW5IJ4SiSTBLmiVNAeB7bEyDWb4IUQb1P+zMrjtWf4DVIqhcBzNa+gyNuqkefCZsV7C3r6kz56xE3a5WQLzfXLM4EFeQvcQyK1prEuGL5yXvRfcJf+TLST4xlyo6C3ZhYWVlE8XVXOkf9WmVNdvrl7s7IA15ipx8z6hw6ItAv+52mXi/ewlwNfAgbMViT7tiQEIsyc4TT5ekwj6n8BKqlnzLTI36hSBrlXpzhFbUm48G891nZ1jynbwiqNNkor6SWOfMPhRZtkAB/aSdI1hVtwln4UUc5cDHM7zO1NmK5rxufCyFnd8K6II3vXzKInimhwptdK7ORZHYmOlJI8dRuba281vF0ALwRgceVewfNzcoIiEgqun1gtH+tfxBrPgsiUwDFdmj4i5aRFgQxY0qxPCW6yKD
 ZPsFujaB
 xBhFV4jWD11cjX8XpjeWcGuEdEz4/EevULg3aCjTNLjvG8gVlOTrWh8vZisGwZvJ9GA3WbHTWeXrHIR4OjH2Dknw/+gj5KBhSt/Z3yCmob5yhsSNra98ivtCdBjgQiDOd4Dj1qJAOEOTVOZER+4RIMGHPzpazUO+voeyWZcvu0HdnemgECiJ6PevsZgvOaQARC4is90Ouh/2Mua6Vy1SGGN2adVnU2zLdzoN40i+p24+7EHKcWfFDQec0xnwT3PDZwNJsFOh3OGTYmVZPjmGuk4vrltnZJo/ZlylQNFwMpHGNxQIpnpkmjVYtIhGpVOkWMO/Nk0+TdsGn5vI60QJIwFlMtTCr78/MrQ6hKYehAgHCruu9uDTZmTK/FjinCQJuqBbM5MLB54++wrpf6iCa73VkYZdNtzv9SRElOXzc2UGEbvDnYSkr89QgYKghlk4vVynDQ7U2YxPW37ty8pMdg2BIVBi/hL6OV6ybVOGgtEo/iVJPIInQdG6KkT6kpzmX0V7hFS7i+MHpn/zSg9WJ17CIA/hXJI5S8TClPQS8/8uUXvqOB9kcyahkSmGdIfe0o7ZyeDtvuIxFNZVs57TpWwNm64rCr2n9A3z8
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
index 09c169c86b72..a4843d383a39 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17575,7 +17575,6 @@ F:	tools/testing/selftests/mm/gup_longterm.c
 MEMORY MANAGEMENT - KSM (Kernel Samepage Merging)
 M:	David Hildenbrand <david@kernel.org>
 R:	Xu Xin <xu.xin@linux.dev>
-R:	Chengming Zhou <chengming.zhou@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next

-- 
2.56.1


