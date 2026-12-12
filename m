Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA513606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ao4Dt/MB
Received: by kanga.kvack.org (Postfix)
	id 6BE356B05BB; Fri, 11 Dec 2026 20:11:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6959B6B05BC; Fri, 11 Dec 2026 20:11:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AB196B05BD; Fri, 11 Dec 2026 20:11:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DC96A6B05BB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:11:51 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 40875160BD6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:51 +0000 (UTC)
X-FDA: 85533554022.03.7D5598B
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by imf24.hostedemail.com (Postfix) with ESMTP id 920BE180011
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:49 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Ao4Dt/MB";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 3VJ8cawsKCGUQDPDQJXODWLJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--namangulati.bounces.google.com designates 209.85.219.71 as permitted sender) smtp.mailfrom=3VJ8cawsKCGUQDPDQJXODWLJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--namangulati.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037909;
	b=kGOZyJhl/n6SaH9Mid23hX7quW49zXW1ip0RwOUxtM+X+TKE2A9GyqC3925Svcr4R/+OhY
	825W78xLgGCLQ9/0SxZ6iicOT6r/4B6izk+nyB+hCERt2C8/yny+8/ziocTU41MolAlYKJ
	L6zsWrPdDa2yiBINO3UL5V1aLS8RMaA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037909;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zrgyxVL1ycAfUEkAlWrKVco7SB1OKwGNAPYtLU1W7d0=;
	b=ykfWt12Ir1bXdo3tsPnLwlqLBCsdQjAx3YeF1FgthmJ2BIiyIVuQlc5nUMYAcWQNCTe2IY
	nZI/SX/7OE323XgcJqdrXJVgXtT+KJrhyLDBIa9lAVLZrNY6ExKUHoGm2j6EY94joRdsYU
	tQHzucDjvfaM3YlssAxpAudFNoHEFvM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Ao4Dt/MB";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 3VJ8cawsKCGUQDPDQJXODWLJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--namangulati.bounces.google.com designates 209.85.219.71 as permitted sender) smtp.mailfrom=3VJ8cawsKCGUQDPDQJXODWLJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--namangulati.bounces.google.com
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921286add9fso30089106d6.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037909; x=1797642709; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrgyxVL1ycAfUEkAlWrKVco7SB1OKwGNAPYtLU1W7d0=;
        b=Ao4Dt/MBfM/lhwBLJffVrZCUoT9/CvheHY+y2seOFwHbP8SRMn/D4MjxnwBIyYBYCU
         eZUrrUJgaP64dira9Uzp4Py72cykbOhEy3B5yHAqRxWTnF7RWP3x50DR0Bzz1kxljjVy
         gLve8poobty7/fAq25z//MHPMyVtQcPrjTXStjKUt7YxDqgB1hllkMi/3sxyLaUQ8os5
         W0mfI3beD7TheUGNkppmTUfjR03LVpw3ogZd+wV9tScAmEOPxtvX8eps05zccuZtPZG9
         Y/SAfma30vI1z3FJvZHLlXLsu58PVwwsP9PUTNXu0V+yrV+cjAY0lmV0ulG8MpAVKno/
         x/gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037909; x=1797642709;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrgyxVL1ycAfUEkAlWrKVco7SB1OKwGNAPYtLU1W7d0=;
        b=szEsey3b4GnfmznQ1v7UGCCi8DxQ6PHxUcpGwO6YJAYD5lU2KuPnRtgD4L9TT3mULK
         fM2H+MtMaQ3KLkcNDfvBZUgMtdexRwzDnaNcc4RzIreOHdG8gTFcY0S24yywR/83kF05
         nntyK5fJOYH5jkFA7HpjD92bAfyqrs0JedXsbPwKRSMzkChd2domAS7mthaOG1uHJZdY
         Ev3hho0hhvwPGpeG+8U8b+1DVJ6jwdKiy7d1ITDAu2c+umpSCowPsEfLvv3K5KRs8gIT
         Gwm7wrgyv7/salBfyC00tZ+Gj5RmPp/JtuEA18zer8xfUngD0k28Zyme5Ult2xPFug8E
         Du0g==
