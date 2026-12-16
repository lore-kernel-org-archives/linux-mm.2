Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51473606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 19:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PcPiIvtp
Received: by kanga.kvack.org (Postfix)
	id DF6246B05DE; Wed, 16 Dec 2026 14:48:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA6936B05DF; Wed, 16 Dec 2026 14:48:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C95A66B05E0; Wed, 16 Dec 2026 14:48:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5F34C6B05DE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:48:26 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C1EAE80B55
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:48:25 +0000 (UTC)
X-FDA: 85550882970.07.5DA26B8
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf21.hostedemail.com (Postfix) with ESMTP id E8B041C0017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:48:23 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PcPiIvtp;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of smostafa@google.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=smostafa@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797450504;
	b=ulvonMpdE4C/QgPq+5Fyzl+XC/PKw36ezYaO7S+WRCb0kAx/lmWZkfPPefmFQknTg9+k5z
	sMPgg2Xsq8j0f5BV9ejNU5699cgV16dVJ/cPOlvvaawkxnEcFwBbJo5c6VSWmHbXj0Zv6u
	YanHk2gFBk4VF9x3uD6BTAWRex6FQIw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797450504;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ErKe0OLMt2vbyr1lqqa9myZQp+bUyVHIyT8R2iIldtk=;
	b=ZaWknT6UKpiYxP+HW0fr3UwD5Qw5sA1WNXEh+IXumVJ5WK0mxRVfxbKmodn9WKrl4vU/HR
	mL8chP3qG3eQvKem9LHVeySQU6SZMDKyPSssJraF0UaIFztocrxSfy2BLCH+BOtlNrIN7M
	F03ri16HaePHPPmPBWQbAm/pZyI1NAs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PcPiIvtp;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of smostafa@google.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=smostafa@google.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso6245e9.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450502; x=1798055302; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ErKe0OLMt2vbyr1lqqa9myZQp+bUyVHIyT8R2iIldtk=;
        b=PcPiIvtp2JKmNJ3a2O/A0wJe9v8XPjznrJHrsDl5b7gnH3knetBG2YrKiDS0cqkJbX
         u0XFFnLaVRB2E5ZAF8cSM3/OUXOU0ONEaV5Y0NepwgEUr9a94SSiQzVTc9FstvHG61QV
         1q9PA/q1c+8EAF1RzP0/3T0hCqTHCf+dOU9ggUtAH/sXneX/Hjg8zpyTO8C/bOJ4Infj
         0APGTqQK7a7VHYswxDAYCc0x4D2n8Chr2ajsCvFJ8qV7q+ArO2UePlNCeWGAaJFPokSd
         qymzuy8VCgOyCGv4fvJIvsqDcD375QioWqxuhC7iGMAxnHZSgDe1T0L7ysk9OHXui/sU
         1lwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450502; x=1798055302;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ErKe0OLMt2vbyr1lqqa9myZQp+bUyVHIyT8R2iIldtk=;
        b=jx3bNTqOJbX6H2bAsOuo9XrPaP1VbZuwPk5jLu1rD8sVolgy6BQiVLBeeB6c1EKkBp
         Rk8wkrDhnjYm10FXETDGwL4yG9Afvx2uE+zBGqXB8hCqjbNanayXU2Ghbu05JJiJmDDV
         HkimB9uiVOsPuICHrf+DiiKr8m9Knb/mNC4+T2YyORgbinNm1SKIeeTjt+HjqsBwn433
         4bC5trdaE2z/KIcqFb2EF/PlP2hFwNmON84bC3CiHK4I92D+o5ZUa+lp0karUtKbHloK
         V7r9pdb+pQIt5uZIYMtVRNeug53q7e120pnOKMCDuaGRiyavBdl4A/V5j+g2ug/taPGI
         UI+A==
X-Forwarded-Encrypted: i=1; AL+hErHZz27M5CWvV8YOZBk+JLVYjvFcROeVIkIje3Zk3oxqWFO6YSFLl85Y54klo08B9WVXHuAoZrPMbg==@kvack.org
X-Gm-Message-State: AB4q+uE/1Q+Fpry5SJcH+QsE+wY1xxh+RCmMqZ8Z6d/Y6EOaCy7QHvl0
	NnkPwUkFa3laEGXY5YeV9W7FJeVposmNkaj8nUcXSgVuGELfLnrHaF3yBbiZ/htfAw==
