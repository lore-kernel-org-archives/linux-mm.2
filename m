Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 687EE606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b7rtIbYe
Received: by kanga.kvack.org (Postfix)
	id 647D46B05BF; Tue,  1 Dec 2026 19:42:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 61FD36B061F; Tue,  1 Dec 2026 19:42:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55D626B060A; Tue,  1 Dec 2026 19:42:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E39B96B061F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:42:54 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7E11C1A0146
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:42:54 +0000 (UTC)
X-FDA: 85497193068.24.C4E07B1
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf06.hostedemail.com (Postfix) with ESMTP id A7928180009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:42:52 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=b7rtIbYe;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of skhawaja@google.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=skhawaja@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796172172;
	b=F4Yi+ZgKjqmIHFX+qaot4PcIAC8s5jI9tfzaLPFmHse9TxblZppAZp9KXqsMFLzQ3aVMGe
	Xq5zCxCL4Q29y650yIAUaozfqRUA+imcI6UabUFhUOgvtHnGz8TbQ9+6DHrZaa/+f2xZad
	LwqP26SSRF3jaIFgK+pgl/H12OAy9JM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796172172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
	b=Q5DEvccxchv8msIebYpVBh8Hx3GRqSrKuTLynCflGQ/MEamJlwJ8KF+8/C3yHRah8UKtk0
	H161SVghAyuxgpIydkkmD/SbeSKwYpI13xb/5wNNbrIrmJX8Gb08xamvcJkjA926YZ+OMG
	ND1NCV+0MYucupcHyGrp93wN2HCzC/Y=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=b7rtIbYe;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of skhawaja@google.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=skhawaja@google.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f146d5607aso15125ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172171; x=1796776971; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
        b=b7rtIbYe7GSUo4NQwbHFKR3+O7csAoWrJi6OZ+BOhOFw+jRGE2Wv/KF2Bc3lQiiJJD
         ykM5saq5Tas2gtHqNa9Q59IHjkpSW7ftb1wLwCPHPyF9VMmtH5P4cfskgcpgCm+d5X6m
         8Ya06SBjZc+ZIlXuBYBb6ZC2rdyJl5pWrDmeCRj7K0aNjsXiM1SJ7mDxX1uTZQSPWLsF
         qU4igPrz4J1frRg45Hd+NJoUL2vdF+IoSJbmtyWnePFFfrlM/u9bMoJ7qlGOpFofCUaZ
         TC3lEL4BwuYAbV5Je02M3lFa/c8kAr0qxy97u4i8Cl1pPC02dNOg7VUJx5C1xTxUg7lD
         hUVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172171; x=1796776971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
        b=fLcXKgl4GrdlyXzLeKaxi66Wvheo3DIoi1MZ+o6xBQF5AUSxeHWnhvfV/Om4ooE5rK
         H4GvyjKTeRm3Ryhii8lXUW+3Vaal9ok4unnIim7go2eS2TzO6FrMKZnTkQMClE3fkIAn
         5jR7h7Zyp+UjOu2c7+kAb6Aysf6WstbNYyNF2VV9vTu38dBrnzitkQoo1YCv4rhS+L2s
         ulKzn5X7534torf0rrWOCdKov/fu1BJC0FQOtsAPevBPC4gpxEpmNulhpiEBavRh3rLQ
         PVvvjnu3ZuG4zA9rgi8lWwTqAySHoMwXinIcM/ba9oAQIgW/PbUl6/e+eowIGr90Jueb
         g0AQ==
X-Forwarded-Encrypted: i=1; AL+hErE593Yapl9CNFFfP6wxqr80wDbflm2ZzIlLNOx5FV60+l8G1m1U74K7/NNrVjEJni8x3A0ExyhtAA==@kvack.org
X-Gm-Message-State: APuU4Z+g4zNqDXmgZnGYnsL4zkvhZC6jiETpNVWDSJBHWQ8SXVAnfh5h
	eocrZUBBmsYZC6zegnYQZcMqwGhwFvbk8BltNlr8Mc9/LT6dXkcr8DsT80xlfxkEbQ==
