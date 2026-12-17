Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17A27606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcuiFd5L
Received: by kanga.kvack.org (Postfix)
	id D3B876B0652; Thu, 17 Dec 2026 16:03:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEB2D6B0653; Thu, 17 Dec 2026 16:03:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDAB26B0654; Thu, 17 Dec 2026 16:03:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 978176B0652
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:03:06 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0681312046B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:03:06 +0000 (UTC)
X-FDA: 85554699972.30.A5328FE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 652F28001A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:03:04 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BcuiFd5L;
	spf=pass (imf02.hostedemail.com: domain of leon@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=leon@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541384;
	b=feGnq8AY0LMvtWsnS2869gq4LBLcXjcQs50/4vHBFqo3f5ozQagqTM4G0XT/VJorwzeq4c
	Gz4K20bXwYusqvNf9ZeiJ1qVR5o33ikOqcAc+0lFOAyPhGsNYS5q4ddyB/rupyIC9k4u+m
	OBoC+SZAL/P4FCo0raKIyogSyq1FU2E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541384;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=73KnX3hsfY4m1pwFWa9dJgGHfVW3VsWdbahyR0XJA2o=;
	b=nTNsVC9DX3gimB+KwkMIOvvXG7UrOou01SHoieLfyAEftKZaIVRtQ8KBLj6K1ijCzD7WpN
	oUFFPfT3av6irCah92xUL4IxDufPEa7npZxkZ0dnh+/MEh+ukdisELWKFXOfoSGMgNVShe
	5m9lqycigTPx0OHy14DDW74H8TluKVc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BcuiFd5L;
	spf=pass (imf02.hostedemail.com: domain of leon@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=leon@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E1F0161C91;
	Thu, 17 Dec 2026 21:03:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F941F000DA;
	Thu, 17 Dec 2026 21:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541383;
	bh=73KnX3hsfY4m1pwFWa9dJgGHfVW3VsWdbahyR0XJA2o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BcuiFd5LXNVQKrjnmck/WNDB3SRYc0FUeCCJTdJDMeUB+Ff/Q0P2ZQ0BTG3rH+Fzw
	 9xPTU/E+cAJg7lKqDqBS0R+UkHPopxc1XwF9TUxN0um2c4TsZGAEmX6ijt9oAoRHkG
	 n50QRPvmgeAAa9c+ew0e5nDB8SgZ44dTU4rT9n2BnIaznwSzrVj1nXussxJFdo0VbA
	 QyIalrTyk7Cg305bO15hLNpTbYTbM3ATfZrSQ2t3EpZU7Ou8R9rYPF2wG8jfX0GfZx
	 +2BziS5/loEJhgCgl4Jq8C1xWfJVRNnmCODtBBYnC55IK4AaXKzO+Zw2F0OvsVLibL
	 0V2TShgGWBb4g==
Date: Thu, 17 Dec 2026 23:02:58 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Stuart Summers <stuart.summers@intel.com>,
	intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-block@vger.kernel.org,
	linux-mm@kvack.org, thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com,
	matthew.d.roper@intel.com, matthew.brost@intel.com,
	Logan Gunthorpe <logang@deltatee.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261217210258.GE32164@unreal>
References: <20261217184021.GA2764435@bhelgaas>
 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 652F28001A
X-Rspamd-Server: rspam03
X-Stat-Signature: 676byapxh35ft1whqjmaizg5x4swp6kj
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797541384-582607
X-HE-Meta: U2FsdGVkX1+CJ/mxCbDBZa8OjFOKX2V2hbwCDuXDsb99BZB8oOo2lW65CnaBvfSW8CA20LNxJONyviiYPbub0iVLO4KDWCkyxsI+tN+IYGz9Z+ObwM5I19MBTjJAJ9jSZO7flD0Ws9sJAZyeF0Unls2wufsm4Oh4CwI2BZDI3oNUF+vMO5HdnSsGEZOiao4rLxp6ffMbsXcymeE1ELbGeNtV6XGEfDtEfS2yjpD84LQuK5B+CC5y/+fehl1bQi8JNb1hrP6k8qkZgSS+/Hf2FhbER1DXnqedDwl93vO3skIWL89qpDRZFIHyw2GFtkf68XaTHR/1RmwOYOuBSrWlwESlw4Aju8KQV7IGZSVaeOaNYDkgbenp5RUjpvLVnFwVe/wfD17Eej/SrFH5av9Dz1pZZjZ8NLEUsYU1Odw6bfqy/859d8TZrLRXG9lrU+jtzBrcaMQnJvA0ijkkd4E3d12sLQoy2uWNOPrEX3i0UFKpw89ccECmbm3TdQxlw7NrK5k0/gRCSVS+YpBmh+T0jV+stxO3oauoaGdDsBVFuOcGvSRqwFUADKmVLJyJUVoWrCSryucymRRaSx+cdEWF/RgcoSY+lGlbKZ1UoNxdFZRRF7UnVa9fk8bxxymjcBrksAGVFOmze0vl0WXLk55aBCvtnNgl9Q8yZgnh+gHT6X4K+dnZSL1SQgOJW7mNxvzrthUPX+T/ZktjSbRPXOGwvReM9I6PfNtAw+zx57favu/R/GIUmEfjx14h8XRTAGf7/opuVp/2zZ4teuXdwg7O2QF0vc8zbPirdVL9b/Jxc251ZqciGlAd/kKIHUGwBnX7WDFqUoba9w7m6/faibwgAOlIqGQzUdctxuWZEzxAuDbfXDp7mupgEHwhshxvj9HmNKK3aqoreY/UnhvQWrvCDYF3pXekb5BYNy+A6perYKi2sTf/pgxw51VzcT4kMfKlUtDbVuL+RsLTUBhcOGN
 yMTk85za
 4K1uOyn6HKpPAcV+9gF/KfPCtukKUUE3oMa7b5Ywee2VZ5U8Ng1b6CYRvZr340nCKxx1HJ6+DuXxZ7TliudBCqI1T9QOSpUfRPFeY/f+WmYR2t5JckTi7ue8FCnfaxp6VWETXqGnTQafeJQLJVi5sWP4ND6anjUMelILv3S8r6adFxHWMdRBz1rQgdVzATmIXhp46MYXvl9FaBJ2PaoyMc1EybkDmWe/yH0NpYRpGetk0Cfn7m+quzB5Sq4h7uN6aCQ+JEosgOFIknBwR1kyjYVgl+zYN+PK9ta8LmXmLVurPtzhiOSmIaNxtAnkM9rZmr0J6oD3E0mRwQP27gnwi3H9XrlazzQEwbJWP87ETAqIafG/UXtgCQ9qrDMU9hA+lSPUU6g0tre7udTRxJFMDiMK12ikNaUx6yCjwru0S5LFwmC4AfrTCzy0f4WO5eMdXWPSifhtjTnU27SeIJynUtY7hIpvmKvuBSmUh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:33:41PM +0000, Robin Murphy wrote:
> On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
> > [+cc other P2PDMA and DMA mapping folks]
> 
> Thanks Bjorn.
> 
> > On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> > > PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> > > with no IOVA allocation or dma_capable() check. A client with a DMA mask
> > > narrower than the provider's BAR bus address is handed an address it cannot
> > > reach, and silently truncates it.
> > > 
> > > Return DMA_MAPPING_ERROR if the client can't support the address width
> > > requested.
> 
> The general principle seems sound, however I'm not sure what the current
> expectations are WRT whether devices with significant DMA limitations are
> expected to be supported for P2P at all...
> 
> [...]
> > > diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
> > > index 873de20a2247..942674d9c058 100644
> > > --- a/include/linux/pci-p2pdma.h
> > > +++ b/include/linux/pci-p2pdma.h
> > > @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state, struct device *dev,
> > >    * pci_p2pdma_bus_addr_map - Translate a physical address to a bus address
> > >    *			     for a PCI_P2PDMA_MAP_BUS_ADDR transfer.
> > >    * @provider:	P2P provider structure
> > > + * @dev:	client device performing the DMA
> > >    * @paddr:	physical address to map
> > > + * @size:	length of the range
> > >    *
> > >    * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
> > > + *
> > > + * Such a transfer bypasses IOVA allocation and DMA address translation, so
> > > + * nothing else ensures that the provider's bus address fits within the
> > > + * client's DMA mask.
> > > + *
> > > + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot reach it.
> > >    */
> > >   static inline dma_addr_t
> > > -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t paddr)
> > > +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device *dev,
> > > +			phys_addr_t paddr, size_t size)
> > >   {
> > > -	return paddr + provider->bus_offset;
> > > +	dma_addr_t addr = paddr + provider->bus_offset;
> > > +
> > > +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> > > +					   dev->bus_dma_limit))
> 
> For PCI, bus_dma_limit almost always represents a constraint of how the host
> bridge is wired to the upstream system interconnect beyond; I don't believe
> PCI bridges are allowed to truncate addresses *within* a hierarchy so I
> wouldn't think it applies here.

I got the same impression from the spec: only the requester's DMA width
limitations matter. Bridge doesn't mangle addresses and transfers TLPs
as is.

Thanks

> 
> Thanks,
> Robin.
> 
> > > +		return DMA_MAPPING_ERROR;
> > > +
> > > +	return addr;
> > >   }
> > >   #endif /* _LINUX_PCI_P2P_H */
> 

