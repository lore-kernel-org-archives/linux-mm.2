Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0DD4606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Op1IaUg4
Received: by kanga.kvack.org (Postfix)
	id F327F6B065E; Tue,  1 Dec 2026 13:59:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE3C76B065F; Tue,  1 Dec 2026 13:59:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E205A6B0663; Tue,  1 Dec 2026 13:59:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BED266B065E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:59:52 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5A961C1007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:59:52 +0000 (UTC)
X-FDA: 85496328624.28.F0E2507
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 56D45140009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:59:50 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Op1IaUg4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151590;
	b=DBwzhQo1FcN4WmZLBrwxjulHOTt8VcUaGB2MXbu9e7QvkX7Rp6VVSvYGLMnsEytpEmHJqJ
	QhkJ2kSVESWU3ffx/VYtGoWaaLVpUff9sD/AnH3DuxP6UxEiES32J9yQuTe6nx6LkeDGRC
	nakKFGWQd3O/jzUxVXAtFyLgiPoivjs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aWef0FnBUX2sPkYrL0GXSQvY9RxYgSyyh+IK1T+G1ig=;
	b=xCxcOezIuuO/GaajStoZziMRw4rMWM5Iz9orHSFBZmN1sncZKvQkVYCy6E8r8y+5UN0KU9
	ZONE8QPuoDDmf0TiTdBzvJ7D98GsR8tCpMm3358E8kq0QB72ThqOtsoi/idDm73LG3LrZW
	0yPTxwj37aduRkwlq3/F1le4lvfQ09k=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Op1IaUg4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D7A2F60E4D;
	Tue,  1 Dec 2026 18:59:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055F21F00897;
	Tue,  1 Dec 2026 18:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151589;
	bh=aWef0FnBUX2sPkYrL0GXSQvY9RxYgSyyh+IK1T+G1ig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Op1IaUg4f0mYJgV8gEEFBZbLP+XgbxSdlX6cpu4IQO4F/rCkh4e6bDJmg7CCHjGnd
	 zonTLG4nqhPK3FbqKEulKsX/i9LXhNv6yS2aYChes6tXErkLIRwPKvS04FOahQ6Wo0
	 up4cjPrznXTQCQwm6auPX7F32FUnPnqQA1acv9lvQwHXGHQPbZHJHlBdHO0sPXFhWP
	 xEMbSvNZ8we/SxPgFrE9JH5kInmXOnHr+f071TzVG7Jok3aPEr/DBgabv775F8uKw9
	 YabktEVqQO0lIdzOmqbRC44XY1NNmdDcLZa3DIK5hTJANEmbJoifmvC9mr1Dv7KVRt
	 li9rbBYD3YZfg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:54 +0000
Subject: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=814; i=ljs@kernel.org;
 h=from:subject:message-id; bh=o3BmTu4nEFfH/QydcKxEzI00WDNsQxzcAc1DbldbNtM=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5JX5ntzoY7hC5p6600kT/ziWX1s9nbimuTraXCv5Yd
 Z9d+XlWRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACaiMYuR4VP+7QvCL7t+T4z1
 TNn1vb0sfIve38t5hZ1upzZuz32cV8nI8Kr5478pc2MmGtXeZdfyCmao9Xnmo7N21q1LR9oPnnj
 0kRsA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Queue-Id: 56D45140009
