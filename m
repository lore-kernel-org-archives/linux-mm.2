Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F4BD606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zs6lUAQV
Received: by kanga.kvack.org (Postfix)
	id CB2346B05B9; Fri, 11 Dec 2026 20:11:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C61C96B05BB; Fri, 11 Dec 2026 20:11:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B29986B05BA; Fri, 11 Dec 2026 20:11:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7571A6B05B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:11:50 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D903C160BCF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:48 +0000 (UTC)
X-FDA: 85533553896.12.DC40015
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2875C180009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:47 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Zs6lUAQV;
	spf=pass (imf06.hostedemail.com: domain of 3UZ8cawsKCGINAMANGULATIGOOGLE.COMLINUX-MMKVACK.ORG@flex--namangulati.bounces.google.com designates 209.85.128.197 as permitted sender) smtp.mailfrom=3UZ8cawsKCGINAMANGULATIGOOGLE.COMLINUX-MMKVACK.ORG@flex--namangulati.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037907;
	b=vfTVgredW0Y0Wn4t8rf2wgD4Re3xqqVhbrRkfKD0g0GgG/J1Vu+ZggFbXRQxSjpo3VPedq
	RE1/sg3Y7BQuGaYZvclpryID/Dx/hK4jvrJ4BY8/9l+D5SRd8QXUcXOvNryZCxAD/BN2xr
	dgwRKeQdmYclzpXv7Fd9P0aZo5jHa+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037907;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CdWwdCBd739tihQvv5+CnH9cIw51Os4maeK3rE0m1Xw=;
	b=CEXq1Kp/HNlVHjC0XG+yLn4gu23sboGN109U3bOBtRHCZba7R74GSsISnoFAQ2ecSiDU1v
	VYj9eDrI+QZiSdmaf0EFyi6Ftbr79b1Y6mCwAtf0nl2LIG87TXH26a0qYwOwakgksqR3hV
	Oct4Vj1ZW5GqD/vhRipyXR85X6Vfe/w=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Zs6lUAQV;
	spf=pass (imf06.hostedemail.com: domain of 3UZ8cawsKCGINAMANGULATIGOOGLE.COMLINUX-MMKVACK.ORG@flex--namangulati.bounces.google.com designates 209.85.128.197 as permitted sender) smtp.mailfrom=3UZ8cawsKCGINAMANGULATIGOOGLE.COMLINUX-MMKVACK.ORG@flex--namangulati.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b35b88aa94so21564757b3.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037906; x=1797642706; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdWwdCBd739tihQvv5+CnH9cIw51Os4maeK3rE0m1Xw=;
        b=Zs6lUAQVdlwJ4ihd628uEB/om6xo9rKWiPKF/4yj4nttzH20g1te+dIheljJUP/fhP
         NXx97xIo7e1gV1Nhr9DjSatWZpN3EA5LbQm76p1bjVl5gnLypak3l5rruVZykOsS3z6h
         07RLhtf4qT/w99M9stssnJA5nBTmRQUwxsQKzWqyKSYHtB583R/+017hKZ2ieLfKvB8v
         vVS5yM1FizFC+HIOfC+W0wZp4CR/YTMkr7abgfH4wwQoVopn86HE2xM4vQkYmPCa56PB
         WhcPqOPavLsmA66bd/Vl6h2xgmk91dcGK2sytRMvlaxQmucvhek2lK/huF/N3Mo8Wwbv
         47HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037906; x=1797642706;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CdWwdCBd739tihQvv5+CnH9cIw51Os4maeK3rE0m1Xw=;
        b=ZOTvSlyJ7ekdEndQHtmEurVty9c3hxLLIE8k8//xy8sjZR1LZGcYFsU2lO/UOdAjID
         1wMTRCQKYHdkjMQLWJG4Z1IZnHgihJ4UU6gQpxjhpNDV8DrN9ISPdcj6vgv1TNxXeV8U
         ZfuVH9PblGmtVuS0d5G0UyzAdgXgr+OcfsXYnz/Y3tBIcpiLpbVMrLBZv+vYF2OL1HFg
         H7XWaBItFNyyjPoANU6rlI2KosZGkHb/GgmWQC73Y+3XwGLO3XkZepAHgEwHsCZORz5D
         rsrmSdjuuwSMaHmZWJQTwyHETy5OhXQwQgZ4BsktE9LLCWBaDoZasJv9B+htXy7y6CVP
         GYFg==
X-Gm-Message-State: AB4q+uEXEk1GlkmxksUdMyLgYG24JUtLjaB82REjo8aybFJ1fPf/bF+s
	UVURwd1MzXOEsMkrfr4wYV5yS5/fuyMPL8XlJiITWD/wwLaC3gRtVTdPugUO7cV2n0WW1ygOPER
	QKXWVflt4mI+p9r0DVMYWGyM7AQ==
