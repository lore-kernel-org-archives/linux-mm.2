Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19406606B422
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xkbh/4oF
Received: by kanga.kvack.org (Postfix)
	id A60DA6B05BB; Fri, 11 Dec 2026 02:05:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9EA7D6B05C0; Fri, 11 Dec 2026 02:05:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B10C6B05BE; Fri, 11 Dec 2026 02:05:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B441D6B05DB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:31 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 09E93A84E7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
X-FDA: 85530816462.23.3424E55
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id D3B1AA0007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Xkbh/4oF";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972729;
	b=4XsaKzA4+RK54d57Gyh5z4zzfbwm5HiRf9vxkhqWFk9wuAPqEonp5m4tpNiMguniByixuv
	6MCM16vvsagnCMw+PdNth7VQKFssMsGE1LbUxWv2B47GR2/rmennE/QJQgYB+BHHoV7kAN
	8YneDmWAIBTQaNLrkk2ybz/+Gn/AWjE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972729;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ee79xbTJKgXU4YvTz1S2LPA9XzilalaBVfFAZEelRfs=;
	b=poFu/CFqKJQpqcjt4rKGZ8smAYo6FJ1vCsepHxHr0sX97yJFDdTeWgy5/d8ZN9PSjVWt5t
	IWxJN3VZiuKL5TRRDlZl/uffP2FQXpoZGsbEz/dWAFRXRMtRKCm+hYsSlDa/CyC2RmjyET
	0CHZ0VIWR1oGl7xkvg8WkykqYhTXWX0=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Xkbh/4oF";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D734448B5;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972728;
	b=QCRvGERgPc3Tgs22uMQG8VHvx7d0ilOtHuGeM93EPdG1UbNG2MnNttVNVborkqsbwfab
	 UcjPYgQ2i14hIjkdcA1ecK6VMt1R9zpG2bPHCXpjST23WEsmUgVCAqLfiWXcBEOsAfDhy
	 qVG0d2hqA17G0gaViS97kXlfYbGuav7HhElOb9pQyCBFh3aAnyrTz4w8Y4EiSYvbLXTuZ
	 WNHE+l/+HK3tQ6sgEFee87ipSIXuX73xNhLEzyjSm5HAHrl90jjZeM7ZJtZ6QYjZLHi+A
	 hM4ai/GDQuE9dyj2X8rSvz0T9IpKfUtRPA6vBpTbI9NSJ44MD0ahlJWGp8XyECsV1oA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972728;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ee79xbTJKgXU4YvTz1S2LPA9XzilalaBVfFAZEelRfs=;
	b=CWlGfnZgn1/wGxRrXGvhMTD4E+mv5xjHvyntgg95NF/SQa7jjsqI/uit7mEQsvv2/8CC
	 SLQgSiWWCVvF4ueAzVis31uYLIu5XJvafzsbAL0WoWH39XWHB6r03uMKJuO0nd3eAVqqJ
	 73t9YCOHo/4wk6jlzcBCmYjILaRgKFnAQ9MOoCIPxkh3p+C7LXDVd/Ui0Wyuk5Z1YEVpR
	 TKytsmzcEv4uobxaY8qDkEXnvSbF28u/Cl1fIuNsAEs8dx/8MSVFIUliEJm8RrWx+tx83
	 M4TMafmHmEL1HSnNLHtcmNO6mh2U70RRQWkNB5mCsglIuPgANUGCCjH6gUas+TE5HTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 12DEF1F00A11;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972728;
	bh=ee79xbTJKgXU4YvTz1S2LPA9XzilalaBVfFAZEelRfs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xkbh/4oF5tmHDILCIxTYkSELZeJRjbrEX+/2rcg+q5yqpLMpg/X7bfxcwPaWo5KrR
	 gksOS9QvZQGKvVOKJRF5rqO/fgue9Gm92BKaKgV3VgTl4HwOFLxY+ppA0maI3uPU0c
	 JGRV7hmP9i4SCLhPFZNjMfe5mFG8G/psDvHv+tsCPkEQpr84MPDxmn8subJv8MApd3
	 Ay3b3WBDOXdgkaEnjC9b7WIsBTOz2PAZgaofgOzg3UN8s40+/VpRGgGagIkTfI7mK4
	 nN5kEyl63HjZyFMVoC5QNsuE6XrrNvbM6Biw0+yDnp85u9x+/BWNoeAv4Ng+k6wmjm
	 JL/Ii+nlU/IaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3E71525E3;
	Fri, 11 Dec 2026 07:05:21 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:49 -0500
