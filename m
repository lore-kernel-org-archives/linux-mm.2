Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DACA606A320
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTOrTvgv
Received: by kanga.kvack.org (Postfix)
	id 0C2286B05BC; Thu, 17 Dec 2026 00:48:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09BF56B05BF; Thu, 17 Dec 2026 00:48:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F16EF6B05BC; Thu, 17 Dec 2026 00:47:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C32DA6B05BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:47:59 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2AABF1A01FF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:59 +0000 (UTC)
X-FDA: 85552393878.06.8AB6B1D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7D8654000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:57 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DTOrTvgv;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486477;
	b=RC1fCdA3VFxJREVSThNeMIHFtnX9t6kHPD/ZmvSbBeddY39k7Vy51DxgU0twN/52588MfG
	wqbdD2nbnYyuqzlT/jjLfZ7/FAt5JrjxXGtmUDiMjREVoeC9oMjHgwX4u86a17l3sKn6XH
	Ry9kdMrSo+WJ3fCNkk8B856Orzj/ZOE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486477;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0DsoP6m2I9aqdAYqJXOXlHkHu8r6JmelSLHs2KYf8Nw=;
	b=mQm1GvhLyzrVgkBUtv7XsPRmT6pzqXKsJ+ka3Z4JP5195m2wp3ZM3E1we5JLRKLNeFISAz
	CyPv+o52I8AUhXZ2JDcVglQHeFGRN3QW4XnfMP8LfYTvI+kSLNOAgfeDuIwEIfSnvXmvEv
	NIAbPGrY3Awn7qzRnJphYVCKiW6q7eM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DTOrTvgv;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 27F0261FA5;
	Thu, 17 Dec 2026 05:47:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16EA61F0156C;
	Thu, 17 Dec 2026 05:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486476;
	bh=0DsoP6m2I9aqdAYqJXOXlHkHu8r6JmelSLHs2KYf8Nw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DTOrTvgvDgdCvGIJ7Hx/3j+iEU58oMetjMJHdqSeZMSve1ev4wi0b15Ki5X+K6RGq
	 C8jee5r9sXYREeBO4TPOCCcMsKcnw44lcFad2ZTdimr20PhrPrFuo0s3LTGQzs6MwI
	 H2YzmiPakxfwhz5LRuX19SqmkU97qO45VnrTj3Ixusewo/nPPkpWLD6P8/84mbsy6p
	 x8eRM2lRXXX8HXzC2s/4uyY3aM7VRLSQhrTjqNfLT30K3rvNLsy9uCQEcW2bBPUiwr
	 H2Ok6qIDW6xukHlJl7nvqPQx+7d085jF8wjcITFSjb69yeGzUJ3ggrJoraFlIhWIyt
	 QQNhN9MWiLe5g==
