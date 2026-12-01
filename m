Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59014606A330
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=kOF9cedf
Received: by kanga.kvack.org (Postfix)
	id 705296B05BD; Tue,  1 Dec 2026 10:25:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DC8D6B05F9; Tue,  1 Dec 2026 10:25:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F2376B05FB; Tue,  1 Dec 2026 10:25:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 329D36B05BD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:25:32 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C754240F1A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:25:31 +0000 (UTC)
X-FDA: 85495788462.06.5C180EE
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	by imf17.hostedemail.com (Postfix) with ESMTP id D82DD4000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:25:29 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=kOF9cedf;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.222.175 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796138730;
	b=SvtRNFpCrApRPuWIrImZkhhPtSRrdgVbv1yYQr6SiBVrjRzI8Cnq+bv2q4PAjSogrOPZwg
	gCeKm6xQmK/VTdZhBds/sOFElxZDKY0QFDtdZIQ7owAhhVmy+NBMae4zKQWAJOUhHKvWzq
	DS0vy9Bc/OPAnEKqzfjPPiSv2kVFqdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796138730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5qOwTnbi3p5z+1W0QlFPO69v4Q8Gq+doCqi3hPHyhK4=;
	b=8GDxvnJPvsF0mIdiRO+ZCDo/nStqu7ysnubPz1JkrzvH5TSrT+HLYANT/Gjc9KSKSrfFI4
	LmdnHLhhPW9FihkejOh/p00QGOb8Lr9ptX0R+i/VVXyctiAzjAEqmgUM6hWWMq3I2+UWMo
	kYb0am4a+GBciyH44uq0Xe45gB7EdR8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=kOF9cedf;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.222.175 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94961d90b79so1182468585a.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796138729; x=1796743529; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5qOwTnbi3p5z+1W0QlFPO69v4Q8Gq+doCqi3hPHyhK4=;
        b=kOF9cedfb4GbvpbemdKMOy/Ocv3l/UF2Vk1xJ0u5hhdGoHBI7uKbrI7PiWqoNF+B5d
         rzyb80PanvYlP609fyIf+TQY3gSYe6lHFtLWlXqHXiendc0k2uvH0tSH5tzv2Q+a7qRH
         6xf/Qw2Q/WfTsXw8TFGnZo7DRKDSeYiVi8bi+5x8XHJN1NQlYuU+2j18KP9ywVSNOr2p
         ywf0M8pGYBa8pLlvZg50a2guHKJFS1qjl7iaRb8hYx8xhUQlSFAucSXSPYjjYk9W7pkz
         xgFTnkaDGOsKbTHGvdXgftlBQNVn95ZK3dIYbHxoIpYt04j+rQ0iMO8ofvNlBd7B0k39
         l1Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138729; x=1796743529;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5qOwTnbi3p5z+1W0QlFPO69v4Q8Gq+doCqi3hPHyhK4=;
        b=yYEkSUtrv2HcXRek4F6DNVR/qgM2mHZbIbqcaV06cfhoCV0mgx1KH38Ah2A8HiaQmd
         XSNfx6eMrRza+jJwuma1sFyAFRdXCwaGwMderfHY0M/YSVJF90mrsP+pVpSL+/y06mcE
         /JjDRWbFKuhiW90Xf2xqh2nA6dmbv1K2AORkN9iKfg5aBLYJvLxpiaGMMXD3lhTh22ML
         kUkVRKpSy06+7R56ezBRCzshsKkLsv575unvdO80pEzjUvO8IVFuvQ8T2SlQORSHi3Ty
         wxmTAKLOgegvDH+po0POcqza1HkVpnFeG2SHAYgNWDt4GIkvIthjjC6qAs60GJZrQ9eJ
         PtuQ==
