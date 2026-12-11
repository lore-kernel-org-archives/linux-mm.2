Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B6C9606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F14NDRIl
Received: by kanga.kvack.org (Postfix)
	id 8CB066B0715; Fri, 11 Dec 2026 08:44:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A1A86B0717; Fri, 11 Dec 2026 08:44:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 790EA6B0718; Fri, 11 Dec 2026 08:44:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4F9616B0715
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:44:38 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D156212060F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:44:37 +0000 (UTC)
X-FDA: 85531822194.17.BB0F478
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 18DF5160009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:44:35 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F14NDRIl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996676;
	b=3cdOkd1v3XQE+7oAgDUmWwdQxb8rnS3MFAr4ZOqUfsEZX+9dZivjYKmOOxTe7Emt2Ea36k
	OhIcZdOaeMAeWYrw1dUl9KOv030/Tl3qdQbPRhCrKlyrupmjEppQ7kkS4IQqn4fJg+igNb
	Vvrwd3VDLeuqVYSSd2WO7kTWOFYEO1U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996676;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8Ks0+esQRdVmDMWajM8U/OdhJUz3COAIeRoMBCW0wsU=;
	b=y2loObznNG4UZAMi5Q5UgV/ntw3lrLv9A8bpHkbJCi1gjtGeLB9wb2ajK33EKmBN+nJ2R1
	DO4PSIIUx5CSMl1RJNCkOIgZfleLThfboVhpagPxvYMVj7hXDMgurwhirzRBM8WZWXBbjw
	BsUWxmy3XEDQAv6vz8G309/Ixj/VAdk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F14NDRIl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08CEB41112;
	Fri, 11 Dec 2026 13:44:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1941F0092B;
	Fri, 11 Dec 2026 13:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996674;
	bh=8Ks0+esQRdVmDMWajM8U/OdhJUz3COAIeRoMBCW0wsU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F14NDRIlLGYcbcU6zbLq/YKay7QdJb1XkH5cl6HY0dTGjfZAORFjuqRE6qLlY3wFx
	 fRLrnKUQwqT30bRbt7bj5j1FmDUhxO6xmTMqUlyAYP4VeIrL62tw14k0oLSTJ7OPkr
	 L9sJl9VcaLo3mw4AgB9AHkBlNT23uL3pDQbilNZyvbnWFvMyj5yOCFZjbo6iYIO+N2
	 ALleEw1DiijbUXcqeb9q6GUjP4IKrlEyBa0Q4yAISWp/S6RnMiN8YeqVGey1+MT9DU
	 vaPtzk7UcED3JsTNaHaoIX0dlQjDry0htaZM2H/EylAEWg8u1uZl0bxc7IyhQzuHYN
	 YG4OWXnPAiW4A==
Message-ID: <sashiko-outbox-263550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] powerpc: Implement 128-bit cmpxchg fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: "Jeevitha Palanisamy" <jeevitha@linux.ibm.com>, "David Laight" <david.laight.linux@gmail.com>, "Samir
 Mulani" <samir@linux.ibm.com>, linux-mm@kvack.org, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "Yeoreum Yun" <yeoreum.yun@arm.com>, "Zi
 Yan" <ziy@nvidia.com>, "Usama Arif" <usama.arif@linux.dev>,
 =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>
In-Reply-To: <20261210134202.1595683-3-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
 <20261210134202.1595683-3-nysal@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:44:33 +0000
