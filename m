Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E500B606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 09:35:33 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 0050E6B00EF; Fri, 18 Dec 2026 04:35:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF8976B05BC; Fri, 18 Dec 2026 04:35:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0E586B05BD; Fri, 18 Dec 2026 04:35:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C14F16B00EF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:35:32 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 45A9D8068B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:35:32 +0000 (UTC)
X-FDA: 85556596104.06.28792C7
Received: from psionic.psi5.com (psionic.psi5.com [185.187.169.70])
	by imf12.hostedemail.com (Postfix) with ESMTP id E8BF54000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:35:29 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of Simon.Richter@hogyros.de designates 185.187.169.70 as permitted sender) smtp.mailfrom=Simon.Richter@hogyros.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797586530;
	b=oQcAV3qck5RL4r1DrtHjOyC5GS3ePPV6HEWqs3WF2hkrNb2oLWtz3GTZg/2Xh9/BQ4bXSl
	HieTByDwOZlzvMXLllfsizvI6h8IX9++VN1/JiyJeAO7maCYK9sCg3idhbg2QmKEf1AgZj
	gKKZw6QMVYLrk8BHGF/Q66kKM2pPdEU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797586530;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8Ny/CRyxr7hO9GC8pAwfhriwLcWiR2AFVvan8E1CNkI=;
	b=PL3Mz9bgkk/oZ7YtFfdlSInsg5qsxMSMVB45r4PYpmhbN/pmKJDp2Vmp+DcuSDi5k936v6
	Y1c6wfW9cowG9gy+hmsdrXRCGwyJPzha5+N1ZkkbeXPVu1q9O08+55s1/Gz7dAsWdcTaB1
	Oxw+3sa7xsPHMPs1QDzRu4FQdNgrlHI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of Simon.Richter@hogyros.de designates 185.187.169.70 as permitted sender) smtp.mailfrom=Simon.Richter@hogyros.de
