Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0586606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 07:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMOZuwng
Received: by kanga.kvack.org (Postfix)
	id AD6296B06D9; Fri, 18 Dec 2026 02:04:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6DEE6B06DA; Fri, 18 Dec 2026 02:04:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 984666B06DB; Fri, 18 Dec 2026 02:04:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 338E06B06D9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:04:48 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1EE67A761B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:04:46 +0000 (UTC)
X-FDA: 85556216172.07.25D272B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7A40914000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:04:44 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EMOZuwng;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of leon@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=leon@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797577484;
	b=BW2TolkWuVC1HgYaqwpJy/O3C9Dn0c+JHv9DOzXfwwrR+iOBVdkMDW0M1dsn6SzAk0AJyn
	LlhVj9b95yEwZKMu9S1yunzLe08ofWyh9yvnAnctok1Msz3F1So9SMwUenYJ2axg/4rkYv
	1dbn3qUtU/SWk798OTmqhOCmB1oaRuE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797577484;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ScUU0f2WK2rW4BP1q/s33qZ2aEqruym23TOjFv222sE=;
	b=6MYavzJG8qB5V3mSPxnwXWcvJaF9EDih4JKI24dEg5nmeVXTw8vsdlk3QamS/2F0YDl90x
	YeiHnmqFPasynAr8IyIkNvL1h1dljsL3RMrzbGRwLmaDiLilrEy22DVzYb6U1KpyMuLU1e
	eq2vqvygjpGLUlCHkcL6TU7P915YXDw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EMOZuwng;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of leon@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=leon@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D177145876;
	Fri, 18 Dec 2026 07:04:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9A91F000D9;
	Fri, 18 Dec 2026 07:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577482;
	bh=ScUU0f2WK2rW4BP1q/s33qZ2aEqruym23TOjFv222sE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EMOZuwngfyUN+5VVaTc5XiVknnORcoSn3N77rGlg+RxmZ9TUd4+/BWa70a1SH0np6
	 2q0IXtQPmKsAqMypa4B1QNS9wM/gsSL1UKZHTlfKyMqIsjPh610QLQefKg6qilRmAa
	 19jkQYId3Zxup7j611JAUJHrYZBETy1bmcW4adv7jkuAoAXL4Ls8tVfdSqYdP9ryLE
	 ssbRLvOfZ9Qdz61638g/6nZ8uiVPXaTzw0ETMZHZDIMksXXNtmL0lv7jwrf6RwCLYq
	 TFkvRn2Qg+6W8f2qVwK9bfnssBRAQkw9/fHe/LFFK8tOwFB4wNrcvWaqUYVbiX0eTQ
	 NGvque94JG6bQ==
Date: Fri, 18 Dec 2026 09:04:37 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-block@vger.kernel.org,
	linux-mm@kvack.org, thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com,
	matthew.d.roper@intel.com, matthew.brost@intel.com
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261218070437.GF32164@unreal>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-8-stuart.summers@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216215837.89235-8-stuart.summers@intel.com>
X-Stat-Signature: kdhkerxwu6d7qtznfk5gaxxru63we6sr
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7A40914000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797577484-884586
X-HE-Meta: U2FsdGVkX19V5eTQLGJDkc9vlZi69lJBAjF6Z0JGeUd+8pdE/aJPBR52cm07KN7zVbMkp25/kntvE5A8HpEtsyF10buH7/YC+0NKAd8hhZRMnIMjQbq4wjwqip4/yDQ4HWPoDpo2CWr08ymF65vXKrQc8BQl/gH82OrZxOr2ZtZ2TK8RbKiSonLe044oDdCqOMAufCSjrTnlUnaGxCLyhli5Ju/6c2R7cimpBMOJgaYn1D2GI0xKwpAn3DgTvo0bKSUt2wGaSNz0A7HlolEuBhzj0zOAwmnrcznoJpMK1ybpYASFRxn7n6TQnmznxlCHN7H6nxDnIP7nPF0sKKMEph9Ghqpg3S1e7GA7EgnOyq466G8rnqQUHyWHQFTEM1dXQzSCEpkT+noEv4j+B7yT8QhYP1Nk7Td77BbN7blLc61Gmb1yWb/FErVYBoaqrqzmtHBFx9ORklSB8VSsIhwIU+XGYsbMVF/XVVOr3BMGds3ZccNCY7gDeW/Qn1ZGNPelpHsH1TlZIp/Siej2m5gJItmiaozl8WmYhLzzP8Fwhh0x/oyJ0Xt7wnhEEZ5zmFmYS5E3aUJwVQMKg+PAMkWSaj6LBVaEj3bSyjgEcM7Ju+u14U4TdvEPyRufnWSFpdBFkG8WduWW5q/+nR5cOzBm7ufsNaVXYWmnRz2ddHFQaHvojM6nVeDwrIBVGrkBV/fURNZvTcA6C8b8Lt1+gErt0z6JU5ARfu84sFPPr6+cm8DgaOouH9yVWGnQX2ANokE2wvJNUfLg/4For5+PX+N5SixOHoHuenwGrPeW6w1umM/YNCPq/89PPx3gu3pRcf7+xDKC05LZelmPVFHXZDwI3gr6E3JSL73BAmV4eDz2Ks8we3od1HlV4H0nmyWdd7KG6DWKee9P5iSiuMnPtzAWfeXQVZSqoUd+jj20ty1b3oFtRJEmEzgJcI2C2oa7SeLO7+JclpIoYX/im+NT0MV
 yRej8AQd
 dfGbCqdkstyPo+ZBvtGli9A1TZkyfF/YMgZL+9obm9OtnUk9VO6s1+Iy2kb3QhtQDRoJ8FHUwm8SlXv7wUEQbEd3pnzwhTyljzt4wLv4xe8ftl0LRqxF4DR7vmLvesEx+dyCxn1EH8zPHdpK2xI+sCDwBegvrYKslZ8Im6gvH/X7Ss2z+18mh/YdRk7oSb05a8lDbBZqPDjT/HPLLRhuBtbOzkk4xgfIknHnDeJbUYzw6cPO096ZvfWL+z1LvphkTauVgvQEZqzAj+Oomq9iTilFCBNe4GzH8GKRJ8ZrjZ8ZAzBsBqUzTR8Cy1lhxpCQXElg75jvrzySKF3B3zUEtl9AauTfuhqTL7/gj1+/GY9qrm9gt7f03PbZWCikjQDZNbCCm9/9I1JFLNek27ounqffzs8kNrrijWj9HF0dma6oFb3GgJLNdqV05tCHEf569o0WaYKjtaUko6JiLydEl7qq4CffYQSgeOR88H5qQSBC+qa0z9jGgyFeohbJoxljTjK+K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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

<...>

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

Like everyone else, I agree with the idea. However, I have a feeling that
this check is in the wrong place. It would be nicer to ensure that the supplied
paddr is valid/reachable from the start.

This is especially problematic because pci_p2pdma_bus_addr_map() is usually
called in a loop and may fail on the final iterations, leaving no opportunity
to fall back to the CPU path.

Thanks

> +
> +	return addr;
>  }

Thanks

