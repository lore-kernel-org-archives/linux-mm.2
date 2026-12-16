Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58C90606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XY6qCLLY
Received: by kanga.kvack.org (Postfix)
	id 2BF476B05C0; Wed, 16 Dec 2026 16:58:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26F4C6B05C1; Wed, 16 Dec 2026 16:58:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1373F6B05C2; Wed, 16 Dec 2026 16:58:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E2D336B05C1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:58:48 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 80AA2120117
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:58:48 +0000 (UTC)
X-FDA: 85551211536.05.AF515B3
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	by imf04.hostedemail.com (Postfix) with ESMTP id 5432640004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:58:46 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XY6qCLLY;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf04.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458326;
	b=BkMBpQ2PGxjkIvuRjBi9bTjM87OBXHS39AfOkiLuh814PFrqWJxZSnnGxr1OyBzBHo/Qsx
	yVjwlHj6f3Fl0Uh6hStTA34OjYp7S7/oMMaQfLMAtA0CK/mdnPUy85UT9AICyOU4yxMz/w
	WF0XOtWUjOn2ZD8YULMqU4XIE0cPnqU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uQ7caRWsAP9kOBe1qnuRsjZLV4l02KmEAhAoUxPrB10=;
	b=3Ih5Y/Y5cuLnkiSnX8WRY10bBDUjijNerHMIx+Cn5ovq1SPu3NGn2TnjQNeLHIOXNgRe0z
	x7D6xZJNvA0YcGBOgSkwj/ao4UibHc9viIfdTzAv8sdhij6OxsUnMRn9urBLnw9feKt4F2
	leCmatJ2Xwy8SuAvNuPtz1dnNSRcUfs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XY6qCLLY;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf04.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458327; x=1828994327;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uQ7caRWsAP9kOBe1qnuRsjZLV4l02KmEAhAoUxPrB10=;
  b=XY6qCLLY+S/g27J8urjEVpEeWAk1/ePh/HVemBJc0HxU/xgeRj4mKKUu
   3vVAcCGD9zonpTER7AyQwbXCDRyZUOPxMozE9KWG0/nbuEBLFYqBr8Rz8
   /enzsIbY7b74Zuo8pMO+r+IMssHR4n6c/8hl6iek+H2Eu7TDPBV82ywiA
   21ILncFyPQ0BfVj4Q2sl6cRCepzzEX5JdpEzWbgN3Y85mCz6Cwmjgu52a
   KRTmRzU7qP0EYur0eIVG3igT+8OuCJ8nGkH3IYf12513O69c8OQr7Iv2S
   Zn1CCj+ejRWphCcw9mn9CMPtix7VdlJU8fQEPh0r1ggJ16BO053Z4yN71
   g==;
X-CSE-ConnectionGUID: dlxMKRxqS0SJ2AheQ5gvfA==
X-CSE-MsgGUID: 6P7qyLIgT7+bPr42V4xIsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569640"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569640"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
X-CSE-ConnectionGUID: cGWj89x0SqiDj+ngCXZVMA==
X-CSE-MsgGUID: qFD+8JWxTIi+au77tvQaLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17236951"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com,
	anoop.c.vijay@intel.com,
	riana.tauro@intel.com,
	matthew.d.roper@intel.com,
	matthew.brost@intel.com,
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client DMA mask
Date: Wed, 16 Dec 2026 21:58:40 +0000
Message-ID: <20261216215837.89235-8-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216215837.89235-5-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5432640004
X-Stat-Signature: dfhotukfp491o86d1zrs3j9w3us5tt5e
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797458326-864108
X-HE-Meta: U2FsdGVkX1+LKRknnaiUEzIwIYzHIb+z8b9XBNR72C3aj6nQPnfr0dRoQzpQ8GITvJnfKOJXkRsJK4RhLumybstntA2DGc6AsYREQXJ+jXAXa/QT4DF6rxkDWlPpxn6mNa9teT6uSgpg08KQlSKtDqjN+1ddchEHQQqVFnWNn//ydfocMdI93piuQQR9Hxo24S729HkC5UGnGA3md4eJhlWy1IYsEf4mwGFXttVyiwzsqxh8SThpssN3bfzrFTdfmYpaPC/fEbxgj3GU41sIoN9lBPKLwd7RCoRuYRYkgE+0czuQ5QBsBZ0Vz/vDH7QdusnA6nzHvpgnR5+ux1yyqRsh6wPCQtS0rG+FOsrjiMVfx6DD4M0xlUp08NUnIk2aPDrGKcF3WJhxU+8fUBzAT4BAcQnZglF/pSyP3Iy5WwblcM6tN2XHjum1gejYMlIGya3v77iVzVXxbLmJxp58A6iRSCfBiAnWAP6a3ceDqLSkzNdFiEO/E+bkXHt12XiP4xRyI4knjlnSd1qVEfgal/DxSaERzWfQEYV7pMBmCgPZP853puiUno95tGUzH3BG5vB07eerlKzbr3JAsd8iHrIX+0KO26i1Ag9FvkGf+zAfuMY+99ydIc0h2h1IRrg4N6GpbMXw/GQgkPHA6TnsS0H+e+fveOdFYBrA8eSBDzkiW/Vi+DCJ1fqmywOCLe7DZllPmjuk2pe5j2zRsDkR3Zpnff+/ZWrTlTmEZKYYdDmDPB7svh0x1Djs6e4t5vmXzJCJ3QVIQi/YjcJMAcGIUaWb4wOE/o0ePld3VO9wRaXlC6jtKypwuyRpl2ucwGHcyC9EamG2S4rkIiLn7yAGSNwXYIitmgdEYcTtnfEPT1S7MCF1h8DU5tkeorM+8pRSUxDk9/lXuFOikVz2VuBCdibxG9OGiiCbQJUwxfmDW90lyfMupGMFzW9jhlEGA1Xj43TmISsiIMtZuaRhEXS
 rb7gv3ue
 qQEccEFG3MnDomoOFntoDVs1+j/7QRMJVojMF5LUZyB6hG98lRRwa5lCOvlL65mWrzxiHqaZhEqkIn2BMd54JMQGNqVBT18Dvw+2sXLWtR1Wo/Aymsr6GdT7fwP4wSIUstAfym1L5+cZ/CW0BzHc1TieFbR8ANfhiwvOtFMwdwkr3TqZPCcJj8BPo7+Nz6tYnCv2orsH/ZLrnYMa+IHqh/j6y2mBesiZU1VKbwZVd9ZGAnr0TNAdU1soFKLB+SGvIXjpBvUCawH84n0/MRYhgxjGGQ70+yZD5ni9ahyPB1bWoFBSUhcouDbm8hkP4GuiiUt6cDWYydy/dziC28J6XFvZSKLJpGrK96gtiSZVtU+nCOsSLP1PjSTq96q8cGarAA72FpAUWQuScY3J/x+BEmAAFMA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