Received: from [10.70.30.207] (222-230-65-153.east.xps.vectant.ne.jp [222.230.65.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by psionic.psi5.com (Postfix) with ESMTPSA id CD14F3F123;
	Fri, 18 Dec 2026 10:35:23 +0100 (CET)
Message-ID: <5f9b0e20-7e36-4b85-971c-14fd7cc41bb1@hogyros.de>
Date: Fri, 18 Dec 2026 18:35:19 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
To: Stuart Summers <stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-8-stuart.summers@intel.com>
Content-Language: en-US
From: Simon Richter <Simon.Richter@hogyros.de>
Cc: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 linux-pci@vger.kernel.org, iommu@lists.linux.dev,
 linux-block@vger.kernel.org, linux-mm@kvack.org,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com,
 Matt Roper <matthew.d.roper@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
In-Reply-To: <20261216215837.89235-8-stuart.summers@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: o8iqe3yokmk74xfnknk5615xy84ucfjs
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: E8BF54000A
X-HE-Tag: 1797586529-507702
X-HE-Meta: U2FsdGVkX1+WnIryeihB5WFtYJLeSSSDg1mubO2ZgaSEcQUU8TESeLe76rbojDfx9Ym8VIX2FpkPLdK4efB6jvXDGPRsd7r2GKUykM7TyhWwlobc0MkQJ1N5f4H379sIcw+X0y1uHCBDZOV0BAioeaGXE8sCBKlh1cEgvLU/ArgtlefvDDLJ7ch2h/4mfgI1QiPZyvDjW5Sy4OhqFER71q5gIrgcGn5wFfiIfxax5ERumPbym0G/Lk6cPgMakFP19KXtC9Welw4h1hdOJyyCzuMYMJo3KruHTfV/tnHAdlL/tncviZtNqMkFrl6Wuu82Qk3IPqM6d5TeHbta0+3lmxxLqHCGqUw25H/pKkBqOUvrKBRIOcKWdNFpCy8/Q6llnYhAzLhRmQNrJklHNFIhcb2Q01Uz+zx9szcgs0lA60VxpsusdxQDFQ6qE8bo5UD7ZJwnWl3x2uA89F//3MOyi4W5Vbigsn7x9ZwqUQ3rnIQrJ2t5lXoPsEmBPYFDsxgqXOKD03wUqOtEn/BUjzZjw2WL/xFuKQYQy49l+o5gp3R2ApdFBcYfD2chrWjJifpGzP0TJp9d4KHddhioCrlhgRut+x3HnEiMaRBNpEQVI6CtMkTIV7R3NrtSfNe9kp0US/5oPxm2f6qxoFEWyZzuBhW7g4ElahU7PJ1eGJaQyt4t6K51bgMElgy5AYczjLF5yMaPFBhmHvcgnEzgngFe7++GRNex5Ut88GVGdw4Y/Z4DAKhSIvGI/bcmzKJQtJp4V40gxM59xpV8RshwHU6/Evi6qYkazXoztFuVBZj4ysJ8hqNz1FFCachYwB+mZJZeb/XwjiubK54afg56e4nV1ZD+9Rj2C2H23PTJ6JuWUe7EJ6TnWXmdsBIRMKk4Knvs6gWMikJjzcg45q5eeQGJI/haFUi84ZBpBfb9xas6DV2txeWbmT3082ROInOVKT9Ibja3sQMjccgKYRVEm5g
 hmv3wvnt
 NBfHmVey2uYJmE3YeG9t/kzEEHdCZfyYezoifnGebzJlxfUoCO8vGi85LI46Kb2VWaK8nq20FshR5co0bMXsPGRDY17bRr8/NC+Qj51D3gj56hp4uHZ84FMgU37whAsikfublQh19Q3UJI8h3hCpcByZp0cEIjUMIPEeKXIO3h4efQ2DutWnV7TTCVBM0X7Ld3LfRao55bVynoV4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 6:58 AM, Stuart Summers wrote:

> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> with no IOVA allocation or dma_capable() check. A client with a DMA mask
> narrower than the provider's BAR bus address is handed an address it cannot
> reach, and silently truncates it.

So, I have a weird example that is largely hypothetical (and definitely 
not a blocker) because I don't really have a 32 bit P2PDMA client in the 
same domain, but maybe still worth looking at in this context:

My machine has an address translation for CPU->PCIe like

     /
       #address-cells    2
       #size-cells       2
     /pciex@620c3c0000000/
       #address-cells    3
       #size-cells       2
       ranges            02000000 00000000 80000000
                         000620c0 00000000
                         00000000 7fff0000
     /pciex@620c3c0000000/pci@0/
       #address-cells    3
       #size-cells       2
       ranges            02000000 00000000 00000000
                         02000000 00000000 00000000
                         f0000000 00000000
     ...
     /pciex@620c3c0000000/pci@0/pci@0/pci@1/vga@0/
       reg               00030000 00000000 00000000
                         00000000 00000000

The "ranges" property is a list of (child-addr parent-addr size) tuples, 
and PCI uses an extra 32 bits to encode the BAR type and device address, 
that should explain the format.

So if I interpret this correctly, that PCIe root complex decodes the 
range from 0x620c000000000 to 0x620c07fff0000, and generates 32-bit 
(3DW) addresses on the PCI side, from 0x80000000 to 0xffff0000. The 
"pci@0" device below that then provides a 15 Exabyte identity mapping, 
and so do the other PCI bridges below, which I've omitted.

The "reg" property on the actual device appears to be somewhat garbage, 
it has the correct bus number (3), but no address or size. Presumably, 
the firmware leaves it uninitialized, and after Linux takes over, the 
device tree is not updated.

BAR0 on the VGA card is 04 00 00 80 00 00 00 00 (0x80000004), so a 
non-prefetchable 64-bit BAR at 0x80000000. My expectation would be that 
a card that supports 32-bit addressing only would be able to address 
this BAR, provided it is inside the same PCI domain.

BAR2 on the VGA card is 0c 00 00 00 04 20 06 00 (0x6200400000000c), 
which is a CPU physical address, so apparently there is also an identity 
mapping inside the root complex that is created after Linux boots.

lspci shows the expected CPU visible addresses:
         Memory at 620c000000000 (64-bit, non-prefetchable) [size=16M]
         Memory at 6200400000000 (64-bit, prefetchable) [size=16G]

> -	return paddr + provider->bus_offset;
> +	dma_addr_t addr = paddr + provider->bus_offset;
> +
> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> +					   dev->bus_dma_limit))
> +		return DMA_MAPPING_ERROR;
So in my case, "paddr + provider->bus_offset" would need to evaluate to 
0x80000000 for BAR0, and 6200400000000 for BAR2 for this test to work 
correctly, and accept BAR0 and reject BAR2.

Presumably, paddr is a CPU-side DMA address, which would be 
620c000000000 for BAR0, so provider->bus_offset would have to be 
0xfff9df4000000000. This accidentally works for BAR2, because the result 
is 0xffffff4400000000, which does not fit into 32 bits, but it still 
gives me an uneasy feeling.

Am I reading any of this wrong, or is there a horrible deep rabbithole here?

    Simon

