Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14FAA606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWg2w9En
Received: by kanga.kvack.org (Postfix)
	id F1E5C6B064B; Fri, 11 Dec 2026 02:06:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECF006B064D; Fri, 11 Dec 2026 02:06:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D21246B064E; Fri, 11 Dec 2026 02:06:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 974D66B064B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:38 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 267001208B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:38 +0000 (UTC)
X-FDA: 85530819276.28.8EF7BF3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 08F212000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:35 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VWg2w9En;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf03.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972796;
	b=wMUACt3GjY7tF1B/BtqQbWDJdxaTdEO76BHiXXWswZWvGOWJfE6uxgWpWRRv7B+MCU1TwW
	eT/bPcr68NN6g1Lb1a5aAv4HFEKguQYAllcwO/zSLFN1K4tCISNOdcov/4FWHcaGqrREwK
	9/Q+OxweSbSQYr7zvOiJtb22w0rGQSc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972796;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5MMFglpYRIuOa67brpGZe/h3EsRA/qOVh2UqITfnNqc=;
	b=xQTOdil8DLwUHhwbJZye+wlo2jONTwxC8YHF2ZC/IJEzpCw2Vpiyp1CtdJiXNbTrx6RoQ1
	oL532WpD70EqmdwExuNh2SHkOZnJt3+CLxzKeGINIfAmPY0KPFkhgL6Py39ioYbhLOPabm
	E39ON0a4pdZmSmdJv2+xPjFvQl4AJGw=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VWg2w9En;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf03.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B43B45CEA;
	Fri, 11 Dec 2026 07:06:25 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972785;
	b=jOwhNC4+vuiKJ60jlDU87PtjUMCGaZvlXR04HVX9yW2FvZSXRa2t+enTt/4fW+Bs0Aw6
	 6zHcA6xrKwzE1PWrLRYy8EGRncpXCnhsU5vWqDQq03TvLOh1+H5Nf0MhD39KaNh14uS/x
	 gONJ7Yk/XTJFS9Cbj2pI9kh/dWDRG+EyrTRLO4Fv4Zj9LzKL4omvosiGGg1leXeZFKTEE
	 Mr4W4+c1+KyQG33uwj8uDePNmew5Iz+MYqAyBTSLQWUu7Q2Kq7BtaH3ks0UWJ0u4liV+b
	 gQKc85uRFh+Hy0IEhNwDlXQa6GIgpHp033SErtCdJijdWK4sQYQ8tcs71m25pY328YQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972785;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5MMFglpYRIuOa67brpGZe/h3EsRA/qOVh2UqITfnNqc=;
	b=2A++TzG8b75kHrP+EHcTmThHgktHDY8fmjCq4IWW/nK75usXeEMpv0WrrBtjDdZr0pgN
	 F8mVib1wPnQIjAbnkEZGY+zR6shInJ86DUY/k8BYsVlEqKMWiZIvgdz21HDNknzB2DM2V
	 vZKAbOKgsUpd27jOxVRHrAwOuw/YnY4Q1X9boOl6VZcLuvvRCbxtXoEzll5X4DaBtPzeb
	 zZ8sqYYtVijiAp8zrBLKQifsZ2pdOzroOB/L47CetapCl/7amlgOk3nZlzlI5aoV8yFBd
	 ujVTrIzt7a/mUcoBOOhHdhT/pX6PzHJ3PU1ZfjJriDPTjLmIKyur1QnLOERM2foisrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CE811F00A20;
	Fri, 11 Dec 2026 07:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972785;
	bh=5MMFglpYRIuOa67brpGZe/h3EsRA/qOVh2UqITfnNqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VWg2w9EnBVMrGYwfEinjYk6kcCzIYWnLr3DsQNCKrleqIrCgsdKI5T5ohGCsZeKR9
	 YIf+eovngC7CjgGAkkGVQ9cws9c+tM74mKqq2WKXHTeDztpifohSTqxlNxf832giy8
	 ju7b534sg3bhCmI+OMO0p4rCdQFtdhkT1dikUIp/mCxdwDqOzaPOSI41R+T6+u/76h
	 2UQRYQ4oSQncJdBpoD7XtxVWOEIIXh+0FWeCUIVyL9Z6FuAT5dHMjUzNVZqJDpQZn8
	 XJbG2p7PbxDbhVTLOyfcM2uEo2U75W+MNOYWDz9MZ8njUCAkY+hLErTEJz+rLxpgUg
	 k2Wqv3ePsXlXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48B43526B7;
	Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:44 -0500