with no IOVA allocation or dma_capable() check. A client with a DMA mask
narrower than the provider's BAR bus address is handed an address it cannot
reach, and silently truncates it.

Return DMA_MAPPING_ERROR if the client can't support the address width
requested.

Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
 block/blk-mq-dma.c                | 16 +++++++++++-----
 drivers/dma-buf/dma-buf-mapping.c |  9 +++++++--
 drivers/iommu/dma-iommu.c         | 16 +++++++++++++---
 include/linux/pci-p2pdma.h        | 19 +++++++++++++++++--
 kernel/dma/direct.c               |  6 +++++-
 mm/hmm.c                          |  6 +++++-
 6 files changed, 58 insertions(+), 14 deletions(-)

diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index b89f4e6a17c3..c732560ee186 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -77,9 +77,15 @@ static inline bool blk_can_dma_map_iova(struct request *req,
 	return !(req_phys_gap_mask(req) & dma_get_merge_boundary(dma_dev));
 }
 
-static bool blk_dma_map_bus(struct blk_dma_iter *iter, struct phys_vec *vec)
+static bool blk_dma_map_bus(struct device *dma_dev, struct blk_dma_iter *iter,
+			    struct phys_vec *vec)
 {
-	iter->addr = pci_p2pdma_bus_addr_map(iter->p2pdma.mem, vec->paddr);
+	iter->addr = pci_p2pdma_bus_addr_map(iter->p2pdma.mem, dma_dev,
+					     vec->paddr, vec->len);
+	if (iter->addr == DMA_MAPPING_ERROR) {
+		iter->status = BLK_STS_INVAL;
+		return false;
+	}
 	iter->len = vec->len;
 	return true;
 }
