Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 921A0606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TqYwgFtV
Received: by kanga.kvack.org (Postfix)
	id 9CAFC6B05B3; Fri, 11 Dec 2026 20:11:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 954A36B05B4; Fri, 11 Dec 2026 20:11:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 844296B05B5; Fri, 11 Dec 2026 20:11:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EEA7D6B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:11:45 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1B0A280C02
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:44 +0000 (UTC)
X-FDA: 85533553728.27.2423D02
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by imf09.hostedemail.com (Postfix) with ESMTP id 7C074140006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:42 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TqYwgFtV;
	spf=pass (imf09.hostedemail.com: domain of 3TZ8cawsKCF4J6I6JCQH6PECKKCHA.8KIHEJQT-IIGR68G.KNC@flex--namangulati.bounces.google.com designates 209.85.219.69 as permitted sender) smtp.mailfrom=3TZ8cawsKCF4J6I6JCQH6PECKKCHA.8KIHEJQT-IIGR68G.KNC@flex--namangulati.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037902;
	b=XdntkCNHajqBUdDvmlfMZyKlj/S4WAwLUHhw6xHcXHdE4rlzgMSP3Wz2qZ1x8y1agjsJWT
	KuitI0ZMHH8RFX8UiFZBmSdgeG8M6mk2dDiFV7hhXvl5eRqvwXrxuFrExyzGALoUaLFyPh
	Uh3AW/rWrWiPiPdliNzD3ygkidHcdY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037902;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=POzWaiaCUYPN0sl+2rHcZXIk75TzmYmFwFOramdD9/A=;
	b=PVNIU4Ed/8bi/G5Exshc2BZQGQCYhUZYCnZQas1fX/zaxC0383HdOSi13gwxxdao5nzue4
	tjJU9XU8oxOBhaXMbr9PEXfThQPbdvzBdYtlOyhHuGVcmnkN1Ehc9eRkkRUM6VGt0ZevnW
	43lGwFZolRT46yM8hLiVbctHSfxEi+o=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TqYwgFtV;
	spf=pass (imf09.hostedemail.com: domain of 3TZ8cawsKCF4J6I6JCQH6PECKKCHA.8KIHEJQT-IIGR68G.KNC@flex--namangulati.bounces.google.com designates 209.85.219.69 as permitted sender) smtp.mailfrom=3TZ8cawsKCF4J6I6JCQH6PECKKCHA.8KIHEJQT-IIGR68G.KNC@flex--namangulati.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92135a58c91so35884416d6.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037901; x=1797642701; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POzWaiaCUYPN0sl+2rHcZXIk75TzmYmFwFOramdD9/A=;
        b=TqYwgFtVS1uvBMOzK3I5l4oHVyg2BcjfeRf2UlFlzkzuvk8BWO4eObvgONWaWj20+K
         mv9YQ2GKtjkQFfGobaHqdJihqwKBm7wDg8To0KuTaA3g2z99lyvFN8jEjVnUyt7y8oPI
         lY+gRWNIC7XI5/nohEFCjP0IeVVm5tjXeKZX06tuaH6eeoi8XKfh+zMgF87WreQXhTsn
         mXlBjyftvB+033lxDtRiAiXA5zYYnrxEbrjoxKxcTAcm8pU3FQHmHMLXLfXBMEVafY33
         jqaPoM/4pElZoTINxrKbGxIzM82vzdvNrog6fUiEtcu1hTTET9ILWvIw6d9XnSadtz3+
         MFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037901; x=1797642701;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=POzWaiaCUYPN0sl+2rHcZXIk75TzmYmFwFOramdD9/A=;
        b=rXMLH3EDNJ4px/rOrVYSa/RtkCusFUuGYkwKsuxJCnoYkVW1OBJkVrSg1ri+mcy1Qz
         ++vssVnTgX75MWQP3+Ivq/9jbp6QG4z64BCzL1lvHKwN85WO1tbS2qvFZIxblGeHMnFj
         jln3pQTgx03k/g4j5OP4odayXml/VbEoWG2wXys53pr+PwgUSCQSl4SxZJ0CvHdj7/jV
         il2B4D67JQaILaW6IMJcDvAckJywh47o8P02mfEjs1BQk7RrQA3TUD0VZOne6ylh8+Mk
         VuNDc6jL7RU+p5EI6cPoM/baf+kf792vkYOD3huN1uPwJhyAjZj+WseEFY75Dac3xng8
         snrg==