Subject: [PATCH v7 58/65] mm/mempolicy: add MPOL_F_PRIVATE_NODES for
 private node bindings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-58-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=12106;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=5SLTW1B1sCAv6Ssankl2YSqIF1Cd6P62SiThg+iJJNE=;
 b=rQOe6P8u1bli2nHkz2Ld1EuvEo7CpamkoUsDiWsggGN+aHqvftzO4wLkXjZvDzoTMI74RaeRT
 KlgxWGQNQJDA3+T+DpmSrALeoSbTXk/8LELrqg7Re4VQ0+NO9sdDMTo
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dcf4yq6h5pqun33iodm944c337yj6qa3
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 08F212000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796972795-136190
X-HE-Meta: U2FsdGVkX187LjhraIkHz5fQkobf5id/nJFujoEFnXWIu9cZiOYCcSfBwUVMGqsX87DQTPvht5lMv1HGU87HDFiZf/4XJDj8zNNMU+2KpUmwqb00nDSzlEjNioaY8k/ZN2xUmoL7Xelv3Zf+9UQn0nsCxvi7BqyhHnpsarCinWP0aBrmAhNjFdyPq9zJL8uQREWkpzasEfmJ0shzhGOAKFpQfYTb8eF92Bo3pjEGodY2gUM8JPPxV5YQXhEJTS7wKWZROBye6yXGIH8J4j81ak+zWI+zsCSMDBXxV0ATCePmrbtWcyC7qHmHoPGHJ0CwUgBW2i/Rk1Xvy74MHWhcFLNwikP6pPVpy+iMVm97EVi5ZUra8+ES30nvFU6WsOXRVKDvNIJ2lp2Qhw5RD2sX7Rbcxq7Xs7pBihcExMkkGYWZd9f3mNZnojuC+dk420a7QgC+nPket8yQcjDc9Hx3QHvwKgwuL2pShKcdXu9WVYZNhxpPCA+LTovA/ijmz2QIGcDUwfvvOTPkwB527uuxKm+zCzoTOvNskU9fEGBU3P8638G3Q7BecEcdSPq1SBVhj12DAThuD0IsXeMI80XZYE28qycQczpKw/vBuhWiJReQNERsTdUwsS/7o8hy3Pb6rmKeiVh+pNrqzSZ2RX2pfp14U5EsGQjqcL97J0swrKBJmBaAaXckvwXBG3k6G2Ut+k6M3WE8XXphT6Ckccgcndg4I4kdyQidBY7+2jRBy1QsTtxsqu0Cb7ZPu87iyVQZvOcNw9ZW6zhFVH4+rURYnhCOW62nA2qelUx1Gv77krP44mWG56gYLvyglwWHBb1Hso2ywffJUJhhsbG3yATJhqjN+lvD2iifvxVQSGUXXn3Uvs87wWu28gTvSQAep6+o3NHnTPuoGjJV9Ht/LaKW/nT9c9u0z8nMVS5mXbL9GNuEiI1mCq9SWVoN43WQoHwpNeN9eie8NvekKRM/QNi
 ZuDW+vQ8
 cjxjjf3hWRVHkFozCENusrJQ5WJPsiwaqw1RNhZy4kxbVCNcr93I7bB6m5gBxxBzVDqrDSgIYIKY1+ua1apgzPuJmyeUiDjfG22G0Uj6TcNGIlP66uZTnjsCmoW/arZsN4dEfh8zrrFfgg/h6jdnfwqf30shahJ5xjcePOAkfRATxi9zQJduag2maa7kdPyw7zoQeMNVmmezQCv2ULn1xI0AtmO5H0SBsDQMsbmcfUl/Rb+hymXOq70CnOHaX/a53mDCmGmnI+aZVgaX57yNmR6JgNXBCXpebcFXW4VxaQCG0smAu27/XhcK4669xnYeDcuD2iQf+r3cYjhck7/3Vmqnfds5d0p09/K/W9vmpSYZF5CAWuDYNUnSNbQJCKQVZLhEJuX2gl9yhqr7fnyZJjpAaG2EGcmB7+0YxgVyqom+gAqMvGVEKC7pNs0o5B4ABLiFd8/UBOJSgpcim4Ny5jMHbr1LHkt/d8nOM2y6+Q7A+IJtZxqhuawz/9otKaMT75OQo6+8mm5AiiVVpKlIfIy77/MSovl2g1OtmKPOdAB/9gDMaLU42xF/K1G0SQxp0UYFKd/gB03z63O7StY5kOEgziO9Ku28DZKYxRDeR2RjKOS2/RzeH3vK1YRicpTSsTKOv1hEb+1nM1y3nxJGXDh6hbvqaP9NTrJZn4KveUiRahbQhyWxLIAk8l/1yEUXqLvQlQKdAHW6/7bQYzGrTnmQ14BZGAVh2RxJ9LILvbXdSnVAfPwveCknBJB7mKF+psCbpFHiiTPHmBYs/Xm+8sRoiW57ulvBUe9mnfvGaxiX65Stc6QUx367NWNcnY6JDvcTf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add support for MPOL_BIND on a single private memory node when
