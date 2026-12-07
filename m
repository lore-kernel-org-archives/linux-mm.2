Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8620606A69D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=bfUo93jT
Received: by kanga.kvack.org (Postfix)
	id 145226B05D7; Mon,  7 Dec 2026 11:13:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CF5B6B05FD; Mon,  7 Dec 2026 11:13:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB1F36B05FE; Mon,  7 Dec 2026 11:13:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C95AC6B05D7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:13:36 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5C960120A37
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:13:36 +0000 (UTC)
X-FDA: 85517682432.23.559629F
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6DF504001C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:13:34 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=bfUo93jT;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.160.175 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796660014;
	b=F86vxf4awb3zUf5dNj8cOY7ujJ1zugRDM08FsN3zhqLi8DLruZDEhkdoYn4w+g5d5I3KBq
	wl0Pc8Q8hL1j5Ex3HJtIeDD80Wfu4vusEjd4tev5WU5u2kVRF2XbRdfvVbwq6VPJLztT6g
	vPSZ8Xnvq7QU/ALVYmfmRbn+ViuDIlU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796660014;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
	b=EYR5tEUEjTsU/jfV/DjoCReZX0XdzDDYMTvbvRkr61iVmBumpyWUfZnEBEm7s9IYB/jJMG
	B5jTwFRgnp1GgiphYmtZLGs+++Ko/E2JgEA9TjC5aMG3d7v9RnFjwAJ8LaRZtFjvXTT1yi
	CmZ6WVvn+9G6pVR+2u2qAdEPAdv62ww=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=bfUo93jT;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.160.175 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55db674106fso32647561cf.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 08:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660013; x=1797264813; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=bfUo93jT7jWS7ME7QB3crZEB7I/6clSvtq5G0+OJlEqq1P4FSdBb2rbGDqkfNTip1m
         f9mqhBxNPmQfj/QN1B9akgP+SsH7alzxTp5sCr9Tvp7imZcRvY+k9eJyhz8q/RGlap7q
         S4+VI+JTtBNSsUe6qqjFOAn+Lpuoc0Hjyr5ZgGrGCQ0SE5BwYona8VjmIIgLunNnvi16
         GTjxg1FTGoX/ZxnW9UD6iixJZLq1UdwF8L/2DY08Tq4q7Ux8UNVDeCZZ8oPoUlGZCLlQ
         LpuoKEJTdFvs4xMB49aQ6q1F/BDR+r0/lJcVufcpRN/LIib56Zb0AOgvPo9WZArb6skS
         vtLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660013; x=1797264813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=2liDVfAYpZuJ76LNjiALn+Lk2j9BE7xUG8oVP3I84svpZ0bWjkzrfZTdFyP2aQlWDJ
         0bYIvlwobbxEQIBUMeIV+4FzbT53q7MSX2U6GCXAtosvxJZjNZ72LO3F30nHPt+91peV
         Ykth4e9ImkUgaZQtS8MHBzECEgGm1gb0oZK25xFFwBeD6hfpIUl/GTpjTqYLsTycjwV/
         P9Isb0J1fzquqBZLH4Hy8GJkmGuLfwsEo2lh7BZpLGElBPf64tpSpT3y1B24FbNHxC17
         QGz3nTSkzIBPjKOX8dJMdmfUrNyT+jCaavnT/eJIxKCUSGbz/9YfymF/bWMtPHm/Tiw5
         TdNA==
X-Forwarded-Encrypted: i=1; AL+hErFqDIl/yr5JsBOFwfHspF1XDpZNdlt8sHbI7p7VQdioL1NTDY68rpR87hjtqi5TITSrA5BjVfR/WA==@kvack.org
X-Gm-Message-State: APuU4Z8eXSLRwulaixRG5BCs2labwV+BaqYMXt85mxtNbFPECIxraGcr
	CG6wSA1oHGMS6KA/WAjRG9eNJZHyXIRdV/Ks+Y9g7z1A4QIYZZOfyixPVawpJYfMPPk=
X-Gm-Gg: AZFdTZf28v81+XcsLDgf5DNeGYoGj7nG01qF02pX73d0/0WiPHWjl2omuq7itG77czn
	HERKMmR6nnG8lMH5GyWYWdVnePkK76PyvvXYR943ygykMGh6IqRmibq3eygbif1fQs0UewpxWWB
	bbjjqwlznO+RuQ+8VUzYutiESj01w4mYuFdEQcUNW1XXxfSyF+taojTLxvSOjhSgNTE0aflNEM5
	AtGD9K9twnFuvxz1HK1zhgAaBu6DJ3e5hvkDyH7ZsTVVrhSdoiQwNqfRAthHFRD7dJ4yZF/xNe6
	Oa6jcbkuSQVfcJYzx4Fo7+yK+OYzS14rf3mDuA0w+a0Ffwwbpm0MQatR0WriBUPHXYO23OhU+dx
	fDbQS0rCeK5gxZ0+4c9smpYBUYbu1yzmFz+oUfPCISdwvNNGLkIT7K1KxQXI1j7eJkOKvA3C/F0
	v9R7UP/B2zculXRNvMwqHVDaY51fw6p29Jx73+YrY1m4RDaRRP/HrP5BGuPJDyI4ye2M54t+NSO
	y+T27UFLyhxyKqIOj48xTBBhRUr3MytawrnXN+Q6DIktd8NqiAyOrqxsdPDBQFRMc/fS1a6BsV4
	LmmK1gSqyRE7VRpQodoHFUc=