Subject: [PATCH v7 03/65] mm: introduce the common-memory node state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-3-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=6041;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=ajsO63VrYOt1/B86M9EiwRSYqxX+EUlgXltSDFFhAuY=;
 b=ovLhdxUamIutXOFpmjhe6ePwgZMkAZh8F1XnXuGWz17IjBoLmmMMjp7H69YEeulQkfb1rbbm6
 vEvvipUTbmOBFTQBPn75kVZ4KJQIjvN77tpDRQgOJF58abAH1ktAtpC
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: b7smcwj3tqnc7ogu8y4ryoa6bewuuhdt
X-Rspamd-Queue-Id: D3B1AA0007
X-HE-Tag: 1796972728-350150
X-HE-Meta: U2FsdGVkX18pD71gPTU0T0R/tv3dPKMjXeECd09/F600YkZol9U++Uo7MuMLM2p+duO8xTuDCm5Ij6cEf4u4nq6s3AEfnJMjGQ1Cc1ywCYVQLji23wRg6dgjpPGRQ5svrL9sUAjmxmC+D7WlLb+2Iz3a68vkrpVGiVOgERjrMbFzzi1A9I63mmT7oGsC1UkbtBZFGECyQyDxWIru52C+p7LorWMTjJbTh9pGHuobOIsLVeFSx1Kj92YaGCxvL2c4XfknnQ4XeIojzsf9Fs3roFEAwxGo+rtrMdTbJYXSLrFOrY3ju0yBX35R46k7MQCDo5JzdsfGxUVdzbwmXw+GQrnMiWG6yumJQmytWaRfLLMSigRMsqyVohpZSKwePE2CuFWzSg3UpI6RprGE+zY03AOiMIe9gfzkNzdECSk3s9eG8kEOLBHk686El07DGMU/W+8QNrLZZpyyT3xyLku/UN4b06GLNN7W4M+6eCey8Gw6gU5QKHZAp3ZcsM84eyfrv+qKcnOdWV75N1NCtx6KEifGA1HCRF+d6j9bIyENRskhFkKtYuPXBF8qqymTuhf1GtAlB8lpl5/8CBrC3qsY4/nvaIbo2l8T77F7GmNR5ivMjFoQm09y5hVmCnqJcCLt5FuA5SF3FhQigPkj4Vsp+WLdt25iqx11YOQHo0xovBunYhRwA8Fmo69k8h1Am/ynVih9NBI+vGNCGVT7nuTRy8M0nQzETj9JXhe336Y8BwNkBWOUFw+oy1bgSd3/BLLo+bhqG11r63kjv5PZ1en4LDyyifSn7lJ5Qqh3U9lePOwglhZs4UPRmt02SwyNhZA4qptve8PYHhQKgzRo65oib2IUFu+naQUgaR2/yV8xx7bzHkTFX6SxAJnUnoGQfZTOzX+2GJ4o1TsZRvmxLD0QNq6ZWwy1a7V9jsUY5D476bzuYYPmAtzHLwolu/Ga6jq39+zAzqTdfmmt92BQHdg
 8/mHIpXB
 AArp+ewDh36NtHNu1PeWbz5nb/xVCxoNbBeSpzgnuwPhainlewvuKaeT289wE1uOPyyq/PtL4BQpZs/VVMSy2BJ9zZM0x/02dWpcmPCGOk8ObKkG9a/HA7JeXLS/ZOlbMWZOLDm4Q8ZTn0J1Je4GdNIGb8DG8G3Z4Apxbd/dCalP4zyMijawduU2GPQrQiyDwf8md7nfIXuQM/Xi824+nvQz8JamplPG6Sur2fKl2KjxaaCmwXq2CjvOsiaMGpYGxEbw+udDk+FG5qQCd7c+OxyIfsWuGRF1UZkC0r0ogQ52qMMnk97cSncxgDKe1XytKcflv3dhJMhVAeifyyuXWmvibKq1aYK2IiOd+ARmYpFVW7+ZftHdBeq1OPKV+wvoFVK4QvZH89FuFbH5gtYcBDm5i0/7oynaxkvd/Xoh3HxafdcxWfC8z1uA5DMCguHfTT+WfqiQ+wiWbQTGF+q7YL6WTOfkmMPvFiw9LME/PBA7tsBwaCKG0AiSChu9H91QLrLP42+FVmPLZ1jz4OTSWvkUMD837jmIvHL2Mu6QomKE1w1PikU3eRT0CjA770fx6f4+iXDQXeXXdG9sAWyVRIFXlSx2lagmU+iNw9IRlkVuR8F9GApTcBZytRjejWN4v2V/3GQzWeaSDQQsmXV47hzo5Q6kM+Ial2e5mOngfRa2TTlKwLlEJqkcRjaAKlSrW47IdEmwa3d5ywAYdZstVTs+QIARSTwXUT0yKFzj97IOifvbj0pkVQNNNRGMx4eEB/7GN/V8dg3SVP8WRB5/3rham/gcNJTHD4zEPktvDB1ePEmWErFQ+vqzU9hFhev5K8iaKfftE9+mjsq4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

