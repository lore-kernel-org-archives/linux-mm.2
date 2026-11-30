Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 444F6606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BkifKl3d
Received: by kanga.kvack.org (Postfix)
	id 596146B05B0; Mon, 30 Nov 2026 10:35:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56CEC6B05B1; Mon, 30 Nov 2026 10:35:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AC696B05B2; Mon, 30 Nov 2026 10:35:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 265426B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:35:43 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id ADF7CC0B06
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:35:42 +0000 (UTC)
X-FDA: 85492185324.23.D068028
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf04.hostedemail.com (Postfix) with ESMTP id DA20E40006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:35:40 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BkifKl3d;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of praan@google.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=praan@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052941;
	b=8IfmOApV7LXHHPhIRGu1HW1mPW4X8GHl41jca3QysOUGdMGZdhITZH3qc5gRsntzBhESRr
	us66oh9eTFyKfdrhRfoBXGJET+PEbWXdJjOnnnko+2JwLAHYXc92iiNYKSZI+05FKYG4Hi
	TUsxRgYqA2O1gV7ECpE95VDw0Qvt2aM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052941;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VUV4W7lgQgMUfQ6MvvOyUuO3X3Stv0933vpgPRxXhRs=;
	b=tXsdnwuUaOVSmltOnZn/F0pcbjGcaYTeDknF57ao7KVetJfvUETRLikk7+kIm52TBaxJZe
	F5y4yur9EpbjYxhYfhDTYm8p24D2NKGVrpFBQMPnypWcsP/7337a/8W1Fz5MjhD4iHtpGQ
	i0Y0FmwdU5WyOTRsb2jlKJd0481K7yA=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BkifKl3d;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of praan@google.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=praan@google.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so236195ad.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052939; x=1796657739; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUV4W7lgQgMUfQ6MvvOyUuO3X3Stv0933vpgPRxXhRs=;
        b=BkifKl3dIUjhyKloihMksSc4ESCsgmox4a7dtKSqwzXUhtNWiMzQPZuK63jl65wsiQ
         TQCFKaUIn44qqptQCdWnT/FLsmFnA4Niu7IMWs6E1GrhkBrkXJ8RF1OpOLE4jE/VDzcJ
         ZPYUKoi8inqaOeEEiEaQMYZp8rHQi9QZIwqVxwciBb1PGtREYN32ABsVq7QlCBjdEOM1
         gMn8hkMfKnfkHw3W5EzvjZ61c9sWfd9TtS3+DYvqKPQhR/ZafeLNIestnLR2VozPVKYA
         mQtph6LV7kBU4LeMVLSE8r7FVCZ8fMSII9NnnabOs1gPXIGSjopQUBZVuBk8XT8nY5NF
         KxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052939; x=1796657739;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUV4W7lgQgMUfQ6MvvOyUuO3X3Stv0933vpgPRxXhRs=;
        b=qFRVWU6gEjwgp7ePabne9rzqJCsdGZNS8B3Ondht0P9dNqFmFR4Wg1sdKQhBLwsm3X
         /Q+AMC7+0m4WvQxY3FMl68BtXD2MTujB2vt8iM4qf182LQKXt+xVl5IdaU6dcb1HkAL2
         lBBHNwMyHsGzgwEYrpsfCYLkok2S9EvKHvTiqu+WoiuhJrfA2he/ElNjPQzhOo4yW2mF
         QCPNEA2pq4qCNYjqToTS4qvrtBf5TO5azl04BSDLOe5EKLtqmPLvsHLfGgR65rtfnfNI
         oiZ1Azx9txexjQr7/h49IIfOBwV9zMxFIlJBFkwSgmQ47Lghf4UYIgscrh9A+cj5hc7T
         dMfQ==
