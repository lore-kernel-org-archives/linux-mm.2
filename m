Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE3D2606A339
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNcebLFo
Received: by kanga.kvack.org (Postfix)
	id C5E706B063B; Fri, 11 Dec 2026 02:06:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0EF36B063D; Fri, 11 Dec 2026 02:06:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAF8C6B063E; Fri, 11 Dec 2026 02:06:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 61DA06B063B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:29 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BAB04C094F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:28 +0000 (UTC)
X-FDA: 85530818856.04.E39799C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 99CD540004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:26 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mNcebLFo;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972786;
	b=cn8BZr45gS4wvcRGhANMm9HTcFmO5UcZEu/56n9KHDnIsj58pEBHxby354QLlesOTKNabv
	aVthlhLmE4EItTKWScL8KHr9YIIX4xHbhIA1w3QGnz1ckwcsg5elr6hNfowH+9rIVkGSjK
	P4Uu7fJIJNvuC2E848W6UGJEVPcJ34M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972786;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nb+eU0Z/B2Xwj0kKokYkkdfbCiakDTCerL/CuEftg98=;
	b=i+1T8qxhxGLIdnCa47Ytta033uGa/EPe5GxOvTOia9goAJaQg+QCRvbeSmGPjLfOmUSURV
	5sMZlBX1Eq7NrxHEbg4RGVT0oExv5wZfYow0Qf64LDtfFokmsC3xO8BeKxGrY36VSxibuc
	GA5vjn5g2F2lf30B3lbFipZf4ptBPK8=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mNcebLFo;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C7D1845DD2;
	Fri, 11 Dec 2026 07:06:16 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972776;
	b=nDpWFDaFKxnNoVBUrzdB3jR2Aa5vV9PpoyVBQXgeHBtScuqLDviKmpju1Oj0XUHyf007
	 EwrF5SmrxEm38kHR2hwnIAZn7cr5wc9iygj3QZVKIeYFe4VSm+oF4PMwhnOraixH/7HDi
	 itBQcPnEzmh3ybOLhwr8rM8acxpUo8okHqWXyUtAMHVCUWPUR1gnlFhC1hEADgCYs8Wz5
	 cwDLNbOHItjQ3INSwLRqNv0syYeEBkS+w8cJs9EzUy6Z/EVcgm6OKoxeN6ImtKFLTxndV
	 G/SmUi8bHvZQdH/8RlXXqIFsyocZRKCftJZa4sxJ2p+mUDXHOQlC5jZh19K2LXVJySg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972776;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Nb+eU0Z/B2Xwj0kKokYkkdfbCiakDTCerL/CuEftg98=;
	b=JekKewctjBP+k6gb534Q5ut2ahq9dbTTPKPf+S71sS7Y11T4tlIBlPr6ju+lxoitHIB1
	 CR8oagmNZrtNUjRwZ7bfYfcnXQFMaZk/3gajazg9nONW3oxbkYv3CkBYuUWldXJ8wxyOf
	 xhESQZRwzzudlkYZq13Hrmo2jp4Ot3vG5ocNZ7XE3PJUVZef1rZNd1vPRjqcw7M9eXhfb
	 DUGp1mqRkfcip1cMDnJJ9SSbKpU0COB0x2Pur/hpTSbsPX3N/8n9LiykvJcijdR5Ag7K7
	 qbT/+GUsoQtR4ZnFxrr1eHoB+NaLQgDeqPhSHsdqRRUHc5FjgPcJpZHBad8skgxxY7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55E831F00AC7;
	Fri, 11 Dec 2026 07:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972776;
	bh=Nb+eU0Z/B2Xwj0kKokYkkdfbCiakDTCerL/CuEftg98=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mNcebLFoIICkhAL+xso6LhzsTnAY3VRcT7pujojORt17n8FbmR6oIa7xouxw8RXIS
	 cr0VqzDA/DWbe4KfAHcVY/jlS1bMEMstHi1OkvTCs/dvOoRgwEAZ+hzX5HMudUYTHM
	 dFLdqMtma7dfuJi1rGDQ0wWeFgxPO/uxwMQEp/7cZ5Gb8Z8R5ycL2KT0s+rU5uUVGL
	 D/wCIVbnLP3+jwZBkTe/o8p8IfuRd301Qw4uEEb2Vy8x0GjqrMiwJ1hCO5Q3kj2vB6
	 Ltz/0hgwupOc8dVuEB4rtkXaL4foRA6nZ6pH/W8Tz07ao9bSIP1KwIgNmEcUN9Y31V
	 INQstQlKVfI3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD75952688;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:32 -0500