X-Gm-Gg: AZFdTZcnT30wg2TO0g0THj2iC+nF6M8vWV5m/BRerr6KaGcLIn0OthPqR/27mBBaoQK
	jeF8dMGtZ1FlFmMP/mffegseNqJ9Ov3LunzOE7ujGo+j1hbrTiKP1fDCt3iyssR8sVXh5hEJa8o
	wl7EYcWnJxZIOgoUuZrNk3luEhoS7P+C09hQkn8yhI3/8hPJlwI7B27g7qmC60vCK48M1LaH12P
	BZDeE9J/D+nk0zbl7naJExwVnsyRQTjmg+Z60/+qGD03dSXnNTwTaPzt5aDG5GfAuz1UT9cG70X
	9JVO/1W4H6D7iGdCnTqMIcxWIA5yfOaFDFc8J3Ab/ONj4ROC1RBekH+C0vRHoYtS7Vxq9ZHNK9i
	H66LsDa1gTS9k2EOWacaUUb9sw/aDCMzGw9IObWzOo7T6XnEQnDBYb9IZDNsdCiaxcbeIVYMwik
	3bmXOfgiRTFZ6slYtYKYskPVz4lG52Wiubnlo77btJ5M7lLbQBhB5y5bDWQtxSAL5uhz86uANEt
	3v4+zCknVjWMnhqppl4v1qN+brcno3glOC1ZnIlCiArPgRLdTCfA5LypDW/KCwJlTvMKEK9P4wJ
	6LulbbS0vukF9vSlW1/Aomf/pCF+9l1ke63j/1KPv6dTBodazGY0PX0uxSRgWB1G1VsBnSoMLdB
	Buh24YoEZK5yg5sS8bgeu
X-Received: by 2002:a17:902:f705:b0:2e9:5a0b:9f3 with SMTP id d9443c01a7336-2f179e87feamr536635ad.7.1796172170958;
        Tue, 01 Dec 2026 16:42:50 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d06ee37sm19897733a12.28.2026.12.01.16.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:42:49 -0800 (PST)
Date: Wed, 2 Dec 2026 00:42:47 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Tarun Sahu <tarunsahu@google.com>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, 
	jgg@nvidia.com, loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, kvmarm@lists.linux.dev, 
	linux-pci@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	sagis@google.com, linux-arch@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI
 compatibility
Message-ID: <aw9YIAbHd9zpuRKM@google.com>
References: <20261110050202.529473-1-tarunsahu@google.com>
 <20261110050202.529473-6-tarunsahu@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261110050202.529473-6-tarunsahu@google.com>