X-Received: by 2002:ac8:5cc8:0:b0:535:22e8:2fd3 with SMTP id d75a77b69052e-55e282568a1mr199551851cf.10.1796660013195;
        Mon, 07 Dec 2026 08:13:33 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057e490sm95177576d6.20.2026.12.07.08.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:13:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabLH-00000000Lt8-3iuL;
	Mon, 07 Dec 2026 12:13:31 -0400
Date: Mon, 7 Dec 2026 12:13:31 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261207161331.GO1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
 <20261207133015.GL1074888@ziepe.ca>
 <yq5a7bhlt750.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5a7bhlt750.fsf@kernel.org>
X-Stat-Signature: kdh1r7ipe4oxaxjh433bm6sq8qcrmibc
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6DF504001C
X-HE-Tag: 1796660014-852889
X-HE-Meta: U2FsdGVkX18guFqyTDl7oirFunvHyfZ6SCNd/vsbjF1rbR26aqS7QnnxUn9lI5qTuz8OKKLExCXia1WPCUr3pY7ol9h0syk6fK/s3xJkL/91Mxb/qAZGBlKW37Xj0xFDwxOYyygs0oi0dsqNsf3GZGm5ZheWpCtfV2160ALDjpagrP/CC5KRncYtAih6mXOwBtvPtI7qlVRQCxb76jR6B5ilhhTL7hRC/gm5lx3qLg88+sq/RRxqu+FsyOFS6T/UN6y4DME4I9e/uGw/+nb1+nwgWoLSSuweSdWtgnea60FzTUZOiH7Gf+qY6P48p4IMrPt0PFmgNrdBBitdVhrQDzWeWYV9nCxvHMnygWD0UJh4avPpnJqgb8VPLbApUjo/TBWe3Y5M3XIMWAGNqNoVP1xuV7Eaz6cEPMBmU91xx3/0gQAcKrv+Aq1AzHp7HopRoxIeAbmK4oQDJlEd5Ojp26ouOPBQZP5UMgJzN1NaykndVsHbAZOH71wCFqDv6bBlflGoLXM7/sQk/QeOYzFzrbkSGo1TdkBe9qhxmvo82xrwUqsiI9KZ1grbFPvjGNh6rmzmy5ZwMyyKuD4cr+hEczwPVy7/cnPdnPG6L84sdomU8MqDSesxkGEIR9ogkafsVD6kkxFcu0JyfzTD8DfBPU63sypUMmZK7LMw/GJbDmaoe28IYMbtDtL+YZXajIF75SDKAze5Dthl714rEghIMwVBAtkcopmcAL0xas9uZOPWw+GwePL/Xcpg57Szn9Jz/ncl+mT26CRXCMjx36kcOefpn78FIiBEc9+QmNo70uEHSP3b++nyyIsWj+v5VN4X6l6/JK1rF5HDYTSkTSvIKhAoxPHTLNGUDO7P8nvvzwceyiBd7eSRyD2PAQE9i+SEYl6+zDVcZzjMtKH/Dr6JrZ/eipOhlcEEWYaXBpI4w0qGnEbgqpyclH41uNjW95sXnYtzZsFxNkURk/NiMGc
 b0B5IdyC
 ulJiIFCt1WIgzXzLJ8orWcW5TRpkZ/yRKfwazRcWR+PBd/A5ibKKNS77Ukv2tAJylFBR75YKP6+L62/E3vYqFX6oPORKPLMYIkXHMoPfpEQewEwh/FFlektmb9tbBqeTz7s3RAC22JravQm8+YLaY5m3WLjIB2yDa9ZMXkKANdYxa6XCEdjtS6vi6Vq4jln9wTgdeMVLN2jaosu5+PkKmSIKmvcCPlZx9UbHd8sP0HY+6w4CMjoPm9lUEhs0HZBgzuroPLeAB9XMppFkyX83Ne4mm35GyOGbhHKiGdIxwTbYOgcMlEr+FOHttyt1gUOVL/r16qq3tPMTGr6GFlg29GBFrtEXCz0pp+4BrrK3exCeqHkS2h1FSGAnZmrdN38kpqS2JBkBEct3jKfBzRFQoEhN4MHs4A2IsJybwQMdUo5LRiiTDibVsGrfEnwDNCc1Tmv1Mz3d+6x3IToz7lXJ6q+IIGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:28:19PM +0530, Aneesh Kumar K.V wrote:

> If we replace the buddy fallback with alloc_cc_shared(), the shared
> free path would conceptually become:
> 
> 	cma = find_cma_area_for_page(dev, page);
> 	if (cma) {
> 		if (cc_shared_round_size(size, &size))
> 			return;
> 
> 		if (cc_make_private(page_address(page), size))
> 			return;
> 
> 		cma_release(cma, page, size >> PAGE_SHIFT);
> 	} else {
> 		free_cc_shared(page_address(page));
> 	}
> 
> Here, find_cma_area_for_page() determines whether the memory was
> allocated from a CMA area, allowing us to compute the correct size for
> cc_make_private() before calling cma_release().

It should be cma_release_shared() and it should have the same API and
do the find_cma_area_for_page() internally so you keep the same flow.

Again the overall point was to move the manipulation of the
shared/private into the allocator functions.

Hacking shared/privates into the DMA API is only because we didn't
make proper entry points for CMA.

Jason