Subject: [PATCH v7 46/65] mm: add N_MEMORY_COMPACTION node state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-46-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=5165;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=zx0PwdGKHscTHFyTdj1PgaTvSnSxpCjJmjVuNDBjbUY=;
 b=WGUAcPygZ13Goc4yzQgVOlhVpVP92Ia/zkbi2H4GnzSCZBjNoiE6g4SewwHfNkJEOxAiRTjLF
 ecPpV+nIzldC8UoQZHs4LpnnTa5kMRP2ufjh5lExxnRa7SXNp2P2ufx
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 99CD540004
X-Rspamd-Server: rspam03
X-Stat-Signature: q39xi7khono98e63mqcs773piiqmhe46
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972786-187758
X-HE-Meta: U2FsdGVkX1/MjxuiJJPMPX5VmKrJku74r27Owypg7LlXrRQU0bvDVkonTIL2mljpFuYiGF1v8gyUHH5QIdyeH1g47f0U18TmDLq1zFFdxul0BBV0AzmUmX9rb3BVOEQzjFnUUEcF2xdg8jtH1MRqgGceN1UUgWPcRDTR/JfCYXtkh3t6Uk4GuJCnZWBdvP0MV3MT/K9TOHaJkFCK4xPn+GkQSp9+p+6BNHKQyX2ZoVyQIaLqWLO4AGoy5BdbrRlxtWAYpUeEqbkl8zPF4/RVgumueVmJ1bJ9lRDx+hW7rfuSg4rd0Kdr154q8BxHHMqQ7d4XvPxtywZue8eDOXYPjLn5U1EpLN4CYJnSCM+eQsL6fXy19FheP/2tLxCrofa1XsNdZNrOsU3RlI8vditYWIcdODcgjO4WaLSDJZCE9JInoPPp1BN72pGME1KQsczg4NvsvthWA1enkyA+7yLSZouSPv9RsiUDgKZU4sONlTVYuJYs4kVV1YVqHBqdLlpzgYDtHHdZpLm/faXzwOYiTVuIvxdY+3TFyZ/yN5bf+8X/RS0RTgiqiptkmrN9oR8etD7wvqHh7HGgXEg6dTWPjogS4Lz5VUEIwud8drkHGFytGh3JodazZynhweQTbltFshn4e65T01xPoDcoHpXNH0Kqy8zs7MLbupAnb/IrV7FDjMiTQM0A77n0BpWmE7og61qrSba2MCAalTOi6rVLHCIn3OnLECB5dUnku8zGw/QJ1uabCSKVPc/dcHNPQnyiPvNZPhcetoDIE/D+DcotnX2FOd3Jga+9wbJY/x1CZMe9+oloaWoIqzaqr/5ccmU4SBLZN6rVJOhz2nodwTxM/tN/83AajzonCmCYLBkt+JpaHGqcs0tGMLuoFMW6JhEbHZy29ivt1xPLx4OrA5PaMcHtr5iVD+q9qfft4ohXdKIPxkUXBjVywiVN5tug/QJMhFA8tucr2JVF0Q6VfWf
 AcSIgEug
 T1p8zMHgkDa/4d3UIF21guYYaHYK4eDCpVlxVAidyauoLqQvcOvNJgaoAl6/F/nj/5hhm4Hs0Z4vXZong5u0N9sqQsO+L5+17v61XtzWp+PEV1AzknmF/rh3y+++6B2OVh9zx4mYm6biBd42RRPNwu5Cou1YYIVGsxONtuaCCJjg81uE55WstpU5lrnof7H2VkU0/DSvVJ353heYv4QUialgLKikSJX0OXXoBJWruJO6MMWnxgMgMS7HbBk323IIMQHsRUSrfvuXlTWVEVAfhlnMkhitUYrunKpRAqX+JwDW2T2D0KHZtXH0OA+oKnIMaUnxLv1RmSzkTelEfxESv/RypAzpBMiAMA1/rnZChkcUHY0cQVLQcqlTWVvqyGBwKXOEWp7tZbScKjF67h9wF07twqFn3KA4g3xL6X20hPXld2cxoavIUHWICjxTrTcz1LSIPczUCl6uQ21VvlSchO+T9M5iJuh8wLseNyjQ7MzwD3UdHlxYsYZfdbdwQqO1GEqNx23zczGTVtUwE7G57Lf93Qhktf3lb3wXfmSpWlZClUGEB1VrYWKWzN8zKExTa7rNs4v3sGHpwwdpLBHmJ4ZNCdQufpCVurT8qPoeQ7eXXXYqI8mySYkVnHn+l+9Da3uuSqGLSLkuBU5F5ciT/dJHfuT+FEtvFOrDEuSZ3JqY0HHrmDuqOXJIDSnNEKRvyQEwDVvQuqWLIbRu9mebmcDGD6CCgzgMEQZuuay1cWxu6fG5nltMg4ywsMC3E3V3SsMunAaeWCyflqsdBTw2+p3G0eZa57UhmWreGTagRciU8kcRGBaE3uRvk1dTUqzcLGofw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add N_MEMORY_COMPACTION for the nodes compaction may operate on, and