X-Gm-Message-State: AB4q+uGE2qgRetbQ8CxCTXQAzwfVHWmw6DZQHHlqFjADv2C3lTbvE9lR
	mfuXcB3GF2cm1H1h8EA4NVqJfZa9VAXoAdrjJ6Fd+4IFCcXFngyuvq7olz3TZPcayfuBssShwTp
	SVE0BvHsz6ymORw/SXh28Z85Pqw==
X-Received: from qvwt4.prod.google.com ([2002:a05:6214:1544:b0:91c:7696:d255])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:202b:b0:923:d02e:4ba9 with SMTP id 6a1803df08f44-923f5ec0e2emr7256036d6.56.1797037901468;
 Fri, 11 Dec 2026 17:11:41 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:02 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-1-namangulati@google.com>
Subject: [RFC net-next 0/8] net: page_pool: premapped 2 MiB chunks for RX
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
X-Rspamd-Queue-Id: 7C074140006
X-Rspam-User:
X-Stat-Signature: wmbrh3hufamrz345obx744ocfop45aqa
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797037902-328949
X-HE-Meta: U2FsdGVkX1+cbr4LPWv3KOqYOjulJxGpCu4jqa85ZlOmyETXuPmTFqt4MavmFCEtGVTLnKtFhAE/G0D7ruNM0oL1cHmeoLwaSamPaCqpbA8z+6zE5IH7P/aCkIpsWuGRkzJ4vfUCeEyZJkkqSNXQkoVXvduzFhGCgep+aMTZx79kEJNcZlDsnooeQZaUqA8ka/JlsQmnwGSHkWHtvuUKkIcsdt5hR2JlFZWQrr6L1TmRxhGHu+zANxrXTXLZ5qpPE5HCscx/s1tCSkp9XiOE+onovJdUEJNagL2IjnMu7Mes2T813x4NT+2434O0JNlNBtCMduan44DT8trrmYkyq8gvY3EPQEHyZl/usPOymE01UyNarCb/wmnQLcL5G6BnqKOPV/l8xiVAPC9jZj+QkfrBWmNDVIvgXVutrn5IgD8mVWXMKoG2oblJtGLigXiY9UzqUbhWcwyz2zllDn6NWhzIjAnsAhSuRF8nsofI2TPXN7kn4cb4J6yXSDTGV+PFf/cE13fBdIhrryFy63AxdebMo2q81I78XgzpmXicOU78sxGqMRxtlFX2GOtYvkvoKanEUNzClE4EBk9MEMHX9je56LniH6oHq2JlR6GxClpko35AA4Fargwi0rWy7mzKMSbpRJUoC6zwkQ60z6m28FtU0IRh4JPISqtUcvcQ0B1Hq5/Xuf//gXICDB1zD7b2BMfBGz5w7+RGBiEKpUxrEe68MujmkzENsa8Ye30Z5rAN8FGC8o4REQtFOSeqDdke4f3ceSvOPW2RLp5rptrqkh7ERUasYnP/hDDdJdQQYqkFkQSeCerEchwk4h4HxCLQ52Tx7xaaWgQrpEoqlSLyVCM54lbYSDshQ1VAIwJsFsvYE8cYGOI/kIZ1va5RmEa607GkBpJVTve0pptPWJ4U34tApy4qhfOXgdgZqOIKxiXy6Y4fSGjnSFN9GAnr+ioYCNUBuyAReOC7/zimqtr
 OIls8i/J
 HhzNachNUT5pOewHFsaHg+3QDQiJ+cXnDRMGSnf6zcFdiqSJjdUVtB1uExX8ZKjo+Y2ulgUh7mPOPyPGWDbwZPfPsuQgbRFOYGutARNtGvNksHw2W3wcBNoSIvE817jM+w+YJhAtKfmTyQrfgSkWc9p7Ixy4qJiuwUtEledWToMXxSp70CtE3v25VCsmpBDaa4P9H2pJDonruJv1I6MaTFiEf3rsKJoymp8OZoUt5cACzzgLLUgmJS54k+LT5Q6wgUK9MSz3xDE/FhoUf3P/GclkAgSTPyPL+28QcWVwr4VEoHvhmH/WwD57LpJooM+F5hBaxnaalAKa9enmCCsDMys/h7wJ7MteYcuB29sZgYt9lI/VoXmcm5zJRfu97KKBbskWjeEALInokPr9+euB01luUUt1Cv452Nav9J6dOwrbo4ASBN3OHWvRR1hXrpZ0HY2D7xKqUx0SeGcNf/c646X1VY8Hyd8JjUnD3r1OCgxpUX5mEkvkVh1E/ZsTOomCbYkcv4i4SGjiRV3pLBEOZIQmdslAJg6rX8MFAixhpX0k+Gici+IQ6cWsZHllEGAK7jQbgHusJvJL/1cAK1tXtmIwuo8OoVittatrSt3aJzROD1CwCmvwfSqncSI1BWdUslzvB1IKIPaaC5H2V9D0aLUkvjr6ItFPhHsR6nE8u9yYYO6VxF+gXjuUs5FAhLydnxh6fd7wDaTZqEmT851GvUnvmtaAoQHgRdkxLoY7ZGdEKZ0hOFOLBae1RKXqzQjWXD6/BCognQw9Db+kM6nUFa//Es4DPxh5HZF2Zcjj2cAWaHliDXmZvmeVdrSRUeExBzS2L3LTYVcCnihfQ7qFEXvUHn9+6rhHOSR7i+W9IkpXgYmpY5InIoNyYRm9Ygm3iQYt/2nEuxuhFwJY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a new memory provider (netdev_dma) that page-pool uses