X-Gm-Message-State: AB4q+uG6jSACFkHD/MD9WAEKUtIPSaInp0kdBgabP/r7o4ptislmYzBf
	SYfut8xZ0CWJS9Uzh721kLp+cXxKa6/02iePSdAzh6TrPhEdBJHRulRB4PUQ5GF3QP5qmL6RepB
	KpeIHi1Va6ttWl4eFVr5w9vJE3A==
X-Received: from qvbej20.prod.google.com ([2002:ad4:5a54:0:b0:923:b615:d53b])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:1241:b0:921:2427:ac08 with SMTP id 6a1803df08f44-923e5727317mr62057986d6.11.1797037908456;
 Fri, 11 Dec 2026 17:11:48 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:10 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-9-namangulati@google.com>
Subject: [RFC net-next 8/8] docs: net: document the netdev_dma page_pool
 memory provider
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
X-Stat-Signature: dpzwbpq4p3w5ip7g57r6n4xwwtbdsgt3
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 920BE180011
X-HE-Tag: 1797037909-589305
X-HE-Meta: U2FsdGVkX19/XlSwjFtB/kg3uOcj1gJ1TwPYvqYruxk8zFEoocbKe1xaCuQQncScbKvdHPDZGEk/oOAGM4ivLXuBkIC29ilv/UbJVAh5rZIftqYiUfBySWIcQYI6QRN9zz9WptW06TajcBvobmUpuailCQP92mtBugCrfNPbouRru0ZUr5mnDqrzHCQgyX7c/GK1i4NrpZwDhf1/bNAHjYSLEiaS5knYDjH01XDPZ05SF2BA+kskoImvVYQCH0W5ISaCxE+sQfyJcTspqkVYa6Sgrd79UPViutnZPbqolYqivm8mwM+eirTw6fstbHy3r9tCXoM1dKynv284IqyElGw45mratPp3GAVSMp7UP/NRTYx4ky1Mj5C5bWDR58sSQ1BWshyqZJUOujy5CES9CRYIGD/RD/MzY+6rdVVlHez9vgRCycS4Dm6Tp1QYb1LQfMt+0TYrrZqN4foh5Djbnt72BzLqppuICCPQY7VgV4dOwK9g8qAy+RaaKJHZ7fhzDz+VtbC7JYXS5rXKdC1zuaw+Ma/+XOu2ID2mc9diAJ6drqd8Yad4ew/l3VWXo89z+9XruBHfdXETfbS7ZZuj8XddwtarJApex3XhqKoJ+yMdd0ZRY5zl2mjihwn5lgupoqWJNTTTPpJKxtau7kybx70AIu8ZfrwNcuWzuykC4et8L+nJKHWlfcSnoaHKhSKJ7l3K7/ON5PMZejgh98S73yGJyBzCLAlwKSV5A1dXvo7z+SyOk8oaNUAmlnsnEWTRuvCDCh4uNsSg+opMSEIwTjeIAdCKbTD8QltvZonCtCSoAFL/+C4Ra5z2tiZwEN1a86nh2Ebxy2SPvVn4+HbaWQ9G43gZYq5SUuuh+e2YHJYFToHkLPtGAldJkdEBzisA+SXy3dK1ItSxey5xYRs2arhapcJogoMwrAnALuTDkhkZ+jVSGANoBxWcIcyYaebx6dcuDWZKdVu/8ArizJD
 O75B52/z
 xCQM7GDAYEVN+0XG/ox/6UDfvbHrV6GyFgTJMgZPvgNO6GGqt/jAjDZZYJkcDkTWnldZpOovUjihC/9KDy7zqtLxda/L6xpP7/InDT+mS5Qljn8/JQQ4AT9vhuMD3npch7sKOkeuZECIwc4hfaIozsbuwfIk+bsgGUlGOpHWy/0lblir+fhokgyw6aL1Hnd8BafnMyB8OkzeSN2eEDAXf8dBoLOEiZvnXbA57z8GoAdTL27lZPXrnhj5+nWum6LnHygGcX7l3WT7pqwIGGiMMApjxhdkXBAlZoHoMRPKkW8RQpShgppHCTLl4QbMSCgKN51JJMFJqDXcdJJyxa6yJB0Rt9i3fcsnHMNDVjLH5ihSrrtgH4iCXs4cGh/LNdZdayNmCR69s6iygUp0V90Qz1UBK6h2jCHcb751N8lzj2yN4o+gTu07fltHzAuxWlT2NV+8cZSrTo6Hm64jFq/kDuJyeRMeljkpUkvfymkd0SbgWv2azWi5zuusE8YWUiR41gPbFkEepUSl6kteIHzn96gpZegRnJkwHF2JLjZs1s+ufPk98d79HLX5xzH1XAO4Q/LJVdxpukMDvHUFCj7F04haMaUZdCNsScAwGkfGkkVh7/nUxgjXR62ey4h033/hAw9sFMuoM2f3lLVLMO1fPtI595Sn7l1Mmtm/Xbqb2utUzN1ZN75fPZS4rM+4Lsh3kFDUms07kvFc2s7drDHB1zMq73vsPriG45OkWarkfk1RcZKKiUG9aLi9vZIMyEXs57V/XAxGrifdNTo1vLF0cm8ExW6Ipvt30DD4CCj+fTKUnOlJGCcga05+Tw9Af3vyT8S0roWCA676Jr4AY58Vvnk2kOkatiCoKK+Rq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the built-in readable 2 MiB chunk memory provider (netdev_dma)