NODE_MEMORY_FEAT_COMPACTION for memory providers to select it.

Common memory carries every feature, so a mask with
NODE_MEMORY_FEAT_COMMON must now include compaction.

The state is internal and has no sysfs file. Internal states follow
N_GENERIC_INITIATOR, so check sysfs coverage only for the states up to
it.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/mm/physical_memory.rst |  7 +++++++
 drivers/base/node.c                  |  5 +++--
 include/linux/nodemask.h             | 20 ++++++++++++++++----
 mm/page_alloc.c                      |  4 ++++
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/Documentation/mm/physical_memory.rst b/Documentation/mm/physical_memory.rst
index ddba7c890418..5d0a69f6c23c 100644
--- a/Documentation/mm/physical_memory.rst
+++ b/Documentation/mm/physical_memory.rst
@@ -182,6 +182,12 @@ nodes with particular properties as defined by ``enum node_states``:
 ``N_GENERIC_INITIATOR``
   The node has one or more Generic Initiators
 
+The following states are internal and not exported through sysfs:
+
+``N_MEMORY_COMPACTION``
+  The kernel compacts the node on its own initiative (kcompactd, proactive
+  and explicit compaction).
+
 For each node that has a property described above, the bit corresponding to the
 node ID in the ``node_states[<property>]`` bitmask is set.
 
@@ -194,6 +200,7 @@ For example, for node 2 with normal memory and CPUs, bit 2 will be set in ::
   node_states[N_MEMORY]
   node_states[N_MEMORY_COMMON]
   node_states[N_CPU]
+  node_states[N_MEMORY_COMPACTION]
 
 For various operations possible with nodemasks please refer to
 ``include/linux/nodemask.h``.
