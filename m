Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A9D7606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 21:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE6xLVXr
Received: by kanga.kvack.org (Postfix)
	id 06C946B0626; Fri, 18 Dec 2026 16:06:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F381E6B0627; Fri, 18 Dec 2026 16:06:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFF496B0629; Fri, 18 Dec 2026 16:06:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B8FDD6B0626
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:06:24 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BFC7BA8783
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:06:22 +0000 (UTC)
X-FDA: 85558337004.01.A5F968A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 080E28000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:06:20 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QE6xLVXr;
	spf=pass (imf30.hostedemail.com: domain of leon@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=leon@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797627981;
	b=ErVPs60oGO4OpvEKaCWqs9xZCVQlglT7Tqy+6NUIJUPZc7qHZhZC8G2+ySik3p+sGjviPt
	yYT+cHwBOaRETxXgsOuHGIE6H+xnRzXTtAlMFHwpsYvCv57/0qcRzfL+Dyc0uz8Mc+FW3c
	atoP9g9DeDUtI+REbf2hAPe7o/HesJ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797627981;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i7gfTvL+hJM/zhb/isejFvmyon8CQvFu8S0m3YRv5nA=;
	b=mIrGnKHOZqkE3V8TS7elU2gdawuxhtXKdOL8rEyJkSGFYdjUnUahbOkRth1pYL1futyXta
	E71oe/oyh/v28919gnf6U1nOaD5/IEZaJJJc8STHVt3TEm6E68T8BrDZcfj1dtDEu/ybb3
	q5Q2paffmn7nHs22FhQMqP3XCw9D0Hw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QE6xLVXr;
	spf=pass (imf30.hostedemail.com: domain of leon@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=leon@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C34A4082C;
	Fri, 18 Dec 2026 21:06:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25DDA1F000DA;
	Fri, 18 Dec 2026 21:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627980;
	bh=i7gfTvL+hJM/zhb/isejFvmyon8CQvFu8S0m3YRv5nA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QE6xLVXrweUyGg4L54O/ZDI2K4yTrrPmbISxebtVTRT292APCIlD+7rW7mdwO27rB
	 9mm+3Ff+F3VCekVyIj9ctkAUn/TZpP8drZ9gsCewhcwOCC8QT8988XZQbTznIhmNRu
	 5plUARUO5VQoDEaB2kOjH1yQbRZ/Ejzr+wE+EPvKio45l6yAQTFQfv95vIO59NRrrd
	 j/FlBAm0NTaJMvCHo4iVrZQNCeRqsnAXcvO2XLnBAoIOEKnI8BDfEtucomi2uHCADG
	 k2xZicFcOOP7PEpQluNJ6hbjxl6ImM2QqJamMsfaNqWWOlQty8ufzTgt5OCd6yVxQ6
	 2pKZUtw5t8rFA==
Date: Fri, 18 Dec 2026 23:06:16 +0200
From: Leon Romanovsky <leon@kernel.org>
To: "Summers, Stuart" <stuart.summers@intel.com>
Cc: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"Yang, Fei" <fei.yang@intel.com>,
	"Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"Roper, Matthew D" <matthew.d.roper@intel.com>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"Tauro, Riana" <riana.tauro@intel.com>,
	"Vijay, Anoop C" <anoop.c.vijay@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"Brost, Matthew" <matthew.brost@intel.com>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261218210616.GK32164@unreal>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-8-stuart.summers@intel.com>
 <20261218070437.GF32164@unreal>
 <e48544e397b5cf891cc54b044e46d3cfea68a9b4.camel@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e48544e397b5cf891cc54b044e46d3cfea68a9b4.camel@intel.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 080E28000E
X-Rspam-User:
X-Stat-Signature: u5tkd739r33qyszeyw3dzth4646aebeu
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797627980-556850
X-HE-Meta: U2FsdGVkX19FOi0d7IBz4ZAJr8Gefn5AQsYJpXaLfknLXn5qUfzRf+Bby8CC5bNXhgjSo1VOuCRHgGfLwmyVkuUiyVoLdx5x/hy7Z2a2gVPIQxY4NiAABn4hdWBhejR8klr0nGrqfERazTDXKzDknWLzFeiDpf+Tl46cDRp7AwKoMldfsW0nefW2ZiqMPWP+TDJ0xvRAqtm9nKWWm65hp8XP6ndD2b8zdJTEs5FG7RBqJrW3CFXrKBCt7bgPSa+p/X8cKWT/ptJrYykSk8WhH+95s3c08/4F0UZCXNs7XU4aiJpbBNLUOq5W8OTqKSFfwrUAuINLRgJTFBC4F7dkAIfWyA6nCKLu8AlR75joQ/Ov7deVYTMsWuid1Lg3HjMa7mvc3G8hPnqtPxREmHedl4lWIBMmEq6c/x2+eVNtcU1dW9p0ESldfkMXUqXnG1LkNkh6bh+bO56mLGUe0yoLTuD8VPTkAHJS7JRi/OTap0tgpUh9rZ4C1ouz5bk6IxUjcy4nzvghTIq3BuTyUTZUEZepdsXX5ZOySoa3BfTR7b4yV6zeNXYpNOq/n541uCGozpC3Q+kM1MctZSSM+a39Y7xZdH3JsAuOPc4CJlHdNgT0GDhlkLzo+2aK310CDkcnlojXHK3ZB51CTIU+wACSZq/+cJQzy5wwwjAfKLqYyyU5aTK9miDs9x/ZGbU2q7PthaX/C93ECCPJtbqWXGdQi7FbUMAvCwHipU7QCRdf4zhjlCxckrjxSyQvnFWJgRcsyHx6ideP+Z7TdY9FB8KCzvYv/3lDluSAsQ/AyNIKqzmQnqbbW+WCwB8FNfI2uke7BFpGjIgimynoij6REPIt8hH4KHQ0gUmT7B1LSutt9sAuKVycSASiAL+SgAZrF1DEV9pLZRcFM0XF4sbjrYSlnr6ILKjs7UupwuS/sMIU0SNkByEiGzRxOrgqeIQCIRb2evrcEYUODd+9TzPmwiP
 ab22LahQ
 Euzr/PA1j08COTCefrE+WEkSLlfwqaA7C9h1E7wInYT2zljVWm6d9puegz0DHVNkDEAtXMuqk+h49srq5zSjGVojdXvf3hZ82AsIsG19UaV6f58H7TB0/QzeRI4cdDPy0arHp0pVZnRKdREElm7ghVjBMqi12AsDfU1TBmZOc1q2GpXxzM+T+gRQwrmpcZWsWaImdLWR8ZYF5wQmxelf0g4Ib8qOIT9oOKgEzO5gafttG0jHAYQAMxWr4h14wqXBsO2HlSRPUxwlZndkGDJhXuXUIABQ5y2r4pFjx3u3IqGgc2K258ZmNVa57XCUCQke1ANpXMgIX9tR/4CDZR4G4xAieWYGXbJoonHN22JMR6gbW6R0nGNnmUTnV16/ZRYvGMNWA2pnISP5Ts2pYWhB3rCrzTj+oKCNXwxwbvqiWqWf3l96BHNbdlQGC22/JuPmez7/9sKKNr8J6pT4vFh5pDHVVGyzthh/PLqBlE0YK2IXiTLkVhr5D9HSww7zT0yg+YsD3AP8sr6DiEkIBkFnrhPTLgeNEr/dm/z2+1vLzncVuu1Z2fBCpUfm6sGrmhPlzfJnV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 06:31:25PM +0000, Summers, Stuart wrote:
> On Fri, 2026-12-18 at 09:04 +0200, Leon Romanovsky wrote:
> > On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> > > PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address
> > > directly,
> > > with no IOVA allocation or dma_capable() check. A client with a DMA
> > > mask
> > > narrower than the provider's BAR bus address is handed an address
> > > it cannot
> > > reach, and silently truncates it.
> > > 
> > > Return DMA_MAPPING_ERROR if the client can't support the address
> > > width
> > > requested.
> > > 
> > > Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> > > ---
> > >  block/blk-mq-dma.c                | 16 +++++++++++-----
> > >  drivers/dma-buf/dma-buf-mapping.c |  9 +++++++--
> > >  drivers/iommu/dma-iommu.c         | 16 +++++++++++++---
> > >  include/linux/pci-p2pdma.h        | 19 +++++++++++++++++--
> > >  kernel/dma/direct.c               |  6 +++++-
> > >  mm/hmm.c                          |  6 +++++-
> > >  6 files changed, 58 insertions(+), 14 deletions(-)
> > 
> > <...>
> > 
> > > index 873de20a2247..942674d9c058 100644
> > > --- a/include/linux/pci-p2pdma.h
> > > +++ b/include/linux/pci-p2pdma.h
> > > @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state
> > > *state, struct device *dev,
> > >   * pci_p2pdma_bus_addr_map - Translate a physical address to a bus
> > > address
> > >   *                          for a PCI_P2PDMA_MAP_BUS_ADDR
> > > transfer.
> > >   * @provider:  P2P provider structure
> > > + * @dev:       client device performing the DMA
> > >   * @paddr:     physical address to map
> > > + * @size:      length of the range
> > >   *
> > >   * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
> > > + *
> > > + * Such a transfer bypasses IOVA allocation and DMA address
> > > translation, so
> > > + * nothing else ensures that the provider's bus address fits
> > > within the
> > > + * client's DMA mask.
> > > + *
> > > + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot
> > > reach it.
> > >   */
> > >  static inline dma_addr_t
> > > -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider,
> > > phys_addr_t paddr)
> > > +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct
> > > device *dev,
> > > +                       phys_addr_t paddr, size_t size)
> > >  {
> > > -       return paddr + provider->bus_offset;
> > > +       dma_addr_t addr = paddr + provider->bus_offset;
> > > +
> > > +       if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> > > +                                          dev->bus_dma_limit))
> > > +               return DMA_MAPPING_ERROR;
> > 
> > Like everyone else, I agree with the idea. However, I have a feeling
> > that
> > this check is in the wrong place. It would be nicer to ensure that
> > the supplied
> > paddr is valid/reachable from the start.
> > 
> > This is especially problematic because pci_p2pdma_bus_addr_map() is
> > usually
> > called in a loop and may fail on the final iterations, leaving no
> > opportunity
> > to fall back to the CPU path.
> 
> Yeah I did originally have this in the caller layer, but the code is a
> little heavier (more subsystems impacted) and I was trying to keep this
> concise so we at least had a concensus on the problem statement here.
> 
> If you'd rather I expand that back to the caller, I can do that in the
> next rev.

Maybe we can refactor that part of the caller into a generic DMA helper.
Your device is the first to expose a limitation on P2P bus addresses, so
I hope we won't need to use this helper too often.

Thanks

> 
> Thanks,
> Stuart
> 
> > 
> > Thanks
> > 
> > > +
> > > +       return addr;
> > >  }
> > 
> > Thanks
> 

