Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF605606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ZFlAOKNJ
Received: by kanga.kvack.org (Postfix)
	id 11DA86B05B2; Mon, 21 Dec 2026 10:50:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CFA46B05B3; Mon, 21 Dec 2026 10:50:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFE8E6B05B4; Mon, 21 Dec 2026 10:50:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C736F6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:50:32 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 909FC1A157D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:50:31 +0000 (UTC)
X-FDA: 85568427462.29.EC6E3FE
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf04.hostedemail.com (Postfix) with ESMTP id A4D994000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:50:29 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=ZFlAOKNJ;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.160.171 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797868229;
	b=E3LeHLGSuuBmowkKFC4FDvrKfZ378tD8eRwlBTfQTxTuRYyTKtBrP13zzLakkaCMa+v/C4
	AQVTjEZgOarThQ5gNgTGDvXm4k4nEQcfWvMIDUD6qQdfkfeO8S+4UEBGoevB7U0xSJO7CJ
	zbSgXKGVpoQaFK3tGY+WeRoCgMFH9p4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797868229;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fl6edl/uxLL/9RgZjv60W+zI0nJwrZtEpyuz+vgVpu0=;
	b=fFI/LPYKYO6jj4Jom/l7oYhbyYVEdmeForEGo/CfJR4AFSPm8Z8Swk0lwEepSnxnMZsP59
	ZlO8D1CMxHThSL1RqGay8d4SSVv59yTRh/BKjmrE1lsavRYwyIudESW+s6yNR7J+xY6y6X
	Af8fud3BFU2pnfoQk6YouUjgSsaOMnQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=ZFlAOKNJ;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.160.171 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56036ab118dso3212221cf.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797868229; x=1798473029; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fl6edl/uxLL/9RgZjv60W+zI0nJwrZtEpyuz+vgVpu0=;
        b=ZFlAOKNJN8w1ms3bXhhRSrCkuKXJDHhs5tuFclcBWoRdjENYL5LxY9cGcM1UU1lGxu
         exvUKeGGGPbx8vL/UmxuI1Q9xvBRiOhuX248alkFdxkL4shW+dwV3JgcUBvxz/NEKkVu
         czI6hvYWyAWiB7FlALHiBGMdGdE59uCZBVDrL1r/X6YPwY2PV7KQ4i6iMUIIKss98ycR
         Cj3oQN2MwbG83A4+Na1GHGgYE//rIqEnpMDxC0/KXiDQS68LroIdTdQz/gDLaLTxo93h
         5oAgfjboEuQxO3CDdcpItsVS26KgC2psakVWlTg0etjA7oJ+iVvSJe+F/VPuQebenhwn
         x7CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868229; x=1798473029;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fl6edl/uxLL/9RgZjv60W+zI0nJwrZtEpyuz+vgVpu0=;
        b=0m3+n2dR9JEEX08R8Ut2YL5vZUoW0Zv9m8EqZOwtxy31MWzeZ4lkNjs10gCGbPg41L
         6J67Fryh+cisLdROL0P7ybLRzPb/XpvWqGyX2Cdam/xHadtEv4tsKmnQkaS/stNz+pMF
         TDKAAbafYC0Gb1mtkBhdvg45xcgr+ARAflhDI7uRODyBHTSEkLl1rq+q0vME5iMKzdh9
         Ix1L3hoKGve9EDAZ4a4nqw+uSTcvypypd+UHtQwuhXcwKUGnw0k0lv4c4amiJLdzg/l2
         EHktNu/N15CZ9KXbLMw4ZG7IgxgmC9+GY8EAdp6Dqo/IIf5QL39Rna4MJTkOhXIJkgHx
         l3Pw==
X-Forwarded-Encrypted: i=1; AL+hErE3rmjIuESHaS65+MZ1eokK8D14hAzEt2l93O1t3y75/AqQk/ykw04o9ZEmMhDSKvpLoBPk2UNsJQ==@kvack.org
X-Gm-Message-State: AB4q+uEYBRqCYJJ6kMA7mJ/ZAq4hKVUPOdckUqvz0u01tQ3ZSCcoF/9A
	8qNzmqiZHYKL9KA4DkU5RQTCs0hZFLcSXt2nnnoVJ/Z0nLqtDgzPlrv/nFPiWT8Anu8=