X-Stat-Signature: u74urzkrou15d3prbntrohzyb56o6mi8
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796151590-352356
X-HE-Meta: U2FsdGVkX1/PVreQt1MqD0whSNqxmMrQydyESthLqnitiDjGRponsiuiXyJwr4p+ZMAFrgVmdzfBsmjmcj7zTwvggIWntpog0FuWTbKU6m6Io7xfjxysB4m7onoSeqbTgpQo6zUZEILh38GcLH3f2Ef3Shf/w8FznaOl+8Pn33LEXAgwRrN40JE5uZq2iR1Pbkvt3LUMB321qHEWOfP4+hxQbJtvamQLB3JV8rSJsXJPCkFHFkywuDLi2L6hYaUqSM4j2qYCTV59r3nYyl73fYH3LmvkdjbbH4t9Ea4QN1K1CivgwcrY3KIlOZ6TS/v2mQ7Bw66ZYkPWZLX9079GZ1aXXPnawA2xyxizT8APwrGslfwOs9F5aqsFOtAbT3AcD0+g/bT2GTjAhfcLXZLNYdKngKDIbgBVXY8iwiId7ZvcduLP9aLKh/WU+w3iy8pCyO76UK+ZIIoaW51G52yiOvOnSIxEbc2Rlj75m3OrcGgcIPPHgAsYtLsu8EurPa30FsCAMeRBwohM4DvcfbLCKUb65sxTZ1PjFL3Mz1DuBxm3fCEZ5WjMRAIGMX44P6RWZb1ShZUYSbV66gTxOLTI9TDZFJVa3QyMuFW+hmJmpjY/j73pr461+21rJxoJt9b0w2ShpvRYcRP+np5lA8n5IO1MNW9dZZWxTI5HwwkCWXUnsFneMp02OH0TFksrEFjfHbi7tBxn50E/vOrWgkTFa7xApp6IwjLFiUimgfxTjDyxDLjIURmcyHL1I5z2Nn2wDyR6pZ68KbYarbdXtZGsKy7Mx6GCrhx0peAI25h3WxXoT2cFed9iDTr47P3aADm0YzN7zSEdUd9tVKf12ip3nC6w+bHqql8XvRr7+jaXWldrRE7AxdUtd4r8mVoEpaaN3wdGcXPt4Q8OWYEB35wZ942vvuo21OvP/ICyTZFHpwNfHYaGfuAej5xknn/lb4lozbwGGbWiqTnfReRyujy
 Kk9WjbsN
 tCvsXYf5P5CtlT3DeO7Ed5Nv9m1sUdI2WqHWzCllVBfDWKGHiBeNv/QCKkNm/PB8cq5zAw0Av8/NxwQ+CRj3O1cI6Cr6kW8KIWhBB0SSLIhKBW1unuum8/VyUHhfl5utt8z1wmRQhvRElorNyUW2fgPlOgKfSbG8h9yh2iX+8qRP4ljv+3FX8U1JnLudyLChLusfDhCcUU7aMsSXk1WPN3VzIfqBEyJcFu94nYBzAG3qn63NiUzon+JxmyHbPgwH1f0qH4ehdQ0mkjeJL6XjhNucjQ/kP1E/imRCr7ngrSX6rQB8Y2ion/PlD1yunhzaVIWVr5BYyHdUD1X0slQ6yNnJ+uqmOLoeQ5ruQBjLU7gJRJXGMsPOO5+fEXnxpKvgGT+jKlfnZUZmD/NzD9SZqJ+vGXP92u2/pQ95CEfPLs/nmh96JjsT+RIhCAIof+eJIw4dSpR9Rzu72V/+589MOK4ckEtmyHj0RCCG6OS9g1VUvZILd/wT5jOOpou2X+Et/YVADj4/ucgo7C4np1kByCuuJKj8iW0IyBc3y4lk576DxUJOsQkr4oBv7WEHONxFk6ie4NRZI1WjTDMY70ohmEDbbHB1cfHPuyclB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 460 series touched the memcg entry, drawing 1,669
replies (277 series, 911 replies over the past 6 months).

Roman Gushchin - 16 replies, 4 over the past 6 months.

Remove them as a maintainer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5bc0167f1a48..77db5c2913fe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6863,7 +6863,6 @@ F:	kernel/cgroup/dmem.c
 CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)
 M:	Johannes Weiner <hannes@cmpxchg.org>
 M:	Michal Hocko <mhocko@kernel.org>
-M:	Roman Gushchin <roman.gushchin@linux.dev>
 M:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Muchun Song <muchun.song@linux.dev>
 L:	cgroups@vger.kernel.org

-- 
2.56.1