N_MEMORY is overloaded with two meanings:
  1) a node has memory.
  2) a node's memory is reachable via ordinary allocation or
     an arbitrary MM service may use that memory.

Allow N_MEMORY to mean #1, and introduce N_MEMORY_COMMON to mean #2.

N_MEMORY_COMMON nodes contain "common memory" capable of being managed
arbitrarily by the kernel MM based solely on zone membership. Following
commits convert relevant N_MEMORY users to N_MEMORY_COMMON.

Expose the state via `has_common_memory` so userspace can identify
the memory available to ordinary allocations and common MM services.

Add has_memory to the docs while we're here.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/ABI/stable/sysfs-devices-node | 17 +++++++++++++++++
 Documentation/mm/physical_memory.rst        |  8 +++++++-
 drivers/base/node.c                         |  2 ++
 include/linux/nodemask.h                    |  9 ++++++++-
 mm/page_alloc.c                             |  3 +++
 5 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-devices-node b/Documentation/ABI/stable/sysfs-devices-node
index 2d0e023f22a7..0a2cf3088233 100644
--- a/Documentation/ABI/stable/sysfs-devices-node
+++ b/Documentation/ABI/stable/sysfs-devices-node
@@ -10,6 +10,15 @@ Contact:	Linux Memory Management list <linux-mm@kvack.org>
 Description:
 		Nodes that are online.
 
+What:		/sys/devices/system/node/has_memory
+Date:		December 2012
+Contact:	Linux Memory Management list <linux-mm@kvack.org>
+Description:
+		Nodes that have memory.
+
+		This memory may or may not be reachable via standard
+		allocations, see has_common_memory for details.
+
 What:		/sys/devices/system/node/has_normal_memory
 Date:		October 2002
 Contact:	Linux Memory Management list <linux-mm@kvack.org>
@@ -29,6 +38,14 @@ Description:
 		Nodes that have regular or high memory.
 		Depends on CONFIG_HIGHMEM.
 
+What:		/sys/devices/system/node/has_common_memory
+Date:		November 2026
+Contact:	Linux Memory Management list <linux-mm@kvack.org>
+Description:
+		Nodes whose memory ordinary allocations may use without
+		requesting the node explicitly, and that kernel memory
+		management services manage.
+
 What:		/sys/devices/system/node/nodeX
 Date:		October 2002
 Contact:	Linux Memory Management list <linux-mm@kvack.org>
diff --git a/Documentation/mm/physical_memory.rst b/Documentation/mm/physical_memory.rst
index 2e67e8b23a99..86a7d6080535 100644
--- a/Documentation/mm/physical_memory.rst
+++ b/Documentation/mm/physical_memory.rst
@@ -168,7 +168,12 @@ nodes with particular properties as defined by ``enum node_states``:
   The node has regular or high memory. When ``CONFIG_HIGHMEM`` is disabled
   aliased to ``N_NORMAL_MEMORY``.
 ``N_MEMORY``
