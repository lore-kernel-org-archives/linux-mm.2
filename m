Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CE87606A322
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvWfH+cp
Received: by kanga.kvack.org (Postfix)
	id 296E76B05B6; Thu, 17 Dec 2026 00:47:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2479E6B05B7; Thu, 17 Dec 2026 00:47:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15E516B05B8; Thu, 17 Dec 2026 00:47:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5D416B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:47:50 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 78141140203
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:50 +0000 (UTC)
X-FDA: 85552393500.13.2CEFF3E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id CFF5F120005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:48 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IvWfH+cp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486468;
	b=tS8MQ33eilVBnEKgDAiVqPeVzUjm6/cp4hehlnxniPsFyIC924yGLPhDeFGVTyNp5XRQrj
	JzcXoGKiO1s4+lVT+CJ0gKN4lUN4YZWJA7MfmpAk1GAvkDXMylZCnNt2eH6RhJSTSImdvO
	Wxl7Ev5b9fwMzpvRZGvrmik6GuXi0Sk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486468;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NYZ5vW3goZo8y1MkAolq2Ssg6CmkO2dmYHfzPftfwCo=;
	b=RsfdqTwZhr94yOrwLlABkmBeaFdzbYgtcJok0GxZGjfdqZ5SDekPyHhZsyb0V4Kd8PuUy8
	KF8gB1JiYEPjMKWAI203N6sx7RdyX8q/EIVR4MRN/lpioy4dyKlWvqOeJT6juAsID5HY6D
	cQZICPEZW05dW3McpEd138SQ0hiEUzs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IvWfH+cp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7809661FC4;
	Thu, 17 Dec 2026 05:47:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4C51F0156F;
	Thu, 17 Dec 2026 05:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486468;
	bh=NYZ5vW3goZo8y1MkAolq2Ssg6CmkO2dmYHfzPftfwCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IvWfH+cppK9slZ4cejarAMKAiPuaOsCW715apu6CqSnd07e7zOZ05oCV6X3VheT+4
	 uhqvwV+95mjx/IxaPK4H73Qm7BCd0hAxZhQwncT3zTQZfVJaZOrKHWIfoHWO2xZEFs
	 AbEsi22i6VTZ7EJZ4WO0iogp0MEhGdkVN4+7388sE4sqbCnAfpuZGJSBknSMIumuN/
	 4jXlQxZw2jfKtCia5VwLgY+1ahml8NCBBdbRJtldLLqpw8QAtpTSwO7spfgQWf/szg
	 bZ822sPnv3CYs1WY7YNLYCqHWLOigssyLmoLlM91ESdIq+qQL4iExzuc2PUg9imY8G
	 SIRVfXB2Jog1Q==
Message-ID: <sashiko-outbox-274535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-10-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:46 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 7aaztxcmjfo48exojcucjd3kmags5xu9
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CFF5F120005
X-HE-Tag: 1797486468-269851
X-HE-Meta: U2FsdGVkX19iV6prhJTQKwoHaJcT7pPRB8MxhO2MxWhds8cQL3HHfjAb6yx5njfveD5MMlrEMo5k3hXXsKXhL5DpUGsn7AcXO77dKHDUT/mAS61iyILlsEijUhC0p9MyXvwaB764qFMpM0YCBzdLY9DID8PuX1Jkefuey6f6fUwZyiiK7n8z3hPfG2Wr/Lg/jc4sBUKo06X4ceSjJUsJXAIhn/J1uTz6zlysQu3UGkImoefCr2yPbFF81HuSGzKrEJMade2BYeEshTh4UHZUl4IOAWKsA062lzzqL1xWCubfxYemPTslwQs1gz8XC5kw+IxhBLPVR1SIAJbnJBIvYCg2gmSDNRFqN6/1MucrCJTesLXiAZNJcMjQW7q6aCRBDZvGkb8Rq+TuWiWenNpPqEjvHcn2tdwbpto4jSj0xk0LXRtypeZEf9KE+obKXOo2+BwCTGz8GBOH5Ab2CagA1hPgCI9kUysbVujnLl5iSIUHG7VU3KAmULLbNi1pH5bFrAsb/VNjdyh7ar+LEu0ohhDXn6Bv+JVob8x24x2nlnaH3mIEPDKIElREh0BikD55AYbHuOVefZPY9JjoDyvvKf2l1WjoazFgvlM9utOw3OppM4xh6nnrY0U0Wv+v2m41nf4o6pE0s0/wIv7fci3z/dLfy7Kx3IfKNNa/IbE/0rfPqPXBzKfGbwIVSs/rA+jJuXVoEOy8MnDiFtHV6VFxsiitfbaltN8+NeDB5GO0yh5m6hBNgR8pThoKEZg2Ao733FWxWkw6bnKTXWB01wgACyx21G4bF+nz5c5uo5OhnwIUtjSwBuqvRogtSWbyxQMUAm1vlUmtcBBfuzlKJQD6mWbhSwNzruOqoM84rFxYXaXBSC3gqdm841cZakEdAWIeuCC0jzdb3vYWapfOfwNe208SmFLA0AmT+iL2B6AbC6RM1Dv+gE2f8HV56Pq0F+wlESyXpWrSXlmAG/B/urJ
 Jpkf8j0R
 36Br0hnf2Czwyz+3Enf4tPKJwbW48/BvWaJWhU65JV4Zrm5bpHg1rzO0aK2nza5504k/Ro8dVjCxi+9hLX6ddwmb4SBfI5OCUX7Qrb4iwzIKbFrGr8n1ss1EIipYsXGrhTR55M3OmCTN7iF68zNhsuUvaGwpcr1YxyNQzg7yGANi6dUJ0moCosHibpo2oVrU2vNQBtLuZeJNDFMCRpQnF4Df4w2EiaC+zz50DCCrZ4DUkrDlQ7IRzkxjpxjBm1K98I8W+vcBmx26PyvzHLSAllBpEqtoZRD8SV6T8faEIpqQKlTA+pnTH+HCj11pt4M7G6dEgiHmM25cI/WqwDkkDck879Xkf5JJ1oXW9RV6RP6+bIUJkjUacOqyYl9/M21a9N+jKcr2MR6cMsiEO/2ZGdFhshOP6uo5fYCCZgapfS+P2S8TeHknrnGYXgQUg8gI4jmJ98adSnN0UXX7TGrKur7ThYU0KiC6X2kJpUh2L5rjOwCePawaWTqVnsF0RL0d5R8L3qxeM/fnyvNj/O3iBOUcLzmcv4VK90noCVq+wIGO+SLHRIBF+iKHlet/Koo0j86ySyhQruDzT/MApB7cHARGXeve4tWogfAsfUJlRHQXvaY4Ao4CIvhFQGaG2ner7F00yUlh9Y9EY/WDyhLSClRYdQALcNNldndfHbARWntOBAPAUYwdVhf4PdvKiAWNj/c/zvdcL+dhhYNgIOt7V4ugszEqNivfUk2yR65Ki53R8vKVP9O4d9de9yU/ZRgRfgELyghiyq1TxZrcjgXFNt52Fi1VZdDxt8S5vn/DuaUfDFeZpIzqnR0n+DA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] x86/mm: redundant zeroing in set_memory_decrypted() on
  non-CoCo x86