X-Gm-Gg: AZFdTZcGxnN1A7qpmlljZc6T5Ekd0Ib4L9KHal732g9+JuyQyeGL+NGgJy3lU6C8Rdu
	cjyRQbXAwTvVecGtllm6IuPeIPZ9yWjx0zGRvNIzsLRU3OUebkYYBSXyR0PeIg7r8qRYUcU7Qdb
	sQr2DBAaE2HWqB6+XQRYveMTme2H6OQ7FgKVU8m8QvQuWi+DPK1WnTgWDIz4TIMCw5XgJVR1jZB
	AMIFADKkkxPvJkfOjNfU8uZxlAL8TecUO84UveW35FaVkoJ4y703VCY0vEFbZ5uXT85p4cWzwMY
	8Lr5SFz5N+J4kPdNeE/8kQGk1YHhsnXPPpIgQvDQ7X0Vl87SB9sYwBXTcxZmLaSu2KHWBkMgvY2
	77jul5swdrICdgEy5B+0ylrQ8w1plsTwZ5daUqlSL29XM3YjIZNV97megj34VHXborXm9XWS2bA
	oeHvgXhh9yoRxcQTJMAGaYr8nlCz/Ey1XDdOLHCoHN0f1Br9T+NNpdFdNSUuUGusUbjnMc69bN6
	j9/0lmfBrWOXharH2En4Bbs9zmrJF/7NImNzAjnkJaKuzc91PWZiKsmNM/4Dn8V9QyFstxrT+Rk
	hOpv8Ed35zStggRbzXO5F9DBsrZ84tSwD3cNe1jgSHplKwlLJdIIzTNjJS6ryM8BmS99QcRdujS
	QuO2VHehlbrUQXBAj6mTislcnJdy5m8k=
X-Received: by 2002:ac8:5dce:0:b0:560:25c4:4b33 with SMTP id d75a77b69052e-5608c93c112mr7561631cf.8.1797868228765;
        Mon, 21 Dec 2026 07:50:28 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm14887426d6.26.2026.12.21.07.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:50:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xffed-00000000hN1-2nAe;
	Mon, 21 Dec 2026 11:50:27 -0400
Date: Mon, 21 Dec 2026 11:50:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Mostafa Saleh <smostafa@google.com>
Cc: Pranjal Shrivastava <praan@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <20261221155027.GC134039@ziepe.ca>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
 <aw2Xw-YHULUaP3Iy@google.com>
 <20261209144939.GD1074888@ziepe.ca>
 <ayLrAJhj2ox9qvj3@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayLrAJhj2ox9qvj3@google.com>
