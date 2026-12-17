Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD2B7606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OtSv/0KJ
Received: by kanga.kvack.org (Postfix)
	id BC0906B05D2; Thu, 17 Dec 2026 15:33:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B98B16B05D8; Thu, 17 Dec 2026 15:33:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD4E76B05D9; Thu, 17 Dec 2026 15:33:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7C1DF6B05D2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:33:51 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 649EA8049F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:33:50 +0000 (UTC)
X-FDA: 85554626220.21.9ACD513
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2ABCC1A0019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:33:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="OtSv/0KJ";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf19.hostedemail.com: domain of robin.murphy@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=robin.murphy@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797539628;
	b=aXSNbew9Gt2EBt0bbjRLIchQ3pcw9LNKZKMA6vQG0bNijTllOMP3mLz/IT0u1jdTW5OZyW
	ebUAj4SXmU5ruoD8GYVX8nmKSu1FsfG2GbID+aD6VTeFPNKEgG3nZqMZ33ST4dBLRVhOgk
	NxLyErsr0wtYyiHU/KTgC1JfXuTvz+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797539628;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8vZ4HoeCc7bbZxYaFphtRIdONXjxvSaoBHsPevnkFqs=;
	b=okuhu/qwoGuQwoChT1u/OB+S/B8d6+7AbpXLMXuLT4EV/TYsZ/GhUsYa+SSf+BAHqp1QWw
	0azjs5zxL5g9WHQBbLya6DzqbOlEGH6iHuTMRvFuPsppRPfaLlc3OrOfKFLkdrngKZx6+d
	HKyANqTN+PnuRD87EYmkXDElp32V6FQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="OtSv/0KJ";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf19.hostedemail.com: domain of robin.murphy@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=robin.murphy@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 01FB5143D;
	Thu, 17 Dec 2026 12:33:44 -0800 (PST)
Received: from [10.57.33.50] (unknown [10.57.33.50])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D4C8B3F628;
	Thu, 17 Dec 2026 12:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797539626; bh=MvOEpc4ncYuqR8xPe5jPAMwuhVuwFHA+Dqe88SMucQM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OtSv/0KJf2xADKXrJNKv4Sa42+tmB31jYM6JGV25AObaYPFaMHb1dzNCqOSjS32Mv
	 vxPSA/+RSZeMn0xak52jhuEb5SWxK04IDtEGuleq9vs+0hp8QsKXKzOLQTuJFxgVjC
	 1Cvq1DepZ1NFlREkxyAkhWUlWnqQ1XK+To5RdHLw=
Message-ID: <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
Date: Thu, 17 Dec 2026 20:33:41 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
To: Bjorn Helgaas <helgaas@kernel.org>,
 Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Leon Romanovsky <leonro@nvidia.com>,
 Logan Gunthorpe <logang@deltatee.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Lukas Wunner <lukas@wunner.de>, Marek Szyprowski <m.szyprowski@samsung.com>
