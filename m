Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B46D606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=fySoEOsn
Received: by kanga.kvack.org (Postfix)
	id 54AD76B061F; Thu, 17 Dec 2026 15:28:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 522926B0621; Thu, 17 Dec 2026 15:28:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 413F66B0622; Thu, 17 Dec 2026 15:28:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1F6916B061F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:28:24 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B159B40416
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:28:23 +0000 (UTC)
X-FDA: 85554612486.13.A3DD2F4
Received: from ale.deltatee.com (ale.deltatee.com [204.191.154.188])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2A8758000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:28:20 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=deltatee.com header.s=20200525 header.b=fySoEOsn;
	spf=pass (imf02.hostedemail.com: domain of logang@deltatee.com designates 204.191.154.188 as permitted sender) smtp.mailfrom=logang@deltatee.com;
	dmarc=pass (policy=quarantine) header.from=deltatee.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797539300;
	b=0OzsYlOj8jlflkxTtzjm6D1cWAEgLlrs0tJuDnL3yUKDLiBdhU0N6XNKANny6BfHlpEbBC
	/XQTxz0owXZNUA364pCHDKH1G7O7PgN+WGwqnkoa+BJnJ4r5Bate90UATG0RAjWLUA4wrp
	NO128UrlwI//iOQN5Ng72tzYqx8WmJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797539300;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7Cng5tSGJwXpUZcg0p8Pa+Je1gJfoIj+KPNhGGsZDgk=;
	b=JvdRZ7lKSxI4vYL7wsgZGc3XkIfcyKOnjgnoa1qUm+wspeYcQ5vSG6hXMgZHn8yUBxBN9+
	5BeNc7NmnxQcMy6Ay07p0XU8kK3kz6i85eiQRY37VtJuLNTMjygVBuNeR28wr66yMlfFWW
	CbJqDOd4lIumoSc/ers/nXSWwdxlfQ8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=deltatee.com header.s=20200525 header.b=fySoEOsn;
	spf=pass (imf02.hostedemail.com: domain of logang@deltatee.com designates 204.191.154.188 as permitted sender) smtp.mailfrom=logang@deltatee.com;
	dmarc=pass (policy=quarantine) header.from=deltatee.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
	MIME-Version:Date:Message-ID:content-disposition;
	bh=7Cng5tSGJwXpUZcg0p8Pa+Je1gJfoIj+KPNhGGsZDgk=; b=fySoEOsnx7pYUdVFHlBWHRVErq
	CXfXAazo8pK6OaSWoUk18IYUz1CCbumMWAcXdwmjTgUgqbMhgIT19rp4MdqL7YLsServMzq0tU+Lc
	66Hi0dUYLndtDL/suXXJChcm3UKRmZJgznp+jjs9KO78duo3i29hgZ1JcoqaEyzYM9YXTYykpmYbu
	7H9mxbCNxCcL5U4Vmr0cvZesmEI1rhwvX4MDz1s5t788s4ZhPVXKrQSAYi6KcLUqxrRK+11Fu8o/q
	earbxptZe2754i82hddvV2adxWNJaz7+v7UN1LO++tWvPUCLTt0Y6X7p6xLGfOlz1Y6dj1vrTt/24
	nFhnm6zw==;
Received: from [104.157.31.28] (helo=[192.168.1.251])
	by ale.deltatee.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <logang@deltatee.com>)
	id 1xeI5J-00000002pDd-0qwH;
	Thu, 17 Dec 2026 14:28:18 -0600
Message-ID: <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
Date: Thu, 17 Dec 2026 14:27:50 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bjorn Helgaas <helgaas@kernel.org>,
 Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Leon Romanovsky <leonro@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>