in Documentation/networking/page_pool.rst, covering how it works, how to
enable it via net.core.netdev_dma_provider, fallback and scrub teardown
behavior, and chunk-granularity retention.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 Documentation/networking/page_pool.rst | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/networking/page_pool.rst b/Documentation/networking/page_pool.rst
index d0be2b800a060..4b712ff3654fc 100644
--- a/Documentation/networking/page_pool.rst
+++ b/Documentation/networking/page_pool.rst
@@ -118,6 +118,36 @@ Unless the driver author really understands page pool internals
 it's recommended to always use ``offset = 0``, ``max_len = PAGE_SIZE``
 with fragmented page pools.
 
+Premapped huge-page chunks (netdev_dma)
+=======================================
+
+``page_pool`` includes a built-in readable memory provider (``netdev_dma``)
+that backs receive pools with naturally aligned 2 MiB blocks instead of
+mapping and unmapping individual pages. Each block is allocated whole,
+DMA-mapped once for the pool's device, and split into pages of the pool's
+order whose DMA addresses sit at fixed offsets within the block. Behind an
+IOMMU this lets the hardware map each block with a single huge-page entry,
+reducing IOTLB misses and per-page mapping churn.
+
+The provider is opt-in via the ``net.core.netdev_dma_provider`` sysctl
+(see ``Documentation/admin-guide/sysctl/net.rst``). When enabled,
+``page_pool_create()`` attaches it automatically to eligible
+``DMA_FROM_DEVICE``, DMA-mapped netdev pools with pages smaller than 2 MiB
+whose RX queue has no user-space memory provider (such as ``devmem`` or
+``io_uring``) bound, requiring no driver changes.
+
+If a free 2 MiB block cannot be allocated or mapped without sleeping or
+reclaim, the provider falls back to ``page_pool``'s regular single-page
+slow path. On pool teardown, ``page_pool_destroy()`` invokes the provider's
+``scrub`` callback to unmap all chunks synchronously while the device is
+still bound.
+
+A 2 MiB block returns to the page allocator only once none of its pages
+is in use, so a pool can retain close to peak memory until destroyed.
+Pages released while external references remain (e.g. zero-copy receive
+or ``splice``) are kept as orphans until those references drop so they are
+not reused for DMA while still referenced.
+
 Coding examples
 ===============
 
-- 
2.56.1.987.g2ec0ab4260-goog