X-Received: from ywbnh11.prod.google.com ([2002:a05:690c:5c0b:b0:8b4:d8f1:cc68])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690c:dc8:b0:8b3:a12:2 with SMTP id 00721157ae682-8b75ea91c99mr17265037b3.32.1797037905887;
 Fri, 11 Dec 2026 17:11:45 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:07 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-6-namangulati@google.com>
Subject: [RFC net-next 5/8] net: netdev_dma: Add the netdev_dma page-pool
 hugepage memory provider
From: Naman Gulati <namangulati@google.com>
To: netdev@vger.kernel.org
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mina Almasry <almasrymina@google.com>, Willem de Bruijn <willemb@google.com>, 
	Luigi Rizzo <lrizzo@google.com>, Naman Gulati <namangulati@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2875C180009
X-Rspam-User:
X-Stat-Signature: sdnr6ff7irg9eraic5n1frrqtbw5tn68
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797037907-123745
X-HE-Meta: U2FsdGVkX18WVpABBpTpypRt0xenYc4f3nJKZUgtU1QEa7tPqLJGNlIpRyNQT3JI6s9hNkpp26Bp8/YPboo1iUgsgFp2XRSSXj7bE7PXNl+0RB0M9BTjaxCv3FXimFiBeBrW1vgCNRBEsj1clgNOKnxR664VYHpgHKgQyLT6iyjwh2NRmb7bZswKOMH9l3WVI2CTVlIJNZfNpY3U7mhZUaVZ2NWOu/KYcYFm/bgsLnqci3WouMb5tRACFIyZJiDGEQ3bShcr4S+Z3vk14l3dv/G/PygT0DgLytMLqW/UhZMwGsSSp4kr5qxNcCerv8AgjLk5mT7CBKveRuKdh7icVZM7Tn8AH8RfdMhGFSOiRIQK5HDocflOoRlzN9M8HZ8rQouVsjPyGcD4E3+IB33PWQPE1tQzn5OIthVGvZRVTJYpPm2CcPApvllFIwU2v/xKOOApnOaeaU/b+oX/h5LvrpL+34YROH6bbyp5byLj+yFGJ18oXLmhOYrOUVwposOn1eLxigSKxD7spXnyKA6OsdFupKY5a/uzWsb3ZX0D/XwjvJKvKKE/d++Mc+yAcMUsaYHSkbRCZFqh1BzcqdpLI/U2DTuFkC5USSqfZqOepietiTUF7Lq5A6uywpiYkY7cX6AnH5eCidfrbNlsK/5xuOQ86r7Ja7z1SOpgHox2P5uwPMOW0KGUHygr13CywXUpu9HVD24VRo/dCrJtwrUoucl8A8XAiArT8ad/DkJr8u339DvqK/Dykr0hQQCOqeMmQQB0lCRebIfVWN2fIG8q/8AwOkPyiY8IDxk3avNhsALh46C6T8X5FyxVJcL4RrgqOz/sXtRpqE7TLX5rxG1m7fncZTkSikWA2O30D5D1TuCrWWLYxpyrgszfVCHx38a4cgN3enMaf1CNL48ZWfwVLK/mgTRxvFMumUr/61qlFwqgncaN0JYhmlkQb88SERgGfoqRNwI4snK8fFaHwSb
 roEqb8+d
 /kK5+VA7h9Jng/ut72ApY2WcQpuCRr4LZMWy6xj8+VwscsvMNWZ4HW1s2wcAOcN6EPS/zzd4sAy6SThzcHSDfY9Jl/1BeCGS7qnZlfHz2+2fYOrj53M+bek3ez4EA0FYA1UMPG9pj3pqD9CKJiFJ+tbAdYyy83VJfhmsBb4khdnGwt2QnKrc5x95X3qKh5aMozEfe2lBuvGqodhtI/EHD6d24uVxd7QrlnnqyVaEPIlbYSH4B97CG+AKINlOWoatXSN0qW+3cOpk8ef8FBh+LU6zktPLjJTKzeiQVG4Kf57cCPQhzPIkO+CeQVJKjJOZluckOYnOpRqwwguel6SuxSzcmprZaNGdFtszEMZC64YwZJ7AtA6NgoAhiEgZHqrveSrJPF2N+v8XbPRgdjRg2/4O6vU2sY/aLz0vcV/+y+sliywp6OEZbKvDLbv2wnaJSARfCfoOIA9doooGs+RCOZvELvoVkUoAGx1bkJ/dX5aut+v9ol0vyyHqxAi6N0uUZsJjSOxYDgkt2pYcwSIkdw6uyyRMBAa0z31y4GMMHpXz7tLvrg/YhQWRPKOkc2FRpKaLQUZ4wRvN69kUvCJ60Fih3d9Xfd/WpieFPn91cuPby+EiKeK4NwlPjHyjxYPIQ43YuMXvgaMG50zRBlmnRHtVlNHLxh2LV9R+ercNLZWB162UwVRML5Lv//Ll8aRtX9IsKjNdpH7+233d2k6GqmUHS2Y5ngZh9SbTBRWw3XozGG2vBgnN9/VIMAkN+IYSZgZioQtlS/8wU4XOFbydvHzfif9lIo1/T+1tHf3imIG6R6WiWTzKFFAbfqr+PNrY3JCSUlO1boQZt78dK2Xax7EPCg0IboCMrxTEKE5c4ePUlS0ZzRU647QHEOM+V5ezPFgrmTawPeouwngqjA5pfRagfLWp8dnPUYnaj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev_dma is an allocator of premapped chunks for page pools to build