mbind() is called with MPOL_F_PRIVATE_NODES.

This carries a number of limitations:
 - Singles nodes only because multi-node fallback is not possible
   due to zonelist isolation

 - No rebind on cpuset/hotplug can occur. MPOL_F_STATIC_NODES and
   MPOL_F_RELATIVE_NODES cannot be selected with a private bind.

 - cpuset suspending access to the bound node effectively suspends
   the MPOL_BIND and the allocations will fall back to common memory.

 - Bindings on private memory that exhausts the node results in
   a SIGBUS instead of an OOM.

 - MPOL_F_NUMA_BALANCING cannot be used with MPOL_F_PRIVATE_NODES
   as numa balancing isn't support for private memory (yet).

 - HugeTLB mappings are not supported (yet).

 - set_mempolicy() (task policies) are not supported because kernel
   allocations cannot target private nodes.

 - home nodes also cannot be private nodes for similar reasons (this
   will just always result in fallbacks to common anyway).

MPOL_F_PRIVATE_NODES can be used to probe a private node for mempolicy
support.

proc/numa_maps now reports private bindings as "private".

Document the flag in the admin guide.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 .../admin-guide/mm/numa_memory_policy.rst          |  22 +++++
 include/uapi/linux/mempolicy.h                     |   4 +-
 mm/mempolicy.c                                     | 100 +++++++++++++++++++--
 3 files changed, 116 insertions(+), 10 deletions(-)

diff --git a/Documentation/admin-guide/mm/numa_memory_policy.rst b/Documentation/admin-guide/mm/numa_memory_policy.rst
index 90ab26e805a9..f2dc59cd6acc 100644
--- a/Documentation/admin-guide/mm/numa_memory_policy.rst
+++ b/Documentation/admin-guide/mm/numa_memory_policy.rst
@@ -341,6 +341,28 @@ MPOL_F_RELATIVE_NODES
 	MPOL_PREFERRED policies that were created with an empty nodemask
 	(local allocation).
 
+MPOL_F_PRIVATE_NODES
+	This flag binds a VMA to a single private memory node (see
+	Documentation/mm/numa_private_nodes.rst).  Without it, private
+	nodes in a policy's nodemask are ignored, as nodes outside the
+	task's cpuset are.
+
+	Only mbind() with MPOL_BIND accepts the flag, and its nodemask
+	must name exactly one private node that permits userspace
+	placement.
+	A private binding is never rebound when the task's allowed nodes
+	change.  While its node is ineligible (outside the task's cpuset,
+	or no longer private memory that permits userspace placement),
+	the binding is suspended and allocations use common memory.  It
+	resumes when the node becomes eligible again.  If the node returns
+	as common memory, the binding acts as an ordinary binding to that
+	node.
+	get_mempolicy() reports the original nodemask.
+
+	MPOL_F_PRIVATE_NODES cannot be combined with
+	MPOL_F_STATIC_NODES, MPOL_F_RELATIVE_NODES or
+	MPOL_F_NUMA_BALANCING, and cannot be used on HugeTLB mappings.
+
 Memory Policy Reference Counting
 ================================
 
