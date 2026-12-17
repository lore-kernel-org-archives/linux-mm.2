Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81332606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEJv1O4+
Received: by kanga.kvack.org (Postfix)
	id EB6BD6B05EF; Thu, 17 Dec 2026 13:40:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E672E6B05F6; Thu, 17 Dec 2026 13:40:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D56876B05F7; Thu, 17 Dec 2026 13:40:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 669F96B05EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:40:56 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8AB4914041A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:40:55 +0000 (UTC)
X-FDA: 85554341670.16.228CBD3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 8B9C4180012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:40:53 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nEJv1O4+;
	spf=pass (imf24.hostedemail.com: domain of helgaas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=helgaas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797532853;
	b=5Qgsbhr1W55sr5CTTkq5LoUd/bGtGmtiHAKHq6tMJedPOtCq2lz2wSCuPQYowAxxcmxQg9
	1RKdfv5RoquJcsCk63wIsBtoQLsYhwWaLZ1E16Qi9i9iBe8qjIpUXaoHv84tzRVfvZij57
	Q3mmlASgvnRpJ9v8A1/d/Qg/xVxu7+g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797532853;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:dkim-signature;
	bh=h+OerIDjiJ0YXIJX/nlxAwEojUFY/TBBNmQWR+sfTBs=;
	b=NFoMXHAvySv3J1CcR8RtQWYgCqyASw7JrSQ9gyVWAFuw+o0PnXxcgpxqEI28+yE57jQtUb
	A/8mMkGV6YJqsB/e0ohhEZZ/QYDX6qgkSYDKslKQj9CuozyL5gV4pcZyxMr4sBaugXi+ov
	8OWCfPViLZNMd/G+nBkjU7N+/oRBBkQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nEJv1O4+;
	spf=pass (imf24.hostedemail.com: domain of helgaas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=helgaas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCD424073B;
	Thu, 17 Dec 2026 18:40:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753A81F000D9;
	Thu, 17 Dec 2026 18:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532822;
	bh=h+OerIDjiJ0YXIJX/nlxAwEojUFY/TBBNmQWR+sfTBs=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=nEJv1O4+mUhCgy0So6VTWISnmwDGK/al7wASfIZRH8al/qvj3bho9F2v91PDZU2QN
	 3IOlZmT/nSw98nMoKtmOT+46eFK6ky5nb9zpnvUlljuEQ+vBNUma/+0NGOeYIHsBby
	 rAC1qtEbSHxhISwr7Soa/J34Pj9GHAbNKd1wGpRy08XM743Ot4jcEVKre7HxKFI6JA
	 oZCrwb3HeKcquovyNEMiS19XA+QmJoa9MJotyNM6QjuOUiO2X64FhYuWXODkfSjCKk
	 I/M1EZZpY1pocmCHJd0pRiZre37+IelZr2tzBFuzRUy9AP+FqoJYWg+vLnTKxDAltD
	 IK93CXbdty5Ng==
Date: Thu, 17 Dec 2026 12:40:21 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-block@vger.kernel.org,
	linux-mm@kvack.org, thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com,
	matthew.d.roper@intel.com, matthew.brost@intel.com,
	Leon Romanovsky <leonro@nvidia.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261217184021.GA2764435@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216215837.89235-8-stuart.summers@intel.com>
X-Stat-Signature: 938j395q85e9uik1iqfuore5bw6rphs1
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8B9C4180012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797532853-243092
X-HE-Meta: U2FsdGVkX19gxmFld4SCp7nGIz97sq0J72y2qlMuiByIztJKjfca74yXXxv7u76XXwjv2Hi1qzhz5+D/J6NXwN0uAMV3CsdcBnqtAvgPCZgupJE/Zc4F1k5obFR+/70/EKIc/yCvL0TBxwwgQcLYs7fXJ3bk3gvCMpfK6XqVz6nu5pKgbvNWO9/ihr6TP+Fyv9XnweCtK58ZfaK8Ob0Znw1sEVwDrh8oeLRuDUxOyVE7+BqsB7rARjOFoigRQRZY1bJMnTQ4ci1ao+OrIIimqGypOVo8vyVU6IWVm2ZlDYg4EmrpF8KqorSaWE/gu74+yV9l+66Iq7TOP1uJ3bELSwfP31U6AD9ixg6mFP1tJ/dhrVISVe3H0U8Ez8opkwaxM9YkfUES7UInzm+72Z0QMyLpLhIXepgOEjBLBpFLrVHbuP4eENpM/S+cUgGz28uI9HmC0HnGvsf3b0oUoLpNIXIvWrRzYgGG52C7qlbRLfnSXyESgakDwoFFQnBx3jqT2f8pONMZ01w81fSVm+bhjo8XUUTpVFU29NMKlzkT/D4yj0gY4nA/NtnO/2prfXe3O/ScziMKui+N8C31YqBPyPhcQbIMMDzBBqFz8A510p1b2BMkF2DeZuFpinEYPb/WzoJwiFUIYRdhhjmdMsPOOP5ZsYaptzAQpN+LMo9km82V9K6l/Nv+8XkVZMGSXoclOUOwhkOfj3+y50rn5ZLjT5I9ddJdMXjWyjWdHt4NwadACitQMaOmOXbt5oR+wnQWWZkOP11rCR/1OGy46+8WxMcDMD5HgLdQPThOS6qHXccygDLG7GYgln/eQ5gOAIY5++PgDonqqgZeeI85mA3OdfKhOzuDlKXd0cGvmH6Jyygb0T3+cN4LBy8HnLauXNLSy2NFJ3qyvANnHleWn3CTL3KsQOf0gWNQY3fmxiZyM0FiG+Q/OXzkkqWuhbkOWJazj60cQiiYXpBhJ6cFMi1
 UtxppaoZ
 Q7reCThjHoC6Mz2SfpXB/0XB9tn9F8S0RmaBOFR1UXuJNe8xhiyWSCq/hKezuKiAPFL2VYzFubt8JLTuR/6y5VKgPO6u8E3glsYFH8teb+ITeB4wihtnbzt2yHyvIjV1ZKAoLnGlW0d5WN0eOf2wPnWgtm/qMK/3H9tQY6rZH6KSuQVZX2EhAzu2xX4dfyghANM2Gsk0BHl27FBFx97pib+oH+01AIKBSlmhDyT0P9yrOw48dKXM9HrMKtMpS1tBoJwMxsgybz//2bAiTgpVt/3OoS7Mz+PpSpiRaqpw+Z9jITaJ5JLGbi9e33CvAHekrcbpAyYy2ZtQfaBFhbimH751FD1IwbuBsj18sSXnuYedX4pOICWNjG7YaZYaXx3+2X1A6EVnJQ2i4zc5mxrAQnE/bJH66wQWnqRjAtpU8Z4zHfep+brIbHMHc3qpjmnxFptYusQJrc4avPA62FNjB/B8GCS8fduA2j9Giz0thn4aQlxzaZsLa86u+azM6whNQB4MB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[+cc other P2PDMA and DMA mapping folks]

On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> with no IOVA allocation or dma_capable() check. A client with a DMA mask
> narrower than the provider's BAR bus address is handed an address it cannot
> reach, and silently truncates it.
> 
> Return DMA_MAPPING_ERROR if the client can't support the address width
> requested.
> 
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> ---
>  block/blk-mq-dma.c                | 16 +++++++++++-----
>  drivers/dma-buf/dma-buf-mapping.c |  9 +++++++--
>  drivers/iommu/dma-iommu.c         | 16 +++++++++++++---
>  include/linux/pci-p2pdma.h        | 19 +++++++++++++++++--
>  kernel/dma/direct.c               |  6 +++++-
>  mm/hmm.c                          |  6 +++++-
>  6 files changed, 58 insertions(+), 14 deletions(-)
> 
> diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
> index b89f4e6a17c3..c732560ee186 100644
> --- a/block/blk-mq-dma.c
> +++ b/block/blk-mq-dma.c
> @@ -77,9 +77,15 @@ static inline bool blk_can_dma_map_iova(struct request *req,
>  	return !(req_phys_gap_mask(req) & dma_get_merge_boundary(dma_dev));
>  }
>  
> -static bool blk_dma_map_bus(struct blk_dma_iter *iter, struct phys_vec *vec)
> +static bool blk_dma_map_bus(struct device *dma_dev, struct blk_dma_iter *iter,
> +			    struct phys_vec *vec)
>  {
> -	iter->addr = pci_p2pdma_bus_addr_map(iter->p2pdma.mem, vec->paddr);
> +	iter->addr = pci_p2pdma_bus_addr_map(iter->p2pdma.mem, dma_dev,
> +					     vec->paddr, vec->len);
> +	if (iter->addr == DMA_MAPPING_ERROR) {
> +		iter->status = BLK_STS_INVAL;
> +		return false;
> +	}
>  	iter->len = vec->len;
>  	return true;
>  }
> @@ -183,7 +189,7 @@ static bool blk_dma_map_iter_start(struct request *req, struct device *dma_dev,
>  	case PCI_P2PDMA_MAP_BUS_ADDR:
>  		/* don't leave the state of an earlier mapping to the caller */
>  		memset(state, 0, sizeof(*state));
> -		return blk_dma_map_bus(iter, &vec);
> +		return blk_dma_map_bus(dma_dev, iter, &vec);
>  	case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
>  		/*
>  		 * P2P transfers through the host bridge are treated the
> @@ -260,7 +266,7 @@ bool blk_rq_dma_map_iter_next(struct request *req, struct device *dma_dev,
>  		return false;
>  
>  	if (iter->p2pdma.map == PCI_P2PDMA_MAP_BUS_ADDR)
> -		return blk_dma_map_bus(iter, &vec);
> +		return blk_dma_map_bus(dma_dev, iter, &vec);
>  	return blk_dma_map_direct(req, dma_dev, iter, &vec);
>  }
>  EXPORT_SYMBOL_GPL(blk_rq_dma_map_iter_next);
> @@ -385,7 +391,7 @@ bool blk_rq_integrity_dma_map_iter_next(struct request *req,
>  		return false;
>  
>  	if (iter->p2pdma.map == PCI_P2PDMA_MAP_BUS_ADDR)
> -		return blk_dma_map_bus(iter, &vec);
> +		return blk_dma_map_bus(dma_dev, iter, &vec);
>  	return blk_dma_map_direct(req, dma_dev, iter, &vec);
>  }
>  EXPORT_SYMBOL_GPL(blk_rq_integrity_dma_map_iter_next);
> diff --git a/drivers/dma-buf/dma-buf-mapping.c b/drivers/dma-buf/dma-buf-mapping.c
> index 5167cda7ea21..5f7aca8a648e 100644
> --- a/drivers/dma-buf/dma-buf-mapping.c
> +++ b/drivers/dma-buf/dma-buf-mapping.c
> @@ -152,8 +152,13 @@ struct sg_table *dma_buf_phys_vec_to_sgt(struct dma_buf_attachment *attach,
>  
>  	for (i = 0; i < nr_ranges; i++) {
>  		if (!dma->state) {
> -			addr = pci_p2pdma_bus_addr_map(provider,
> -						       phys_vec[i].paddr);
> +			addr = pci_p2pdma_bus_addr_map(provider, attach->dev,
> +						       phys_vec[i].paddr,
> +						       phys_vec[i].len);
> +			if (addr == DMA_MAPPING_ERROR) {
> +				ret = -EREMOTEIO;
> +				goto err_unmap_dma;
> +			}
>  		} else if (dma_use_iova(dma->state)) {
>  			ret = dma_iova_link(attach->dev, dma->state,
>  					    phys_vec[i].paddr, mapped_len,
> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> index 78742aeba932..aef0020173c5 100644
> --- a/drivers/iommu/dma-iommu.c
> +++ b/drivers/iommu/dma-iommu.c
> @@ -1458,17 +1458,27 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
>  			break;
>  		case PCI_P2PDMA_MAP_NONE:
>  			break;
> -		case PCI_P2PDMA_MAP_BUS_ADDR:
> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
> +			dma_addr_t bus_addr;
> +
> +			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
> +							   dev, sg_phys(s),
> +							   s->length);
> +			if (bus_addr == DMA_MAPPING_ERROR) {
> +				ret = -EREMOTEIO;
> +				goto out_restore_sg;
> +			}
> +
>  			/*
>  			 * iommu_map_sg() will skip this segment as it is marked
>  			 * as a bus address, __finalise_sg() will copy the dma
>  			 * address into the output segment.
>  			 */
> -			s->dma_address = pci_p2pdma_bus_addr_map(
> -				p2pdma_state.mem, sg_phys(s));
> +			s->dma_address = bus_addr;
>  			sg_dma_len(s) = s->length;
>  			sg_dma_mark_bus_address(s);
>  			continue;
> +		}
>  		default:
>  			ret = -EREMOTEIO;
>  			goto out_restore_sg;
> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
> index 873de20a2247..942674d9c058 100644
> --- a/include/linux/pci-p2pdma.h
> +++ b/include/linux/pci-p2pdma.h
> @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state, struct device *dev,
>   * pci_p2pdma_bus_addr_map - Translate a physical address to a bus address
>   *			     for a PCI_P2PDMA_MAP_BUS_ADDR transfer.
>   * @provider:	P2P provider structure
> + * @dev:	client device performing the DMA
>   * @paddr:	physical address to map
> + * @size:	length of the range
>   *
>   * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
> + *
> + * Such a transfer bypasses IOVA allocation and DMA address translation, so
> + * nothing else ensures that the provider's bus address fits within the
> + * client's DMA mask.
> + *
> + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot reach it.
>   */
>  static inline dma_addr_t
> -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t paddr)
> +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device *dev,
> +			phys_addr_t paddr, size_t size)
>  {
> -	return paddr + provider->bus_offset;
> +	dma_addr_t addr = paddr + provider->bus_offset;
> +
> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> +					   dev->bus_dma_limit))
> +		return DMA_MAPPING_ERROR;
> +
> +	return addr;
>  }
>  
>  #endif /* _LINUX_PCI_P2P_H */
> diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
> index 25e9a86835fd..7442d6fc8726 100644
> --- a/kernel/dma/direct.c
> +++ b/kernel/dma/direct.c
> @@ -616,7 +616,11 @@ int dma_direct_map_sg(struct device *dev, struct scatterlist *sgl, int nents,
>  			break;
>  		case PCI_P2PDMA_MAP_BUS_ADDR:
>  			sg->dma_address = pci_p2pdma_bus_addr_map(
> -				p2pdma_state.mem, sg_phys(sg));
> +				p2pdma_state.mem, dev, sg_phys(sg), sg->length);
> +			if (sg->dma_address == DMA_MAPPING_ERROR) {
> +				ret = -EREMOTEIO;
> +				goto out_unmap;
> +			}
>  			sg_dma_mark_bus_address(sg);
>  			break;
>  		default:
> diff --git a/mm/hmm.c b/mm/hmm.c
> index 2b307992f86c..dfb991bd4fe6 100644
> --- a/mm/hmm.c
> +++ b/mm/hmm.c
> @@ -961,8 +961,12 @@ dma_addr_t hmm_dma_map_pfn(struct device *dev, struct hmm_dma_map *map,
>  		pfns[idx] |= HMM_PFN_P2PDMA;
>  		break;
>  	case PCI_P2PDMA_MAP_BUS_ADDR:
> +		dma_addr = pci_p2pdma_bus_addr_map(p2pdma_state->mem, dev,
> +						   paddr, map->dma_entry_size);
> +		if (dma_addr == DMA_MAPPING_ERROR)
> +			return DMA_MAPPING_ERROR;
>  		pfns[idx] |= HMM_PFN_P2PDMA_BUS | HMM_PFN_DMA_MAPPED;
> -		return pci_p2pdma_bus_addr_map(p2pdma_state->mem, paddr);
> +		return dma_addr;
>  	default:
>  		return DMA_MAPPING_ERROR;
>  	}
> -- 
> 2.43.0
> 