on. A chunk is a naturally aligned 2 MiB block: it is allocated whole,
mapped for one device, and then split into pages of the pool's order
that are handed out and released one by one. The DMA address of each
page is the address of the block plus its offset, and is stored in
page->dma_addr as page_pool does. An IOMMU can map such a block with a
single entry.

Each page pool that uses the provider has its own set of chunks:

- netdev_dma_get_pages() hands out free pages, using up one chunk before
  the next, and creates a chunk when there are none. It never sleeps, if
  chunk creation fails, it falls back to the standard page-pool slowpath
  allocator to allocate and map single pages.
- netdev_dma_release_netmem() takes a page back and clears its page_pool
  fields. A page that still has other references becomes an orphan: the
  set keeps its own reference, so that the device cannot write to the page
  after it was freed and reused, and the page stays unused until its chunk
  is freed.
- A chunk none of whose pages is handed out is unmapped and freed at once,
  unless it is the only chunk with free pages. Order-0 pages go back with
  __free_contig_range(), which returns contiguous runs to the page
  allocator, and compound pages with put_page().
- netdev_dma_scrub() unmaps every chunk for good, for when the device goes
  away while pages are still handed out. Those chunks are freed when their
  last page comes back. It does not sleep.

Releases find the chunk of a page by its block number in an xarray. All
changes to a set happen under its spinlock, which is taken with BHs
disabled, as releases come from softirq and from process context.

The provider is off by default and switched on with the new sysctl
net.core.netdev_dma_provider. The value is read when a page pool is
created: writing it affects pools created afterwards, and existing pools
keep what they have. Drivers need no change.

When the switch is on, page_pool_init() attaches the provider to a pool
if its queue has no provider bound. Devices whose mappings of 2 MiB would
bounce (dma_max_mapping_size()), for example because they cannot reach
all memory, are left alone.

Each pool has its own set of chunks. When the pool's caches are empty, the
provider takes up to PP_ALLOC_CACHE_REFILL free chunk pages, sets them up
as page_pool's slow path does and syncs them for the device if the pool
asks for it.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 Documentation/admin-guide/sysctl/net.rst |  27 ++
 net/core/dev.h                           |   1 +
 net/core/netdev_dma.h                    |   9 +
 net/core/netdev_dma.c                    | 506 +++++++++++++++++++++++
 net/core/page_pool.c                     |  12 +-
 net/core/sysctl_net_core.c               |  11 +
 net/core/Makefile                        |   2 +-
 7 files changed, 564 insertions(+), 4 deletions(-)
 create mode 100644 net/core/netdev_dma.h
 create mode 100644 net/core/netdev_dma.c

diff --git a/Documentation/admin-guide/sysctl/net.rst b/Documentation/admin-guide/sysctl/net.rst
index fe43e85959583..8ab318c2bab2b 100644
--- a/Documentation/admin-guide/sysctl/net.rst
+++ b/Documentation/admin-guide/sysctl/net.rst
@@ -474,6 +474,33 @@ historical importance.
 
 Default: 0
 
+netdev_dma_provider
+-------------------
+
+If set to 1, receive page pools take their pages from 2 MiB blocks, each
+mapped for the device once, instead of mapping and unmapping every page.
+Behind an IOMMU this takes far fewer IOMMU mappings and IOTLB entries; in any
+case the pages of a pool come from fewer, physically contiguous allocations.
+In exchange, memory goes back to the system only a whole block at a time, once
+none of its pages is in use, so a pool can keep close to the most memory it
+ever used until it is destroyed. And the device can reach every page of a
+block while the block is mapped, including pages that left the pool while
+still in use elsewhere, for example by zero copy receive or splice, which are
+unmapped at once otherwise. A pool falls back to single pages when no free
+2 MiB block is available.
+
+Only pools that map pages smaller than 2 MiB for receive only are affected,
+and not those of queues with a memory provider bound by user space, such as
+devmem or io_uring zero copy receive.
+
+The value is read when a page pool is created. Changing it affects pools
+created afterwards, for example when an interface is brought up or its rings
+or queues are reconfigured; existing pools keep what they have.
+
+Present only in kernels built with CONFIG_PAGE_POOL.
+
+Default: 0 (off)
+
 2. /proc/sys/net/unix - Parameters for Unix domain sockets
 ----------------------------------------------------------
 
diff --git a/net/core/dev.h b/net/core/dev.h
index 4e9e8cd156977..3e4cb4fbeca95 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -95,6 +95,7 @@ extern int		netdev_unregister_timeout_secs;
 extern int		weight_p;
 extern int		dev_weight_rx_bias;
 extern int		dev_weight_tx_bias;
