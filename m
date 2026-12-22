Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6EBA606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 00:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BJ7+yWKS
Received: by kanga.kvack.org (Postfix)
	id 799046B05B0; Mon, 21 Dec 2026 19:03:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 723FF6B05B1; Mon, 21 Dec 2026 19:03:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EAAD6B05B2; Mon, 21 Dec 2026 19:03:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2E0EB6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:03:17 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 842EAC0137
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:03:16 +0000 (UTC)
X-FDA: 85569669192.22.D3739BD
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9681780010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:03:14 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=BJ7+yWKS;
	spf=pass (imf30.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.222.171 as permitted sender) smtp.mailfrom=jgg@ziepe.ca;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797897794;
	b=oorZ9oz46Y5oUD03L51LQdwhXYizC76GkOZsGYqHsxvkfn8Do9I9zurcYUHfA2EWWouIEK
	/QORpOxWQyqwjd9Vt47C+Chl47MqEanOkCd3CgNM/jOwZe+S2lvw1Gf3bvdHFdbhQ/PI3H
	Y9TFIfZg5lRFDfqaGnJ8KOgYDutu5y4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797897794;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
	b=CD7GWmxXDhA3s2Zk+6PjsXZwh1j2uuQfRhjMfzKeRN6pEYxLsoxj5fWSc09m7SxpFpycpd
	r+jO87DEg8GhdqM1q2juvLnzZn4IdDvhaBY99Y5IC/HHMHL4q81UKHTXaUEBCsrI4Y/s4U
	ob84zyxqwOSMziM5HL5aHsHoz22Sd7M=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=BJ7+yWKS;
	spf=pass (imf30.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.222.171 as permitted sender) smtp.mailfrom=jgg@ziepe.ca;
	dmarc=none
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-954564905e3so16503485a.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797897794; x=1798502594; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
        b=BJ7+yWKSUGmcN0QM3XhkVzZOTeYlUe6RGrwPFqA7egGelRmfQn0/LmPuqGALkG6VCR
         NaL6B9ySu0niNOx91jZWEGOv5TcuKC8G/KyEYuPm0XYtvxkn+y/T3D/y36xUaV+AfhQ1
         +duCRLfjVD14AOaaPdLfKYOT9SZ7QleuuaUWslcvqa4muDvrv2jqQ4OxMpeOSQwrmOts
         hFzku3UTTkYN6yZ0skf905gik14wBQloJtx3TyCs4n3/ISUFTlKc+3tcrn83/HxkGuHj
         DJTSY7cGy2wCvhd9f4ptiIfU5P1p7rTom45sBI5BFejPotUOgmu2K23v6eaJEACAIpXY
         9gTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897794; x=1798502594;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
        b=iNxkKO/Tx5fbC03V0s/gMZwmHDPSzOoQUtOtW6AFX36PpGKBMketBd3GdIuIjjAKQQ
         LP1VBvW6VT3vQe75euglO5L6pZuSYD+AWin7s/NSsnfk/Ge7QWQX4JghOCIxWLGyMXRA
         n1g+F2HlAw9DlTdHERf5kM0M2OYnCEtx8wEMToXH5fGNSn0ZUtR8SvDVvXmAIo9pH2Im
         5vYrTq7hUEdJts7tss4yXbbUnVKkXfYOVK6MVlHJHpmqWyIbmmS49uypyxh4gBk4Mx3x
         r5OJP3MLxyqL1U6l3LniLfnQfhsHRSiQQ4CQln8O0Bpz2yoMQ/S4CCaq/FTgr28lQJg6
         FwLg==
X-Forwarded-Encrypted: i=1; AL+hErEmL5UjB4LxwANP1VlRgSuQq4B14o78lHlaUSBesLX/hJjMRItWYi3lU5S7niPcdqJdZzxQuqJimA==@kvack.org
X-Gm-Message-State: AB4q+uHLuavvJvHhbsCdDx1FC9ET527UigPqsSOHvFQtLQ+EDjSlQLFa
	M2aufDeFkX4FoRWBYHQxtTZTnQAI3fPrdY55c2qPcahS8rL/EvIcxWHTBVJ5sv4skyU=