X-Stat-Signature: 8b7hs4fg1wu1cxprjchf5szy5bwdfgzu
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 18DF5160009
X-HE-Tag: 1796996675-711395
X-HE-Meta: U2FsdGVkX18gJn4lcrpW+urrYEGziX1y11I4VEqWMPv1Mz1PtMy4mgxv9WDon/qpAK7Ecv/KuW3CIGmrlGYS3hZyYsxH6Vq/ZG4h11GUUitUXFgrWU/z4cs/PeB9vFnM48U6CD5PBsp09KRKDJBOSfXI5QPf4l0xVRFuJTseTkNayLYxpFa7hX9mLeQYBM2Dt2oj8S1z9ny6W158PvrfqUu4jB1JEcL3ziHbTZj9SleemqsV5WvilsOR9FWNlNjMtpTj1Ab4JWMefL3jzEwpFQs0rx2JUQu96re5Fi874NfxePVDkvXRte1oh682LRNGwrbeWbh87gXxIl9vn8q0wPU36laNbGNqtLR5w0xOv77jgjzg93d9kf6YB4SdbmNUSmLWFJuOFndPGoVqQ25fV7LvPK9tzRiYTB/ux5qYRTN8ilpwjNNJ+nWDsTIu2oewL9TWj1eY0ekrWpEx/KPK7PPqJA8ys4GuV+YlTfdJr5AcJcdyaOJ+GKnuqxmRrhVCT9x4Zj7AqVhwrqHxM6xCFgADz8JwKfbJruEMHPuXBSva5YovaMdFYmLVQNxdfzlEgDM6OafrFCJ5rz/8AMHBcoCTqEkRrX3nHFsS20iAq6HUY1zhh21UyIdZYLAXjNCCroTiF+evIzFrxAOj8+0kj8Qz51KSbNSfWYeCJUaNU9AKu3tWZdiHj5BC8XsTnVuBaT9NM0GhGTpNKQR4lAy6pz5pfCW/acJydWTg5Gdu5ifib7vzjtmK1DB+fHsD0cU3GcIWswW1GorfDLYTpSuTQKeqKwS/ZJt99s/kRoSCXXJDoZ1uBvnFUvRZolcRExpqguk7cCV+IrPmyLpAUJ5P3ebVOAiYQzqbOG0c11zA/ZiPoiqdfCerjEZ/0kKN1R/UbaA/Hgpbf5vt1PQ3AxjRkLQKplHWO+nAu6wQc2vQS9Tpzx0fHokIyG6K8LSdBt0OE+xKdjNXnCXR0sVvcX4
 7Ed/5Dbm
 x2PpozQ1F93w2wgzGSPYAOyQBfzOWebpNzGVfaUF66XG38DN3tpNXiUpr6GXt6ztR7fA3zQaVtwWmixvBZCqpbU6xiX/TS7aZQXjp++f9gB507ILuIOh4EgValWAK26R+ZMS7NygKRekbZdpMTvL4hkL9Ek58X5c5KqrRVD50RCVvCMlCGHAS6LjaHcBEMOGGsYOKlEfKPx78K9SzumcPxAzseBSzrrUXC8TTLTwaqEdxySevpUXWsmqaFd9TaE36ahN20c2F8mfZFDPAu8nvZ4ckko7x5fuUi9VoIcyw5dUu5O3FMeiBS1XUjCoXEOLW7D+ZDQkUvHmgP9vKzit0epjdYMPuvC5IiMduUM180jGJXf+q5/kw+Kc5hftA0qGNNXGCRnfLTmHplzECLiHRmJ49VbMZ0dne+UaIntQbLZn/dj3xQCh19JG5SNQTC9pHqNf0/4SKCAGvewWxmlbjZ9GKt7Vfw/TRmAKb6EU7ynm6waaBLsD4gAUfTEK8YGMRYPTVfev0ninNbE7TPPxmmBzFI5GsjPDq3h/nROBeH0CTaG/RLiEqmvYFnmvG6OiGyTKcRxXV98Kbdl2u/VK4gTDFvVMrIrTB09BbqqxJksa2IbDtp65Av21rI9IiZIOZRCPxhj2JE2ezfEcwTSX6Pis6HV82WkFuG+f989txX9ZanrBHBJQMRn3gYu6jLXrUnm9s2iro/4tdWvX8PXLpFlWA/i20V15n7QxK+I2FVNZVD+9JIPlbKBbynQoqFAmcLNFLm6WeJhSoHykBfmZwxYgPLQV92R3Q56qPYuCvJovtkTusBW6nLKTvdZyGWWxUQkkXCAamP8iAD7Yb3+ibcxWTR24a2eCBfbDnpxl/Ks0upV0VOsf+cONc5e0a+rDqohI6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] powerpc: unconditional HAVE_CMPXCHG_DOUBLE breaks Microwatt
  hardware
- [Medium] powerpc: PTI guard in __CMPXCHG128 breaks Rust bindgen and
  sparse with GCC
--

commit f5d5b01205d6919b951d23499abdc1f83cd17368
Author: Nysal Jan K.A <nysal@linux.ibm.com>

powerpc: Implement 128-bit cmpxchg fallback

This commit adds a fallback 128-bit cmpxchg implementation using fixed
local register variables for compilers without PTI mode support, and drops
the CC_HAS_PTI_MODE_VAR_ATTR dependency when selecting
HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE.

> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index fc6350c733d22..87f433a098ffe 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig

[ ... ]

> @@ -241,7 +241,7 @@ config PPC
>  	select HAVE_ARCH_SECCOMP_FILTER
>  	select HAVE_ARCH_TRACEHOOK
>  	select HAVE_ASM_MODVERSIONS
> -	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC=
_HAS_PTI_MODE_VAR_ATTR
> +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN

[Severity: High]
Does selecting HAVE_CMPXCHG_DOUBLE on PPC_HAS_LQARX && CPU_LITTLE_ENDIAN
break boot on Microwatt?

microwatt_defconfig enables POWER9_CPU (which selects PPC_HAS_LQARX) and
CPU_LITTLE_ENDIAN, while system_has_cmpxchg128() is hardcoded to 1.

Microwatt lacks lqarx/stqcx. (microwatt.dts omits quadword-load-store
from ibm,powerpc-cpu-features), so kmem_cache_open() in SLUB will enable
__CMPXCHG_DOUBLE and crash at boot with a Program Check exception.

Gating system_has_cmpxchg128() on a runtime CPU feature check for
quadword-load-store, or excluding PPC_MICROWATT from selecting
HAVE_CMPXCHG_DOUBLE, would prevent this.

[ ... ]

> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/as=
m/cmpxchg.h
> index f57478ccdfffe..1b7e5b95754fd 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -627,6 +627,7 @@ union __u128_halves {
>  	};
>  };
> =20
> +#ifdef CONFIG_CC_HAS_PTI_MODE_VAR_ATTR
>  #define __CMPXCHG128(name, entry_mb, exit_mb)			\
>  static __always_inline u128					\
>  __cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\

[Severity: Medium]
Does guarding the PTI-mode branch with only CONFIG_CC_HAS_PTI_MODE_VAR_ATTR
break Rust bindgen and sparse builds with a PTI-capable GCC?

CONFIG_CC_HAS_PTI_MODE_VAR_ATTR probes $(CC), so on a CONFIG_RUST=3Dy
ppc64le build with GCC, bindgen's libclang parses asm/cmpxchg.h with that
symbol defined and fails on __mode(PTI) as an unknown machine mode.
sparse (make C=3D1) similarly does not recognize PowerPC PTI mode.

Checking defined(CONFIG_CC_HAS_PTI_MODE_VAR_ATTR) && !defined(__clang__)
&& !defined(__CHECKER__) would route both tools to the fallback path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210134202.1595=
683-1-nysal@linux.ibm.com?part=3D2