+extern int		sysctl_netdev_dma_provider;
 extern u8		netdev_rss_key[NETDEV_RSS_KEY_LEN] __read_mostly;
 extern bool		netdev_rss_key_initialized;
 
diff --git a/net/core/netdev_dma.h b/net/core/netdev_dma.h
new file mode 100644
index 0000000000000..724513244b703
--- /dev/null
+++ b/net/core/netdev_dma.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __NET_CORE_NETDEV_DMA_H
+#define __NET_CORE_NETDEV_DMA_H
+
+struct page_pool;
+
+void netdev_dma_attach(struct page_pool *pool);
+
+#endif /* __NET_CORE_NETDEV_DMA_H */
diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
new file mode 100644
index 0000000000000..28ea6b8b3a9d8
--- /dev/null
+++ b/net/core/netdev_dma.c
@@ -0,0 +1,506 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Page pool memory provider backed by premapped 2 MiB chunks.
+ *
+ * Each chunk is a 2 MiB block, aligned to 2 MiB, mapped for one device with a
+ * single dma_map_page_attrs() and split into pages of the pool's order. Page i
+ * of a chunk is at the chunk's DMA address plus i times the size of a page.
+ *
+ * A page is free (held by the provider alone), issued (handed out to the
+ * page_pool with page->dma_addr set), or an orphan (returned by the page_pool
+ * while external references remain). The provider keeps its own reference on
+ * an orphan so the device never writes to a page that was freed and reused.
+ * An orphan is not handed out again, and is freed with its chunk.
+ *
+ * A chunk none of whose pages is issued is unused and is unmapped and freed
+ * immediately, unless it is the only chunk with free pages.
+ *
+ * When net.core.netdev_dma_provider is set, page_pool attaches this provider
+ * to pools that map pages smaller than 2 MiB for receive only, for a netdev,
+ * unless their queue has a provider already. Each pool has its own chunks.
+ * When no chunk page can be had, the pool gets single pages from page_pool's
+ * own slow path, which maps, tracks and unmaps them as usual.
+ */
+
+#include <linux/bitmap.h>
+#include <linux/bits.h>
+#include <linux/build_bug.h>
+#include <linux/dma-mapping.h>
+#include <linux/gfp.h>
+#include <linux/list.h>
+#include <linux/mm.h>
+#include <linux/nodemask.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/topology.h>
+#include <linux/xarray.h>
+#include <net/net_debug.h>
+#include <net/page_pool/memory_provider.h>
+#include <trace/events/page_pool.h>
+
+#include "dev.h"
+#include "netdev_dma.h"
+#include "page_pool_priv.h"
+
+#define NETDEV_DMA_CHUNK_SIZE	SZ_2M
+#define NETDEV_DMA_CHUNK_ORDER	(21 - PAGE_SHIFT)
+#define NETDEV_DMA_CHUNK_PAGES	BIT(NETDEV_DMA_CHUNK_ORDER)
+
+#define NETDEV_DMA_ATTRS	(DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING)
+
+int sysctl_netdev_dma_provider __read_mostly;
+
+struct netdev_dma_chunk {
+	struct page		*base;		/* first page of the block */
+	dma_addr_t		dma;		/* valid while mapped */
+	unsigned int		order;		/* of its pages */
+	bool			mapped;		/* false only after scrub */
+	unsigned int		nr_free;	/* pages ready to hand out */
+	unsigned int		nr_orphans;	/* released with other refs */
+	struct list_head	list;		/* priv->partial, or to free */
+	DECLARE_BITMAP(free, NETDEV_DMA_CHUNK_PAGES);
+};
+
+/* Per-page_pool state stored in pool->mp_priv */
+struct netdev_dma_priv {
+	spinlock_t		lock;		/* priv and its chunks */
+	struct list_head	partial;	/* mapped, with free pages */
+	struct xarray		chunks;		/* by pfn >> chunk order */
+	bool			dead;		/* unmapped for good by scrub */
+};
+
+static unsigned long netdev_dma_chunk_key(const struct page *page)
+{
+	return page_to_pfn(page) >> NETDEV_DMA_CHUNK_ORDER;
+}
+
+/* Number of pages in @chunk */
+static unsigned int netdev_dma_chunk_pages(const struct netdev_dma_chunk *chunk)
+{
+	return NETDEV_DMA_CHUNK_PAGES >> chunk->order;
+}
+
+static unsigned int netdev_dma_page_idx(const struct netdev_dma_chunk *chunk,
+					const struct page *page)
+{
+	return (page_to_pfn(page) & (NETDEV_DMA_CHUNK_PAGES - 1)) >>
+	       chunk->order;
+}
+
+static struct page *netdev_dma_chunk_page(const struct netdev_dma_chunk *chunk,
+					  unsigned int idx)
+{
+	return chunk->base + (idx << chunk->order);
+}
+
+/* The pool's node, or the local one if it has none or no memory */
+static int netdev_dma_pool_nid(const struct page_pool *pool)
+{
+	int nid = pool->p.nid;
+
+	if (nid == NUMA_NO_NODE || !node_state(nid, N_MEMORY))
+		nid = numa_mem_id();
+	return nid;
+}
+
+static bool netdev_dma_chunk_unused(const struct netdev_dma_chunk *chunk)
+{
+	return (chunk->nr_free + chunk->nr_orphans) ==
+	       netdev_dma_chunk_pages(chunk);
+}
+
+/*
+ * The page allocator leaves free list pointers where page_pool keeps its
+ * signature and pool, which would also read as the pfmemalloc flag.
+ */
+static void netdev_dma_init_page(struct page *page)
+{
+	netmem_ref netmem = page_to_netmem(page);
+
+	page->pp_magic = 0;
+	netmem_set_pp(netmem, NULL);
+	netmem_set_dma_addr(netmem, 0);
+}
+
+/* Allocate and map a block on @nid without reclaim or compaction */
+static struct netdev_dma_chunk *
+netdev_dma_create_chunk(struct page_pool *pool, int nid, gfp_t gfp)
+{
+	gfp_t block_gfp = (gfp & (__GFP_DMA | __GFP_DMA32)) | __GFP_THISNODE |
+			  __GFP_NORETRY | __GFP_NOWARN | __GFP_NOMEMALLOC;
+	struct netdev_dma_chunk *chunk;
+	struct page *base;
+	dma_addr_t dma;
+	unsigned int i;
+
+	base = alloc_pages_node(nid, block_gfp, NETDEV_DMA_CHUNK_ORDER);
+	if (!base)
+		return NULL;
+	chunk = kzalloc_node(sizeof(*chunk), GFP_NOWAIT | __GFP_NOWARN, nid);
+	if (!chunk)
+		goto free_block;
+	dma = dma_map_page_attrs(pool->p.dev, base, 0, NETDEV_DMA_CHUNK_SIZE,
+				 pool->p.dma_dir, NETDEV_DMA_ATTRS);
+	if (dma_mapping_error(pool->p.dev, dma))
+		goto free_chunk;
+
+	chunk->base = base;
+	chunk->order = pool->p.order;
+	if (!chunk->order)
+		split_page(base, NETDEV_DMA_CHUNK_ORDER);
+	else if (split_page_compound(base, NETDEV_DMA_CHUNK_ORDER,
+				     chunk->order))
+		goto unmap;	/* someone holds a speculative reference */
+	for (i = 0; i < netdev_dma_chunk_pages(chunk); i++) {
+		struct page *page = netdev_dma_chunk_page(chunk, i);
+
+		netdev_dma_init_page(page);
+		/* split_page_compound() returns its pages frozen */
+		if (chunk->order)
+			page_ref_unfreeze(page, 1);
+	}
+	chunk->dma = dma;
+	chunk->mapped = true;
+	chunk->nr_free = netdev_dma_chunk_pages(chunk);
+	bitmap_fill(chunk->free, netdev_dma_chunk_pages(chunk));
+	INIT_LIST_HEAD(&chunk->list);
+	return chunk;
+
+unmap:
+	dma_unmap_page_attrs(pool->p.dev, dma, NETDEV_DMA_CHUNK_SIZE,
+			     pool->p.dma_dir, NETDEV_DMA_ATTRS);
+free_chunk:
+	kfree(chunk);
+free_block:
+	__free_pages(base, NETDEV_DMA_CHUNK_ORDER);
+	return NULL;
+}
+
+/* Under the lock only, so that netdev_dma_scrub() cannot miss an unmap */
+static void netdev_dma_unmap_chunk(struct page_pool *pool,
+				   struct netdev_dma_chunk *chunk)
+{
+	struct netdev_dma_priv *priv = pool->mp_priv;
+
+	lockdep_assert_held(&priv->lock);
+	if (!chunk->mapped)
+		return;
+	chunk->mapped = false;
+	dma_unmap_page_attrs(pool->p.dev, chunk->dma, NETDEV_DMA_CHUNK_SIZE,
+			     pool->p.dma_dir, NETDEV_DMA_ATTRS);
+}
+
+/*
+ * Take @chunk out of @pool, unmapped, onto @dead, to be freed once the lock is
+ * dropped. It leaves the xarray before its pages can be freed and reused.
+ */
+static void netdev_dma_retire_chunk(struct page_pool *pool,
+				    struct netdev_dma_chunk *chunk,
+				    struct list_head *dead)
+{
+	struct netdev_dma_priv *priv = pool->mp_priv;
+
+	lockdep_assert_held(&priv->lock);
+	list_move(&chunk->list, dead);
+	netdev_dma_unmap_chunk(pool, chunk);
+	xa_erase(&priv->chunks, netdev_dma_chunk_key(chunk->base));
+}
+
+/*
+ * Drop the provider's reference to each page of unmapped chunks, and free them.
+ * Order-0 pages without other references go back to the page allocator in
+ * runs; compound pages, which __free_contig_range() does not take, one by one.
+ */
+static void netdev_dma_free_chunk(struct list_head *dead)
+{
+	struct netdev_dma_chunk *chunk, *tmp;
+	unsigned int i;
+
+	list_for_each_entry_safe(chunk, tmp, dead, list) {
+		if (!chunk->order)
+			__free_contig_range(page_to_pfn(chunk->base),
+					    NETDEV_DMA_CHUNK_PAGES);
+		else
+			for (i = 0; i < netdev_dma_chunk_pages(chunk); i++)
+				put_page(netdev_dma_chunk_page(chunk, i));
+		kfree(chunk);
+	}
+	INIT_LIST_HEAD(dead);
+}
+
+static void netdev_dma_put_free_page(struct netdev_dma_priv *priv,
+				     struct netdev_dma_chunk *chunk,
+				     unsigned int idx)
+{
+	lockdep_assert_held(&priv->lock);
+	__set_bit(idx, chunk->free);
+	chunk->nr_free++;
+	if (!chunk->mapped)
+		return;
+	if (list_empty(&chunk->list))
+		list_add(&chunk->list, &priv->partial);
+}
+
+/* Take up to @nr free pages, using up the first chunk on @partial first */
+static unsigned int netdev_dma_pop_free_pages(struct netdev_dma_priv *priv,
+					      struct page **pages,
+					      unsigned int nr)
+{
+	struct netdev_dma_chunk *chunk;
+	unsigned int n = 0, idx;
+	struct page *page;
+	dma_addr_t dma;
+
+	lockdep_assert_held(&priv->lock);
+	while (n < nr && !list_empty(&priv->partial)) {
+		chunk = list_first_entry(&priv->partial,
+					 struct netdev_dma_chunk, list);
+		do {
+			idx = find_first_bit(chunk->free,
+					     netdev_dma_chunk_pages(chunk));
+			__clear_bit(idx, chunk->free);
+			page = netdev_dma_chunk_page(chunk, idx);
+			dma = chunk->dma +
+			      ((dma_addr_t)idx << (PAGE_SHIFT + chunk->order));
+			page_pool_set_dma_addr_netmem(page_to_netmem(page),
+						      dma);
+			pages[n++] = page;
+		} while (--chunk->nr_free && n < nr);
+		if (!chunk->nr_free)
+			list_del_init(&chunk->list);
+	}
+	return n;
+}
+
+/*
+ * No free page is left: create a chunk on @nid and take up to @nr pages from
+ * it. Only __GFP_DMA and __GFP_DMA32 of @gfp are used for the chunk.
+ */
+static noinline unsigned int netdev_dma_add_chunk(struct page_pool *pool,
+						  int nid, gfp_t gfp,
+						  struct page **pages,
+						  unsigned int nr)
+{
+	struct netdev_dma_priv *priv = pool->mp_priv;
+	struct netdev_dma_chunk *chunk;
+	unsigned int n = 0;
+	LIST_HEAD(dead);
+
+	chunk = netdev_dma_create_chunk(pool, nid, gfp);
+	if (!chunk)
+		return 0;
+
+	spin_lock_bh(&priv->lock);
+	if (priv->dead ||
+	    xa_insert(&priv->chunks, netdev_dma_chunk_key(chunk->base), chunk,
+		      GFP_NOWAIT | __GFP_NOWARN)) {
+		netdev_dma_unmap_chunk(pool, chunk);
+		list_add(&chunk->list, &dead);
+	} else {
+		list_add(&chunk->list, &priv->partial);
+		n = netdev_dma_pop_free_pages(priv, pages, nr);
+	}
+	spin_unlock_bh(&priv->lock);
+	netdev_dma_free_chunk(&dead);
+	return n;
+}
+
+/*
+ * Get up to @nr free pages, with page->dma_addr set. A chunk is created on
+ * @nid only when there is no free page.
+ */
+static unsigned int netdev_dma_get_pages(struct page_pool *pool, int nid,
+					 gfp_t gfp, struct page **pages,
+					 unsigned int nr)
+{
+	struct netdev_dma_priv *priv = pool->mp_priv;
+	unsigned int n;
+
+	spin_lock_bh(&priv->lock);
+	n = netdev_dma_pop_free_pages(priv, pages, nr);
+	spin_unlock_bh(&priv->lock);
+	if (likely(n))
+		return n;
+
+	return netdev_dma_add_chunk(pool, nid, gfp, pages, nr);
+}
+
+static netmem_ref netdev_dma_alloc_netmems(struct page_pool *pool, gfp_t gfp)
+{
+	/* The alloc cache is empty: fill it in place, as the slow path does */
+	struct page **pages = (struct page **)pool->alloc.cache;
+	unsigned int n, i;
+
+	n = netdev_dma_get_pages(pool, netdev_dma_pool_nid(pool), gfp, pages,
+				 PP_ALLOC_CACHE_REFILL);
+	if (!n)
+		return __page_pool_alloc_netmems_slow(pool, gfp);
+
+	for (i = 0; i < n; i++) {
+		netmem_ref netmem = page_to_netmem(pages[i]);
+
+		page_pool_set_pp_info(pool, netmem);
+		if (pool->dma_sync && dma_dev_need_sync(pool->p.dev))
+			dma_sync_single_range_for_device(pool->p.dev,
+							 page_pool_get_dma_addr_netmem(netmem),
+							 pool->p.offset,
+							 pool->p.max_len,
+							 pool->p.dma_dir);
+		pool->pages_state_hold_cnt++;
+		trace_page_pool_state_hold(pool, netmem,
+					   pool->pages_state_hold_cnt);
+	}
+	pool->alloc.count = n;
+	return pool->alloc.cache[--pool->alloc.count];
+}
+
+/*
+ * Take a chunk page back and clear its page_pool fields. Returns true for a
+ * page from page_pool's slow path, which page_pool then unmaps and frees.
+ */
+static bool netdev_dma_release_netmem(struct page_pool *pool, netmem_ref netmem)
+{
+	struct netdev_dma_priv *priv = pool->mp_priv;
+	struct page *page = netmem_to_page(netmem);
+	struct netdev_dma_chunk *chunk;
+	unsigned int idx;
+	LIST_HEAD(dead);
+
+	/*
+	 * An issued page keeps its chunk alive, and any other page is not
+	 * found, as a chunk leaves the xarray before its pages are freed.
+	 */
+	chunk = xa_load(&priv->chunks, netdev_dma_chunk_key(page));
+	if (!chunk)
+		return true;
+	idx = netdev_dma_page_idx(chunk, page);
+
+	/* Before the page is free: an alloc may hand it out right away */
+	page_pool_clear_pp_info(netmem);
+	page_pool_set_dma_addr_netmem(netmem, 0);
+
+	spin_lock_bh(&priv->lock);
+	/* Released twice? */
+	DEBUG_NET_WARN_ON_ONCE(test_bit(idx, chunk->free));
+	if (page_ref_count(page) == 1)
+		netdev_dma_put_free_page(priv, chunk, idx);
+	else
+		chunk->nr_orphans++;
+	/*
+	 * Keep an unused chunk if it is the only one with free pages. Else,
+	 * when a ring drains between bursts, the chunk would be unmapped and
+	 * freed, and the next alloc would allocate and map a new one.
+	 */
+	if (netdev_dma_chunk_unused(chunk) &&
+	    (priv->dead || chunk->nr_orphans ||
+	     !list_is_singular(&priv->partial)))
+		netdev_dma_retire_chunk(pool, chunk, &dead);
+	spin_unlock_bh(&priv->lock);
+	netdev_dma_free_chunk(&dead);
+	return false;
+}
+
+/* Allocate and set up the pool's own state. May sleep. */
+static int netdev_dma_init(struct page_pool *pool)
+{
+	int nid = netdev_dma_pool_nid(pool);
+	struct netdev_dma_priv *priv;
+
+	priv = kzalloc_node(sizeof(*priv), GFP_KERNEL, nid);
+	if (!priv)
+		return -ENOMEM;
+
+	spin_lock_init(&priv->lock);
+	INIT_LIST_HEAD(&priv->partial);
+	xa_init(&priv->chunks);
+
+	pool->mp_priv = priv;
+	pool->readable = true;
+	return 0;
+}
+
+/*
+ * The pool is being destroyed: unmap every chunk for good, before the device
+ * goes. Chunks with pages still issued are freed when their last page comes
+ * back.
+ */
+static void netdev_dma_scrub(struct page_pool *pool)
+{
+	struct netdev_dma_priv *priv = pool->mp_priv;
+	struct netdev_dma_chunk *chunk;
+	unsigned long key = 0;
+	LIST_HEAD(dead);
+
+	spin_lock_bh(&priv->lock);
+	priv->dead = true;
+	/* Look each chunk up under the lock: a release may free it meanwhile */
+	while ((chunk = xa_find(&priv->chunks, &key, ULONG_MAX, XA_PRESENT))) {
+		if (netdev_dma_chunk_unused(chunk)) {
+			netdev_dma_retire_chunk(pool, chunk, &dead);
+		} else {
+			netdev_dma_unmap_chunk(pool, chunk);
+			list_del_init(&chunk->list);
+		}
+		spin_unlock_bh(&priv->lock);
+		netdev_dma_free_chunk(&dead);
+		key++;
+		spin_lock_bh(&priv->lock);
+	}
+	spin_unlock_bh(&priv->lock);
+}
+
+/* None of the pool's pages is issued any more */
+static void netdev_dma_destroy(struct page_pool *pool)
+{
+	struct netdev_dma_priv *priv = pool->mp_priv;
+
+	WARN_ON_ONCE(!xa_empty(&priv->chunks));
+	xa_destroy(&priv->chunks);
+	kfree(priv);
+	pool->mp_priv = NULL;
+}
+
+static int netdev_dma_nl_fill(void *mp_priv, struct sk_buff *rsp,
+			      struct netdev_rx_queue *rxq)
+{
+	return 0;
+}
+
+static const struct memory_provider_ops netdev_dma_ops = {
+	.alloc_netmems	= netdev_dma_alloc_netmems,
+	.release_netmem	= netdev_dma_release_netmem,
+	.init		= netdev_dma_init,
+	.destroy	= netdev_dma_destroy,
+	.scrub		= netdev_dma_scrub,
+	.nl_fill	= netdev_dma_nl_fill,
+};
+
+static bool netdev_dma_pool_eligible(const struct page_pool *pool)
+{
+	struct device *dev = pool->p.dev;
+
+	BUILD_BUG_ON(PAGE_SHIFT > 21);
+
+	/* page->dma_addr may be too small for a chunk page's DMA address */
+	if (NETMEM_32BIT_ARCH_WITH_64BIT_DMA)
+		return false;
+	/* Not for control queues, XDP_TX pools or pages as large as a chunk */
+	if (!pool->dma_map || pool->p.order >= NETDEV_DMA_CHUNK_ORDER ||
+	    pool->p.dma_dir != DMA_FROM_DEVICE || !pool->slow.netdev ||
+	    get_order(NETDEV_DMA_CHUNK_SIZE) > MAX_PAGE_ORDER)
+		return false;
+	/* Larger mappings would bounce, e.g. if not all RAM is reachable */
+	return dma_max_mapping_size(dev) >= NETDEV_DMA_CHUNK_SIZE;
+}
+
+/*
+ * Called by page_pool_init() for a pool without a provider. Leaves the pool
+ * alone if net.core.netdev_dma_provider is off or the pool is not eligible.
+ */
+void netdev_dma_attach(struct page_pool *pool)
+{
+	if (READ_ONCE(sysctl_netdev_dma_provider) &&
+	    netdev_dma_pool_eligible(pool))
+		pool->mp_ops = &netdev_dma_ops;
+}
diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index 54a22c72e4df4..41259eb738a63 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -29,6 +29,7 @@
 
 #include "dev.h"
 #include "mp_dmabuf_devmem.h"