X-Gm-Gg: AZFdTZeMKr8DjlBhPP53xoSqtZjGAb2WB2FJxVevOS2JYKrBlu7k/K+EbSUowZRbtWj
	cN3LRdYflvlrvPnglU2bi+Iy89YQUUZDZzTS14ysU3dB/pvqf4t5YfRQrB0jbQeTMRqaKFc5qOs
	L9fzd0EC410KqT8lOeHT6GAAwHzLJE6JHlB97XZzbNzta77sMfJ7Po+OzW2Z1rtsHZLRfendUOh
	BudYJ31ncK2QDxuTM7Ldz1+QuEnhu43MN5zYtoxlsEwqxEQMM80lokgpDyuH84O2LWHM3eUMLNS
	dVyeo0/fmVvhBDIj9pFZvi3nxqU3oriymBXBbaceY0j9o/u1+MqLIFw1WKKYXnU987gMNp4UkyW
	JLM5d6+4tOTMfDJJ7t/ADdUB8UDvkkDygDzwAygv2hNGbv8/r5mXob4Ubdi1IEnkrGcNwOAydsi
	LOSrXXbElXv/PB8hIpcqQp1eKvZ6Ho7Zihm9Fm0hmA/3r0VuDUqSgEa519l1muMxSiy7LmyrlLs
	ea3ZqustYHDuGjzacdrzX4wbWbQwo9a02xrV1jfaSud1qq2qGkXg3UdRu4oUN7xJ/KFYDNxHJ4S
	Mq9Nxj4rNW5InWII4pOePTedENLxI1fRVefq+uwoazYRH9qwE99YbYdqNjeIZJluQWFh4nFZcqv
	m/98+ydOrFxxrD29w
X-Received: by 2002:a05:600c:3e15:b0:4bd:7fd6:e242 with SMTP id 5b1f17b1804b1-4bd9a1ffa37mr39735e9.13.1797450501826;
        Wed, 16 Dec 2026 11:48:21 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd934852a2sm37222885e9.2.2026.12.16.11.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:48:21 -0800 (PST)
Date: Wed, 16 Dec 2026 19:48:16 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Pranjal Shrivastava <praan@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <ayLrAJhj2ox9qvj3@google.com>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
 <aw2Xw-YHULUaP3Iy@google.com>
 <20261209144939.GD1074888@ziepe.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209144939.GD1074888@ziepe.ca>
