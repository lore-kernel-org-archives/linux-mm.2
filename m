Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D29EE606A324
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 02:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=kDO4Fb5/
Received: by kanga.kvack.org (Postfix)
	id DCB646B00EF; Wed, 16 Dec 2026 21:43:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7CF36B05B1; Wed, 16 Dec 2026 21:43:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C928B6B05B2; Wed, 16 Dec 2026 21:43:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A98156B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:43:35 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B774416019D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:43:33 +0000 (UTC)
X-FDA: 85551929106.29.BE46709
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf21.hostedemail.com (Postfix) with ESMTP id 88B091C0013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:43:31 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b="kDO4Fb5/";
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf21.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797475412;
	b=bo2aXJ5WotEPnzwlDNehovmS07m5GK0kLdPJGBjUNtdYB/qm9CPETgUsXadfL14v82ucyA
	YikfSe9NIAipzNtOCoW5VNm+EpL62PsLZVZel7UqdxVtZL8KU85k7JkOhPYff7kCHu5Bvk
	PR7sj1TIg4vP1SHl5nP2R1Uzu2JAL5Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797475412;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=00TcMcEbzAONhh3xJe92pybKWpuuMq8IKzo0SzpfJVI=;
	b=wB9OjIAbQJH2YLvLFMWMXJN7Pa/+UB/PKom8BLsm1DydCnPJut2uOSBoVDPYDnxpXr0or5
	PaoZk7vRsXJu6sLhqhsPjp1kY284pzEmHJsvKQ1gRt7P2RVp7MrDFdlcFa57UQ6U0T+oJ0
	2O9c0G7jQqxouWjLtnTRJWUSnpMHK7c=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b="kDO4Fb5/";
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf21.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id A4C0840E021D;
	Thu, 17 Dec 2026 02:43:28 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id xCpwEfD97n6o; Thu, 17 Dec 2026 02:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797475405; bh=00TcMcEbzAONhh3xJe92pybKWpuuMq8IKzo0SzpfJVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kDO4Fb5/FySD2oS0YEpqauUpVa7qHup8MX3HBzkF7nZ79hr4kbEuIFWNbVTrTCbTQ
	 8aSiiQ5P5mTSXJp4Ha2WD0XJnfV2xdTOaEpBt8JUEhOnhsN0dc5F0tSQNdlBuLuOw4
	 m1TaZWuS5RU9Vl2J6TCF/TPAolvBhbtdHso1XgLEr3zYp6BaQYAc6zE8DkICcRl6Kf
	 j7yQ16dZyIYRd3fwd7gpjCd+aUQkph67GSu9CPqWFGJ0wH8vSCkPegj3LFP/PxAryT
	 oxmFw+YnXRjtgaLiK7W3slGc5jH6hyELUzz2lojY/92CrdZ4oL+k37/piU9iG7pIYQ
	 CaB8Bj1OXE4ABDzfXDfEasEWgcpHPrSYW7RvPgKl6eb8alncS3V/SuETXE6Kyu6VSM
	 JFIpY7+KgyQd2tatQxh5CLErJLTPKjPmfb6qtgy8hkuAvnr+kkSVOLwVUX50TCrGPJ
	 ND9FTWUCj14JllzcoRvCeTg4ZEFgmP393zuzfXDF++p3hjy5PPeRt5gMBpQ1Agabeo
	 X5KIS4wgaGL/flqpGvrrBzlQVw9aW8KOkcUsw+FsmGcTtXQjXz4+IVns85cEMzhZlc
	 0U/8B97uy3h8JXAwN9uYNTSw9jFWUI2cCM4IdCwX/UwHB+vFEWSOHFS8TS6exBA+Ql
	 bxYyk+Vk6IT2nZ3NbYaN+1+M=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 8AA0C40E01B4;
	Thu, 17 Dec 2026 02:42:41 +0000 (UTC)
