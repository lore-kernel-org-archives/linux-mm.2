Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A22B2606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 06:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=R/7oKF8c
Received: by kanga.kvack.org (Postfix)
	id 9CECD6B00EF; Sun, 13 Dec 2026 01:41:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97FAF6B05B1; Sun, 13 Dec 2026 01:41:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 848AA6B05B2; Sun, 13 Dec 2026 01:41:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1CECD6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:41:55 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 845CBA8A36
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:41:54 +0000 (UTC)
X-FDA: 85538014548.11.BC032B9
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf13.hostedemail.com (Postfix) with ESMTP id 37BC420008
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:41:52 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b="R/7oKF8c";
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf13.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797144112;
	b=RCXfk6i2cbJbyl9tF1b6uRHGhWAJY5dCizIdm10GVKunsQNRXGHIozKa8P6xgI5rzb8wUl
	YuOPgvGMrc5xLbRJVdGSsWo3itqhhwlI/eZPSivTTZ8bh2NMOaCVPNY44gY8kYZSbcteut
	DHLNTfcKCx1a2bqaF/cgQ0lPawkCkQo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797144112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wQe0p+ZZnbFstJcxRz+A45n6/J29+3Zj8tmhIlPY7js=;
	b=XbAbin67UQA597D5kGF39LUkl+z+13plYvOMC0GLSnDs8bwR35SF+Ssu6gU7OQyKwUdXId
	DYGCrjSIu07Y3cvDuz3lknF+41/kslGnlYqWXBMcpZkf/7AH/D3YxJHiD1+2dVOp/dk3Zi
	QU+gwqD+CvMXiaHhmBj6FKI2O7APVz0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b="R/7oKF8c";
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf13.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8801640E00DC;
	Sun, 13 Dec 2026 06:41:48 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id EXJFmNiEDy-u; Sun, 13 Dec 2026 06:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797144105; bh=wQe0p+ZZnbFstJcxRz+A45n6/J29+3Zj8tmhIlPY7js=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=R/7oKF8cS1RtfsSucgLu4JvzuxPEkP1OrVly/N+d0UteagGWsaoe8mW6zSLJFZO0F
	 pIV6R152QxAoDod3Ao6Zf3knZJOZW2oeGRBjJ8KQP6u6gkTwWJk5risIM7OlgLaq+8
	 nsla4Vi35aIRMgAMZYiquyvp3Z5N13qh6NR/QKtVw45tEgPBEqsPIA32NIKLOMSoc8
	 92KIMX/IMszYOYD9nAyJcqZUDWSxn+Dxg+h0cHhquUmLO50Lq7gE3hEobOkxFFnJVV
	 lDtagrV1OfHF9w6pz1VulJAdF43MFxc3b1nKqVokqdkIM/j4ZvQKdZczkxuwTAD1m0
	 qqfENw+50dvZ/bPTR2nnqebnv5mWz5sN78kFx9eheVSGKx/I8KpvKxmwu0RGRa/qUC
	 /bFeIaglP4n/RpB/ASV4am0SJo3rHEHQD8z1qI/MxBoDgEOKWhL06LKMTphXxXjX1h
	 VXljA/uw3PZ44kF1AZBMmFZyqIfx9dMxeS5l1lciWtD4rFuxRJCMV8bFuvj30d4au2
	 B1gXGQwoxR1CcqBRBwbsz03wsQFImLAVJKhajE6vNeXH73srYaZs74hlUI71iFcSc2
	 OJzqmGvEGw6Dv5IcweQ7SFLHOLuqXHYJrx7Pqkl6lAlNjHNqqUCv3Aix5J6b+zLIDS
	 abdQehNnL2VtfX8qrXXpjpIc=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 618AB40E00B8;
	Sun, 13 Dec 2026 06:41:02 +0000 (UTC)