X-Forwarded-Encrypted: i=1; AL+hErEHdaG/3/jT/ql94LFB0gICFD3lyDyyRsryS+/Mp7XIozF7o3hpgsZAit36/9v2grxpGInlLlsc2g==@kvack.org
X-Gm-Message-State: APuU4Z/JmYjHo/kuelCwPYM0QQDNIg20ShOYgIaLpIiVaDlYAFohIFaW
	mYz6QLTlEDuyewxJrI8wtbzq6YRs+eUYJj/y2qTqXOreqCCEPDmXQst3bM0LdS8B1MM=
X-Gm-Gg: AZFdTZdOqzVgQ4bu5Um+oWqLW9lPSntsbnPatPuFU1aYmQ1XJcrHo02E6sn4BYPhxP1
	nsZbz+Rf7OJz9+HIKSrQjeh56Fm6w5oi52/AI8jHFPrkTA6SRoXwhXdEAfsp3xkidEbcBtV+r7k
	i/BEm4rcYoj/E1sAMzC9GFUpn2qpvCeYFNtJ+mC/tgKs/jO1SHJ+jB3Mn74qbUFKQ+V4VYzRiWK
	eiDRjj23w8rSWBSBr7oUCLPbXaENPgRrOR0OLfCAajLpg+2/n9nufAocy8MBPektSQ1LsUpMD1i
	YaaaPjC3GZ/6KXP4r9KnuqpdoLlXsXgANnPGvoW5vritbMueTTSaGpbI9o7Pp8ZRDZ/YoX9tMeX
	5H5azd0cklX3wbTbzLJYm2r9G78Hj2Gpk9Uf7xj+Ogmw6cGZiEJS4CrrNsRj5gi7jl5TV+Jhk2t
	IrtSB5Ap+TYUvF3f5PHUSzV+2Zqf+/+YzhiH803ifFV+iwHcTXBltXXJm1i2Wv+NXXUe+xqBkgW
	4m0vQjKpMtm/vWAjPGdmYf5gkB8xTnRRLeCPFBwGjWh61VJ+pb7xZEeChZZujHLkOivy+E6px56
	4K7X
X-Received: by 2002:a05:620a:1312:b0:949:7acd:3c47 with SMTP id af79cd13be357-949ba69d1bbmr6634159385a.0.1796138728868;
        Tue, 01 Dec 2026 07:25:28 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm2847982985a.11.2026.12.01.07.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:25:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYPjT-000000012kI-2U8T;
	Tue, 01 Dec 2026 11:25:27 -0400
Date: Tue, 1 Dec 2026 11:25:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Christian K?nig <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thomas Gleixner <tglx@kernel.org>, Will Deacon <will@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	Mark Rutland <mark.rutland@arm.com>, Radu Rendec <radu@rendec.net>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v10 04/13] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Message-ID: <20261201152527.GI1856591@ziepe.ca>
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-5-aneesh.kumar@kernel.org>
 <awQd81MwZqi55gf8@arm.com>
 <yq5aa4mybbmv.fsf@kernel.org>
 <20261124134621.GI9566@ziepe.ca>
 <awhVoDXluqpncgcd@arm.com>
 <yq5ao6b83o6y.fsf@kernel.org>
 <20261201132156.GC1856591@ziepe.ca>
 <yq5a5wxd5an6.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5a5wxd5an6.fsf@kernel.org>