X-Stat-Signature: qxbe5z63orciiktyd75x1ebyjecysmx1
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: A7928180009
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796172172-831865
X-HE-Meta: U2FsdGVkX1/6h+qKT050KNaExOmJhVIox1LQT/GuZZf4sW/TDDDIQ2Ip0WxBVNk3ZiTN/+UlVK5iEXtlaXu9dwmskhFKcwbkq9ZeImC0LdPSne0tD8pOBVrjt6tPeYhZMKuJ+aVP0vCcCrWPnhz2+UVIdM65OVQwfxFuX9xqYwh8udRJuBs3E3bu48pgEwmkoTQahIW3hgQ241dIM3/yh0VrCplOs6mPtxzpoTQwik6RvQBhGKEfX3lxsDT95+WDirKG3DUz8yvGPmYIoIUxv9nECwjKq3HAzU2V96FvyLf+SFqUWHxKKIAQTPeweMW3PTOSBlCwDjPBFHwFgPPmBb+gOi68eGB0c4Y9Yq4cOSAyFN8rtpW0CyLdEPcAyLn+00SEa8D1xfta7Mfm7ltmZUPN5H2o2nU3vp+jWGFG2FURQmC/Kj1JGhojH34y3zEt3KhyoGb6ygO7W2Xt3cSEZqwMpXI15w91mHBR4kCrFqRTMpvzZ+XoOQr289YF0PMJwy7d7haXrC9X+a6BPk1Mk7Efx8R7N0IaoHioH8hN6y0mbeRe/pU6ygz7WOFBhDVyJJ+aftCjJvtNE/jI9bJphrUYjhEyU2SeKYqZMparoNnzNIurkpx4Y9JU0I0r2BWXrXyy3+OT8vq1kAK6f9XmC1l2TYlfPPV7hSoOIUsRNhay3G5+YMe6g5/x5rjoji3uFva/eWGM9LBNTHW7XQI8ifQd2kpWBwIljtFErCH/dJHNj3IIKXzS1h2dDzuthhS3vLOS1flnuqMHt0T2jXsr1mN99WkZyGtBZGd7Btb4v/ymbSjUZfoRNR5Auj5mpvbUf2FXffy+6TKcfUnRDiWJpdQMcfFoqW/iRIP0F3OK6QW8JWXSBJKo0CMKL4DYeV8xhRlN+ktsZFZeJy54YEdDkY7Yz+oPeAzlP/fMUJZ3KeAFEk+jeBNGhN8x1qEcSDQJvbpbU8P7lusa63KIDr6
 0KVwbdd2
 ptczAjxJYj63SeGPLb3MTQhbF0lQ/edksdwFPKkrEceO8lnYRRrsqSC5X623htzDULivF31hvlVZzWg0AwXWRPTiFIXQM5z0jhLZYk3lBb8UHLc22zICjH3IOc/pkwAAQmCQ9CFNi1BpUE5Wa+1NP+J8gnlZczxCEFM+CfebWu3E4+QfE5gMJZVmAlzYuy2FREPu3V8ZHuWCO+LtknK+DcOgeOq9SM9/Pfv6XlyHuGfNRI7SzsIiPR+QYAwBF5XOwC9JorK5fJeXQ+btTTgWiRzxT4TwBb429Q+2juaMMeA52Zm6Tgh/WHgHRDN1T+gdxgtjAU3/oLrVo1hCuYQt2A9pXTldlZtCy59t6kH3cKHZ10AIGjuolZikKPsWzd52SF4BYaq2ijdsO4bihWqv8VcINEsDnAd0U+6mRMxKYY3nxKfBYicQWbOZN4b0j5TQaqoJbV44MWMstIQv1wuCW8jyCEww1YV3ltIO8FokSi/6wVff3PdwzzZJj6yr/6LsH++H+3jKzplXm4RiLc2Hd71ITNV89WAE/Lm21DMlLmEYEnO/YhRTFlbIUUC2AEIUQiWlA425qVCNHsOqVtJY9c6Ppmw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 10, 2026 at 05:01:48AM +0000, Tarun Sahu wrote:
>Serialized structures in KHO and Live Update Orchestrator currently rely
>on whole-structure compatibility strings or monolithic version fields to
>validate handed-over state across kexec. Any change to a serialized
>structure, even an optional additive field, requires bumping the
>compatibility string or version number and breaks live update between
>adjacent kernels.
>
>Introduce a generic feature header (struct kho_ser_hdr) for serialized
>binary structures in include/linux/kho/abi/feature.h. Each subsystem
>groups the fields of its serialized structure under feature indices,
>starting with index 0 for base fields. When a subsystem adds a new
>capability, it appends new fields to the end of its payload structure
>under a new feature index. Retired fields are kept in place so existing
>field offsets never shift; if the type or format of a field needs to
>change, the existing field and feature are kept intact until retired and
>a new feature index with an appended field of the new type is added.
>Only when a change requires a complete break in the serialized layout or
>semantics that feature flags cannot handle, a new handler or format can
>be introduced with an incremented version number.
>
>Each feature belongs to either a required feature space or an optional
>feature space. Both spaces are numbered independently starting from 0.
>In the serialized header, required features occupy the first nr_required
>bits, followed immediately by nr_optional bits for optional features:
>
>  struct kho_ser_hdr {
>          __u32 size;
>          __u16 nr_required;
>          __u16 nr_optional;
>          __aligned_u64 flags[];
>  };
>
>A set bit indicates that the feature is present in the payload. The
>truth table for deserialization:
>
>  Source bit       Target            Action
>  Not set          -                 Accept: feature absent
>  Optional set     unknown or known  Accept: ignore or use the data

A real world example would be really helpful to understand this. What
does optional mean here? If the bit is unknown to the next kernel, how
does it decided to ignore it.

Thanks,
Sami