X-Forwarded-Encrypted: i=1; AL+hErGwsD8o8ri4ZsMCR5oKdfClyvoiUE3cv/tZoi1lVuDFIGo6xKIki2nDTfBvFrcBb4itEQ9JAwB+dw==@kvack.org
X-Gm-Message-State: APuU4Z+AB+4KlGny58M8Bk76WNfJcvVkpm8gGUKb99V3oDS0BIYhVg1s
	LqDgcP4DkX0/H9N9CvGf9XTivPKbmKBrDoh5r86LMeHTUse7aFyCEH/eVXDt7HEfXw==
X-Gm-Gg: AZFdTZe2Ei5eXjNWQoSkPtOmv+20EdiOzBCYrtf47A3S+nFs4ttvRAw8iTyyEmSRUd0
	Sg3tGrKCpi6gq2cSHr00YxE3ZePes29XQAVZbTsNFi1xl2sNMR9eZ3OgwyL5A++xUSRwDFPj1oJ
	Gvl1O7eY1rq+yqT0jqDf/SrZYpfFpXUucRRnf1Y6U5a1pEu0uYqcxuz0/rhK30pe4EiChELYO+w
	h29nlMFAZ3HPiF8aksmsgjmoD3Za03msSUZ5KSKX3K8/4gDFyAze6//+UZjSU6mKaMfpd8gT4DA
	Qjs1GFIlZjjPBrirhI5BD1j4H9B8gNCTr4kZrTEKzm7NZl1JWkLeUn1ACkbEOOCT6JP5KckOGXw
	I6PlpkI9uW7gGawxw8p4stKsDPgHMRYjThjasjlu5Yw6aqOw6GaXyktbb9FiGCTWewLsnFnLPh0
	mrKqwQG4tTPF+/C2f7j/7mw6iMhZMAB46SjkIFiickrVVu33ti5JSyNWTwRTi8+/vR4I4LpDnZI
	msoMQPds2dyIlRzsFvBd9rqEP2/JYj9meJC5ffBgFKDIvgTKVBAN/ugOoTbJ8zSO9OVQBGb0jKv
	LHYOsw7xmj7/gotVDN8uIhmkqerdkUbXtiYHXOe1el0mnSSemDol4CteIO/EGTx2+vQ=
X-Received: by 2002:a17:902:f709:b0:2e6:1735:f645 with SMTP id d9443c01a7336-2f062b91bfdmr28218695ad.4.1796052939048;
        Mon, 30 Nov 2026 07:35:39 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm18053346b3a.32.2026.11.30.07.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:35:37 -0800 (PST)
