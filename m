Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA9A5606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:04:04 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 3BD056B05B1; Thu,  3 Dec 2026 05:04:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3952A6B05B4; Thu,  3 Dec 2026 05:04:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D1B96B05B6; Thu,  3 Dec 2026 05:04:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 009E36B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:04:02 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CE909140622
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:04:01 +0000 (UTC)
X-FDA: 85502235882.10.37838C5
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf29.hostedemail.com (Postfix) with ESMTP id 20DAB12000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:03:59 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf29.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292240;
	b=PTz+54KY8CGvXIPY/MLJYUU9bQsslxDJmJ6mZcmBcT3yGMvCKcyE/GGHIj5Xb0+A+KktFM
	wGP8YOI9ZRnjeLPeff1SeFYl7TEPtpAQr7R3LPvft3hiGIa/sL/bAT6w6dLtJHNQmO2vuU
	o33bDXV0CHlXFs6To8aEBinOHvcBZG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292240;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Vt5TLHvcY4ZMsnHajRoN7zn1ydNwJYfWPtxO/A7QUJA=;
	b=tD44sBdwZrS5WGQCJjKDR/9Yjk9F/hYJMTXE6SEdGaqtpI3KBHY7MsJRKgL3fP0U/bMvq1
	12lDtjJZK4CsRN9/3azpYQul0lrYWzt/Nw3kUHtjPQYlIVxwLqffKbav/tnQFNrL7qnQd8
	SgPdZrODQRhSTXo8WNIoOqvk4Q6eBgY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf29.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7E72168BFE; Thu,  3 Dec 2026 11:03:55 +0100 (CET)
Date: Thu, 3 Dec 2026 11:03:55 +0100
From: Christoph Hellwig <hch@lst.de>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Naman Jain <namjain@linux.microsoft.com>, hch@lst.de, axboe@kernel.dk,
	akpm@linux-foundation.org, viro@zeniv.linux.org.uk,
	osalvador@suse.de, logang@deltatee.com, leon@kernel.org,
	kbusch@kernel.org, ssengar@linux.microsoft.com,
	linux-block@vger.kernel.org, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iov_iter: Allow DMA-compatible device pages in bvec
 extraction
Message-ID: <20261203100355.GA6235@lst.de>
References: <20261203084315.3776182-1-namjain@linux.microsoft.com> <9755d72b-d081-44a0-9de6-0f9deda1e339@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9755d72b-d081-44a0-9de6-0f9deda1e339@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Queue-Id: 20DAB12000E
X-Rspam-User:
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: aiunctxpeyh5okxhmb9dxitasxgsnkhn
X-HE-Tag: 1796292239-674812
X-HE-Meta: U2FsdGVkX19c6K1s0xvNqKIMOh8KLtiNdwAWoTaD4qzCt0D9LWUP9kDFq78oXbcPqq/FY8vBUdxQwxKhbtPczqRef6LbxGCpxNGeLPgnKoXUp6FkWH1Lnx509gb0fqlOtOGLf78TWr/iQLxdEqIlbQ/7HLVCeGLOWGfUV7aZrG6rr8tGfg8cRRewdmS6NT0wFUAoJDn/A+aN69MeM8mlJBj+UP5Xa7QaT4kXjqay+9MUgLaKES9Apz/XPVm6G2L98+/7CWROuGUeBTbPQbVgYnDXCU+5w8oSP6mPJG1CfzlnRV0HRfXCJJCtJqd8+uPTbNmpi6YA2jkAVWJLNF+ZSD/tIjGDuSalshQjffOLBGPyXTEliHgK6REG6i5CKQozUSTjCdz5uKymVMJdUTuLFxd2bBl6XUUXt7+Fc4BJL+sBgEMX7sZw6B4QB0cY+weyLnQ0Q0p7Vj+5Y3aRVH/4SMZEBdikAiUnv+Wy0sSPIhd/+95XolFzsxm5IdlTVuMUZEHbf4xIGKfG8706ooo5YbBtebTEBTryCxmv/yxp2gRaQrXFUjYgBHh2rTBwxNGS0r7VeF5DDI8BtM66GEE4jytMffRZFH1DsGZwg0Eg/IlB5NrX3gtj7AMi/RrGncY+xUQ5pOIqe0wFsVAVEhZkM6lm58RQTtC1w2p4JzUG3igg9R+XFD7NREaFrWjdDjb5eo3ycHX5TX9sCf0wWNewacYbIVLp6VeSlRd7DjYN5o8YwZfyKcYw3SEiMhImiVlUP7AFh026eW2nmvEjeF45k51MQDG/Bl9hbZdoiGBxoAPWcNouLjf7yXbH8TxknSchKepr2dMtRkvPOt5k6AoSUfClQGPQ3jd4njnCbQ+tzH7TJDxZC9hi6YC1JGb9cWAN2yE2BOh3GZIZyT+BIqhvE5Ibh610Y4I+0MqltXoy9IB1oA70JpuvuTuA+zgUmVwgRQk3fOdEZxy8GiReLrq
 90Qe87Az
 YnmMsrtZVtZwxUKy/hLKDllv0FblUUjM7swjBA5xrQFCXiyEn3iEPljiCEi7McGAdUuv6zk3eJattEzbVr3T9ZzecPtmOC6FhwW/jol/s1BcEHranLpvv292hO4y+fz5zA2CziycFT/jfVvt04JbOoWz4eHM26k91L5Yqc45MtVQ6ZizNz62o3ojuMiWe/YRIFq0/IIGy92uyrWEgl1R6TO73hg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:02:29AM +0100, David Hildenbrand (Arm) wrote:
> On 12/3/26 09:43, Naman Jain wrote:
> > Commit 38446014648c ("block: don't merge different kinds of P2P transfers
> > in a single bio") made bio_add_page() reject pages from different
> > dev_pagemaps. This was needed for PCI P2PDMA, but also rejected pages
> > with compatible DMA mapping requirements.
> > 
> > Commit 41c665aae2b5 ("block: relax pgmap check in bio_add_page for
> > compatible zone device pages") allows these pages in separate bvecs.
> > Commit 13920e4b7b784 ("block: add pgmap check to biovec_phys_mergeable")
> > prevents physically contiguous bvecs from different pgmaps from being
> > merged into one segment.
> > 
> > But iov_iter_extract_bvecs() still rejects pages from different pgmaps
> > without checking their DMA compatibility. Direct I/O uses this helper,
> > so a non-atomic request submitted as a single bio transfers only the
> > data before the pgmap boundary and returns fewer bytes than requested.
> > 
> > Fix this by moving zone_device_pages_compatible() from blk.h to
> > memremap.h and using it in iov_iter_extract_bvecs(). Rename the helper to
> > zone_device_pages_dma_compatible() to make its purpose clear.
> > 
> > Fixes: 38446014648c ("block: don't merge different kinds of P2P transfers in a single bio")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
> > ---
> 
> [...]
> 
> >  static inline bool folio_is_device_coherent(const struct folio *folio)
> >  {
> >  	return folio_is_zone_device(folio) &&
> > diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> > index 56c59a2b589d3..32b57f5747782 100644
> > --- a/lib/iov_iter.c
> > +++ b/lib/iov_iter.c
> > @@ -4,6 +4,7 @@
> >  #include <linux/fault-inject-usercopy.h>
> >  #include <linux/uio.h>
> >  #include <linux/pagemap.h>
> > +#include <linux/memremap.h>
> >  #include <linux/highmem.h>
> >  #include <linux/slab.h>
> >  #include <linux/vmalloc.h>
> > @@ -1968,7 +1969,7 @@ ssize_t iov_iter_extract_bvecs(struct iov_iter *iter, struct bio_vec *bv,
> >  		unsigned int nr_to_add;
> >  
> >  		if (*nr_vecs > 0 &&
> > -		    !zone_device_pages_have_same_pgmap(bv[*nr_vecs - 1].bv_page,
> > +		    !zone_device_pages_dma_compatible(bv[*nr_vecs - 1].bv_page,
> >  				pages[i]))
> 
> Nit: ^ I'd just fit that into a single line to de-uglify.

No, avoid ureadably long lines.  This is excactly as it should be.