X-Rspamd-Queue-Id: D82DD4000B
X-Stat-Signature: xs4n8qcguq7qr3gx3gnoonqq75eij9ye
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796138729-781368
X-HE-Meta: U2FsdGVkX1/bRYZYWmejSCWbXe/WPORW2ZmH6+hCRcNrEfCGyt25JWWxghT9K5ME2jl9juWoNTVUIHQXzQSGEgTFg4Ifr1VNy2WwX/nV0YgpWHIoq3Qgv3aTAM+82SDM4VHKvOreHWpqIpV/9yN///4pgy6jRtQLG0GiiOgCQe64F11hpPvLXpPWvPiHq3ip61sFC3IMyzDZcJkJ2mbZgSyxGpYIUEtwWiDpysRHz/pfUv6WWhXoUFkap791KS6Ga8jKjZwEgiMC4wIpZ8dWYJqm6xx5yRf+0hMDPjz2/V1Ptz4SDZEiDq8ntTjBs3n1n7+E7mGB0Iy/HW3Lnj8F264H/3QKOSNyGxsZGjNmdn/gGZPacpswsWYAMPbIWD8hjYwYCoToETLgldXOm/UdHugvUA9tHN+K1uB+fk0m8Ng4EqvsNKqryReixy0ygvCX6hY4Y6820yLD0S9E3EBgJs5J+yLTBHDGnAVraQAArmdDOMcVxPc22CXxoDYSLI+EXSdQ1Jv5jQyF+q3PYJFZD8f5sYrVPjWAadDdLgghxkEd0PLju2daxFrbTEsLBAxnSKfgh1Pia+rDnBI9fQ8ATcxLax61h84X6wBwOYyI+D1fZzZRnFBG/TE4r2wb6tVN9mNoKtjVqGZp0/+Iwugv8CIXyTtSjwibvdU7nr9rY8mvAxSrEx08HYDPQvV0haRhH482stgYXteKalH8DVX6A0s8eL+r+/M9SQlKbkeJRfcklThtKti1fCm0Uqu5RRIKAdna1L0ZSiIv7jw22hqPH6Wfs81LWO1KE300i5QyZB/BAjQjAu9Ptpi/xSeKLzKr7eD9vSAIILrWq/Hj9wLA2n0ZoTi4uG6KVyMxzNvuNeI812u1Q78dEaoDRgCZXXuZZdLNMaOipoRGbiMeCHW5hEeDDOntUJ+ESiv1KaFNU4iy4JjGVI5rm8iEF/eK8Rp8687ip7i/y0AW85Ln3V1
 0BuW6Xbx
 BEMpComaFEOGTvCExTHICLZED4Ar4KEUXvLmscgpxLUD4gpRJmzPINHgu23DFeU2Yhdn1pS/oC3kAbSful8ZPDCpZMM8eLDH/C7DHBQtngaKryDV3DC2+i4b4CZt/yHH0a24RDjxxn64qWsKou0TWrhWhGD+aa60Rpvioopeeiqh6jT1AgrXAQNM7PfDtglJBH9jfD/dHK6ZGVYjtY/hlnBnWipprIUrk1meOb5CsRZjgvbAvvtrbpRNjn/sQKXeF3dxRgrqjnvEzCFUrHfZfs42cCloltTRhG6SmkqCvsv5snGvLdm8mTscj9WbBC22z6dfWTNdNHFU9S+r/oKcKNwnnTKcpEfMe3OrUPkoYlPSIEBOiy7ZTmiNAZt7/qjvxSiq6drVfjZvrS09m8N0onrHO/8Y+hNt7+uSKY877WMvqkeqJTZdbxcxZds9T8sl+tuLdU+cRWkxab2LSminsjR/sRL4TI6VLIoRX4siQkuAfUZJ1kQqpTsHzki1w4cqm+FSBjzJEP5oZqRvvk14E3Kw4jZuYonC1h4BG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 08:08:21PM +0530, Aneesh Kumar K.V wrote:

> Yes, the allocation size is a power-of-two multiple of the sharing
> granule, since the sharing granule is itself a power-of-two multiple of
> PAGE_SIZE. However, is that the clearest way to document it? The code
> does:
> 
> 	cc_shared_round_size(len, &size);
> 	order = get_order(size);
> 	page = alloc_pages(gfp, order);
> 
> Would it be clearer to describe the returned alignment in terms of
> PAGE_SIZE and the resulting order?

The API is "The alocation is aligned to the request size".

You can mention it is over allocated to fit the platform's
shared/private granule so is very ineffecitient for small allocations.

> The ITS code already sizes its requests assuming that the allocator
> returns memory aligned to the allocation size. Since the new allocator
> preserves that guarantee, I thought those requests would continue to
> meet the ITS alignment requirements.

Sounds great

Jason