X-Stat-Signature: n1q58n39i3ckrrrw3i5rg3immucg5frm
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E8B041C0017
X-HE-Tag: 1797450503-23130
X-HE-Meta: U2FsdGVkX19MlMXfqBbdfdWtoNVQOHEdzZ0ST8yokmVCdurzxm4b+76EdqfBSuuiJrNK4/GX10YXAmsYt4vmerP3MyGvCAA2WebqS2iC/an2rd/1fhSIomfq4kMbKi4gkJT0glQmFcGvtafDCTeWq0ZxYJkbS61o9XX1aZKyqzR2OeOdmwyqq1x4eiJbFTijLY1sPNmYyKJ89dRwXlr2wTrxVjGP0l4R3nwSLqWkYaItGTYOguXo8lMDvkZvbfR6X8prfUMI5wwmUUwV48gXmum47KreaDAdKLAXLGLtB5ZzatR6peLYYjfG/RMzbE0bXbkNiygZp1fO44ixsf2A8C1fdSOVw+XB83gRbRthxWkj7PMtgNzMmqMDLiib1GaGsIM2NS94nsx+hHDxFvfKpx8iIvjBnsNWEoQUrwNYqODRnvhoYxFwCMItFNkNeGqDMWQhwBtlAFTBsHghxJVU/IOaj81RIIgBRMMzQpwQnmbRZfKy4cD8lwffoa9gC8V3E+/l6I924vfDh0Eh6hmIg1JsSAetWXbr886ZeAJrQICVeL/acMsmEHmhsncq6DhSI4vQ23RrH5PqQgzKoeTBbJA72YStzQk8cdhs162Jkfd3FLBRygMlpmR2zK/8p3kg4wtqMwGAg09XoPoWEQEM9HmJqi+Gs8+sq8kH53ykhU7EU89k/THgeL1vyoXy8OVUc/qdtRxn708f8ez2tlVmt4DXsXBc5NApV5/aJcKPJ1onf32I02qzVSvXWE5lpmY7oQZdfPgeB51IeJ4c1ke2VDTEPlwifApeCSebLOygUMt0uX/LwyoglpxT2HbRkGLlMY2IExTiozi42oefVFJl+jHSVBnrpzlDzB/exF6pDdjV89nN3cN50Afj55QYL3Cz4qGt4L6AyqJOql1tgwNnyONVitsgkYEQzcSma7gF7ty0ze50FJH+HA2lYeSUvIX9ect8fvnvSG8fyxm+RZ9
 52zi4Vb1
 DvAxy8MMKccZepXdOxJm5i9vbtulJTXp4CFnm/qOH5zeVFjkHWjoQ/BPzw2hdmdmigIyt4JAb6ZROtUzVcjw3EJiE488mdW6f1rOirMeuDbstS9xv94VVV15Ee36WdjcXShdjESFQDUpf29hAcEahrjgQ1/uv9kUpONxqQGkBkLWoz5oZX7o8iUIL07EBKpdmDU0ETiy/pMlXKKOJE++xfFeIy8ehqAWHn0fdbqoFZviVnBeJ+4DZYJ7yAkmSrLBOaj0qnGAKjUrjJgNxOYsX4emj6KEHauLIzNuXDqm9jrKZGKM+yXyWwamjmFbeMs7LsmaCljqNcmjQ6jJRr9vLeeJZ8INtdVg2vIbgojMnfO1Q+QOwFcn1YzqKVXFiDYvWOKx+XSxxaS+0R3f7+BXk8QR3j9V/XZ+LBtbSy1PrLYTgAl+tZKLvMYtOZyDbyP5cYHKVq760fVrxDNcA4GPMIX30ypUTakOaVPaQqMlhu+vhb/V58yHcZ6PKl7rOQHYKpM9I37XBUtlmyhPwuGKd1rba4IRcbMa0EXr1mfsIiCAT/mDsDQmDAn9zI9tdiHXyzAxWCde5XyVk7CU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:49:39AM -0400, Jason Gunthorpe wrote:
> On Mon, Nov 30, 2026 at 03:35:31PM +0000, Pranjal Shrivastava wrote:
> > On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> > > On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> > > 
> > > > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > > > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > > > but it's worth looking into either integrating the "iommupt clean(gap)"
> > > > idea in the IOVA allocator or more generally rely on refcounting +
> > > > shrinker (or other method).
> > > 
> > > The main point is to avoid the refcounting because that is going to be a
> > > perf negative for everyone..
> > > 
> > 
> > IIUC, we are also wanting to avoid refcounting for observability, right?
> 
> Yes, I think we can lock and count just fine for that purpose. A new
> iommufd ioctl to query what is under an IOVA range would be
> appropriate.
> 
> We don't need to maintain live counters, IMHO.
> 

I have been thinking about the way forward for the reclaim part for the
DMA(or IOMMU) API case as it is important for mobile, and locking +
IOCTLs wouldn't be re-used easily in that case.

So the path forward can be either:
1) Add a generic iommu_clean() helper, that can be called from the
   IOVA allocator (while trying to avoid the fast path free_iova_fast()) or
   unmanaged domains can do it themselves handling the locking.

2) Look more into refcounting, that can be gated by config/cmdline
   and/or certain DOMAIN types?

Jason, does any of those approaches make sense to start digging into?

And do we want to tie those together in one series or split them to
not block the IOMMUFD work, (maybe we need to make one depend on the
other)?

And who would look into the initial design for the DMA part?

I believe Daniel (in CC) also is looking into this at the moment.

Thanks,
Mostafa

> Jason