Date: Mon, 30 Nov 2026 15:35:31 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Mostafa Saleh <smostafa@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <aw2Xw-YHULUaP3Iy@google.com>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261109145250.GO663069@ziepe.ca>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: DA20E40006
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: uy6mse33yahxpi3mydqj5536z6wyaa18
X-HE-Tag: 1796052940-814801
X-HE-Meta: U2FsdGVkX1/z6Hk7PSy2tpzunSxnglU0USPbQSBnWui15K2Idmwat1yMkF9OoQ4jdcCmWxvhR2lUxvPeps3MQtI1XsaOtN0OjnFHGleMVVcNVzAQ/5BovPOGYnw5SBfoPMgvepTnjmGF0tiJ3mDM93pk/pjhfUrncaqjMQLUOq5E7GNedMAM410gs1KWzhT8jQkH1yvOk/f5D9ZzVou8nRO7lg/G8+M7KxFkQCT3bXtai72BvQT8u66w35IigwK/Hrkj7t/zA8NQ7mnpw2IbFltzTljQBFn4h0tt5dGKzR1mYvYVb7VqQ92RX8I3ktA/CjV7eVDr09CJ7oT9p+Io5hr6vu0+2SRd5gvIOAodf2ti1ScG13IG9S0sjNpEBpuz6B3nYRNGSwJE1Qr26+dAduSKCb41dka48aN/bDTlIkaQay6Kkn0g37l5RXAflG5nMmVe0pQyK13WjRjtphmQ66HjCxGkQ+gyg4yvyEEgRrlompxSMWCx29JVRFO0WimAXYu38OVn9oFf0u4IuSnnymyj00zHxaUoF0yaZygviOIN7S14khtTk9PdasP+Ne2PVSnnkDe/T3Vonqas0TcOHSzx/48/C1L6JwYM3DfDXh32B95UcMYdz045Ofmxj6w769ZaHMZo9LDZB5IE5tBTIya+0X4iAMbrzAV2YWQFx5z9w7SoDbhvC7mLKYsefJ+R1u6540QhaLcTKsVQ4GTKWXIRehL05Fx8Y9QEDyr8MsU2wxhdHQZEpj4Q1ioum/q1aj58YobSBvYf78md2zNAj0B/xqcwn9zHeYUA+W1hFHM6xpGGMWZWRfAimqGF6uUChAJ3R/JnfpgWcaAK4vzBZap/HgzOcvZ+lRnL3g/nv4lyNrr4in3gu8tkR+NRETx0J42p1N4fs8zJoGQ7q5vgmtOpa5beRM8Gs8iaANxJpvlIPzcEqgz4oq7Cxw5Ttubf0/qAyTz8Mv9pbEMlQHf
 V6SLKREF
 Owl5pPXDrpAylPyNjG/Tl1Km/dFaQGY3xu718l65PvmUSFXR2xoiU7lEmo3huIPhtNcdyy+M9+iwY+UG7C3BR65gLwud4dMXuLm1IiO/riscrfHwK3CpTjYiI3IfwTn39ebLnKIVV7ToCcoVxxd4azRq1cZwg1MPD7wGsGTdAufKsQC/bdmIc9vFNW0cNrumKiQHuiM6Mzg2vwlEjO7a0WzbARppajYuD++giXtHoKG1ggMO97ddP+K9f2Vbdh/7rP5wTSPTgdR08AOA6GveAQ06UVakzqGAOucuWjzXNPHwc3hqiNKPOyMakux7J9UED9UgbdQrLIEDxIGtWL+YeucNDh1/vyNBXL7B14/0ahNe0cetiudepyGqANFs6azBF4hmhdpagSoroY174Up+rFfvGxXa5b4MOdKC9YuS+SSv3KWCbJExh8+bK1491XleamFNXyfJdCleHEq3MHOmdTkIgOZxNHZ0teguPzLYM4BjgMMLwKH3Rdhiva8V5SjObYxApIwKyiY2PxLOuzWgT59H9L21HFC2ds7Gl+IZptTyV4DMNdp1BawTL91ksJ6t+44l//ljgaEB4Hm51S7ttoQqvZ7LOoKp98QGu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> 
> > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > but it's worth looking into either integrating the "iommupt clean(gap)"
> > idea in the IOVA allocator or more generally rely on refcounting +
> > shrinker (or other method).
> 
> The main point is to avoid the refcounting because that is going to be a
> perf negative for everyone..
> 

IIUC, we are also wanting to avoid refcounting for observability, right?

> I think most people should be able to do a clean call, and if it is
> routed as a generic domain function that would be fine too
> 

Right.. in that case I suppose we'd move forward with IOMMUFD ioctls
that take a lock (maybe iova_rwsem?) for both, clean up and
observability? And a similar approach can be taken for in-kernel users?

My question was why shall we walk each time (with a lock) just for
observability? Can't we follow the refcounted approach just for
observability as in the RFC series [1] and just avoid refcounting for
PTEs? Since that's iommu->domain level refcounting it should not be in
any perf-sensitive path too?

An offline discussion with Joerg revealed that there's interest to have
observability even if we have the required shrinking / clean up logic in
place. I was wondering if that could mean keeping the observability
series [1], almost similar apart from dropping the vfio-type1 support?
WDYT?

Thanks,
Praan

[1] https://lore.kernel.org/all/20261001224531.765278-1-praan@google.com/

