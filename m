Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBBD7606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cpYVqo9U
Received: by kanga.kvack.org (Postfix)
	id 8CE7A6B05D0; Thu, 17 Dec 2026 15:45:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 880106B05D8; Thu, 17 Dec 2026 15:45:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76EF96B05D9; Thu, 17 Dec 2026 15:45:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 57E056B05D0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:45:58 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 03939A043C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:45:56 +0000 (UTC)
X-FDA: 85554656754.06.6E057FC
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id CAE8F80018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:45:54 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=cpYVqo9U;
	spf=pass (imf02.hostedemail.com: domain of robin.murphy@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=robin.murphy@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797540355;
	b=eaVrObxeXi0TIBobXOqSogHM7nFHzwXt9HKbKtXnukeqFoVK3FKIXFMdNg6DSUcVw9kw4Q
	NVWM0sJ2y0b6rbhH7Yt20n8FXbasfQ00k+NJLu0mUSb3x/XrGg0m7FECFN7ztLl2FAE1A1
	o6Pr1uPoQzXib9vLQ2FPGMOQpbrSWNQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797540355;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qobEsKClCSbbAbobTCyYIgfXBLkdE2F38MaPzmshDOM=;
	b=NWFTvxKe35rNih2ApcbnZfPAmCiwTULSRK6grebHZhrBHvtR1sIY7t1DC4LsQl+9K9Is/X
	djFkYrz9SsKyIxgjHKf/g0duOv/mbg5X3/XCdMWsPLdn+b/u1i3R8akCTJ6WcRhNyARJHg
	BTsX2naTUUtgc2vEiREsW89ye7g00M0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=cpYVqo9U;
	spf=pass (imf02.hostedemail.com: domain of robin.murphy@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=robin.murphy@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A6BC0143D;
	Thu, 17 Dec 2026 12:45:50 -0800 (PST)
Received: from [10.57.33.50] (unknown [10.57.33.50])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8A2163F628;
	Thu, 17 Dec 2026 12:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797540353; bh=BmUN406mXjehgXrzwyqPN8EvTsSQSKG2WAzhuHfBM+Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cpYVqo9UBCQ5fwhK84M7AVgu/UUdFvJtE685/9RA1+Y9kDDPUEiT/7nfMc+J0ttro
	 LWXk47BYKSt8NkoXrUF4JzkZIYGmot5eb/Jrt72bEhvMe2E0HH6lq5NPqFO6RBMtDZ
	 f0rh6/+bASUJv3xZxqxpGdr0Jk2tdiuO6iat15+w=
Message-ID: <e358830e-9d52-4caf-8d76-468a7501e05f@arm.com>
Date: Thu, 17 Dec 2026 20:45:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
To: Logan Gunthorpe <logang@deltatee.com>, Bjorn Helgaas
 <helgaas@kernel.org>, Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Leon Romanovsky <leonro@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
 Marek Szyprowski <m.szyprowski@samsung.com>
References: <20261217184021.GA2764435@bhelgaas>
 <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CAE8F80018
X-Stat-Signature: mxp8nj6z31tcg766yaq871uixkjrue1n
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797540354-31109
X-HE-Meta: U2FsdGVkX1+k5v/vH+FpXvSG5P3n+XVHRrXnhG6y31IcCcIDVtLGrbrF+yL4mv/u4Hli4Sjgejq3wgteyldZ6NQ9RaESj0tK8htJMhGGvZD4QtEwZZ6cUvuSy/sfKyr6YVcUWz5iviXJR+ZVAdkS3B/44rV23Xi3Ycn9YWJn1GhqNY+lQWfyNEGT6pfjjj6Qt5W755TnZDAHJlltvnDAXNYuHvR1HXVV4xX2Dd0Vib/Ea+abIwiyK8fMoD+lVOjE91DVuqg/ngeKFrmuyNOylKL1tRIpxLT0qEWqQ0TENUN8M6jRkUhwZh94Q26idITQW3ZJAJqqjRLcM4xI4sOJZm4Nfd5jdlbjxqvLpz9N9fvyqc/7qhwdiRPrPlPR/a4h8VZIeVnJTD76RJDS9qdkyoPV63mI1lCQ/tie1rPZdrFAQrIrnuQqwsU22GGwGHfM8W67MLtqK7DW+Ws1QrzgExqEkzt2fW1Av6TKaGCA4eg+8luClMrRRAycZxJjOi6x9kJBXamH0UQIb2LO4PgrgaoBLHZitEWl7pbWm7FzxTBjJ8fyY5DnnM90XwiaEMxpyVorPa69Zj9Ck5aImEblAJk2DxomsHze3nUzYBcNURbEC0wojV1UIPeL0CyPjY8AlsWj0yiA0aoKAPERkDSjc7CdWIbE5uSYrmYwXVBYwBWC/onYaEcQU1X0mSYSWkOB7HBCuE0ZAaZgzSt7jzdgWh2uRdclPBHiLM52RoTa6StaW7V9pwm8xaRT80CIZiNQlJHeDRz16dAhRSSIeSBXXyfupoYxjEHZhQaqPFUdYYtTb1dc/NAbdxBQY9jKk4qbaOWNipSZbT7gkAL9sGYrKTX3wmERO+mZ0rw6HKVyvua6uGmgG5yVCVAVfS50ybf4m7TQY86Z8yYJVTBis7s5z4dCd0bcgrTlvBl17q66n7fdi3/0gXd1N4Wah7ldMJZUkSQbiFYQmiklLO1abkx
 ohyL8uUZ
 uJ5ceVyhe8VJKxlaNYrv4kNMi34klMmy85EKT8oRlryt3zWP1a1lhaX4+PcO2yDDhESdeVMS/U4W4iM+6mXHFom7mP9Yx86tmZQuLw9HjyLRgcRSkWp61Kh97A3c1W+fYfjmh73hB1EVRlI3sQtUYCx1zEBmqJlo732EDYhzHozgW2JcEslIpaY6+O3E4p6XF9U0HvJe8UGCr7gh78qaqnSNBdT1BBIqaNojHEhpO1cUMbz3XV7MYMI+nuaO6N8nw+kJRmsECWhwLs7xmvZAarAz0uij0/xzwk8AmMvBXRWoR7KVdokkth6uAZosj6lCS7BIH47Yfx+U2SkKmeaJ6Dh+LRiRR2arbZnXAVgRaezGogqwOtNWhMTFnvsMF/3/1dyB75vpL59dzBRyJhZDlhN9jhMXn8v46sAFJdqqSvNyrRT8xFTJRO6Qj2eXh2OO5dqPkyN0Vjl5ls9pQiOrhkrGmohn4gVEShqNJ2EDfMHmFMOE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 8:27 pm, Logan Gunthorpe wrote:
> 
> 
> On 2026-12-17 12:40 p.m., Bjorn Helgaas wrote:
>> [+cc other P2PDMA and DMA mapping folks]
>>
>> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
>>> with no IOVA allocation or dma_capable() check. A client with a DMA mask
>>> narrower than the provider's BAR bus address is handed an address it cannot
>>> reach, and silently truncates it.
>>>
>>> Return DMA_MAPPING_ERROR if the client can't support the address width
>>> requested.
>>>
>>> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> 
> I think the changes make sense to me. I have one minor nit below:
> 
>>> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
>>> +			dma_addr_t bus_addr;
>>> +
>>> +			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
>>> +							   dev, sg_phys(s),
>>> +							   s->length);
>>> +			if (bus_addr == DMA_MAPPING_ERROR) {
>>> +				ret = -EREMOTEIO;
>>> +				goto out_restore_sg;
>>> +			}
>>> +
> 
> I'd personally prefer if bus_addr was declared above the switch instead
> of inside the case. Really, I try to avoid declarations inside
> functions, to help reduce complexity, but this function has a lot of
> variables declared all over the place already so maybe others disagree
> with me on that. Still, not adding to the problem here may be worth it.

Yeah, I don't think the extra variable is needed - as long as we add the 
check after the sg_dma_mark_bus_address(), then it's fine if s->address 
== DMA_MAPPING_ERROR, since the error path will do nothing with a "bus 
address" other than overwrite it with DMA_MAPPING_ERROR anyway.

Thanks,
Robin.