X-Gm-Gg: AZFdTZfh4OPUtrNCJJTMSFdVLGZ78Wv1DWhet/He8duUd/nSIxgybGkIHa01GWA85SB
	vEn7nGyAaiE6MVTMvgBmXDmQz3vSqyKpXGsPwhFm8sNII9JX5qnpMkZqEoLGY4LeUilubputoe1
	J7LtekECAxtpNk9bNcoZDpy9N7feLa5XxqUTL92bZiRG87TYzBlYmGKSA+agcaE/7SEU1rwC9Ch
	JN8KdZYe/XAzp5DbcKFQz9bvjQW/mWdOYmM/ptNi+1lfXnUQRrK4fNpW868yL63WXVziB0O6F0S
	hc/1x/JjyoZ/942G5bExedWPXBDVgMag19dMlJloF6hzmVqLmbujqkoxjauHejoaLR2Tv+ZFZ96
	4WSfaB9Qkib9c+QtmZN/52H+Hb0pOPAIESEVMK9A0zw6AVHBdzVnuDbcTHba+E8vhljqs4xZJYG
	Wm5tu+aXl8bs1WOsqeN+PBVA+uZJaUDCXDOcMhHFNBGnyGPN3LstZObnm24vNG0WJi2VolUiNlJ
	d0jW7x7kyzhEfF+/fCB6xWVOF6TTk4/Jim+YXdOi0HEZuQ7C2Uc9tQK4EmhmuIEaQk2y1wbfmVP
	fFvxRv5T6+Uo7Mvt8NtDirjlEUAJ3EEs+bFrdHuAvK33extQUX6GtrlFEmF5oeYErAYtWJRYhzp
	0knD02NheC3t5HIaFc9vh4WVFDhPsjg1Ge+uCEkAtsUS6kHon98l3+w==
X-Received: by 2002:a05:620a:31a2:b0:949:68b6:db42 with SMTP id af79cd13be357-9562b3666d1mr34304385a.23.1797897793548;
        Mon, 21 Dec 2026 16:03:13 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm666795285a.25.2026.12.21.16.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:03:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfnLT-00000001i2e-3hyK;
	Mon, 21 Dec 2026 20:03:11 -0400
Date: Mon, 21 Dec 2026 20:03:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Summers, Stuart" <stuart.summers@intel.com>
Cc: "robin.murphy@arm.com" <robin.murphy@arm.com>,
	"helgaas@kernel.org" <helgaas@kernel.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"Roper, Matthew D" <matthew.d.roper@intel.com>,
	"Brost, Matthew" <matthew.brost@intel.com>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"leonro@nvidia.com" <leonro@nvidia.com>,
	"Tauro, Riana" <riana.tauro@intel.com>,
	"Yang, Fei" <fei.yang@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"m.szyprowski@samsung.com" <m.szyprowski@samsung.com>,
	"Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"lukas@wunner.de" <lukas@wunner.de>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"Vijay, Anoop C" <anoop.c.vijay@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"logang@deltatee.com" <logang@deltatee.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261222000311.GJ134039@ziepe.ca>
References: <20261217184021.GA2764435@bhelgaas>
 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
 <75074c08e81176873d183c39aab3a3b014ecca58.camel@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <75074c08e81176873d183c39aab3a3b014ecca58.camel@intel.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9681780010
