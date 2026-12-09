Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B34C2606A6A2
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=ADYdLREE
Received: by kanga.kvack.org (Postfix)
	id D8F836B05B2; Wed,  9 Dec 2026 11:04:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3F936B05B3; Wed,  9 Dec 2026 11:04:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2E626B05B4; Wed,  9 Dec 2026 11:04:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A4CDC6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:04:55 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2214280466
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:04:54 +0000 (UTC)
X-FDA: 85524918108.13.CBEF42C
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf03.hostedemail.com (Postfix) with ESMTP id D24822001D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:04:51 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=ADYdLREE;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf03.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796832292;
	b=Y/K257LbfQCJxNNBfcRL4OGmf9LV91CEVMcAhpjkdoSfdvzWU0tIORZFwPP+fXaa8/dJs9
	Xx2GOivd1LivUfmIzXiAuLTAo0/QHfaF81ChW4+abJZHd+lzE1EusvEMDJU1Fu/4WNIHRv
	wgM2M+tNuYx2jvwFtZ3j/Ham9NVzS4A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796832292;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZPB7r2YHHCOniEvjIHqC2iP4qBQsaG9OEcDdOUUhrXI=;
	b=nxJPHYQui8ndMBNuP0/V0PL3rRSntBACmG1N6fzICQBrx/iMbw8+u2em77VRc37eNspeuH
	bRlpau6JUrhakH54un7CElyFZciN11ty37JRMaHv3QaqsPezXpkG7064EprPLDa6TzrFU7
	FJXDhOA3r737sz0BOAD3+GDnvAXW9FE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=ADYdLREE;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf03.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id A783B40E0268;
	Wed,  9 Dec 2026 16:04:48 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id b48BPOLk8cvc; Wed,  9 Dec 2026 16:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796832285; bh=ZPB7r2YHHCOniEvjIHqC2iP4qBQsaG9OEcDdOUUhrXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ADYdLREEDY/wEEdNY5xloPsVyjY4yczRUvl1FAsHPFTH0rLrImzNNhXx1N2gRY33p
	 W8rOXJK6k9bPF9xRviPEoF+YGB31jWOIfnL9ftWLMo4P7PCLgoczrbugQF+7qc53Og
	 Cmk7PA/bpAk2ek6TGYElQtLNATa5a+nvQWRXnaTY1D08Aqq6yQxCFNw8SyoUUPOFcl
	 wEkjtAcwD4WyZixd80P7Vz1V1eIaQFxN1z56XXS5sCAn0Ruaa7NyD6rpX2Yti7gebi
	 g20Lf8+Wh2V20g4QlPGV7fBp0CVg2mFazPt1PMKIIjTJycSR74EUH1TYBOFwB2vJGZ
	 h6mbiE+DpduDwE8SZgF9klnuEMIHaRdXPeU1GFMQKfQg8Y1LHqfGOa7TCwzNfAO9Nu
	 UJw1ss39eLesIkt0nSA91gUY9zLZa7yUjU5W9EJ8oYPVJZYkQdBNsB40iAqZJaSuk4
	 yFNgyfAUFSzSrao659Y1ovQQ2ij7DHlCf31/qKRG2mClS4pfx6365kFpzurlCrel5O
	 qXEat6HxelZJgdViCI8OvQOluaHOTDm8Z8L/UyNbxMtSmbp8Os+PS9xVt+3zoVZRze
	 zGADi9bC3Y50CA15/+Su8BdjmOWs3Q9+ts2te5R+3DW7w9AROZcIT1pae5F5gcjqmL
	 mZsAHOgOLNwMKG/q/JkR8+Zg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 6A0B640E0244;
	Wed,  9 Dec 2026 16:04:02 +0000 (UTC)
