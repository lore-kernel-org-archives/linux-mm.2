Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF613606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=H2jwLVQn
Received: by kanga.kvack.org (Postfix)
	id C7A236B05B3; Wed,  9 Dec 2026 01:50:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C2B6D6B05B5; Wed,  9 Dec 2026 01:50:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B412A6B05BD; Wed,  9 Dec 2026 01:50:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 996A76B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:50:50 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A54C61202DF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:50:49 +0000 (UTC)
X-FDA: 85523521818.15.F2BD438
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf28.hostedemail.com (Postfix) with ESMTP id 57702C000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:50:47 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=H2jwLVQn;
	spf=pass (imf28.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796799048;
	b=acn8qn4JaXwkgkGqT3EX4sKFNvEVuK7nhKwr9xMXgAtgx1KS0Hc0JjP/0C1wjAuPxDJcro
	Y+SUU9DVUp7wqHMf6BWWCr5jFA/Yq8iTlO34FVMO6ZSa9rOajvb2DRmGvQpVMvhXh3Njfm
	NgQOqp3NI7zF4oYskMhzQrp34zkpiUs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796799048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=616q+PFiJoDWa4hzaY0nl5CWpT0ScGV9Ibz03EZ6Nc0=;
	b=zmrU2x1YENkVtktpeOlHOmrTzMtKFIFPvYM711TJnqnt/g6twXWbM3FasmV8D+uOTV/gxU
	C46BjD17L4OXZQGFgsixE9uduAU0btW2XdpqZ5k6o7lxZHVMBF69LOpXp2cxJyoFmJMTTj
	kUcBy3fL3/mpnzqS3wjjtED6wduzWow=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=H2jwLVQn;
	spf=pass (imf28.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 48CB540E0268;
	Wed,  9 Dec 2026 06:50:44 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id yFHH3XdEe6Ee; Wed,  9 Dec 2026 06:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796799041; bh=616q+PFiJoDWa4hzaY0nl5CWpT0ScGV9Ibz03EZ6Nc0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H2jwLVQnJVe+BKpmDMnCvr2RSV/Qa2KgFaW80xJ+eI1ZDzk9SOmCH+o+iTh4ryZMi
	 PfYIc+F82CPC9dGdEUlSS5760YocAXmX2jvgl2P5uyBzzLU+SUyeeSbprTFWdLNo51
	 1F9nmC14ICaB4OKvb4rYE5FcJSa8KJm5lmddxtyKmlWisQTmHi/mhUCrVyAhOBuplz
	 HtwGFJe+Va77YCflydypTxzqJdNBlGLMexTGRR9NsiDDgp85tHn8BknWc+2YbiGtV+
	 Wh/wsQpd23oVhSBC75GIyOlGPSpQjZqFfrfqg67FgZuB9cM+01NFDayLCoNJ11jeVv
	 TjmImG3GQ/DBCJ3JkxsVP+Zn0jxxcJUDB6n0uMsXxXiIL4RP8uZ5wptCfguuAexqe0
	 SWf4uVyqvNpE80W/cNFCcd1WnXL2w+NwDK0aZTSZbaDF+BmN9S0rR0j6M9TVGRy9LP
	 JQXCc3PwHDf5HV/uMK7cbt4u8YAYV0v8b+Xl5oy77/OzgIdR4meAhKkLtfIjvvnU75
	 xVeblXcp0NdMOtpXND/bDrJY6ab4iMwC6UHbumHwb890nwh6/1Wmf/kLS0nD/hFaMz
	 VZKo4thiAnjEKv8D/Y6MbpsaPNQwHetRM+npp7u9BTnyuRsf/XMpseHIA+LQHajrOn
	 /hH2J6aT6xbSGtwu5VYeK1Ek=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 070EF40E0244;
	Wed,  9 Dec 2026 06:49:58 +0000 (UTC)
Date: Tue, 8 Dec 2026 22:49:54 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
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
Message-ID: <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202095446.2029567-8-aneesh.kumar@kernel.org>
X-Stat-Signature: pswb6p6shiwzk1m6n5gdhnrmzjktz1hu
X-Rspam-User:
X-Rspamd-Queue-Id: 57702C000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796799047-801213
X-HE-Meta: U2FsdGVkX1/bm6Orq0195xYKFErbWtF3ewBIItbqodj6kGGKHJbHNue0DsFhRAfi2azcf4P/3IqFnnIFufnMd5tuZUNDbEJgvnnGEuM67TaAghAUjNeub94NN2omKn4RPtKbfUUN+2yqtRkmMOToj2Kq774JhOfTZsNqZwaseUG4//FYpFQF4FkyB8jvEx6AcV8HTSr9kJIQjf2wXRHSBA07JWQMWN+Z/+jYkE0PhR8xqRFSrr7vjMHwcR823IebbPCagdfiINVH/z9l43Bz/TBdjlyDG4YdPdWhvK21LwaeMNwq4iBy2k/mj9dSFl+ompPMrMUHC0BszPjY7tLNTx7sJMJBDoiIDAi9gIxzPY5vIKHpFW4OxOKepaRqVL/tyly/wBIaCRzE+JXUZBIsUlWgfDRl9u8qLiI8afOgXCsEFpvnvCEnDk39SYk6x6KAM7qbySslVvFA6pu6up2jAtzDlwvoko1/L0Y6kJL2tboLCcLwJ3szm/RBJzyuQGszFrS173lDWGRp3Mns1+vc36aVlbUe3y+jqXQVbQrsulhv8/CtHAIa5o/feD58330vGIOROhyWSG3yTbkMhgl3q3IPv+Q2WEesTjVaONyuQuBOMpYY1hOWq102SMMiiUK5B7+FPQ3KSs+dhwbL9emDZFD6gio0pW6wI3ylQV0k+iJR2vhbjGeTtI74Nc/2hE3qL4MaxJsD5SNwKEOIHQxifTFsHCWfGjuvIKDtwGzOFPQeKCYi3GDS1IJfqIMKn+vt1xAy62tuSjFEoNEt+ZNT7c0ScGYYONLq6f/4DQTTJPjgGU0euvIzfnDZ7w6CYGF/eaWipSGSQNusdL0eZb23w0gzE6r8LRS77vnRUTGPYzQ9mAAkLUJKmxWDQL0S3epVuRl0Z5P5dvDwrky/UDX7wcO47uFkgRiijiXRncx9txDRLQJWipGA2QkYWCF9+ar6qQ3yZpTYyi7co2OWI7O
 dvRtStpl
 L7OkFr0WUdMNLwFzVjqzY+9Cf3M2tqWdjG+eJdTEd6ciR+JNMgiRDjS1p1mI4U3XbbpNrPipEG70adxcMYmD1XH140dY4LIGU6kAuJCs1TucFeg+tuwiZwJu0tOO0aXHqgzljpl6wa82FWCgzfrEzXqCEfBpDluTsM04oGsrddgWUcmTAWydDh5BFWQ5szqw6cNkZYHO7w9x88KwvcSwrKjKMka4V3Rxn7RyJJWjBOTPEAFF7OPQAxQghZjl6JdEL6AkF2eNiTNJyNAb1Fs+ym+TlOc4d/m2HBnd3XAdyiSkc9gs/M0I2+TBt1+3yN1KozuGfCG1vHjecS8BTGXCfePotfZhOYfdVEGleR8rbFwvQ0mqTpZYkNbODLB92LYkwh9D5zHxuj+XgclwX1lJhIXiRW8AHV5hrHJsBnPkI2f31pMk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 03:24:30PM +0530, Aneesh Kumar K.V (Arm) wrote:
> Clear the final mapping after __set_memory_enc_dec() succeeds.
> Conversion may change the contents, so zeroing must follow the
> successful transition.

Must? Why?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