diff --git a/drivers/base/node.c b/drivers/base/node.c
index 56a1741a6a45..19f93cda90be 100644
--- a/drivers/base/node.c
+++ b/drivers/base/node.c
@@ -1000,8 +1000,9 @@ void __init node_dev_init(void)
 {
 	int ret, i;
 
- 	BUILD_BUG_ON(ARRAY_SIZE(node_state_attr) != NR_NODE_STATES);
- 	BUILD_BUG_ON(ARRAY_SIZE(node_state_attrs)-1 != NR_NODE_STATES);
+	/* Node states after N_GENERIC_INITIATOR have no sysfs file. */
+	BUILD_BUG_ON(ARRAY_SIZE(node_state_attr) != N_GENERIC_INITIATOR + 1);
+	BUILD_BUG_ON(ARRAY_SIZE(node_state_attrs)-1 != N_GENERIC_INITIATOR + 1);
 
 	ret = subsys_system_register(&node_subsys, cpu_root_attr_groups);
 	if (ret)
diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
index 02908ef23a62..2757acffff2b 100644
--- a/include/linux/nodemask.h
+++ b/include/linux/nodemask.h
@@ -411,6 +411,8 @@ enum node_states {
 	N_MEMORY_PRIVATE,	/* memory outside the common pool */
 	N_CPU,		/* The node has one or more cpus */
 	N_GENERIC_INITIATOR,	/* The node has one or more Generic Initiators */
+	/* Internal states, not exported through sysfs */
+	N_MEMORY_COMPACTION,	/* mm compaction may operate on the node */
 	NR_NODE_STATES
 };
 
@@ -542,16 +544,26 @@ static __always_inline int node_random(const nodemask_t *maskp)
 #define for_each_online_node(node) for_each_node_state(node, N_ONLINE)
 #define for_each_node_with_cpus(node)	for_each_node_state(node, N_CPU)
 
-/* Private nodes omit NODE_MEMORY_FEAT_COMMON. */
+/*
+ * Private nodes omit NODE_MEMORY_FEAT_COMMON. Their providers opt into
+ * individual MM services with the remaining bits.
+ */
 #define NODE_MEMORY_FEAT_COMMON		BIT(0) /* add to fallback zonelist */
-#define NODE_MEMORY_FEAT_ALL		NODE_MEMORY_FEAT_COMMON
+#define NODE_MEMORY_FEAT_COMPACTION	BIT(1) /* mm compaction */
+#define NODE_MEMORY_FEAT_ALL		(NODE_MEMORY_FEAT_COMMON | \
+					 NODE_MEMORY_FEAT_COMPACTION)
 
-/* Private memory needs NUMA: node 0 holds all memory without it. */
+/*
+ * Common memory carries every feature. Private memory needs NUMA: node 0
+ * holds all memory without it.
+ */
 static inline bool node_memory_features_valid(unsigned long features)
 {
 	if (features & ~NODE_MEMORY_FEAT_ALL)
 		return false;
-	return IS_ENABLED(CONFIG_NUMA) || (features & NODE_MEMORY_FEAT_COMMON);
+	if (features & NODE_MEMORY_FEAT_COMMON)
+		return features == NODE_MEMORY_FEAT_ALL;
+	return IS_ENABLED(CONFIG_NUMA);
 }
 
 /*
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 41d89028826d..42059a257fef 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -204,6 +204,7 @@ nodemask_t node_states[NR_NODE_STATES] __read_mostly = {
 #endif
 	[N_MEMORY] = { { [0] = 1UL } },
 	[N_MEMORY_COMMON] = { { [0] = 1UL } },
+	[N_MEMORY_COMPACTION] = { { [0] = 1UL } },
 	[N_CPU] = { { [0] = 1UL } },
 #endif	/* NUMA */
 };
@@ -218,10 +219,13 @@ void __meminit node_set_memory_state(int nid, unsigned long features)
 		node_set_state(nid, N_MEMORY_COMMON);
 	else
 		node_set_state(nid, N_MEMORY_PRIVATE);
+	if (features & NODE_MEMORY_FEAT_COMPACTION)
+		node_set_state(nid, N_MEMORY_COMPACTION);
 }
 
 void __meminit node_clear_memory_state(int nid)
 {
+	node_clear_state(nid, N_MEMORY_COMPACTION);
 	node_clear_state(nid, N_MEMORY_PRIVATE);
 	node_clear_state(nid, N_MEMORY_COMMON);
 	node_clear_state(nid, N_MEMORY);

-- 
2.56.1