- [Medium] x86/mm: CoCo boot stall from up-to-1 GiB SWIOTLB clear in
  set_memory_decrypted()
- [Medium] x86/mm: redefining set_memory_decrypted() to zero ignores
  maintainer NAK
--

commit 4eba249dff11565d23644e88419e6a6952404acf
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

x86/mm: Clear memory after successful decryption transitions

This commit updates set_memory_decrypted() on x86 to zero the memory
range with memset() whenever __set_memory_enc_dec() returns 0.

> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> index 2aea3c72dd75a..17379586093ef 100644
> --- a/arch/x86/mm/pat/set_memory.c
> +++ b/arch/x86/mm/pat/set_memory.c
> @@ -2545,7 +2545,17 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
> =20
>  int set_memory_decrypted(unsigned long addr, int numpages)
>  {
> -	return __set_memory_enc_dec(addr, numpages, false);
> +	int ret =3D __set_memory_enc_dec(addr, numpages, false);
> +
> +	/*
> +	 * Firmware may scrub pages with nonzero values during private-to-shared
> +	 * conversion. Clear the final shared mapping after the transition so
> +	 * that callers receive zeroed memory.
> +	 */
> +	if (!ret)
> +		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
> +
> +	return ret;
>  }

[Severity: Medium]
As reported by Borislav Petkov on v11 [1], should set_memory_decrypted()
retain its existing non-zeroing semantics instead of unconditionally
zeroing the range?

Redefining set_memory_decrypted() and adding the opt-out
set_memory_decrypted_nozero() helper leaves the x86 maintainer's API
objection unaddressed and forces untouched callers such as
__vmbus_establish_gpadl() to pay for redundant zeroing.

Keeping set_memory_decrypted() unchanged and adding a separate helper
(such as cc_decrypt_memory() or arch_make_cc_shared()) for callers that
need decryption plus zeroing would avoid changing the existing interface.

[Severity: Medium]
Does this unconditionally zero the buffer even when memory encryption is
inactive?

When cc_platform_has(CC_ATTR_MEM_ENCRYPT) is false, __set_memory_enc_dec()
returns 0 without touching page tables or memory, yet this memset() still
runs.

On standard non-confidential x86 Hyper-V guests, hv_uio_probe() allocates
47 MiB of receive and send buffers with vzalloc() and passes them through
__vmbus_establish_gpadl() to set_memory_decrypted(), adding 47 MiB of
redundant vmalloc writes per device probe.

[Severity: Medium]
Can synchronously zeroing the full range here cause a boot-time latency
regression on confidential-computing x86 guests?

mem_encrypt_setup_arch() sizes the default SWIOTLB pool up to 1 GiB,
which swiotlb_memblock_alloc() already zeroes via memblock_alloc().
Calling set_memory_decrypted() in swiotlb_update_mem_attributes() during
single-threaded early boot now writes up to 1 GiB of newly shared memory.

On SEV-SNP and TDX guests, touching every newly shared page forces host
EPT/NPT page-fault VM exits across the entire bounce pool even though
bounce slots are overwritten on DMA use.

Separately, atomic_pool_expand() zeroes up to 4 MiB upfront via
set_memory_decrypted() even though __dma_alloc_from_pool() still zeroes
every sub-allocation returned from the pool.

[1] https://lore.kernel.org/r/20261209160359.GAaxl774VMtTFOAMH-@fat_crate.l=
ocal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D9