-  The node has memory(regular, high, movable)
+  The node has online memory (regular, high, movable).  This is a topology and
+  accounting state. Presence in this mask does not mean ordinary allocations
+  can use the node's memory. See ``N_MEMORY_COMMON``.
+``N_MEMORY_COMMON``
+  Ordinary allocations and memory management services may use the node's
+  memory.
 ``N_CPU``
   The node has one or more CPUs
 ``N_GENERIC_INITIATOR``
@@ -184,6 +189,7 @@ For example, for node 2 with normal memory and CPUs, bit 2 will be set in ::
   node_states[N_NORMAL_MEMORY]
   node_states[N_HIGH_MEMORY]
   node_states[N_MEMORY]
+  node_states[N_MEMORY_COMMON]
   node_states[N_CPU]
 
 For various operations possible with nodemasks please refer to
diff --git a/drivers/base/node.c b/drivers/base/node.c
index dcdc8626627a..cc6696d1390f 100644
--- a/drivers/base/node.c
+++ b/drivers/base/node.c
@@ -965,6 +965,7 @@ static struct node_attr node_state_attr[] = {
 	[N_HIGH_MEMORY] = _NODE_ATTR(has_high_memory, N_HIGH_MEMORY),
 #endif
 	[N_MEMORY] = _NODE_ATTR(has_memory, N_MEMORY),
+	[N_MEMORY_COMMON] = _NODE_ATTR(has_common_memory, N_MEMORY_COMMON),
 	[N_CPU] = _NODE_ATTR(has_cpu, N_CPU),
 	[N_GENERIC_INITIATOR] = _NODE_ATTR(has_generic_initiator,
 					   N_GENERIC_INITIATOR),
@@ -978,6 +979,7 @@ static struct attribute *node_state_attrs[] = {
 	&node_state_attr[N_HIGH_MEMORY].attr.attr,
 #endif
 	&node_state_attr[N_MEMORY].attr.attr,
+	&node_state_attr[N_MEMORY_COMMON].attr.attr,
 	&node_state_attr[N_CPU].attr.attr,
 	&node_state_attr[N_GENERIC_INITIATOR].attr.attr,
 	NULL
diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
index 90bdcffa42ea..c3b984105bd1 100644
--- a/include/linux/nodemask.h
+++ b/include/linux/nodemask.h
@@ -398,7 +398,14 @@ enum node_states {
 #else
 	N_HIGH_MEMORY = N_NORMAL_MEMORY,
 #endif
-	N_MEMORY,		/* The node has memory(regular, high, movable) */
+	/*
+	 * N_MEMORY indicates online memory exists on the node - it is used
+	 * to manage per-node meta-data and topology decisions.
+	 * N_MEMORY_COMMON indicates whether the node can satisfy arbitrary
+	 * allocations and whether a service should manage that node's folios.
+	 */
+	N_MEMORY,		/* the node has memory */
+	N_MEMORY_COMMON,	/* common pool (fallback zonelist) */
 	N_CPU,		/* The node has one or more cpus */
 	N_GENERIC_INITIATOR,	/* The node has one or more Generic Initiators */
 	NR_NODE_STATES
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 88d507f93b1a..ddb04b72a160 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -203,6 +203,7 @@ nodemask_t node_states[NR_NODE_STATES] __read_mostly = {
 	[N_HIGH_MEMORY] = { { [0] = 1UL } },
 #endif
 	[N_MEMORY] = { { [0] = 1UL } },
+	[N_MEMORY_COMMON] = { { [0] = 1UL } },
 	[N_CPU] = { { [0] = 1UL } },
 #endif	/* NUMA */
 };
@@ -211,10 +212,12 @@ EXPORT_SYMBOL(node_states);
 void __meminit node_set_memory_state(int nid)
 {
 	node_set_state(nid, N_MEMORY);
+	node_set_state(nid, N_MEMORY_COMMON);
 }
 
 void __meminit node_clear_memory_state(int nid)
 {
+	node_clear_state(nid, N_MEMORY_COMMON);
 	node_clear_state(nid, N_MEMORY);
 }
 

-- 
2.56.1