diff --git a/include/uapi/linux/mempolicy.h b/include/uapi/linux/mempolicy.h
index 7f6fc9599693..4dcdf8f68803 100644
--- a/include/uapi/linux/mempolicy.h
+++ b/include/uapi/linux/mempolicy.h
@@ -31,13 +31,15 @@ enum mempolicy_mode {
 #define MPOL_F_STATIC_NODES	(1 << 15)
 #define MPOL_F_RELATIVE_NODES	(1 << 14)
 #define MPOL_F_NUMA_BALANCING	(1 << 13) /* Optimize with NUMA balancing if possible */
+#define MPOL_F_PRIVATE_NODES	(1 << 12) /* mbind() to a private memory node */
 
 /*
  * MPOL_MODE_FLAGS is the union of all possible optional mode flags passed to
  * either set_mempolicy() or mbind().
  */
 #define MPOL_MODE_FLAGS							\
-	(MPOL_F_STATIC_NODES | MPOL_F_RELATIVE_NODES | MPOL_F_NUMA_BALANCING)
+	(MPOL_F_STATIC_NODES | MPOL_F_RELATIVE_NODES | MPOL_F_NUMA_BALANCING | \
+	 MPOL_F_PRIVATE_NODES)
 
 /* Whether the nodemask is specified by users */
 #define MPOL_USER_NODEMASK_FLAGS (MPOL_F_STATIC_NODES | MPOL_F_RELATIVE_NODES)
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 42afffa0e740..36a86404c319 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -451,9 +451,13 @@ static int mpol_set_nodemask(struct mempolicy *pol,
 	if (!pol || pol->mode == MPOL_LOCAL)
 		return 0;
 
-	/* Check N_MEMORY_COMMON */
-	nodes_and(nsc->mask1,
-		  cpuset_current_mems_allowed, node_states[N_MEMORY_COMMON]);
+	/* Private bindings name a private node; others use common memory. */
+	if (pol->flags & MPOL_F_PRIVATE_NODES)
+		nodes_and(nsc->mask1, node_states[N_MEMORY_MEMPOLICY],
+			  node_states[N_MEMORY_PRIVATE]);
+	else
+		nsc->mask1 = node_states[N_MEMORY_COMMON];
+	nodes_and(nsc->mask1, nsc->mask1, cpuset_current_mems_allowed);
 	/*
 	 * Memory hot-remove can leave the cpuset with no common node for a
 	 * moment. A relative mask cannot be folded onto an empty set.
@@ -494,6 +498,13 @@ static struct mempolicy *mpol_new(unsigned short mode, unsigned short flags,
 	}
 	VM_BUG_ON(!nodes);
 
+	/*
+	 * The private zonelist covers a single node, so a private bind must name
+	 * exactly one node; a memoryless bit would later widen the binding.
+	 */
+	if ((flags & MPOL_F_PRIVATE_NODES) && nodes_weight(*nodes) != 1)
+		return ERR_PTR(-EINVAL);
+
 	/*
 	 * MPOL_PREFERRED cannot be used with MPOL_F_STATIC_NODES or
 	 * MPOL_F_RELATIVE_NODES if the nodemask is empty (local allocation).
@@ -584,6 +595,9 @@ static void mpol_rebind_policy(struct mempolicy *pol, const nodemask_t *newmask)
 
 	if (!pol || pol->mode == MPOL_LOCAL)
 		return;
+	/* Allocation checks a private binding against the current cpuset. */
+	if (pol->flags & MPOL_F_PRIVATE_NODES)
+		return;
 	mpol_rebindable_mems(&mems, newmask);
 	if (!mpol_store_user_nodemask(pol) &&
 	    nodes_equal(pol->w.cpuset_mems_allowed, mems))
@@ -1591,6 +1605,21 @@ static long do_mbind(unsigned long start, unsigned long len,
 	if (err)
 		goto mpol_out;
 
+	/* Private nodes cannot hold HugeTLB pages; this is unsupported. */
+	if (new && (new->flags & MPOL_F_PRIVATE_NODES)) {
+		vma_iter_init(&vmi, mm, start);
+		for_each_vma_range(vmi, vma, end) {
+			if (vma_is_hugetlb(vma)) {
+				err = -EINVAL;
+				break;
+			}
+		}
+		if (err) {
+			mmap_write_unlock(mm);
+			goto mpol_out;
+		}
+	}
+
 	/*
 	 * Lock the VMAs before scanning for pages to migrate,
 	 * to ensure we don't miss a concurrently inserted page.
@@ -1775,6 +1804,11 @@ static inline int sanitize_mpol_flags(int *mode, unsigned short *flags)
 		return -EINVAL;
 	if ((*flags & MPOL_F_STATIC_NODES) && (*flags & MPOL_F_RELATIVE_NODES))
 		return -EINVAL;
+	/* A private binding is never rebound or balanced. */
+	if ((*flags & MPOL_F_PRIVATE_NODES) &&
+	    (*mode != MPOL_BIND ||
+	     (*flags & (MPOL_USER_NODEMASK_FLAGS | MPOL_F_NUMA_BALANCING))))
+		return -EINVAL;
 	if (*flags & MPOL_F_NUMA_BALANCING) {
 		if (*mode == MPOL_BIND || *mode == MPOL_PREFERRED_MANY)
 			*flags |= (MPOL_F_MOF | MPOL_F_MORON);
@@ -1855,6 +1889,11 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned long, start, unsigned long, le
 			err = -EOPNOTSUPP;
 			break;
 		}
+		if ((old->flags & MPOL_F_PRIVATE_NODES) &&
+		    !node_isset(home_node, old->nodes)) {
+			err = -EINVAL;
+			break;
+		}
 		new = mpol_dup(old);
 		if (IS_ERR(new)) {
 			err = PTR_ERR(new);
@@ -1892,6 +1931,10 @@ static long kernel_set_mempolicy(int mode, const unsigned long __user *nmask,
 	if (err)
 		return err;
 
+	/* A task policy also steers the task's kernel allocations. */
+	if (mode_flags & MPOL_F_PRIVATE_NODES)
+		return -EINVAL;
+
 	err = get_nodes(&nodes, nmask, maxnode);
 	if (err)
 		return err;
@@ -2128,7 +2171,8 @@ bool apply_policy_zone(struct mempolicy *policy, enum zone_type zone)
 	 * if policy->nodes has movable memory only,
 	 * we apply policy when gfp_zone(gfp) = ZONE_MOVABLE only.
 	 *
-	 * policy->nodes is intersect with node_states[N_MEMORY_COMMON].
+	 * policy->nodes is intersect with node_states[N_MEMORY_COMMON], or with
+	 * the private N_MEMORY_MEMPOLICY nodes for MPOL_F_PRIVATE_NODES.
 	 * so if the following test fails, it implies
 	 * policy->nodes has movable memory only.
 	 */
@@ -2486,6 +2530,35 @@ static struct page *alloc_pages_preferred_many(gfp_t gfp, unsigned int order,
 	return page;
 }
 
+/*
+ * Apply a private binding that policy_nodemask() resolved to @nodemask.
+ *
+ * While the bound node is private memory that permits memory policy, allocate
+ * from its private zonelist. While it is common memory, the binding acts like
+ * an ordinary one. Otherwise, or when policy_nodemask() ignored the binding,
+ * the binding is suspended: drop its nodemask and its home node, and allocate
+ * near @preferred_nid as if there were no policy.
+ */
+static nodemask_t *private_binding_nodemask(struct mempolicy *pol,
+		nodemask_t *nodemask, int preferred_nid, int *nid,
+		unsigned int *alloc_flags)
+{
+	int bound_nid = first_node(pol->nodes);
+
+	if (nodemask) {
+		if (node_state(bound_nid, N_MEMORY_MEMPOLICY) &&
+		    node_state(bound_nid, N_MEMORY_PRIVATE)) {
+			*nid = bound_nid;
+			*alloc_flags = ALLOC_ZONELIST_PRIVATE;
+			return nodemask;
+		}
+		if (node_state(bound_nid, N_MEMORY_COMMON))
+			return nodemask;
+	}
+	*nid = preferred_nid;
+	return NULL;
+}
+
 /**
  * alloc_pages_mpol - Allocate pages according to NUMA mempolicy.
  * @gfp: GFP flags.
@@ -2499,10 +2572,15 @@ static struct page *alloc_pages_preferred_many(gfp_t gfp, unsigned int order,
 static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 		struct mempolicy *pol, pgoff_t ilx, int nid)
 {
+	unsigned int alloc_flags = ALLOC_DEFAULT;
+	int preferred_nid = nid;
 	nodemask_t *nodemask;
 	struct page *page;
 
 	nodemask = policy_nodemask(gfp, pol, ilx, &nid);
+	if (pol->flags & MPOL_F_PRIVATE_NODES)
+		nodemask = private_binding_nodemask(pol, nodemask, preferred_nid,
+						    &nid, &alloc_flags);
 
 	if (pol->mode == MPOL_PREFERRED_MANY)
 		return alloc_pages_preferred_many(gfp, order, nid, nodemask);
@@ -2524,24 +2602,26 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 		    pol->mode != MPOL_WEIGHTED_INTERLEAVE &&
 		    (!nodemask || node_isset(nid, *nodemask))) {
 			/*
-			 * First, try to allocate THP only on local node, but
+			 * First, try to allocate THP only on the selected node, but
 			 * don't reclaim unnecessarily, just compact.
 			 */
 			page = __alloc_frozen_pages_noprof(
 				gfp | __GFP_THISNODE | __GFP_NORETRY, order,
-				nid, NULL, ALLOC_DEFAULT);
+				nid, (alloc_flags & ALLOC_ZONELIST_PRIVATE) ?
+					 nodemask : NULL, alloc_flags);
 			if (page || !(gfp & __GFP_DIRECT_RECLAIM))
 				return page;
 			/*
 			 * If hugepage allocations are configured to always
 			 * synchronous compact or the vma has been madvised
 			 * to prefer hugepage backing, retry allowing remote
-			 * memory with both reclaim and compact as well.
+			 * memory with both reclaim and compact as well. A
+			 * private binding stays on its local zonelist.
 			 */
 		}
 	}
 
-	page = __alloc_frozen_pages_noprof(gfp, order, nid, nodemask, ALLOC_DEFAULT);
+	page = __alloc_frozen_pages_noprof(gfp, order, nid, nodemask, alloc_flags);
 
 	if (unlikely(pol->mode == MPOL_INTERLEAVE ||
 		     pol->mode == MPOL_WEIGHTED_INTERLEAVE) && page) {
@@ -3658,12 +3738,14 @@ void mpol_to_str(char *buffer, int maxlen, struct mempolicy *pol)
 		p += snprintf(p, buffer + maxlen - p, "=");
 
 		/*
-		 * Static and relative are mutually exclusive.
+		 * Static, relative and private are mutually exclusive.
 		 */
 		if (flags & MPOL_F_STATIC_NODES)
 			p += snprintf(p, buffer + maxlen - p, "static");
 		else if (flags & MPOL_F_RELATIVE_NODES)
 			p += snprintf(p, buffer + maxlen - p, "relative");
+		else if (flags & MPOL_F_PRIVATE_NODES)
+			p += snprintf(p, buffer + maxlen - p, "private");
 
 		if (flags & MPOL_F_NUMA_BALANCING) {
 			if (!is_power_of_2(flags & MPOL_MODE_FLAGS))

-- 
2.56.1