to obtain RX buffers backed by 2MiB chunks of memory managed &
dma-mapped by the netdev_dma provider. This builds on the feedback in
the DMA_PISA RFC [1] and Jakub's 2023 huge-page page_pool RFC [2].

Motivation: Enabling IOMMU isolation of devices severely degrades
networking performance as inline dma_map/unmap calls and IOTLB thrashing
from churning individual IOTLB entries for large amounts of 4K pages in
a burst of traffic add significant latency to the TX/RX path.
Additionally, dynamically dma-mapping and unmapping memory in VMs with
virtio-iommu dramatically amplifies the cost as each map/unmap becomes a
vmexit.

We plan on eliminating this IOMMU overhead over multiple patch series.
This first one aims to lay the foundation with the netdev_dma memory
provider that uses 2MiB dma-mapped chunks to reduce IOTLB thrashing from
the RX datapath. Subsequent series will build on top of this to extend
this provider and page-pool to the TX path. A rough sketch of the full
implementation can be found at [3].

In this series the netdev_dma provider attaches to page_pools and owns a
per-pool list of 2MiB huge-pages to allocate page-pool pages from. The
provider splits the huge-pages into pages of the pool's order and tracks
their lifecycle as they are vended out to pools and the protocol stack.

Series layout:
- Patches 1-3: page_pool hooks (readable providers, scrub callback on
  destroy, slow-path fallback)
- Patch 4: add split_page_compound() in mm/ for higher-order pools
- Patches 5-7: netdev_dma provider and sysctl, orphan page reclaim,
  and NUMA node tracking
