Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52DA6606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 19:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TzHU+tzr
Received: by kanga.kvack.org (Postfix)
	id 2BEDC6B05B3; Mon, 21 Dec 2026 14:48:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2964E6B05B4; Mon, 21 Dec 2026 14:48:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 186DC6B05B5; Mon, 21 Dec 2026 14:48:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E246B6B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:47:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 50C3E1615DC
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:47:59 +0000 (UTC)
X-FDA: 85569025878.09.006AD63
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6A20B40003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:47:57 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=TzHU+tzr;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.222.177 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797882477;
	b=WzMnKn4naT+jR5T40ICDX5Sn64hSm0EGGn1gAU4SaGL/rT3niwKDuqu0aLO7segrnQRrT5
	rX1p+K4YKJMzAlTgm+dg5Lyg2ZT05vc00a7btBKzsh9crItm38+osmK2PL1QvlA+fmBtUA
	a5lO8JAGtgZvgl8fhZtaAN/5Ufyt6AI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797882477;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
	b=TyE84Erj36doQXwRS/14Jx4J7P7PmiYgoDke6+B7sWt5rHxHGw+Srt4hqpw6GDjRUUQrEY
	qjnHv+c7Zc3gcVz5TJpF6E4WMfcUf3yKVByGv/8Cry3kYqamZ4wpJZFTy9faTeqTZDla4R
	E1fdxmjRwavDn+MSGYdqmPTeyW3xiCU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=TzHU+tzr;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.222.177 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c95320a9fso574826285a.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797882476; x=1798487276; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=TzHU+tzrcBpblfVLn1T483PZy0Mpc2jLsZuoM4npaRv5qoIIlnK9wnLQQBPpiJeazA
         Fg8jkylAWJDcZh+55JtnqcfWv1/gACfhIjaCeI0k6HodO5S+a/NfZhaEriSdTfWnw+LM
         +MWgwIFzJtP+g7lyZdLURQ//jHuNpu9WVkypPXlq7kadPJcUuUS7WA6qx5g50FVhO15N
         YoK65G1VbT1hPzhRdd+dZSIJOLJ/n3g7ZrL8TiSgePED26+ZCwWmqXNuSRsMP7ORais/
         SQEO/yIpuPlMY1N2nVHDcytK3XU7fpNAt+luK9SWgzDC/0RauBaNcbcYuzVHEmCJCFdk
         GOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882476; x=1798487276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=lFBacxiGhm8YTo70uKVm1Pc+Krd0eq5GX7XbaHF5zUJndEXD7/LT3+t7yXPr74BBE2
         ESKkJrzVRNXXiUeS0b1fCuriDj5AGTC8AQIQ8968RcVk8PuxuZbktWhacbmzrFuX7EjJ
         bg+S5Amy+hpA/JvY/ikgU2Aw8eNE2m2XtmX2kfEf7UbwEO5qrvtDWmxO39fSP3+sVCYl
         PVj8AzUUql1LBf19sFsyub3ZGNpSX/g1fafN80gEkLwGluHIcmr13XFQKymK0EC7Fec3
         2yAujOO/pEjp0Z98ObTTiNNti/IgYLWDDWxXXX2RdeNdNnzQnM+giJfH3dM9H0rwsQ9Q
         /YeQ==
X-Forwarded-Encrypted: i=1; AL+hErE8DZjgqptZwSlW1NySeXB4LMMsLsbI57Wo7kcB/wZwWbzfnZA0/EbUqyv6jqwD+eihyFu5vIiYeA==@kvack.org
X-Gm-Message-State: AB4q+uGYg9bCUSBEaBR6z3/MQAnghCLP75CvOQE5oGU7JzOD1KMVdijv
	BItYsCKXGNd9zzWkdFkvH8DK84XcoDP2rLOH4+CNElb4/LWWCd+N+8rGRAXnaHpO470=
X-Gm-Gg: AZFdTZfX9oHljdrOaJj+93IXee4iy3rjP7SurZZFz/52LcVm9gp7P2TYy1guXkn+jjB
	mGgwQ8LKAEy+QneVLAgcsb/nDypt7UWV1QBMQyRmWISnZRAhKP3IKSJ0iF9h5usbPzjdmpJMLtJ
	Ox6uMxAgW7+Ri67fP5chP6oX24D+tw5HKx7T1LD5WC791AarA/DXjOQvSoYMRSUdM7R61nahTGO
	OnReoSkO4MgA8Q/1oeE2ZBzrfSpA/Fyg9yJhCL2MCPcGLP7QdEfRRL12tjw/pBCO8ohXSrX5DrG
	b4UJgwp8pbkqH8cgtMueHUPz2fI+H1R8PMn+GqfKnKqT+3FUFdRCc4ZfpjEdNyqxDFEn9/vIpHS
	CdXZdmfqonTGoJB+PutOCu2yVF97LfKbfZSsZnYu2g3lt8a8g3XuY7PbvgNFjrdwmGw8F5yIdvn
	cZxENbYuVy+cCKP/7gvyqKXygpUxQzAzOFRl/pcprWqzd/qn2zA5z3f0ukrIDRgWNBu5Ej9KM7C
	5PRb7a3amElELKb+h/CcugWtW2qsIem8y1jNdNgxGbdGdMsOEK043IAv90W9QN4P8k3P7I7IawT
	HFB94csNezaJr7B7UAGg0u91h6Tp+h41n1OjGiqycYX/Rzc6iGDKFFVDkaMu2kAVZqqmPcQeGsk
	+SK2WaQeXGxRu/aBmPENIuC48MRCZxLg=
