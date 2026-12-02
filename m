Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BB32606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=PtfjkPY7
Received: by kanga.kvack.org (Postfix)
	id 98BEB6B061F; Tue,  1 Dec 2026 23:20:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9154A6B0622; Tue,  1 Dec 2026 23:20:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 803A36B0624; Tue,  1 Dec 2026 23:20:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4BC496B061F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:20:37 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E25D7A7579
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:20:36 +0000 (UTC)
X-FDA: 85497741672.18.35331F3
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf09.hostedemail.com (Postfix) with ESMTP id 403E3140006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:20:35 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="PtfjkP Y";
	spf=pass (imf09.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796185235;
	b=IzZthB9ej1p7cCo2QmRbJsigdHBejft1takK10i2RWzYXc6rgLaJbtbbSloTjl2F7BL2js
	46Rb3R6n1VsKf+7gOvdme5xmS5G2H92+stNxWRwetp1csiPE3nF04TUejQWLQknbqKX3Qj
	uasjND+1gbgo9bPMZB1jCey2xIdZvyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796185235;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5I2lYOtucWf5RwDkqjkiWrUeOJYkfO/PZOyqJB/flkw=;
	b=0+n3Zag95PmrgyaYzi2sr3Wfx4uTNahX6Fi06YaAP/7xF0RcstDTgC7bWUVKztPHnpfzlP
	fwbw+OOYNyGNiwBCvYtkYxyXtEtacrO2hZxWltUH0XtBBcPYgLaI6iiKgh3eQjCi4FGknm
	THeHFVJVHGe9G2ytPP8bIPMTM2kMb8c=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="PtfjkP Y";
	spf=pass (imf09.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=5I2lYOtucWf5RwDkqjkiWrUeOJYkfO/PZOyqJB/flkw=; b=PtfjkP
	Y75Wz7MKEApnPmVfyA0a17H3b+07PQnjFEgwRK84JcsUuWxxcZ6+r/kbg1UK2mMeJ+8AumOytCqk7
	jAZdnk5ekEUqxn3BoZi4oEON0bpWas0vY3pKAU6+DsNXb8bX+ZEtvzkNVMHAVQQI7JLz1tFehHIGX
	j9R6nVE/lFkTqv5AGOJaUdsf91ychDF+FAWiAYT2upRYNEdzhGE26O+aiwxa6Su4yB3poDnNTxKxi
	ofwTq8/qNcUTVtxes3BjYcUtU8wjwXU2/N1UHeG00vqZgAjWZUfrX4JcvaMkCx0c9Fl8841HGzJa8
	CCAsVMPynyaL8KLvB2HxeW+vHyig==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYbob-00000001kmV-3HpT;
	Wed, 02 Dec 2026 04:19:33 +0000
Message-ID: <c9b513908e0629312892d39bfce66c65687dba1b.camel@surriel.com>
Subject: Re: [RFC PATCH 2/2] x86/mm/tlb: Skip stale and lazy CPUs in
 arch_tlbbatch_flush()
From: Rik van Riel <riel@surriel.com>
To: Bing Jiao <bingjiao@google.com>, x86@kernel.org, linux-mm@kvack.org,
 Dave Hansen <dave.hansen@linux.intel.com>
Cc: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra
 <peterz@infradead.org>,  Thomas Gleixner	 <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,  "H. Peter Anvin"	
 <hpa@zytor.com>, Andrew Morton <akpm@linux-foundation.org>, Huang Ying	
 <ying.huang@linux.alibaba.com>, Sebastian Andrzej Siewior	
 <bigeasy@linutronix.de>, Juergen Gross <jgross@suse.com>, Hou Wenlong	
 <houwenlong.hwl@antgroup.com>, Chuyi Zhou <zhouchuyi@bytedance.com>, Xie
 Yuanbin <qq570070308@gmail.com>, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 23:19:33 -0500
In-Reply-To: <20261103012626.2699661-3-bingjiao@google.com>
References: <20261103012626.2699661-1-bingjiao@google.com>
	 <20261103012626.2699661-3-bingjiao@google.com>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 403E3140006
X-Stat-Signature: 59nwyef5jy9zhgb74tk9mzrhsjoqnhq9
X-Rspam-User:
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796185235-63748
X-HE-Meta: U2FsdGVkX1+TyXsuqIgatWYfqlg3uiMqoyTrjCCvdY6FidWTl98tO4cuwFngLIoa31kEE5PtvQtGPXyG6aRwLUSOHtpZ+m0XCCW18hcsHbEkXAOdrX5ME2iUpA2Bj23r6yjVU/HMEX87ft0T4AUOu/UnMQnjfWXcxfKY5/H3cUqH6vSEGQzS0kbJrms6Feb5kJ6o7JOEKH8mytRZcMAVEFeyZSD61Mm09oW7n7VWTDHmJvWInxpEpD0cG2L/SHU36Ln7VYbD2bLTZgQeAMTtz/b+L97+8qbd+mOz7ryVlZJzsVmujZLODg/Qttzxex0J4glSiJiNP3OQd5yr3cEmiFUGQFByWxDc+ehbJe7GYy6VIXHSDzUIzoY457YSn2i8ijzp2TNtzhxF+KiDWrUkav4Xs+nktI1bdVD+08dkrXgc3WtaI6foZNISXzioLkG/nE2hugPQ5/BEbShvTMu+WTyx9jUvD/be9PYg/MVgdM05KgifoEQI1DEaCzbuVgnnjPs8i+Cy6oSGkeqzWQAa2Pw68MHdrKsY0rAbv0tXY00NeVdEaEfpH8QZhcNMlBKsAPqWNJ0usmfuaLcwc0XT2Rt1ll+z4ZEgdzCurr5u1gTu4xSTUgzMenBrdHy1XEBPBoGOt4XL2QeAGo+kWiMgFFS+v86wgEiZT9CzLBa0Gs+2erAzraS2/3Gfg/g8WbtHvQbqM1Wd/50ycH55QI89SwKaUXD5p64ORmeaL8u1TCsE0zQlQzYsvoFRzQmodhfCOC/8PAHifr4mq7XYz24i1FDmuGejRXn4cOfDdhgftiRfIso2uBzlNJSFDUPxJI89uIm9L9nCTIb7O4QLQM5OM5HRBC2GsIpqhbuSByGipwBwNWetwKyyojbkFLs8tkVxm8Dq0/OpC3JzGYCzObgozmzna2UmJA31dyoo4pMUY6/5ZmWh0+UmrrqoiBMLlzfO1Ij1L7up23cE1BCErBi
 AARgJlw0
 /pLS9zKyQd3MBG8wjof1l4flMRfC7UIbvH8h31YgkkAhHoqN5gNgYMN76k7GytenZGfLw7eWm7Rm+9635Ebiexz77jzD+hR+6DmXNFCC+Hih2WCGbqGm+4v/GkkDC3eFyZVDcEBuIYAeWqDbOUHcqX7xvcbOv2azpwP48lmnaI3CDithyhSsfqTjpMuZvG7IRwzmG6J/fSh1BDXvU/06nJsEVzF4Gmzq8GPHoYY6qgilisvOcGG+zJAXcAQG9tuc6YcuB4nw3FBh1GvoyNy7PO+AB5VWSyfg08AGGRneMyjw75YUqFICv297fm+jRDcFsULDHFn2KXu7unuHs8Y6fJCyLKgPnOFJP7bK0pC4Htrg3bMsYCQrcsbPI9wgSog4NVYARbPPARrnqf2EXphiI6Cry+C2speHhmjGb7IIXK+eMo9vasr8wlq9kmLwuM4KquqUukzexVYlGAzf7U1plgiredFkpi0xp70mK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-11-03 at 01:26 +0000, Bing Jiao wrote:
>  Keeping
> the array at 8 entries fits within a single 64-byte cache line in
> task_struct->tlb_ubc, and batches spanning more than 8 mms fall back
> to
> the unfiltered cpumask.

Nit: nothing seems to actually cache line align this
thing, but also it probably doesn't matter, so...

>=20
> +++ b/arch/x86/include/asm/tlbbatch.h
> @@ -4,12 +4,26 @@
>=20

> =C2=A0struct arch_tlbflush_unmap_batch {
> =C2=A0	/*
> =C2=A0	 * Each bit set is a CPU that potentially has a TLB entry
> for one of
> =C2=A0	 * the PFNs being flushed..
> =C2=A0	 */
> =C2=A0	struct cpumask cpumask;
> +
> +	/*
> +	 * Unique mm_struct pointers unmapped in this batch. Used
> only for
> +	 * pointer equality against per-CPU loaded_mm in
> arch_tlbbatch_flush()
> +	 * and never dereferenced there. nr_mms >
> ARCH_TLBBATCH_MAX_MMS
> +	 * indicates overflow.
> +	 */
> +	struct mm_struct *mms[ARCH_TLBBATCH_MAX_MMS];

This comment tells us what the code does, but not
why. Maybe something like this?

	/*
	 * Track which mms actually need flushing.
	 * Used in arch_tlbbatch_flush() to skip flushing
	 * CPUs that do not have any of these mms loaded.
	 * On overflow, flush all the CPUs in the cpumask.
	 */

> +	unsigned short nr_mms;
> +
> =C2=A0	/*
> =C2=A0	 * Set if pages were unmapped from any MM, even one that
> does not
> =C2=A0	 * have active CPUs in its cpumask.
> diff --git a/arch/x86/include/asm/tlbflush.h
> b/arch/x86/include/asm/tlbflush.h
> index 4ec71ea0943f..0e86ade83ebc 100644
> --- a/arch/x86/include/asm/tlbflush.h
> +++ b/arch/x86/include/asm/tlbflush.h
> @@ -379,8 +379,22 @@ static inline void
> arch_tlbbatch_add_pending(struct arch_tlbflush_unmap_batch *b
> =C2=A0		struct mm_struct *mm, unsigned long start, unsigned
> long end)
> =C2=A0{
> =C2=A0	inc_mm_tlb_gen(mm);
> -	if (!cpu_feature_enabled(X86_FEATURE_INVLPGB))
> +	if (!cpu_feature_enabled(X86_FEATURE_INVLPGB)) {
> +		unsigned short i, nr =3D batch->nr_mms;
> +
> =C2=A0		cpumask_or(&batch->cpumask, &batch->cpumask,
> mm_cpumask(mm));
> +
> +		if (likely(nr <=3D ARCH_TLBBATCH_MAX_MMS)) {
> +			for (i =3D nr; i > 0; i--) {
> +				if (batch->mms[i - 1] =3D=3D mm)
> +					goto out;
> +			}
> +			if (likely(nr < ARCH_TLBBATCH_MAX_MMS))
> +				batch->mms[nr] =3D mm;
> +			batch->nr_mms =3D nr + 1;
> +		}

This block could use a one-line comment explaining
why it's there.

> +	}
> +out:
> =C2=A0	batch->unmapped_pages =3D true;
> =C2=A0	mmu_notifier_arch_invalidate_secondary_tlbs(mm, 0, -1UL);
> =C2=A0}
> diff --git a/arch/x86/mm/tlb.c b/arch/x86/mm/tlb.c
> index 0c4da320831c..10b8e839e964 100644
> --- a/arch/x86/mm/tlb.c
> +++ b/arch/x86/mm/tlb.c
> @@ -1679,12 +1679,48 @@ void __flush_tlb_all(void)
> =C2=A0}
> =C2=A0EXPORT_SYMBOL_FOR_KVM(__flush_tlb_all);
>=20
> +static bool should_flush_tlb_batch(int cpu,
> +				=C2=A0=C2=A0=C2=A0 const struct
> arch_tlbflush_unmap_batch *batch)
> +{
> +	struct mm_struct *loaded_mm =3D
> READ_ONCE(per_cpu(cpu_tlbstate.loaded_mm, cpu));
> +	unsigned short i;
> +
> +	if (loaded_mm !=3D LOADED_MM_SWITCHING) {
> +		for (i =3D 0; i < batch->nr_mms; i++) {
> +			if (loaded_mm =3D=3D batch->mms[i])
> +				goto check_lazy;
> +		}
> +		return false;
> +	}

This block could also use some comment.

	/* Skip the flush if the CPU is running an unaffected mm */

> +
> +check_lazy:
> +	/*
> +	 * Order 'loaded_mm' and 'is_lazy' against their write
> ordering in
> +	 * switch_mm_irqs_off(). Ensure 'is_lazy' is at least as new
> as
> +	 * 'loaded_mm'.
> +	 */
> +	smp_rmb();
> +
> +	return !READ_ONCE(per_cpu(cpu_tlbstate_shared.is_lazy,
> cpu));
> +}
> +
> =C2=A0void arch_tlbbatch_flush(struct arch_tlbflush_unmap_batch *batch)
> =C2=A0{
> =C2=A0	struct flush_tlb_info info;
> =C2=A0	bool remote_flush =3D false;
> =C2=A0	int cpu =3D get_cpu();
>=20
> +	if (likely(!cpu_feature_enabled(X86_FEATURE_INVLPGB) &&
> +		=C2=A0=C2=A0 batch->nr_mms && batch->nr_mms <=3D
> ARCH_TLBBATCH_MAX_MMS)) {

Should the overflow test just be moved into
should_flush_tlb_batch() for readability?

Or could this entire block be moved into
a helper function that explains what the code
is for?

Maybe adjust_tlbbatch_flush_cpumask() ?

> +		int target_cpu;
> +
> +		for_each_cpu(target_cpu, &batch->cpumask) {
> +			if (!should_flush_tlb_batch(target_cpu,
> batch))
> +				__cpumask_clear_cpu(target_cpu,
> &batch->cpumask);
> +		}
> +	}
> +	batch->nr_mms =3D 0;
> +
> =C2=A0	init_flush_tlb_info(&info, NULL, 0, TLB_FLUSH_ALL, 0, false,
> =C2=A0			=C2=A0=C2=A0=C2=A0 TLB_GENERATION_INVALID);
> =C2=A0	/*
> --
> 2.56.0.385.gac671c819a-goog
>=20
>=20

--=20
All Rights Reversed.