References: <20261217184021.GA2764435@bhelgaas>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261217184021.GA2764435@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2ABCC1A0019
X-Stat-Signature: 87p4psupbo7815nohc3emqp4grkx4i1x
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797539628-206884
X-HE-Meta: U2FsdGVkX18ijP0jYEzevFdH7Z+NEF++u5+SYsKXpqneQsk9i8kjGXtfAYFDaAcQpuKX8dBnsifKYdH95W2oiFlzRMJf1gdUMpuI4zfTqpZTVcsMDrNu2AWPsuph1rc2NsB7NiQmfN1CPXfXF+G53Dc5FtlAfk+nk4KzuebGKD53PDZNr1VL3/HDkRtzhs30bceHuDcf8hYUfGGxXEaXeweg8jmWaVgHEfnjf6plKus/x34GSTE5UwwMRkTLehCx3oTDpalBZ8y4i4LDqlMbKXIy3zDUZ4RFmOygz9WdUFjlVOzLIoINA+aUqdsrr0PvG4MYS4Bxff54OKWO1Xd4rguP6ZmruNkZQbP6fv+K163KrTC52IngEAEDcMYdF8501MZGcLbo3M7NFtIs3LlsT71ImCKqsqh/PL5iCqxLwiKCOdg+24NdsQ0dMPm3HbqNZAFeaX2VkTfZmRT6Mw5FwinNAIu36zjPrfukFxkIogx/8RMV8MYu1APFK/WlgvhLSX46s6+Ig8Lp7EbYsOwG95c/qLPfVVkbEmx4p1ak5fBb4o0wG9CEVmWBhq1x/qnp6sapyIFGdQSx4+sUeo1XScLyiLXWFyOx26R/sa6h4JDV3RdFXPRM8BUB/BwHcjmaAswdBLqjyE1UtmjcXKSQtAXuRPDIJYAexwzUypZ9SU0bScIr4ceUjA7r5ifzhNZxBsUWtmuZv3btgbRVU780DZe0py0rXshNljzMr9jxjHfWUxRyzA8mbnxS8oip1nnHLrfKbqa4Yhk4JK1Usp2qMBs6vZOlEncyloGXfQ5zI2jzyzFUwkOV2IuEe5tHDch0qWDt5irxzF8kasv7Xbp4sL0EPqepQrmJnG5a27haQWXX2uMSEEogUKhEv2bwjd+TDXGK04HnTJR+4x08GLA3BNbexGUE0IYEpTUBopKwNI3qGlsBt7WZ8tgamRRPmEPvGqESDRMLJB/c5m27/d7
 ydS+/tfP
 J9pGimD9i8zRKzg5rYVeYSiOE1+P/d/uwMIVxb1j74DQ1yyCATwSaKrtsSiEtXVx7+FwUK9uThQG9BOKgxHdz46KS8wZvSe85yRfjbpik5Jxvhb/8+RPtZ1UycHHblh8+0KGD8t0qmMz5WsyzZOTFWjO293uYlf0trZW0sR2r0+liMAUSM9fwXW7QtddK5zveoh9XA+bB4e7EeVd56mAZFsBj5jrvafMnyHMbBu92EhnAh66hAJWO4FDDI5/MfaZ/z5487A9/hs5BvQ1YfaH3NXBSnit+xT8PtoDGTZNcJEDxmzbupipuHO9kmPy5JDoSq7lTEwiBB51OSgqd40bkgkluSjLHg6e6BdUA5z6c7FmItu2X77joaBJWHdn7euQn9Qk/zgtYUwzSeqzDChVOkecvT8VwtDQOD50Fro3f2zZaecoLbbXtP/Df3Ojw09y0upLmTU54+1idsA4W7iPkdSdt9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
> [+cc other P2PDMA and DMA mapping folks]

Thanks Bjorn.

> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
>> with no IOVA allocation or dma_capable() check. A client with a DMA mask
>> narrower than the provider's BAR bus address is handed an address it cannot
>> reach, and silently truncates it.
>>
>> Return DMA_MAPPING_ERROR if the client can't support the address width
>> requested.

The general principle seems sound, however I'm not sure what the current 
expectations are WRT whether devices with significant DMA limitations 
are expected to be supported for P2P at all...

[...]
>> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
>> index 873de20a2247..942674d9c058 100644
>> --- a/include/linux/pci-p2pdma.h
>> +++ b/include/linux/pci-p2pdma.h
>> @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state, struct device *dev,
>>    * pci_p2pdma_bus_addr_map - Translate a physical address to a bus address
>>    *			     for a PCI_P2PDMA_MAP_BUS_ADDR transfer.
>>    * @provider:	P2P provider structure
>> + * @dev:	client device performing the DMA
>>    * @paddr:	physical address to map
>> + * @size:	length of the range
>>    *
>>    * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
>> + *
>> + * Such a transfer bypasses IOVA allocation and DMA address translation, so
>> + * nothing else ensures that the provider's bus address fits within the
>> + * client's DMA mask.
>> + *
>> + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot reach it.
>>    */
>>   static inline dma_addr_t
>> -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t paddr)
>> +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device *dev,
>> +			phys_addr_t paddr, size_t size)
>>   {
>> -	return paddr + provider->bus_offset;
>> +	dma_addr_t addr = paddr + provider->bus_offset;
>> +
>> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
>> +					   dev->bus_dma_limit))

For PCI, bus_dma_limit almost always represents a constraint of how the 
host bridge is wired to the upstream system interconnect beyond; I don't 
believe PCI bridges are allowed to truncate addresses *within* a 
hierarchy so I wouldn't think it applies here.

Thanks,
Robin.

>> +		return DMA_MAPPING_ERROR;
>> +
>> +	return addr;
>>   }
>>   
>>   #endif /* _LINUX_PCI_P2P_H */