Message-ID: <sashiko-outbox-274541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 15/37] virt: tdx-guest: Allocate quote buffer with
 alloc_cc_shared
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
In-Reply-To: <20261216053807.127524-16-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-16-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:54 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7D8654000A
X-Rspam-User:
X-Stat-Signature: uow8ea83zz41orc1baeemic4ncaxph9d
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797486477-98484
X-HE-Meta: U2FsdGVkX18SY9YiwLCegaUwwecsC2FTtGy804EeeQuKiD39GuD/3556ow4yXGsC0D7bAFYd8aYCD6Er55QBeAG0cr+ICSOKByiUa1Vwe+r59/xrmfJxUzEIFsLrf2k7hAzLp9FhC5bl3XQ8/JkG9/hnRTi0FHSQDxZvCoyqpERUdlnQzOu7O8+y9w/FRDV1DZx18ErlCORh7MZj+NsCrB5n1edgK85JTwi+dNRfmTlIEc5QCs1DLkCQrsyB0a16qERTe4yYa0P5QD+2PjRK2DWpaAVejLNc1aJ37Tb04Ib6L2AZxYnJS3GfYaQwYTV2np7exijCtdQUZZ+5FjfCZ5s6LwPz87GcGsBcAUoqXVs80u7jny6TfwNxYiEAiClxwAQs1TFaM+Fh//vIfsPI07pMobdqEvgVfmZ8PIYD4tI6SCr2ARuL+vIpHwlmbwRz/fF4hGKUtfNg4guktAD2w37NlAfROCPPr4JSIgI4PxXkHZCznR5KVtm+w/nM6vqHL7uorfTsDl37R5LDP2NA7/3QAIQymTRZqRoyzbwd9m/ONuGS4jyAi/IUsKKAab61x/fsZ2MnnroHTaO+3XCX00hMevks+svwcb8wE5iGFjSiOILGJJsj6wHkGIFpvHVYziNbnjgq0YFbwTNywsJcf3KfCxmMjjdSlYJFJfdKIZIPLa+iOuuuVaJJTVmenPe4/bvx57mfoHQagCh0+72+geWkPeud7OgEu+ygr/IwF0R4jIFsiSkyX43dT4pBarCySJnZ1EWdrOwzKb3MvysRMNUh7KYhh7jbohzJyTaR75XJjfSyJO1swtg4JQrj6VQQCGnW4lsEMTbbNn0eExvtKD5Qhy0NVWzCAQNRzgkuAip5EoSfzpuEsLTVxg7nHgrpMIZU1HrIi23qo6A1IxdK5XSBp7NyIClPJrA9TKMTS4spi6EK1aCplm/aneHxEjiS/njp92NVPEENYsLfnZQ
 YeJviCZT
 DtvARPsbPgwXx+DRpDsUeDq+MYk7GTHT57P3DvT/ZlFUPzaiqmQ6lnVbEw3e13DwkYNsmqLnDjzet3+P9X7+9kpRna7UMxYNRo6iQfIBrceJYY8Nl+Sr/NMuQA6jYYjitxR6sHrtPDyarwH61D+7cJp9oPgMNnB1NqcP/TFk3tNeBGDUS73B1jawdDYQG8uRZnX7GclVh65Bs98zmJndZ0XmZHXrNzNOf8RtmlgW6Cdtz4rszp39KYjiP636Iu9B//hhEeaBuT8Ke8Dqr6hV2ujqqFF6SLJZwsJjVMXJ8GRXrfR6aVwf2DaADfaFPIWMuG4jLu8M7LMcBz1kOuy8BtY3xBawxkzmZZ7Fnx+ao3hRNgaqzLfm2+hbx9haoceEj7GNppwYp6ZTemsvlgamgtNN5AFGAOVf7W3UcIEKfvfT7nTPAr+IuBnAm/zqx2fdd/kWdNDkPsp1nCrRdZFCiJB/M4ZEcgijiwii0EfdD2jRPzzRQpDRmcKkN1VWUbMH9Ty3bec+eMNPWWH3n7rTCWKWg/YVc/PDHoWzZpEPF5uyCCVIlVFAf21Myqpav0/j5uIf/IOdbzueElFR38xDAqvOyYlT/wAInSWzdF550d64IfW4GJTsZfBZrTTWq2//hppXCHZ8JCZROzHcovnU6PFeGZPtPbM3LsyIsnNBR05Ac4IOBakLVj7ptt+3SocTpWELPn0n8CuhM5/oQ9M/Il28J6FpHqK8hwPPUw5iIVaXjoZHxvNGvsEPkGbHfBbfcyFXdQX790tdMi4yFYnyBXVAln3ktqZGlDIU4yjuDftHeVmCYkYS23uZYfsF33MA5JF47/OrnWdf0Dktm00ZESbaxX9/1FuTdfO8k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virt: tdx-guest: power-of-two over-allocation in
  alloc_quote_buf()
--

commit 1f7f2500e937a19e08261db6a1442414f4f8f82a
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

virt: tdx-guest: Allocate quote buffer with alloc_cc_shared

This commit replaces alloc_pages_exact()/free_pages_exact() and manual
set_memory_decrypted()/set_memory_encrypted() calls for the TDX guest quote
buffer with alloc_cc_shared() and free_cc_shared().

> diff --git a/drivers/virt/coco/tdx-guest/tdx-guest.c b/drivers/virt/coco/=
tdx-guest/tdx-guest.c
> index 11d741da3b35f..a7c1cf71f7a6a 100644
> --- a/drivers/virt/coco/tdx-guest/tdx-guest.c
> +++ b/drivers/virt/coco/tdx-guest/tdx-guest.c

[ ... ]

>  static struct tdx_quote_buf *alloc_quote_buf(void)
>  {
> -	size_t alloc_size =3D PAGE_ALIGN(get_quote_buf_size());
> -	struct tdx_quote_buf *buf;
> -	unsigned int count;
> -
> -	count =3D alloc_size >> PAGE_SHIFT;
> -
> -	buf =3D alloc_pages_exact(alloc_size, GFP_KERNEL | __GFP_ZERO);
> -	if (!buf)
> -		return NULL;
> -
> -	if (set_memory_decrypted((unsigned long)buf, count))
> -		return NULL;
> -
> -	return buf;
> +	return alloc_cc_shared(GFP_KERNEL, get_quote_buf_size());
>  }

[Severity: Low]
Can switching from alloc_pages_exact() to alloc_cc_shared() permanently pin
nearly twice as much shared memory for the quote buffer?

When tdx_get_max_quote_size() reports a power-of-two size such as 128 KiB,
get_quote_buf_size() adds the 24-byte struct tdx_quote_buf header, pushing
the request just past a power-of-two boundary.

Unlike alloc_pages_exact(), alloc_cc_shared() rounds up to a compound order
and retains the unused tail pages until module unload.  That converts and
pins 256 KiB instead of 132 KiB, even though tdx_report_new_locked() only
passes PAGE_ALIGN(quote_buf_size) to tdx_hcall_get_quote().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D15