+#include "netdev_dma.h"
 #include "netmem_priv.h"
 #include "page_pool_priv.h"
 
@@ -278,14 +279,19 @@ static int page_pool_init(struct page_pool *pool,
 					   pool->slow.queue_idx);
 		pool->mp_priv = rxq->mp_params.mp_priv;
 		pool->mp_ops = rxq->mp_params.mp_ops;
-	}
 
-	if (pool->mp_ops) {
-		if (!pool->dma_map || !pool->dma_sync) {
+		/* Providers on rxq->mp_params need page_pool to map and sync */
+		if (pool->mp_ops && (!pool->dma_map || !pool->dma_sync)) {
 			err = -EOPNOTSUPP;
 			goto free_ptr_ring;
 		}
+	}
 
+	/* A provider bound to the queue wins over premapped chunks */
+	if (!pool->mp_ops)
+		netdev_dma_attach(pool);
+
+	if (pool->mp_ops) {
 		if (WARN_ON(!is_kernel_rodata((unsigned long)pool->mp_ops))) {
 			err = -EFAULT;
 			goto free_ptr_ring;
diff --git a/net/core/sysctl_net_core.c b/net/core/sysctl_net_core.c
index 375af3bc208aa..8b4bf4077e41f 100644
--- a/net/core/sysctl_net_core.c
+++ b/net/core/sysctl_net_core.c
@@ -670,6 +670,17 @@ static struct ctl_table net_core_table[] = {
 		.mode		= 0644,
 		.proc_handler	= proc_do_static_key,
 	},
+#if IS_ENABLED(CONFIG_PAGE_POOL)
+	{
+		.procname	= "netdev_dma_provider",
+		.data		= &sysctl_netdev_dma_provider,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_dointvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE,
+	},
+#endif
 	{
 		.procname	= "gro_normal_batch",
 		.data		= &net_hotdata.gro_normal_batch,
diff --git a/net/core/Makefile b/net/core/Makefile
index c20e520358b8e..5d510aa496841 100644
--- a/net/core/Makefile
+++ b/net/core/Makefile
@@ -22,7 +22,7 @@ obj-y += hotdata.o
 obj-y += netdev_config.o
 obj-y += netdev_rx_queue.o
 obj-y += netdev_queues.o
-obj-$(CONFIG_PAGE_POOL) += page_pool.o page_pool_user.o
+obj-$(CONFIG_PAGE_POOL) += page_pool.o page_pool_user.o netdev_dma.o
 obj-$(CONFIG_PROC_FS) += net-procfs.o
 obj-$(CONFIG_NET_PKTGEN) += pktgen.o
 obj-$(CONFIG_NETPOLL) += netpoll.o
-- 
2.56.1.987.g2ec0ab4260-goog