X-Stat-Signature: rms1u9ibu98h1mogmhj443k4a4c7f4ra
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A4D994000F
X-HE-Tag: 1797868229-507107
X-HE-Meta: U2FsdGVkX18LcSoQNiL1ULIMmfzkc9DqY4aCPSqO4BrFpslQ/FpyFdLZY/oRUbJDkHWLXNAHGCZYO97zkXaHarWAiEAQua+o03hdpQSw5F0wvZ97f46tBThslW8JzQgix1JjZM1r04qrQ7RQrIjOyg2bnANUggdlLEEILg7sU1kqzwFICVP4A+upMf9wtd93Ma4qHy6Fq+N1G6RITFzc/qjsUSSXMZ/H7zdG233yDqEcYwum+h1sKZuQJU0wOaSKxoITDrgbXboZp+qitZWIKtbehcX/xLE44qmfxlbHz7OExj3drOGS7yQVakhUVudbfFt4CEi4ixsYrBzLYhqEr10uC/VGk/fLmmB2sX01a1zMQSfSp7nIlz8Wz+zpIVWn9b3MakoyH+Lp1tKU0XgDUsIucAtdmCgxCbTMDrXLThzPEF4hMtTkbgJhoTQd4y9VYNy9Hp9Xa6qATYpDKCDXbjsFjylnfS0+633fx0Pb5VLq19aoacHvtObc2MhgYA61C11bOFBs0QR4pL7rH/43/RnPxjKNjE0EZqYzD06V2Kt0/4q7SVfRbihdinhFN1QIGjXlqZL6MaDeiAfhBjgZRPJHLoAnvNSv/q7csFB8I3f/gNZNrW4G2Vhwk3K+QsfzeIPdHZElbUp0M6Z9jSNXWL4NKS70YurtX/5+1q5lKEWKrb8UxCXZh6mvmXZhMPwO3lw3/FYmlsCz7FZJo7THwNXkR59YfCQwamOl74hHFetZDyizNvrUfqZUX76EBKpYdGcpxMBM/F1nN6E4PA9X35rfwHRuA2IQYNWW0ZHcR5bAan+skTTCUkNWvD9YVEvA7tFbvse52ih79k6y8RIioqM5QpXFKf81PleBFPnW23BH+rrqyysia3+s8Er1A0b6AH3O1hnUPAfnWYAgRcifreqTiLdVCcqHnMC8kV7aw1J0hbVSH2GrhqoEx8SDw1vzNz4c5UpVo3/I8+aZZ7D
 jPQzoW2I
 YNeQQCEXMMIvbjg19PKFy9RiBBdEiVwuNtgY37ppChKlFMXy9zSa+mH/CU3HGyxTpdCDtcpdByvoIoooQFDkADJuTFuDA3HpVLLdsb4ZEKef2L/HIfGNs4CzQJyCKeO5AlaC+INSJVlH9Qf0sbiwzJNNUrvvre8tpCetoGdP9JlWMPsEGuIveSr8SjjCeou1LIOGAzoWd8QVEvMpRIkJMXQFk67Ccjs1ELxCTpO7810MnAApyhdwVY90WlaDss2mMmDTlbYqUAbCFxf+cNSBz9qf7CiZfpatlwSg1VeUzITkOuZWDN8G1RDNkPzuVkFefgRCul9zMPDdcmweByL+uwyAScDUepuXu7DOtDIt45LIxOZuq0Sin83GC5J+A0MZHGd0zXFqPQzPLAf9IabtMi1MZoa6ZzW010aexYp+8UbsHsjsyV4sE04E9mxQJPb+sqIR1fFqedHODWzXMwMM/p8OU+yWdmUxlifc8+x51nadNSoEBQQfPPx0N1irdbjt3SZ5r
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 07:48:16PM +0000, Mostafa Saleh wrote:
> On Wed, Dec 09, 2026 at 10:49:39AM -0400, Jason Gunthorpe wrote:
> > On Mon, Nov 30, 2026 at 03:35:31PM +0000, Pranjal Shrivastava wrote:
> > > On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> > > > On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> > > > 
> > > > > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > > > > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > > > > but it's worth looking into either integrating the "iommupt clean(gap)"
> > > > > idea in the IOVA allocator or more generally rely on refcounting +
> > > > > shrinker (or other method).
> > > > 
> > > > The main point is to avoid the refcounting because that is going to be a
> > > > perf negative for everyone..
> > > > 
> > > 
> > > IIUC, we are also wanting to avoid refcounting for observability, right?
> > 
> > Yes, I think we can lock and count just fine for that purpose. A new
> > iommufd ioctl to query what is under an IOVA range would be
> > appropriate.
> > 
> > We don't need to maintain live counters, IMHO.
> > 
> 
> I have been thinking about the way forward for the reclaim part for the
> DMA(or IOMMU) API case as it is important for mobile, and locking +
> IOCTLs wouldn't be re-used easily in that case.
> 
> So the path forward can be either:
> 1) Add a generic iommu_clean() helper, that can be called from the
>    IOVA allocator (while trying to avoid the fast path free_iova_fast()) or
>    unmanaged domains can do it themselves handling the locking.

This is what I was thinking, dma-iommu.c can lock its tree and clean
it the same way as iommufd can, it just keeps the locking of the
table in the caller which follows the general design of the
iommu_domain ops.

If the clean op is callable in an atomic context it should be pretty
easy to implement, though you need an algorithm to locate the gaps.

> And do we want to tie those together in one series or split them to
> not block the IOMMUFD work, (maybe we need to make one depend on the
> other)?

I would not try to do dma-iommu.c at the same time. Introduce things
in a way you can do it later

Jason

