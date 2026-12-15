Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 741AF606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fifTbgEq
Received: by kanga.kvack.org (Postfix)
	id CCF216B05B2; Tue, 15 Dec 2026 16:43:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C52F86B05B3; Tue, 15 Dec 2026 16:43:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B1AED6B05B4; Tue, 15 Dec 2026 16:43:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 87E856B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 072CDA83D7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:43:55 +0000 (UTC)
X-FDA: 85547545230.01.CA4690E
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf03.hostedemail.com (Postfix) with ESMTP id CC62920015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:43:52 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=fifTbgEq;
	spf=pass (imf03.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371033;
	b=xT9atDFBf09HCg5xy/23udBX/ZysT4j98WapUZpT5sZLybVh3Ad+STnayjnJcvKHkU/MPd
	l9+VxxG+JfVvnnIhT4+Ax0jQOFWJh7lHj+PoHr+/9+34+qkNfh2vV2Nilkwep+wwgYF1z5
	PX9yCK9yxuDbVTB8TSNkD3ywmCsEBJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371033;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G2YIxl464PIDDYPjDMor1fzJYcELCQzOx0IYuMHdSYA=;
	b=O4B5GzNxvRVI1eARVffcZ6D1kzmU9jfFse9jlafq6tdXmnnOLBeGRd8ypWBBCk16CmtyIf
	OSgKUddrLSfaS7TlHN/rOPjySlaB1bCUVJ4swQRVfBJjRD3CuJvrKCtSIkkkHGbJha1E5C
	Hn71tCGNWqlYjtiFxQocaOE6ctWxGaw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=fifTbgEq;
	spf=pass (imf03.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id EB7AE40E021D;
	Tue, 15 Dec 2026 21:43:49 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id bPr_Qg5zY02i; Tue, 15 Dec 2026 21:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797371026; bh=G2YIxl464PIDDYPjDMor1fzJYcELCQzOx0IYuMHdSYA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fifTbgEqaeAVyOyfFpOPMC5YVsbi82SIYvPb0TGy0104Ngq64ON87BkvzB+guNF89
	 mA9u4Ntdf+UIvlOPMihk4bInCmeEK8R/vevB1txBWKx/TRLul4pfJISkGdRnvBsKRM
	 IP5aviZ5R03J58NpiCTdRD/qQEUK0z54xg4QHg+Cna/w86ukuX1XHWYIrG/xKQuAxx
	 oEkjQi7JfKNUcmbYALQv/f8OB/qRdHmUYX0Y+X4+i7DSLSk4+apVDaMTECAc9xYYmq
	 HKJ83jaCu3W3+noOQuvwszag/PargdL8LrYMNfbvlEtivS9wasVsswDEHzcFo/4u7Y
	 RuseWl/lpaYNO+A5lK5/09YlHdb6kP5r9pXjRO00gkvehEone3jhye9BAKoqHgpOu1
	 mSC3HMasj1NzTp5MXiyTYB+GYKAFmwGdP7RxLLc6CLB+iwMev37xPh66soSlNdXBlU
	 xrdV+15AN7SdMMBJ+hpMYHesDvIHRE5zeegcglNf7B4j5LStfqAa04Ay7cGy+f3ado
	 Ws2tGCPE725aNPkVzVW5UONa5EEpR60JLseMRbwVOTXHei3xQablvyyJjNaZm+dYku
	 x1/uCFfTSljG46fMEbZ02gOOn++GXnk+xJgnEMYhD17gEieOdbd7oh5O0y66U5iJQ9
	 kmvMywsKMZABCMCZvFsx5fx8=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id 55E3440E023A; Tue, 15 Dec 2026 21:43:46 +0000 (UTC)
Date: Tue, 15 Dec 2026 21:43:46 +0000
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
Message-ID: <20261215214346.GCayG0koH39qO5YH67@fat_crate.local>
References: <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
 <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
 <yq5ase00344m.fsf@kernel.org>
 <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
 <yq5ald5s2x7i.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5ald5s2x7i.fsf@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CC62920015
X-Rspam-User:
X-Stat-Signature: 8dd5rnafetxbctu9qwoo5youmwtu16ou
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797371032-541013
X-HE-Meta: U2FsdGVkX199yE44kaVuxphRPvXZZz3sDzO6duVTdBb0IxIjpZyx3aAcEa9MyOUTvcUvRPZxp1jDU5cFAzlmqZtO/mPIOZspVYJCVB2JppofYxGHho+kM5tF+c/AfHULtXmdyZHBtsgZr8RnvnPDNL3295lSVwOkCW+rc52jOon2OMLfPxdmb1uxkosOy13qQ5JP0wqLidYZdAFw1DH5xGi45n8ffjfAlcCiykhagGphgNpnKnXk2lgCYoNc/v0/dsC/hE1U2IeXtdESGR0P6NtKHUxaF8nM1INUbaOdfTJXKVdbl3X+cPsRPx6CtEhVQs31poYqYZayUBzyVglexlrjNLj3nzUU4d0zRqruVsNRPK9ISarytn1k4WX2dry8P1mUSBXo4oh2xOWE4Xopk9V1jMASUsXnOZ7dzDtC7FSdrgsbl///BdjC5FKxcQtxrTlr1QScWKB5/FA3Hn/nQLuxcqIMAAEU7qz2QY5URooGmjNRTrbNkGbVQU7i1AD7ybc+IisFY7R1WN98vWAAINnLLMT+ViWQPhySUz1G/Fy/84Rwq/cpjL95y87QBjze6uyi6cox/Z3raqDzvU+kHNG99YQYt4DCmcadIKN/PdpcRZNNHYse5Z/YWUAllB11X7N9p3oto0c/e5FbbpP9Q+LdRki720YQmNL7cIdSgiR9i15i7BtxbyPsF79/uyeitb/2BIJGAUpObghCtXS/e0OcLuzZWC3AUAc5KuX/xBwrU6n4hFvqR8hcbpNISi5tl8qvG/kuqit8uleSggOnii7cGtHFWBOp4LZsM9eZlpFV9rCrRuNdzOllvGP2I4J2kzZ3R7D+jwrGOTSs6mzE5ufAw3JzHXwMmGr3pW5PR5fI0AIJzBN94QqXMVD0pg9q4SXqOJKxkW0/ujFhOpl189swQL3wPKbyaTwk41q0g5d8KNrG3PVfaP06PdpnaX4OsjzoyCnB7gBLceIIyQ4
 cs7J4UVP
 jDpBP/5Tv4RiwP3YX0Khij/WzzwxHOFMkGaEG6WbE0oO4xd/+P15j+h4EVhv3ouWTNTo5pmZAlWkPYB/zbtEtzNHuAVaA8Hg4rCzTgV9WV41ZnfsA5QAXH1MQye9blSaciiiFqsqpT+zrYdD3fb/zeSnby+Eg861k8PqBVGstPGQ13oXw4kGY4+IIaWOTkDvX8jHCITXQEylgVu2fRLrC0H+3FjbUES2dEgkO63jSDaGJkdC0hWmf3avmE1HxDoEAbtJ2jr4vsxzRnvz9iWH64QEVWZywTnMZrGpf5MAZu8PKTQZmQItNwoXVfeh4UYJ/r3ntVN/+bJcJQBunuPz3g3AbcCeLdQgPjMdczA1MnBIkH+7VAIrG4Rn2cDjdOuFi2rSV29LjH0Ww+bd1TO+6lxS5AdtvuvOqUPTAEtsjdXCjOaEUkUdcdp2fHg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:49:03AM +0530, Aneesh Kumar K.V wrote:
> I have v12 ready to post. It splits the changes more finely and includes
> some of the x86-specific changes I discussed in my previous email. Would
> you prefer to review that version, or should I wait for your feedback on
> this series before posting it?

I can look at v12, that's fine.

On Mon, Dec 14, 2026 at 11:57:45AM +0530, Aneesh Kumar K.V wrote:
> The reason I avoided that approach is that we would need to add the new
> helper to all supported architectures, and there would be no users of
> set_memory_decrypted() outside x86 afterward. If you feel strongly about
> this, I can use arch_make_cc_shared() as the architecture helper and
> update the series accordingly.

If set_memory_decrypted() becomes x86-only, that's fine if the code has been
converted properly and you can't deal with x86 cases because you don't have
the hw, you can't test, ... that's fine, we will fix things up eventually.

Thx.