Date: Wed, 9 Dec 2026 08:03:59 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5a1p7qud3z.fsf@kernel.org>
X-Stat-Signature: q7z113jtbydapcfw5f6kow1qedciw87k
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D24822001D
X-Rspamd-Server: rspam07
X-HE-Tag: 1796832291-844216
X-HE-Meta: U2FsdGVkX19boeBbVN877y/6aTGafjUCHZiAGkH28eRsGXlDHUpUpfKlhlCgVEnKp3BNfOL5w9Fhlsg8p7mIk5mPFJIk+gExxsMOEmLglHZCJueuOgvtOWTCbXiSORXoDynBkEn+8EIRcT8gbD+7ZDCCGFy0hC6X1YtfEWLH3LQS0L6MtZci95UKX/+384aOfLWVGLsS8yYRZWYheBENO1uh8Ffvd5ybWJxZwoeSd4JzHLIqH6FotxobwK0Bth0GikCoadcfju3qu67FYHMLif3wHRhIQSXEps/03iCvgSCD4bPxmcSK2LD2FNgApDe78k4rrEGlkH96ZZ4dVa7lD6xL66Hx9K4QDyCwV3ZqQU9+XQAWzbm4J97aYRg5y1GLLMfa7Tf34s7enwZK9BE66+2IibTkVgaMY4NCgNE3od/SybTSt9a9esv/HhAhG7lVNpwz2TV4Ajrp3hJwz9Ug5HkrfQA4Qv4m1jE+prKtjtDK9cENiRF4sjt/wVIxQgW7cYIG0A2j91FEIZHJzA6LssPyChd8DR/twuxrs1YvoY148g4yBTtzLNAA53XVE58sW3PCByQoxwOxp4Cxx9YAyq2blX4HdYbKKSoH3dghtyRvGfJt3p8znhe4i44GtYbFyeh3RH8OYzn2Cqw2wTWGlUgSCLFKkDxG0FoDWsvXwhYgMLsW34Ko7o35Na2ZJRsVOqYdTSXjTY2yQi+55mZA9OMol2x3x1qzxaRJiUnxwefl76eOcShvODTXu32I+NA0/kgtz2qbLniLLCnjzIBxjwJ9LdxnGldJsM3xyPn6LaX3OUKv7HkWXfKBK7azuDmPixoo4ZXZ3TlGmT4ToLe9tS1Nh13WKk8qFPsB8H6md9NasBNyn9tzzBSMO8QPLlgK3Gv7UJOwRRxgcoGJkTE1hjI+zDT2uzfQK2/S0Kf5S/qaVdms6xPKg4Xtc6HPaJ/s1PTmpms6fYA2J9q/NQ0
 HuvXrm8Q
 tl0HfMd1sGjNS9bruC3+7PJfsdC4NsDlhCSwYLHcWx1B+fa2M3r+ReAJYrPFIvEzJPVUVvnXWcGcOAfKJ0qQu+yE6fm9N7xcfv1hqvaB9YOjfoSv/ei5+a2H9rv9Nw7iB/iG6bqqXQjo1/nexWt4VewoSwixTLMMHApBiOYTGous48WjW4gkmooNZ52Yz3ZZsVZpGqtT9GzBJMovyP8okWVT/WGxVpUiOq0wLJS3BD/HCuAAXFe9Y+ryw2adh2rOuYzQkFyt9IJMr6wIM0GX7l+NhXShJOF0KPKacjYH+xy0NNcltyPhEBJTINQYAsD2fGf14ScksKxHrWq7Xo8L0cERSwfflTg/bKVknFgkryd3HsK/zTdoC6bUWfQUr7pxJfMPj4m+0AYVGv6xU18w7UP/XH7VaX3DQmRCYKy3G954h+MILlWnRgdK18oE84JcTu95m
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 12:58:32PM +0530, Aneesh Kumar K.V wrote:
> For x86, clearing after __set_memory_enc_dec() succeeds ensures that the
> final shared mapping contains zeros.

Sounds to me like something you decided. And you're changing the behavior of
an interface which might not need to zero the memory. Instead of adding the
*choice* for callers of that interface to make and not touch existing users.

Or better yet do explicit clearing calls where it is absolutely needed.

So no, not what you're doing now.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