Date: Wed, 16 Dec 2026 18:42:38 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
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
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5aecbhk4hk.fsf@kernel.org>
X-Stat-Signature: x7q54haysdh36851crhfd5eh8rzh3bjr
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 88B091C0013
X-HE-Tag: 1797475411-624688
X-HE-Meta: U2FsdGVkX1+kAFN1hsxDdXZsSxRlRX1i6LLhgdBFI21yEsCvgwe2bmgRcuGdAoPDc5/ghd6Bxc6k7lHfuQwgTH2PN/3n7ViT40Rtsx2YPx0x7PdMnqmG/BgRGvN4+f5YQywh8Cfd2OBJnwUdCTmgJ/7/cvnMIx1Tx2lARZuQ42tIEeSg+bwYOrYsBf93i4ktkdikynk2aEqVeABBitPRdIsPxpOVifzzmfMXarAbEEQ/vZ38OAE0cwXHTalZyhv/wO/X8QXLVpJzAUXghkdrAv4ZmsluJLfBvj3f22+gSlnv9c5KtTmQeXVjACrZ2Bhjy2FmOffjNeTa7DNk6QfMP4ZU4mMF2kyvCSep2UMYDe18hr+fOhUTOaI2Jr49N6M/0TaccYbRU9J9z1FawUNo6tykeMwRdL2GNdyrpJCGDfWw0chgoKhjfbqzMPSbHFfFdKA7NA8OFoCGqgEKYJ5H8JVWtPrq7Cnf9C/pmxCj7nEkwYkw/1mNhQIQwsZoY76xUf7PqBUWpkp2n6TmVuh5Bm3Mf7ICdf82HVziu6/N91D0QuYLoOz9riMiP0EiLMBm5oFO/MvDVOZynXmfghJq5lYOELbLP2Ra4uWkVSKu/FkpTyESZUD3BVwpxhWBnZ2/tRmNXGEY7Mmlc6RFPfeidvXsgI/nH3hEtxAM5z7yxDlQUVnH+wR3LKQowuODvHKexee+repLKj589LhzX340sY1oqPvlxyrT+Skfvqi6nLFxbHni1L+QLTeGqK4YYHuK9G7C7VeHDay3P/4g5XFjEQgRGNGkINnb6DlMl/kRXupW+3xVJ2ePz38fWLL6B/SEIiQW4F/R3DUGvRWymuhU1pjloOEkwlPjmmnvgS8Fx9txK2cwIL/z5WXvmOrMBNJHiiPtvLiauM6pNHzpasgR8urbE69qe8870QWDkdcPUfWBQZPt1YXAhOjlKuYG7q+DpVy/4xUY6eezXshgeQm
 LuTxtbkP
 WdPfL34WoBiT9ndSAaeLarYRrFXHOULDPcENp2YWonh3su6yVWJHmz565LutBW+iSPo4wSP0O6AuMd0tVTeRaIFAFjFTiVTR9F1eJ9oYUZz1KuchZAJqL9Di+uNbxK/aiTlTloQGn4UfAPigqObg+yy2MY0YG64G5E6wUQsW93DKF7xSxJcyEh5QCuaDgBwm1aXG8GsUL5E0/CZaVo3hn71BbAZYJcV05CSmDXYvdUp7hsov5KzKLMWK+UiR6P1Q5CSOSVpJcU9zHdkGk1lbBLxFihg+GPgmJKD/l4pro9/IKkBlDhIlD/De4jzfu6MHKebaqccYWOWQoap+8aYZtdqhn7xhQ59UTmCj+bLFsZ9yPv7TqRVSsr2Ri3Hg1FgmN/LsAjEthGOU+d6TVVQoekx7l7/QjcZaR1ERbBSjD0k6kqGokoztPssN5Lcmxq/ny/pUiAbuzw6z01fRnXKw+srVJkfgWGBqtbV35wwkdgJoVPHJoDciAgkXxMeml+Gk3byyY5Q4HcRkLK7Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
> I meant the CoCo firmware stack. As you can see from the existing x86
> callers that need zeroed memory, they do memset() after a
> private-to-shared conversion because the conversion can modify the
> contents.

What CoCo firmware stack and what does that have to do with zeroed memory?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