X-Received: by 2002:a05:620a:44cc:b0:955:7112:6f8 with SMTP id af79cd13be357-95571121151mr329571385a.71.1797882476362;
        Mon, 21 Dec 2026 11:47:56 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm626413585a.13.2026.12.21.11.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:47:55 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjMR-00000001OJT-1BBs;
	Mon, 21 Dec 2026 15:47:55 -0400
Date: Mon, 21 Dec 2026 15:47:55 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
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
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
Message-ID: <20261221194755.GF134039@ziepe.ca>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
 <yq5av74rj4gm.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5av74rj4gm.fsf@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: pjhwuw61pwj91hj9ocdsrsojgdjszybf
X-Rspamd-Queue-Id: 6A20B40003
X-HE-Tag: 1797882477-112615
X-HE-Meta: U2FsdGVkX1/a34dwn9NCdb2qEEzzMzoPgg0YlrLFsryPUb3vCDwIEVKvIf119Jv3GbZaMThFCo60Y6m5KkeIdaXDwEeAIGbjHn6AeoqkOsZx9xqMEnu+31R6+tEs0t9PGRhK0jCPOYFKYWOMA5V+tlD8kJ7PqpcL8mi8FTtzV608wn1movR49mFGj3aOLFrEk7xRxlKSeOnahi91OYU9v3Fvw648ORXR1MHHlsUSrHRwSBHdQb+EQ8fuH/t7YFhSwkrlVxfGhwZ+Xuzm4rPV6A5ZhHZbKKRkrMl+nU/MYZc/yZyTNz23StJgc1aF94N0mq7egFv2W1H5dT/e5DakZ49Z50e31nqt8qjVuBScz17C3OBZ2zR+WKTio0Y1eVJ483XeTsGYNZVy0+gkiMCwNhSJZb49EZZHbUe+or4BvQeWYxKZT4vcm/QRVAwcH24YG+4d/OXY76pZVL10bzJ7CNXaMPMQO5sLkyRiCJ7+sRd8+dTReC6InCKFaK4JAA8TTllC/UZXRDMFePDGN4asJRRMtOTHlHdSGiAih+3DApUA/zGSMhr5K86KFD1+ZDljp3I8pTUsAoHJOXpAP0bliwWm+EX5xnIlg6hpi4XIrxZNWJcX5P6zeoHlnzSyqInBoEoFkkzde4D89nXlnBGRU+8RcD929VdDNhB/izMOqKAnTod2CoRYV4VPc0ZXdvys9XusOjyoGwT74xsRCwsgQfTe1Ix6HRyt8jkm5W1kGaLjn0ctukikldrnQt0DJGC8nV9PsUENRTkb0IeUFIdh9dJykIYZgTrv02NzLMJXnQRuOcF5rUsCi1h5d9nVzGj5PDx+AXJwQ1FKX6rOBa69Vl0ae7L63tgaD41soYxEmZIlZXrKk2CbunULqHxNgGeBNT0tFLxzH4rn01tCi7bXRA8O89sxkBu9pIu0aoxlJ33HwNWuH4wHVFpDJB+pw8JS4kmSbvzR/UetdR1UInp
 DE2tG68g
 3AbGfZgRj/m/oodEYm4YpvqBzOWjEF1ERkFW3zmt6uDLJWlZCVpXkdjKR+fHVAw4GL07D5+Gtphwyl60AkX5kaH0Jqxwy+nMW9Prp6gBmR2IUVt+xEzX1prH5hw+b90lxEyOlQR8O6TGxF2Hy6CK7ePgqKO80NIW8gvGcz2SxAysgvfxsYwUFgNd1pOPyR4rtpZuDia6CvBG0J+XN/8anG2CuP6W87YUTFCnpibqXIe2i4lQdeMCQURcf0PRYaciryItN7RK/3bDH5jFRO1gnzuDmUQrIqY09mYXy9/af2ZA4LGD1ZP/cYOpUzblWHPdCofWfmtjb/YasRX8r0QlOdEzvMVDmRpf8hlBfha60Lx6PSNsnPqUe+0AZkDovi5hu0I4Ew9gI+GfVPYtIZ2WVWAt1npPwfjnMhZI44OwcM+WjJpLE1wLN3QQDaM+dUdqBoonaW478GhENvVzXEHFBF3YV0rTxxhQomCs7X1lRBzBImosmkswlLI4BwQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 09:15:45PM +0530, Aneesh Kumar K.V wrote:
> "David Hildenbrand (Arm)" <david@kernel.org> writes:
> 
> > On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> >> 
> 
>  [ ... 300 lines skipped ... ] 
> 
> >>  mm/Makefile                                   |   1 +
> >>  mm/cc_shared.c                                | 245 ++++++++++++++++++
> >
> > Looking at the diff ... this feels misplaced in core-mm.
> >
> > As discussed off-list, it's just a coco-specific wrapper around the basic page
> > allocator interface.
> >
> > Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> > not doable, something new in virt/coco ?
> >
> > Long story short: I don't think core-mm should be involved in this :)
> 
> How about moving the allocator code to drivers/virt/coco/page_alloc.c?

It seems weird to put an allocator that alot of built in code will use in a
drivers/ directory..

So I'd go to virt/lib/ probably

Jason