X-Rspam-User:
X-Stat-Signature: arnznw7ucxpy6gqggushpj9r5hd3g5ky
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797897794-210329
X-HE-Meta: U2FsdGVkX18HZyR+VGtU2eI11ZLfWmIfEVQD1oLqVUqQeZukhFXdBI2SRZToqitiojWqmQrb/R7eBCCD5hmqahlkPAgj/yEM2YVH3wz5V9P7DjvO0Rcwg/W2kzUtR4+wBebcmOGqYxVeP1G3HAPW3ZhTSrpB4Ha05sLi0UVO2ftgCbn0LGcsWKD+waFON8TpR+Nv0EBwO8lfWStKdXyoSxj58UsgSHH0GG8kpB4ffETx0icZ7eu7b0Z19pk6he9qiy1FmUKIs8Bvhd7hg2kXv24hJwmjdOSY/VI3omM0QmjRZ46SY7AVlkZGlagfSJByF+ohv6ojmU08pGWLcHOXUTinLo3/R3YL4D/q7Gd+mA0Gm3XIkZrxDfAZCO9S/WWOVIJ6ekURsYwkYoBOR2VBBwLCypGKi7X18cwR856j7hR67XeSaVriEcjldcuZZCxJHp04kFq+VBukxxIEkySsBsDX3gSo63n9Uvn85zgMNnHScwc0aEQ48t55tms59fDtEMzRsLmoUw3zMoYArt916cQuapZsnki7WDFLFAkPuogvOq5DW875MqS3jQVcB581PQYN1OxoYr0mrzUj+abypo44ob9JlI40NMOCGlXJ8ZXomURfLdxJzP/aGuM9Wg4f+F/6jR1mLkYD+PF+BHBjQCUKTfc4cVWMl1esu1tLgTs7vvLY30t9lb+nuNXDh0J7YsUuchOAKTPlK7u491YBlcFmqZuxJO/K0Ho5xcNj/xyykFNcqQZZMAFKY6JkzRPhHPq/EjEaVbMLkR/KJdtIP8fGu9BA8D2FbN6YjGZwpidq8uZis5Ba++GJzRI7xHgCy/xhBbl5oPvz/OmPihEQzI8lPcirE0un59uO3TLT5GqZ3oLrUe/lR+K3c4KPDHd9lptY8+5ScFw7drPXjWTip0uMRvagFH6dzwBsSntzPzmLz67bjBosskUxAr3fEOasz8TxLJ0W1SW7gjlsCkp
 eTi7PjAc
 GxTYc+dUYVCTYqfU8MafpcVd3G2WXFNNrvUBxAu0A0aXr3lFNzZMimt52LaFeCGHDM8dLQYAxTg5O0H7scz8cteTzW1dtkonD4LKM9Worl6CVNhcjSsz+SNik+ZxaiIRtlB+TPADp78OxZV/q2AfAZYVqFuYDz2Od4rTuiDy0ebfaJswPllAFSBB6EXcQNSQJ4YWa40IUDvgYSfQGcr/bnHm0HCqzSTFqhJyZSKvQHWCfwnEi47HIQF+XAV7EYcWAQnwLm+zM/eGP9k+a9AoxxE/3SDNn8ksTtjRlQq81uHrOQs+aYZIgChH3qXAkdcIVScB9uPkTiA/M5Qw/Pob50SWPJXQHie9jPEygF77B0beSAxz/ELxvM4Zu3SO644p3Zzch0RwvXpBFN2TGTdAcwm/TEIso9gSuEwbTfzMpL/Qcw1rIp9xdjRbEegrX+foLnOYUsQ41xk/TwCX4sFtK/A99Q5iXLYaCA59fTZbH4tGsZuhTSqnYk8/Jb+DSlYuZPj2w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 06:11:48PM +0000, Summers, Stuart wrote:
> On Thu, 2026-12-17 at 20:33 +0000, Robin Murphy wrote:
> > On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
> > > [+cc other P2PDMA and DMA mapping folks]
> > 
> > Thanks Bjorn.
> > 
> > > On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> > > > PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address
> > > > directly,
> > > > with no IOVA allocation or dma_capable() check. A client with a
> > > > DMA mask
> > > > narrower than the provider's BAR bus address is handed an address
> > > > it cannot
> > > > reach, and silently truncates it.
> > > > 
> > > > Return DMA_MAPPING_ERROR if the client can't support the address
> > > > width
> > > > requested.
> > 
> > The general principle seems sound, however I'm not sure what the
> > current 
> > expectations are WRT whether devices with significant DMA limitations
> > are expected to be supported for P2P at all...
> 
> Yeah I think generally this should be true. Our device is a bit
> unorthodox in that we have half of the device that supports 52-bit PA
> and the other half that supports only 46-bit PA. We have deployments
> planned to take advantage of both of these and we want to make sure
> larger addresses aren't going to the 46-bit capable half.

It is sad that people are still making narrow width PCI devices, but I
also think erroring out in the P2P subsystem makes sense vs passing an
unusable dma_addr_t back.

Also agree that PCI spec compliant switches have to forward the full
address without limitation, and spec compliant devices have to support
a full 64 bit address decode on their BARs. So it is only the
initiator that needs to be checked.

Jason