References: <20261217184021.GA2764435@bhelgaas>
From: Logan Gunthorpe <logang@deltatee.com>
Content-Language: en-CA
In-Reply-To: <20261217184021.GA2764435@bhelgaas>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 104.157.31.28
X-SA-Exim-Rcpt-To: helgaas@kernel.org, stuart.summers@intel.com, intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com, leonro@nvidia.com, jgg@ziepe.ca, lukas@wunner.de, m.szyprowski@samsung.com, robin.murphy@arm.com
X-SA-Exim-Mail-From: logang@deltatee.com
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
X-Rspam-User:
X-Rspamd-Queue-Id: 2A8758000C
X-Rspamd-Server: rspam03
X-Stat-Signature: 9ctpky75hjm77erou9xd4atnzydh9ufu
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797539300-669469
X-HE-Meta: U2FsdGVkX1+TzSA365rA2ntNDhLqKznghpERReeSlKpPxLYvP1Nsk+NV/P/i21QVUIAT50rdXT/8TR3DLhZIfBZ0Ap2zaNAIYkFGPRPPr2b8RVYl4WDyCgkaz0PYiRFOEdRsRJQzdzkP/rCJBw0Lge7pmrB06bgK6i8/Kob+lD9KDUvP6e7PAgkkkiCrXxhIycuuZFQCDj9LxlzcrW+ZZLpFTU8/cLZ4t8nL2LA01jsmj8XrC30zYH+vORJDI9dyPeCRu8fQZKxYFxHe2yKBgoJItYsvc0LHaEbtZcWS+t0W6Z8wDapNMPaY65m16kqc45sElJFKfRjHt7aiha6MXSRfGK37fuWT3UOMSoHuwwdzEY8AJ0JiJnMTlmFdQDYgCSv4/QxxEfOTqbWpctias1DIK9BF27NPrpYyGRrXQvruseUhX1jvg+2Os0J68Tv+Y1FnEJx/z13Rg2/L3kxFQq5AKmTO5+PmrMKCJ7U6/5svqNp5idaYqX6CkJT/AM2I+ZD60Rv8dcD6hnXROdXLu/xmnxcyVD0uDA0tYvyNA/bWCXGDDaNteHiV7G/ivTzyJ2Xsu2L6nn0I9D8T9t+VNbNIjaG4FAGuSn3dyQGp7M7RheaQDXJTc/6zUIXzzqUe3y4ymIzaP3XRVqUoluRAtRo3HRIYTa1YxAGUHyUBImLiEMOgf9bamdExwYLRKVrMod3ayM0KvJvPmuSFzSUEGSCiJk8bNQGxKvN4X7Ly88aD/r/lOOEwDhQARU3hoIXqJNq2EQofNnms1pIsZCWjtvHoBfy5pAJ/ufEyVqHo+DSzNPsIhRDgaOEq7NxUzQVxS29nXAwJBszUfW6Ek25aCzrgXfrCH8gwKwkkVMXY2oqzilv1wVdcSs2e0sw0aawIXQ/Ac5Q33gL5LbBRcwkb9b+iXmnlmFd9HwB+pg1XUqPRu92v/fwhrZS3wF2nxnwVXj8b0dOgJ2DKaBGDMwg
 CIOehXTq
 Ss56gWo8VaHJsFHUe8mdtsuiCbWBH4m8xjqRhVy+Wx1ctIPbod1+u9GELDts4Y7o0VUitCnHgpq30JhzgE/DRDpHDgeNEtPZwXzaT47yd46tnXPhIDu/dLRNRLVofUbyOqGxZDk9k8ylujn65g25PubJWdXqqZEYXbhBFQrMrZT45qc1ZaO9ubqWGLVbHQdqPCZYdCzxhi7BpJwThqZciXwM2P7h5fJqIFR8Vvf1gzxi3vqBqd1iuJtVXihspZl+tLKg2wKUNn+91zMMXQSFg5j8jKYE75BAk6osyYaAhWPfX4a+2ST/c2jRzmrVgir8YHL8TZFyZbGpPaywT6J7HZTyfk6E6yryZIoi7kPj/Cz89Xl+9PveEInVifx59MLwZp1YT1HytN8AksNagzkLtzNvT9i0nXSsYfnzGgZJjjoMI6XV+0uYLSCOmQl3EZFyeMP2hc28JlVkWlWDxns6H9Cbm2ZJWl3ousRop
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>



On 2026-12-17 12:40 p.m., Bjorn Helgaas wrote:
> [+cc other P2PDMA and DMA mapping folks]
> 
> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
>> with no IOVA allocation or dma_capable() check. A client with a DMA mask
>> narrower than the provider's BAR bus address is handed an address it cannot
>> reach, and silently truncates it.
>>
>> Return DMA_MAPPING_ERROR if the client can't support the address width
>> requested.
>>
>> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

I think the changes make sense to me. I have one minor nit below:

>> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
>> +			dma_addr_t bus_addr;
>> +
>> +			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
>> +							   dev, sg_phys(s),
>> +							   s->length);
>> +			if (bus_addr == DMA_MAPPING_ERROR) {
>> +				ret = -EREMOTEIO;
>> +				goto out_restore_sg;
>> +			}
>> +

I'd personally prefer if bus_addr was declared above the switch instead
of inside the case. Really, I try to avoid declarations inside
functions, to help reduce complexity, but this function has a lot of
variables declared all over the place already so maybe others disagree
with me on that. Still, not adding to the problem here may be worth it.

Thanks,

Logan