@@ -183,7 +189,7 @@ static bool blk_dma_map_iter_start(struct request *req, struct device *dma_dev,
 	case PCI_P2PDMA_MAP_BUS_ADDR:
 		/* don't leave the state of an earlier mapping to the caller */
 		memset(state, 0, sizeof(*state));
-		return blk_dma_map_bus(iter, &vec);
+		return blk_dma_map_bus(dma_dev, iter, &vec);
 	case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
 		/*
 		 * P2P transfers through the host bridge are treated the
@@ -260,7 +266,7 @@ bool blk_rq_dma_map_iter_next(struct request *req, struct device *dma_dev,
 		return false;
 
 	if (iter->p2pdma.map == PCI_P2PDMA_MAP_BUS_ADDR)
-		return blk_dma_map_bus(iter, &vec);
+		return blk_dma_map_bus(dma_dev, iter, &vec);
 	return blk_dma_map_direct(req, dma_dev, iter, &vec);
 }
 EXPORT_SYMBOL_GPL(blk_rq_dma_map_iter_next);
@@ -385,7 +391,7 @@ bool blk_rq_integrity_dma_map_iter_next(struct request *req,
 		return false;
 
 	if (iter->p2pdma.map == PCI_P2PDMA_MAP_BUS_ADDR)
-		return blk_dma_map_bus(iter, &vec);
+		return blk_dma_map_bus(dma_dev, iter, &vec);
 	return blk_dma_map_direct(req, dma_dev, iter, &vec);
 }
 EXPORT_SYMBOL_GPL(blk_rq_integrity_dma_map_iter_next);
diff --git a/drivers/dma-buf/dma-buf-mapping.c b/drivers/dma-buf/dma-buf-mapping.c
index 5167cda7ea21..5f7aca8a648e 100644
--- a/drivers/dma-buf/dma-buf-mapping.c
+++ b/drivers/dma-buf/dma-buf-mapping.c
@@ -152,8 +152,13 @@ struct sg_table *dma_buf_phys_vec_to_sgt(struct dma_buf_attachment *attach,
 
 	for (i = 0; i < nr_ranges; i++) {
 		if (!dma->state) {
-			addr = pci_p2pdma_bus_addr_map(provider,
-						       phys_vec[i].paddr);
+			addr = pci_p2pdma_bus_addr_map(provider, attach->dev,
+						       phys_vec[i].paddr,
+						       phys_vec[i].len);
+			if (addr == DMA_MAPPING_ERROR) {
+				ret = -EREMOTEIO;
+				goto err_unmap_dma;
+			}
 		} else if (dma_use_iova(dma->state)) {
 			ret = dma_iova_link(attach->dev, dma->state,
 					    phys_vec[i].paddr, mapped_len,
diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 78742aeba932..aef0020173c5 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -1458,17 +1458,27 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
 			break;
 		case PCI_P2PDMA_MAP_NONE:
 			break;
-		case PCI_P2PDMA_MAP_BUS_ADDR:
+		case PCI_P2PDMA_MAP_BUS_ADDR: {
+			dma_addr_t bus_addr;
+
+			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
+							   dev, sg_phys(s),
+							   s->length);
+			if (bus_addr == DMA_MAPPING_ERROR) {
+				ret = -EREMOTEIO;
+				goto out_restore_sg;
+			}
+
 			/*
 			 * iommu_map_sg() will skip this segment as it is marked
 			 * as a bus address, __finalise_sg() will copy the dma
 			 * address into the output segment.
 			 */
-			s->dma_address = pci_p2pdma_bus_addr_map(
-				p2pdma_state.mem, sg_phys(s));
+			s->dma_address = bus_addr;
 			sg_dma_len(s) = s->length;
 			sg_dma_mark_bus_address(s);
 			continue;
+		}
 		default:
 			ret = -EREMOTEIO;
 			goto out_restore_sg;
diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
index 873de20a2247..942674d9c058 100644
--- a/include/linux/pci-p2pdma.h
+++ b/include/linux/pci-p2pdma.h
@@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state, struct device *dev,
  * pci_p2pdma_bus_addr_map - Translate a physical address to a bus address
  *			     for a PCI_P2PDMA_MAP_BUS_ADDR transfer.
  * @provider:	P2P provider structure
+ * @dev:	client device performing the DMA
  * @paddr:	physical address to map
+ * @size:	length of the range
  *
  * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
+ *
+ * Such a transfer bypasses IOVA allocation and DMA address translation, so
+ * nothing else ensures that the provider's bus address fits within the
+ * client's DMA mask.
+ *
+ * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot reach it.
  */
 static inline dma_addr_t
-pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t paddr)
+pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device *dev,
+			phys_addr_t paddr, size_t size)
 {
-	return paddr + provider->bus_offset;
+	dma_addr_t addr = paddr + provider->bus_offset;
+
+	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
+					   dev->bus_dma_limit))
+		return DMA_MAPPING_ERROR;
+
+	return addr;
 }
 
 #endif /* _LINUX_PCI_P2P_H */
diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index 25e9a86835fd..7442d6fc8726 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -616,7 +616,11 @@ int dma_direct_map_sg(struct device *dev, struct scatterlist *sgl, int nents,
 			break;
 		case PCI_P2PDMA_MAP_BUS_ADDR:
 			sg->dma_address = pci_p2pdma_bus_addr_map(
-				p2pdma_state.mem, sg_phys(sg));
+				p2pdma_state.mem, dev, sg_phys(sg), sg->length);
+			if (sg->dma_address == DMA_MAPPING_ERROR) {
+				ret = -EREMOTEIO;
+				goto out_unmap;
+			}
 			sg_dma_mark_bus_address(sg);
 			break;
 		default:
diff --git a/mm/hmm.c b/mm/hmm.c
index 2b307992f86c..dfb991bd4fe6 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -961,8 +961,12 @@ dma_addr_t hmm_dma_map_pfn(struct device *dev, struct hmm_dma_map *map,
 		pfns[idx] |= HMM_PFN_P2PDMA;
 		break;
 	case PCI_P2PDMA_MAP_BUS_ADDR:
+		dma_addr = pci_p2pdma_bus_addr_map(p2pdma_state->mem, dev,
+						   paddr, map->dma_entry_size);
+		if (dma_addr == DMA_MAPPING_ERROR)
+			return DMA_MAPPING_ERROR;
 		pfns[idx] |= HMM_PFN_P2PDMA_BUS | HMM_PFN_DMA_MAPPED;
-		return pci_p2pdma_bus_addr_map(p2pdma_state->mem, paddr);
+		return dma_addr;
 	default:
 		return DMA_MAPPING_ERROR;
 	}
-- 
2.43.0


