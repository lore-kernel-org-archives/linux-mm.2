Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F5DF606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrSove4j
Received: by kanga.kvack.org (Postfix)
	id A1CB46B05CF; Wed, 30 Dec 2026 14:46:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CB506B05D1; Wed, 30 Dec 2026 14:46:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D1506B05D2; Wed, 30 Dec 2026 14:46:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3DAF26B05CF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:46:02 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6EA5614015F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:46 +0000 (UTC)
X-FDA: 85601676972.06.0A60145
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id BC609120015
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VrSove4j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659884;
	b=JRZkZIyShiEJLhwS/EpbL722rP12XxfqQqsjpYv2fYlXe13VUILZEbSTPcN6GrhLuocU9M
	NdsRcnm76EiFTiuRDZnimm19b7uUrSrH2JRooFiYeFbY/Sl0dayajWB/4JzbckRs13579p
	lKvj/lmiO3zcLZ+4sCMIDMC8fgivK3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659884;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xqbr15z1qy4zlg3AmDbti4Z5fGC/IJQRL7AofLTHGuw=;
	b=mbYnHQc6EmxFhtJbQarIcpgIIoG4gJ7OG9w/7+U0f5nvsjqOK1r11Sg9NGGVRzZ/HPAdjr
	vNrD93ynyj+m6u+YCIfjx2GNm5IS0OgXWRYQhLNdTsrZfkAaOZImO+Pvlrm4xQoiTfYLcj
	xaN/fy/ZhNpKApZdBMFplSPCQThwAxI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VrSove4j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51EE2612DA;
	Wed, 30 Dec 2026 19:44:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C6D1F000DB;
	Wed, 30 Dec 2026 19:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659884;
	bh=xqbr15z1qy4zlg3AmDbti4Z5fGC/IJQRL7AofLTHGuw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VrSove4jNV9fsYwSnlrgRo98yXkJO51i3cbFFmfmba9uwbTx5N5BWRlhEhvHExbGR
	 q3YMK6cJbAJhSa5aJCVWLoEPBeg5NcP0pTA92g8SzLvFszTkqadOHzO1os2KjIc+ZB
	 rq0J3s2dvL/J/fbatuFxheN6dZtssjyDaCD2wOD3OjKfH4oipmt+mgMDeQ+1IQm4xH
	 n0IMCbuwkK3z+rQIzDoDDi71ybyq8cEMmH+wyjxlRGgZl6XJgFoCYzecnyTpnIBG60
	 RMOzD2HGDJqcFA5D/4zdZDDl0N6BKBHdKYfBsjiSetb3lT5OXmT3SNbhJBbaeT4xPz
	 YDKrT0nlSt/Uw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:23 +0200
Subject: [PATCH 09/39] slab: don't export kmem_cache_charge() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-9-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1sed1zeb69kbp4ckewha4yig36g4oky3
X-Rspamd-Queue-Id: BC609120015
X-HE-Tag: 1798659884-23326
X-HE-Meta: U2FsdGVkX19CNiOSpLly4QNeJGKkXT4BwqHJKnvcnzGXikbMtRQOhHbnZ0mb0krslaDyp951bwLJ7WMArp4Zv5r5FaGIW0+x21ONlDGuqTpR6uY291+NIQA1ggikWd5HpgYH16gi8cb3mLWOVtwyaiVJpIyvoJeGutQvH04pVCDr+hsclLUz8BcuNDTpPlRwxtI4IemNA/OLby2PL1p3AEEArUQGGwB3g7MGo1nPRejk0uVMz337QfU7za9WiXOTgdVS7UVIxtMFj4m/cod43P3aXWTBn1cqqqVGNHJRtcYIqNQFCskzJBLSaN9hExvpj/wLreiyD7mZ06dpwWxqCSqxMpjkqqN5PrvoLcKToH6wo1AV12S/bj3n+65uJtkweTGE915bQygA1vKZEny2VzscdbZgzRFvvnMFDYZW1rzmTdChwgazMB8zmov4ujODdl9bsoqK66249lDtJwu0uUz1eDJXVa1ZexJ7SnMyfM9+zJ1wLUW9rOpPT1NmBLqoKh7dSbR2o5EfVIctOOkmWLByKjtXMmzr9/bCxGEfD6R4gThPAtGnq4xd5bs1uKTuhIvJokqa9C/bZX2CEWjCWYxMto4RmFuDxXChYA3xtl76SPX0nekdwzNibLJTlzjChsOd0FmUu8TMfQ/ICLjHqBdb/qQRxXlyGOXe4R7CuZVgRFBMFHkF1cPSKYnEoETz5LJKj8GDpRXix2BoWA6QT9CjAT0+Nr+Vrxw9xHr80ciq3XDjH8+uaHBmmDmb/SmP2hxQCs466JsrfVlDEzJblnRbM2c54pbLp5NuImGbCb34PbxKFpvStetykCVUt5RsqJg65GvBOYhpwQwqgMAtgg1d8cpFPS2ggXe4wjfAsfcWj4kZ3k2N2BqUOgWe4RwDMQzeDzI+tZ89p1kCQZ7L3tsy/a1C/dgdoy7t26kiZNQe4qjVJLgnm1ysGF6voSW7RMoHIzYtP6sUTp9E2hZ
 0aNzPJLA
 AXHTmv269OqSMwpLNl1sC+jSi+9Cra63X5eLln0JxwgnWqR/Yk447EmEzAdd6fqRx9B8OXewCGa6XUYf3Rrkr3SIjgLKm49cGmdmThOkAzVBl8UlJBTAyYxc/uFBflpQeHx1q8OwPBZjnIbxr+a/q9ivha+qf+z1t+7xLS0WNunQzoAj/WrBSW7/0ys9KSc+LXaLXMag0Hi2P0n54zcV3dUblE6ysh/tfw4LEU+hWINZnKjYallBBcZJ1GRyTa886YHLJyNdm9aq6H3OS/w9+vvDMPrdDd32KDVVN1s27e9Az+lDoEZxvWlu3aRGDe5Zm0ISFP/zkTD6j2Omv+j6r+8LNs9X6mIeRZ/GsIoPQNahZbo8OlRZYT0QjmqkLK1qpoB79mck/FjgtyjYkZF4CuIQATFPFCB6ZuYvSbzQQ99NFWv44yB1n54sp/VgzvMAhR38Vzw/AZ0cBTSlLKFY8qCVxXoJVKkmWVU0a5epkGJb4z2D5T0gt32h4QpKt78j9SRBtMLBIR/cAMEFnkDR5zxeV2g/aRXJHQHNNA0lWjmCVoRDuaByhzS3evt4VOHRLdOce7hu102zib/hLPBXOPk16cQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used kmem_cache_charge().

Remove EXPORT_SYMBOL(kmem_cache_charge).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/slub.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index b7ed6a8d172fc..65196001f08b0 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5138,7 +5138,6 @@ bool kmem_cache_charge(void *objp, gfp_t gfpflags)
 
 	return memcg_slab_post_charge(objp, gfpflags);
 }
-EXPORT_SYMBOL(kmem_cache_charge);
 
 /**
  * kmem_cache_alloc_node - Allocate an object on the specified node

-- 
2.53.0


