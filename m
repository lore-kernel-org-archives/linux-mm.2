Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E712A606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N3UjlG/Q
Received: by kanga.kvack.org (Postfix)
	id BEFA56B05C6; Tue,  1 Dec 2026 09:19:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC8516B05C7; Tue,  1 Dec 2026 09:19:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A19816B05C9; Tue,  1 Dec 2026 09:19:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7A6156B05C6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:36 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0B28F140CC6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:31 +0000 (UTC)
X-FDA: 85495622142.23.A1B6368
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf08.hostedemail.com (Postfix) with ESMTP id C1CAC16000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:28 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="N3UjlG/Q";
	spf=pass (imf08.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134769;
	b=QxBGlM+JN8S/GdDjJUYs7fgSod2tRD0ZER0/9WveX9Y2/898nFJlZx+MhSx5Z1NG2pDhxf
	78bwFwP/UF8S0FMz+BNTSFWVmRzif+QU7Yq+K1+8zA8/gzjia5DxSTxGtjlWakT6t22DcK
	8+xPCD38LaGneuX8+2SaKAqH44bQXNA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6kC3qxWa1FJWx+f5n4x6sfgjtbnFibG+4s5S8pxUeKM=;
	b=fFMRzvrM4pH07nQ3nodQWWuaha59IHnSsBxHSYIG1R4cLaj3oKTxP1qyEorLV0TmKlzWWP
	81Y62pSAPe3WeTSgcMPuh2367FCyOItF7HdH0U+iNbJXgCiW09/YbcCM3xATefhIdXO8Zs
	p/bfflgcHF11G1g1N2au4SwAJSTevXk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="N3UjlG/Q";
	spf=pass (imf08.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134770; x=1827670770;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6kC3qxWa1FJWx+f5n4x6sfgjtbnFibG+4s5S8pxUeKM=;
  b=N3UjlG/Q5tDVCr2GQYb+kyZe9g+Y9gL3Zn7oQNeXEui/WBeyCjq+//io
   w6rTcWr3kIvBChWoyXkhkY2z8qLqpLGBONUnojxqUGVY61jniOy/DUhsb
   6cyWgOzWtxsX0hZXykK/WB+bLNbL/rwKb3y5akahwO9xTuZs4BcV+Mvfv
   lzPZGdpHc0KiEqvtDsLJI5ZE/mM+o3dhSEOByaziQ8dreJUiUgouK9lkg
   ycDfiFdfn4LOKrUkdZx+7ps92GOAztbZJ2YR9CPo3WtuxUPYNnZUiozIc
   qOLbHm3BFTAibc3zdZgDDe4wivgbDKLDYXAdLL3+R1ZV8EtFxkpRL0if8
   Q==;
X-CSE-ConnectionGUID: 270yX/OLTd2zZ8i5SmrkCw==
X-CSE-MsgGUID: vDVcEx1bT/+Ivj3kDlfP9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019314"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019314"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:25 -0800
X-CSE-ConnectionGUID: Y9z86HFhTmOAozUMZAV39A==
X-CSE-MsgGUID: bIocVzeLR8WDyRy5NG5G1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13380755"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 06:19:23 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Shivank Garg <shivankg@amd.com>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Daniel Byrne <daniel1.byrne@intel.com>
Subject: [RFC PATCH 08/10] dmaengine: reintroduce DMA_MEMCPY_SG
Date: Tue,  1 Dec 2026 06:12:57 -0800
Message-ID: <20261201141259.2124188-9-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201141259.2124188-1-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: C1CAC16000E
X-Rspam-User:
X-Stat-Signature: dfm65thraqgq7n847y6zyuwzhqbn4nx7
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796134768-412437
X-HE-Meta: U2FsdGVkX19k6FLyt76a8EzZTNdXOeIjco2PogK2j5eEb9AWx4A8Qxeo7SCpNsmCU+cWTDJo7SNPOVh61Z7ApeHXzzh7hKiJM5JjgBsvc+a1OuClu+BhPrJVmXuOjaHWVZw45R5IyrUCStAaVYCA9gViu0UL7GxyiqtQWRxaLtu3NBUCCZyqmoBuL7pAsY3LAxrjQlF+QS0ePRGGoYW8OAJU5uCQ7636MP7BxaVTc+YXZLy47Oy/gU7HJBr3di4PK35MUNHuttpjr81jlouobO8dMsK059gVVAUiANdNme9BAmTmseAlbO7JdMWqDzTIlEBk+2fEfb/MFZB+mEqDL1KhYX4L/mWXWLSxmsBHcdZkIAbKDE2luhfN7Ts9CETTdAY0A5xZhqpBROI32Lw5V9zfbnUKxHA00UE/Jrb05CCIPHtuq8/Jd5iclpdFXU95728rie8WMpcwvypcazaI4SONpCpjxIMUwWkYhjWKZIB5r6m9V+TfpekN38piZNzGues3+6OWZ+7CtgC533AwscEtHDq3MF9xHAu8/arpvSGORVgJ6Gq56F2Div8yXayALJGnAziYGNjX3jxomcLmw42wkM/szpu+czAwOyHMGvEVLgBZxTK2SMMOyNQK0eiT4SOAZPNHO8xIHp5ZpAcgpyZDgqwyUkkMcD5eem/OnEOb0gjUDEtOk9whKlP8LRLV7mle+6iVaxYaHZRqCuAJaQjTII/dwlZjMd1n17J7RouPsBxnnzS16marg2QIVxx/zaRg723iY5lSl9mfsVoUPuFncYT5FF5rDiJPh49XbR8UFkcpSHqyMKQzqqzYWCgc0ARa8VT0P9p41BgcPP9QFGGfP2CXbioEu85BEdhdyORDAmzj+ccR5grc0rWZap4aGg4ICbTlUzo/MwgwN3X7U7kdpf6ydUp+jIGZ/vHRzNOWleKqgXsvCgQ3y/S5VqHfm5xm/0pg0PgnMpmv7wr
 iETVyJrN
 lsdXL1cWQQet1/yv6kz8roXUNh/u0dsM9HZ81yrzqkC6yHRKKr2La3na1GBnAw4B3fBOhRtIHNHJJmMvBzWpLtP5OE4Bo9oe4epSHKnDbFSSq30uzYbBiLCiBp1fvMDoskY3AqYEUR64YO08q8fIVZBhY4aMyze8uNoMAQQprFIf3hoLkCRnvkJWcT6o++XVZ1OPwumTxXuMKueSFjU8vhCvoijFW/pFTDYwldkf2drVeF5ICbBZEdGxvja8ZoC4dCffXiYZRRGyW4tsUGymmW11Y/LS9ru1DziuHyNaIG9T9BAmWApuBwWIVqnCC4na+MPXGq01Yzw/UOTXkJyHbx/+81tNSpvsd1rxjU8SD4dP3Z+aqc+8mpI6amULCZBUBXrYLC9dUQopZBbfTzFBc8Yu+Z+bErDa7r6ndQXB66IafoeYGGGTZD8pYAkqNl7PETEbM0CZZMZHPQ48Cbs5PwjDgI7NmsS4aUOsQmEZ2x/tNO3rYpaG+tx9Mwt3Eb3Q9gIgMukLJQbGSfqI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reintroduce the DMA_MEMCPY_SG transaction type and
device_prep_dma_memcpy_sg(), removed by commit 0cae04373b77 ("dmaengine:
remove DMA_MEMCPY_SG once again") when the last in-tree user went away.
The migration copy offload added later in this series is the new
user. It hands the provider a scatter/gather memcpy in one call so
that batch-capable engines such as DSA can turn the operation into a
single hardware batch descriptor. The transfer copies min(src, dst)
total bytes.

Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
The cover letter of RFC v6 lists this hook as a follow-up. This is the
dmaengine core part. No provider implements it in this series.

 .../driver-api/dmaengine/provider.rst         | 10 ++++++++++
 drivers/dma/dmaengine.c                       |  1 +
 include/linux/dmaengine.h                     | 20 +++++++++++++++++++
 3 files changed, 31 insertions(+)

diff --git a/Documentation/driver-api/dmaengine/provider.rst b/Documentation/driver-api/dmaengine/provider.rst
index be47852e5a0f..e844c7c0fce0 100644
--- a/Documentation/driver-api/dmaengine/provider.rst
+++ b/Documentation/driver-api/dmaengine/provider.rst
@@ -162,6 +162,16 @@ Currently, the types available are:
 
   - The device is able to do memory to memory copies
 
+- DMA_MEMCPY_SG
+
+  - The device supports memory to memory scatter-gather transfers.
+
+  - Even though a plain memcpy can look like a particular case of a
+    scatter-gather transfer, with a single chunk to copy, it's a distinct
+    transaction type in the mem2mem transfer case. This is because some very
+    simple devices might be able to do contiguous single-chunk memory copies,
+    but have no support for more complex SG transfers.
+
   - No matter what the overall size of the combined chunks for source and
     destination is, only as many bytes as the smallest of the two will be
     transmitted. That means the number and size of the scatter-gather buffers in
diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
index 34be53487a21..bed2a80cb538 100644
--- a/drivers/dma/dmaengine.c
+++ b/drivers/dma/dmaengine.c
@@ -1219,6 +1219,7 @@ int dma_async_device_register(struct dma_device *device)
 }
 
 	CHECK_CAP(dma_memcpy,      DMA_MEMCPY);
+	CHECK_CAP(dma_memcpy_sg,   DMA_MEMCPY_SG);
 	CHECK_CAP(dma_xor,         DMA_XOR);
 	CHECK_CAP(dma_xor_val,     DMA_XOR_VAL);
 	CHECK_CAP(dma_pq,          DMA_PQ);
diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 805668fbe437..5df4bfc000a6 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -50,6 +50,7 @@ enum dma_status {
  */
 enum dma_transaction_type {
 	DMA_MEMCPY,
+	DMA_MEMCPY_SG,
 	DMA_XOR,
 	DMA_PQ,
 	DMA_XOR_VAL,
@@ -860,6 +861,7 @@ struct dma_filter {
  * @device_router_config: optional callback for DMA router configuration
  * @device_free_chan_resources: release DMA channel's resources
  * @device_prep_dma_memcpy: prepares a memcpy operation
+ * @device_prep_dma_memcpy_sg: prepares a memcpy_sg operation
  * @device_prep_dma_xor: prepares a xor operation
  * @device_prep_dma_xor_val: prepares a xor validation operation
  * @device_prep_dma_pq: prepares a pq operation
@@ -940,6 +942,11 @@ struct dma_device {
 	struct dma_async_tx_descriptor *(*device_prep_dma_memcpy)(
 		struct dma_chan *chan, dma_addr_t dst, dma_addr_t src,
 		size_t len, unsigned long flags);
+	struct dma_async_tx_descriptor *(*device_prep_dma_memcpy_sg)(
+		struct dma_chan *chan,
+		struct scatterlist *dst_sg, unsigned int dst_nents,
+		struct scatterlist *src_sg, unsigned int src_nents,
+		unsigned long flags);
 	struct dma_async_tx_descriptor *(*device_prep_dma_xor)(
 		struct dma_chan *chan, dma_addr_t dst, dma_addr_t *src,
 		unsigned int src_cnt, size_t len, unsigned long flags);
@@ -1246,6 +1253,19 @@ static inline struct dma_async_tx_descriptor *dmaengine_prep_dma_memcpy(
 						    len, flags);
 }
 
+static inline struct dma_async_tx_descriptor *dmaengine_prep_dma_memcpy_sg(
+		struct dma_chan *chan,
+		struct scatterlist *dst_sg, unsigned int dst_nents,
+		struct scatterlist *src_sg, unsigned int src_nents,
+		unsigned long flags)
+{
+	if (!chan || !chan->device || !chan->device->device_prep_dma_memcpy_sg)
+		return NULL;
+
+	return chan->device->device_prep_dma_memcpy_sg(chan, dst_sg, dst_nents,
+						       src_sg, src_nents, flags);
+}
+
 /**
  * dmaengine_get_max_xor - get the maximum number of XOR sources for a channel
  * @chan: DMA channel
-- 
2.43.0


