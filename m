Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D492606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZdxhqDbP
Received: by kanga.kvack.org (Postfix)
	id 5F2AD6B06B4; Fri, 18 Dec 2026 15:01:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CAA16B06B6; Fri, 18 Dec 2026 15:01:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4DFE16B06B7; Fri, 18 Dec 2026 15:01:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 25E476B06B4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:01:27 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 47DDEA0986
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:01:26 +0000 (UTC)
X-FDA: 85558173372.13.FC9FB14
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id EAB4F100014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:01:23 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=ZdxhqDbP;
	spf=pass (imf05.hostedemail.com: domain of robin.murphy@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=robin.murphy@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624084;
	b=VK6oY+LMOfxW54f+iw9Hi4eW6VUsZqphiPrkDX1mUE02e0HOc5kQ/ORvTWKLkzv55N1ETo
	6QFfw51gp8LErdw2NQjDgvZKsKkGf/jg6d3cfaHN2tXuYsqUD3zCSZp9Aa2hDwKiXy6UbU
	SpyZnOQYUCn8EdIgpKp8TrBPRtTeIe4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624084;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dNuHj+MLAgjKs/62BjkkutGmXR0PyFtnXZErmwBVMOY=;
	b=jo/vlJfERvX4E12XV8kdWQ1/h9Kwxu13wKYw/SYQY4QlTuJmnb8UkouBujeW+DDE2nePh8
	2U/1IyvqE9WomqLWqbl4NGKxkk+/UieShvUZvDTj+DwjniXLF/XD/J8WfoJil9jdU136dw
	9mNfjO73hEiPXtAohkx1S8L7wxN9lOM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=ZdxhqDbP;
	spf=pass (imf05.hostedemail.com: domain of robin.murphy@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=robin.murphy@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DD0E31476;
	Fri, 18 Dec 2026 12:01:19 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C6D073F86F;
	Fri, 18 Dec 2026 12:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797624082; bh=PlwHBR61pPchykL3uyi4nC1x7TGp+arF4KCdbfjGgsM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZdxhqDbPlVWre0ekbN4NRmJF3lFVopMPDcp2buX/SWELAngTaMSm4QRIk22XtB52k
	 BWw4rjcNfFFjfLmfoDVWLsEyzgcohkSI71soUtbWvcW8H90IqRYHy9kxNmvxpr10Bi
	 nLc8Yyaut3Q2G3RjvK9/H7DQ89l+6/dwYuZosrMQ=
Message-ID: <40aa2e2e-10a3-4a61-b77c-555f8ec1c5ac@arm.com>
Date: Fri, 18 Dec 2026 20:01:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
To: "Summers, Stuart" <stuart.summers@intel.com>,
 "leon@kernel.org" <leon@kernel.org>
Cc: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
 "Brost, Matthew" <matthew.brost@intel.com>,
 "helgaas@kernel.org" <helgaas@kernel.org>,
 "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
 "Roper, Matthew D" <matthew.d.roper@intel.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>, "Yang, Fei" <fei.yang@intel.com>,
 "Tauro, Riana" <riana.tauro@intel.com>,
 "m.szyprowski@samsung.com" <m.szyprowski@samsung.com>,
 "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "lukas@wunner.de"
 <lukas@wunner.de>, "linux-block@vger.kernel.org"
 <linux-block@vger.kernel.org>, "Vijay, Anoop C" <anoop.c.vijay@intel.com>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "jgg@ziepe.ca" <jgg@ziepe.ca>, "logang@deltatee.com" <logang@deltatee.com>
References: <20261217184021.GA2764435@bhelgaas>
 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
 <20261217210258.GE32164@unreal>
 <e4388e09c3e088f070f2abb99eb4dc49e235cd6d.camel@intel.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <e4388e09c3e088f070f2abb99eb4dc49e235cd6d.camel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EAB4F100014
X-Rspam-User:
X-Stat-Signature: gcbhrm77399ctg3i6go1ypkzib73o3zj
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797624083-302283
X-HE-Meta: U2FsdGVkX1/1OCI0JXPYzqQjuvVnauj5KRZEyzn9REox3peMAHyUbbhvt4z9g6fm+oXPhbdP/oHufX49I3/TAWmYcyuu7FCLhfSb6qPqaNRkB9qDUDcvXWwfGyea6eazybk0mirjND7ZDYVHgn4uv7cjk19x4FM/rtXCOV6moqk0LP3pGnN0eKEL2AcM3bLFsBch5+edmG2NF3FjyIhnRvyJ3af5NizMpSe4blWVXSa7eUSadb19p9Jplfs7hjbbJITxjxAMCJWhw1iYmkpvvxyD/FbMKjdfjg7aGQyUKRk4drdYqjRONRoNupA0goCTbYuOFC78qS71q3ctTHhBHmtEX9aFBcKWoFzVVkSyfal+ChMhOF/pXxQgdpHM+nyj77V0ctz09Y+raFqjMFK//2OTGtsbEb63jGzDaK/4c6jmzQ2wXbZTzHrdkEOkHUWUBF+6Jbm2oLRxRt3OZugPhExi/srj+NcTcsbrkXvltga5zaaBxoXRmDdVlus7c6ClPy72cIs5b3UIHzrJ50y6LVbq7EWeEY5VOynIGJvsIzvYsjtKyIgSUVAz107p2Ugz4mgPHtdzb/WPLCom/+fvr7t6J9anpFijt1cx81KDvwMVNjsMv6Hx497t3X0ZAoM//5hiyPNvRdO8WwbDCvmlP42WdwbqYHk3hLo6qcNN3FuVfM4EtEoxWE2Lxzh/DUBjmzu8yEhiDcFwWv/gzImRcXGMde9diBALYmjK5CZ12sxYjPZh4y2UUkArBF1TyDvlaDLM3f6PTYwIcUsstb7Urw56TQs//hC0XJn2R/ucj3g7u+HaifV+hRBuNybhyuqzlIJgqb0yHotzCRcGwZxQbAQG7XNYIV30ep1UgCcEhLvDN0TCwUSaiRan225+08f0vs+/KvbO2AO6zwK+05TJymytGZA1dpyjykn2YhxbBknIBn9LTATkaOGPDTOtRMVYfpIj3l98moWSw3H3Zoi
 LyaCNKTk
 D24uYoJuiGFkYaHDR/ZK2qFZNHmW9h/u05Q9rp4XDGTLB/UbWbAKtjZODqTK+SZEICgjSPzgo/jXOyvOCoZJQajkijIcPt1QpmJ1a786X9X4IIRjIShSH2P0gBngHwPjmpOQe5jKMwH8bCsn0AHx6wVO1h8vdtzbwcza3OItFPclBEgUktzjErUxElVWXLr1vVEBAOPXW+7PduZyrUGLNMdRw/Rh7B6et1jpsh8Ue/mDUICmH7bBc+G6n4uKBkQg8HQDK5beD15byvIKxkiU4cuE2gTSWaa1n8yWAJfTT1axzns7u2fZxs6oAotqSHl7XI8GNDq+jnWPS2PL0HKkk0vju/oryIq45rXISpHiFm87GbfZaa8uPP0HWa1Cy/RfpldkD+bbQVAS9uT9uh3C5lTTXDYM/AeyIcXaYYdVpVY4zOJS1Ve9X2DvWR6JL12+agbSE9CVb65scYHfjwhMidsiHEX/LpgP2pJCEZQf0SiceFcsqsf+gFbFV2T+RUJWANQY4qYnVR0ucgMnbbrPXyAKSwA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 6:29 pm, Summers, Stuart wrote:
> On Thu, 2026-12-17 at 23:02 +0200, Leon Romanovsky wrote:
>> On Thu, Dec 17, 2026 at 08:33:41PM +0000, Robin Murphy wrote:
>>> On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
>>>> [+cc other P2PDMA and DMA mapping folks]
>>>
>>> Thanks Bjorn.
>>>
>>>> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>>>>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address
>>>>> directly,
>>>>> with no IOVA allocation or dma_capable() check. A client with a
>>>>> DMA mask
>>>>> narrower than the provider's BAR bus address is handed an
>>>>> address it cannot
>>>>> reach, and silently truncates it.
>>>>>
>>>>> Return DMA_MAPPING_ERROR if the client can't support the
>>>>> address width
>>>>> requested.
>>>
>>> The general principle seems sound, however I'm not sure what the
>>> current
>>> expectations are WRT whether devices with significant DMA
>>> limitations are
>>> expected to be supported for P2P at all...
>>>
>>> [...]
>>>>> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-
>>>>> p2pdma.h
>>>>> index 873de20a2247..942674d9c058 100644
>>>>> --- a/include/linux/pci-p2pdma.h
>>>>> +++ b/include/linux/pci-p2pdma.h
>>>>> @@ -202,14 +202,29 @@ pci_p2pdma_state(struct
>>>>> pci_p2pdma_map_state *state, struct device *dev,
>>>>>     * pci_p2pdma_bus_addr_map - Translate a physical address to
>>>>> a bus address
>>>>>     *                         for a PCI_P2PDMA_MAP_BUS_ADDR
>>>>> transfer.
>>>>>     * @provider: P2P provider structure
>>>>> + * @dev:       client device performing the DMA
>>>>>     * @paddr:    physical address to map
>>>>> + * @size:      length of the range
>>>>>     *
>>>>>     * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR
>>>>> transfer.
>>>>> + *
>>>>> + * Such a transfer bypasses IOVA allocation and DMA address
>>>>> translation, so
>>>>> + * nothing else ensures that the provider's bus address fits
>>>>> within the
>>>>> + * client's DMA mask.
>>>>> + *
>>>>> + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev
>>>>> cannot reach it.
>>>>>     */
>>>>>    static inline dma_addr_t
>>>>> -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider,
>>>>> phys_addr_t paddr)
>>>>> +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider,
>>>>> struct device *dev,
>>>>> +                       phys_addr_t paddr, size_t size)
>>>>>    {
>>>>> -       return paddr + provider->bus_offset;
>>>>> +       dma_addr_t addr = paddr + provider->bus_offset;
>>>>> +
>>>>> +       if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
>>>>> +                                          dev->bus_dma_limit))
>>>
>>> For PCI, bus_dma_limit almost always represents a constraint of how
>>> the host
>>> bridge is wired to the upstream system interconnect beyond; I don't
>>> believe
>>> PCI bridges are allowed to truncate addresses *within* a hierarchy
>>> so I
>>> wouldn't think it applies here.
>>
>> I got the same impression from the spec: only the requester's DMA
>> width
>> limitations matter. Bridge doesn't mangle addresses and transfers
>> TLPs
>> as is.
> 
> I had replied in the earlier comment separately, but are you saying we
> should expect the device (and device driver) itself to handle this and
> make sure to vet incoming addresses that don't fit? That's what I'm
> doing in the prior patch in the series here, but I had intended that
> just as a stop gap to get the hardware working while we discuss this
> one.