- Patch 8: documentation

Benchmarking:

Neper tcp-stream with 32 threads, 200 flows on a large ARM64 system with
SMMUv3 and 2x200G IDPF NICs with iommu in either identity or DMA-FQ
mode.

Throughput (Gbps) / busy cores:

                    identity      4K            2M
  RX, 1 NIC         190 / 5.4     190 / 5.6     190 / 5.4
  RX, 2 NICs        389 / 13.0    370 / 16.0    388 / 12.4
  bidir, 2 NICs     752 / 25.9    467 / 19.2    584 / 21.7

IOTLB lookups / misses per second in the same runs:

                    4K                2M
  RX, 1 NIC         10.0M / 6.0M      7.8M / 0.45M
  RX, 2 NICs        24.6M / 14.0M     24.1M / 0.95M
  bidir, 2 NICs     23.8M / 16.3M     32.6M / 7.8M

Enabling the netdev_dma provider shows clear gains on the RX path,
drastically reducing IOTLB misses and bridging performance between iommu
in identity and DMA-FQ mode. Bidirectional throughput suffers because of
unmitigated costs in the TX path. Using the iommu in strict mode does
not show significant improvements with this RX series alone, as each TCP
ack triggers a synchronous IOTLB flush from dma_unmap.

Out of scope from this series:
1. TX path: As mentioned above the TX path suffers significantly when
   the IOMMU is enabled. A future series will plug page-pool and the
   netdev_dma memory provider into the TX page-frag allocation to make
   TX draw from a pool of dma-mapped buffers similar to RX. See
   prototype at [3].
2. Metrics: The memory allocated by the provider should be reported
   somewhere either via its own stats family or page-pool's existing
   stats -- will address in a future series.
3. Smarter buffer management: The current implementation uses a very
   simple scheme to allocate and free chunks in the netdev_dma provider.
   However we may want to make this a bit more intelligent by responding
   to memory pressure on the host or trying to avoid internal
   fragmentation within the chunks. This requires some more discussion
   and is left out of scope to keep this series simple.

[1] https://lore.kernel.org/linux-iommu/20261003212241.3432303-1-lrizzo@google.com/
[2] https://lore.kernel.org/netdev/20230707183935.997267-1-kuba@kernel.org/
[3] https://github.com/NamanGulati/linux/tree/netdev_dma_pool

Luigi Rizzo (1):
  mm: add split_page_compound()

Naman Gulati (7):
  net: page_pool: support readable memory providers
  net: page_pool: add scrub callback for memory providers
  net: page_pool: allow memory providers to fall back to regular pages
  net: netdev_dma: Add the netdev_dma page-pool hugepage memory provider
  net: netdev_dma: reclaim orphaned pages
  net: netdev_dma: follow the page pool to another NUMA node
  docs: net: document the netdev_dma page_pool memory provider

 Documentation/admin-guide/sysctl/net.rst |  27 +
 Documentation/networking/page_pool.rst   |  30 ++
 include/linux/mm.h                       |   2 +
 include/net/page_pool/helpers.h          |  10 +-
 include/net/page_pool/memory_provider.h  |  11 +
 include/net/page_pool/types.h            |   1 +
 net/core/dev.h                           |   1 +
 net/core/netdev_dma.h                    |   9 +
 net/core/page_pool_priv.h                |   2 +
 mm/page_alloc.c                          |  71 +++
 net/core/netdev_dma.c                    | 610 +++++++++++++++++++++++
 net/core/page_pool.c                     |  33 +-
 net/core/sysctl_net_core.c               |  11 +
 net/core/Makefile                        |   2 +-
 14 files changed, 806 insertions(+), 14 deletions(-)
 create mode 100644 net/core/netdev_dma.h
 create mode 100644 net/core/netdev_dma.c


base-commit: 57f165ff2f30491bc3511d24a52ca516751a268b
-- 
2.56.1.987.g2ec0ab4260-goog