Date: Sat, 12 Dec 2026 22:40:59 -0800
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
Message-ID: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5acxr5ra33.fsf@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9876s18nfoiz9gp57rmb5dmfwegedecp
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 37BC420008
X-HE-Tag: 1797144112-324586
X-HE-Meta: U2FsdGVkX18kF5YGwL2inIJUVaareKFYQP+b7Id87HK/glQXA4uBxnbj70OWEIwEuZN2CikYMuDLDKUThKXoA1q8LmNT2A7hD6qcGaIFA2C+wAudBmoksWQYL9j5/+wrltcdQh7/aVUFHkQRJPyfci5U7zmPah0f3cIWFGkkTUR2k7xxe46GSe3XvD/8KXG7kirkPoyAPMVzY6NkSNJqwE6i9DJc6zi5JyfxK5T15cTO9ajzmeKfm+fHE8zsXzXMIY5nXJVGD1Y5Ef3iAfKoQiWuiCLbZBUTN0rsp6dHyER4uxWj2I5jAMqzYgSNSkEuh0dGEINqV9Sn1REpb8TIB56Zpts9RFc+wvpD5TX4pyyGro4wAM9Hmw7GRGKoQ75KV7DcykrQzXdDdetnlr+Ytrmk5d1aV5pbg9bvunaEZTHySU8/cw1NF5zTEZZTpTGFZLqXkm5Fa7AcQsXs6be6xtX7iA0gEyvYtYxdifKgMcRM9Of7f2mhpwFuDl3u0o2xDRpUf4QsYQbgBxK3kSL9Po5qQDxNIr+Vqz+N+L8+Rv1MQubXyAqQwPktiTZHRIiJKicOxu0Ot4skem9RKUclHbe2mjlq2e2QYM1uiUViB3Fxhi9+Uj7jLtWXO8xhNdE5SigisHLvZIZBRQCa/qKnuk9lbca7DV201X26EaX9IKpk6ontMc+gOvs0KqsxQTz/lUyXpFgXxidygUYyr4Nar9hLYVnPSuIK0Wcpxd0Wjm6z0/PfxBYIq1ltry9RLhCiHbh4LrBm9XA0bvGLvNbwas5IGCOMTQMbuzAohzeZU/hAVddEfl66Xm9NZdmTwUsYusg0qD/4Ip16h+7EtMlC2xIdcKtDkwqI1GkCNmb7dDc6WvI8JFQ1Qm6w6UqVdqJ6NAdU0FI6EfvhSfg8VtL/uFKPVHg/CV7ReIBcQZngWjywkxZ9Ue1KRd2EROLLTEe9N7E/lZcBLdnX4zKArsp
 DdZQGXNM
 GV1SmM6GE8h39hue7mxm/8WsRDmrR1wSymgYzTFdgDswtOTKUpbrFmcELoBvZ2iSd9KpVLTFvLt0jUo94tXAfmxUZd0CBYh3k/JBfo/qlKig5+HzAS7iF+pXxKE6kwbR6EirmbXOVu6yf9h9k9G0C455/ptCqG3ypMc8rMFCdfBI6/A/UDqITK97h+tEBflX+XYDPoG6PXX677FPZ1fstap7IPDj0LiWndMLCciRyu7AWIzheIX2wATAzxEQ2rL7cvMRZSFT9AfIPE3gYhFGws6WQNxiit8Cf+582fhWq5UC7Qrh3YHWtluKnyifP+ou4rTQh3C9YjeNVCzkfPGz3hvE3FvTqJUsGS+2epO/YLUB4WEPC0kERV+noQdXEKKJ+VZkJI0U52OTS9J4QbCH1brB0loj3Ik7TxyoD52DB9a+HnTlsqf7GAbHBYbvP8rIHZsCb062QaXz4YmqBXotNM38HEnjTuiWpq5gpXlOZ/BPANLNXaT0cVZuDsUMp0FQQC3kZvtGumB78k1A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
> The followup discussion suggsted always zeroing in the backend as the
> simpler approach, with a separate API for content-preserving sharing if
> needed.

What about those who do not have to or do not need to or want to pay the perf
cost of zeroing memory?

We don't shove mandatory and unnecessary perf overhead down the throat of
callers no matter how much you talk procedurals here.

Yes, it should be a very simple explanation why you absolutely must clear
decrypted memory unconditionally. However, all I have received are some
handwavy pointers to some threads...

So NAK.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