What I mean is I think we only need to consider dma_get_mask(dev) here 
and can ignore bus_dma_limit. If we take one of those systems with only 
32 bits wired up between the root complex and RAM, and plug in a 
P2P-capable switch with two fully-64-bit devices behind it, nothing on 
the PCIe side should prevent them from still sending full 64-bit 
addresses to each other. Even if one device can only do 48 bits, that's 
still likely a lot more useful than both being over-constrained to 32.

Certainly bus_dma_limit _can_ be assumed to apply to the 
PCI_P2PDMA_MAP_THRU_HOST_BRIDGE case, but we already treat that as 
regular DMA so it should be fine. It's also true that there may be root 
complexes out there that can't actually do internal P2P and would rely 
on bouncing transactions off the system interconnect back through their 
own outbound windows, but realistically the only times that seems to 
come up is when discussing interconnect errata wherein doing so would 
risk some kind of deadlock, and if we did want to support it then 
strictly it should probably be somehow detected and treated as 
THRU_HOST_BRIDGE anyway.

>  From a spec perspective.. I'm looking in the 7.0 spec. I don't see
> anything like that either. There's an implementation note (generation
> of 64-bit addresses) that says "device drivers" must ensure this. We
> could argue that means the previous patch does that. But also.. it
> seems more robust to me to do that in the common layer so it applies to
> any device that does what we're doing here.

Right, in general there's not a great deal we can do to "ensure" that 
any given BAR is P2Pable, when the PCI layer assigns them long before 
individual drivers are able to publish their DMA masks, but at least 
cleanly failing any attempt to give an unreachable address to a 
requester is the next-best thing.

Cheers,
Robin.

