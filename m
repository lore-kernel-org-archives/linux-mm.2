Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F2E5606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNDrEtFg
Received: by kanga.kvack.org (Postfix)
	id 75EEA6B05B3; Sat,  5 Dec 2026 20:26:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 70F9D6B05B4; Sat,  5 Dec 2026 20:26:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D7C36B05B5; Sat,  5 Dec 2026 20:26:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2897E6B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:26:26 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8C37016074D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:26:25 +0000 (UTC)
X-FDA: 85511817930.21.5C7EAA4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id DFDFE180003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:26:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=cNDrEtFg;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796520384;
	b=B+NtuVVJtij43wvseRa7OjDyMQCyBAqSbjWG289wLyh0aYjQiuAFZNgWO5pqfyHZXxzp/2
	D9z7UOoKoJslHEyZdBhTbkiEmxnvvtucdqD0dJyC7A8uNvw4/jbE+8GvC+RBhiVTJ4L1wQ
	vODS+FRAfO92pAtseBHl62KDallqbQo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796520384;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9qHlKRfOa3uUzvpxLZLFgFfZEf3Et1QFN3LH66avM2U=;
	b=19QzadUEiXLSary/9MG1xWfElqJxNd+VIoyTWu4E0aZ+ILyTrULRfa/aR/fPtxv1z+6Gdb
	XcILQeC9j8iN3AG7PWcWi6nqXkZPgK3gxq8hVuhI69uSG4jmOYAoJkc98RpfIhgpgYkywc
	MCIPXYWozh6KajYxNm0lJ/68P/2CTpI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=cNDrEtFg;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 36DFB60A4F;
	Sun,  6 Dec 2026 01:26:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96C3B1F0092B;
	Sun,  6 Dec 2026 01:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796520382;
	bh=9qHlKRfOa3uUzvpxLZLFgFfZEf3Et1QFN3LH66avM2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cNDrEtFgHDVNCisiEKY6A32v80ZkbljGcc1aCmMLqSrPNrE8DCTMrFG2j4eYZuhiE
	 vARy/wCwK7La5S4jf3S74kSrmDeLnP9yWsbQghmUMKi7mnUn+TpuKvCCiMJVJsXLaV
	 wKu06F2NGG7JGjFv+OgAE23Uay6aTdGIF3akYPpUceYqtr1S1t3bNr9mc4WeOncZ9q
	 GeatCxRSV4nNC9vF6AL0L9ELA/XMAnVt2m7xSNZ2chX/mXbV5m1NmV38EBTzV7M6zb
	 lfjsLukPke0Rds1e6GdnpH+mGuvgAMH4K/UcuZXC1VfNPFCYSkGNRIYlOtNapliMBE
	 +obtvmuiQABtw==
Message-ID: <sashiko-outbox-252030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 3/9] arm64: extable: merge UACCESS_ERR_ZERO and
 KACCESS_ERR_ZERO into ACCESS_ERR_ZERO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, catalin.marinas@arm.com, will@kernel.org, akpm@linux-foundation.org, rafael@kernel.org
Cc: mark.rutland@arm.com, james.morse@arm.com, robin.murphy@arm.com,
	nikumbh.adi@gmail.com, tony.luck@intel.com, guohanjun@huawei.com,
	mchehab@kernel.org, lenb@kernel.org, xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com, tianruidong@linux.alibaba.com,
	tongweilin@linux.alibaba.com, baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
	david@kernel.org, liam@infradead.org, vbabka@kernel.org,
	rppt@kernel.org, mhocko@suse.com, ljs@kernel.org, surenb@google.com,
	shivankg@amd.com, wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com, ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com, nao.horiguchi@gmail.com, ziy@nvidia.com,
	tujinjiang@huawei.com, mgorman@techsingularity.net,
	kaitao.cheng@linux.dev, chengkaitao@kylinos.cn,
	muchun.song@linux.dev, nico.pache@linux.dev, ryan.roberts@arm.com,
	dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
	usama.arif@linux.dev, kas@kernel.org, kees@kernel.org,
	andreyknvl@gmail.com, dvyukov@google.com, gli@kvack.org,
	der@google.com, ryabinin.a.a@gmail.com, vincenzo.frascino@arm.com,
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
	dave.hansen@linux.intel.com, hpa@zytor.com, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	ritesh.list@gmail.com, sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org, naveen.n.rao@linux.ibm.com,
	linux-mm@kvack.org, kasan-dev@googlegroups.com, x86@kernel.org
In-Reply-To: <20261205012435.1406255-4-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
 <20261205012435.1406255-4-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 01:26:19 +0000
X-Stat-Signature: qhieb187dex9skjafcnort11a81aghto
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DFDFE180003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796520383-935403
X-HE-Meta: U2FsdGVkX1/jSiqDJZ9XcNo2CIC4vfRH3iJSUsEMUQ5ZIIL4FJ0zke2iGENPza/ZIuVXduRsZWa6SZGhUOpDR9EzpQqNvXmNPyh6vpJ0M4VHWVdzbqROMD41XulJce824exPSPwO7ct7Gt1X1Y/+PxGTnVWzN8JpLpKUmj4Mpj1866Hi8yRsLzKo3qEh0USsZWC6IwtJgFl9/5LSdE6mK4aTAw/6YcZ4zEDZgQqnHkmG2DT0IFQ/2KH2zgP8LQL17yxIwfLCINjt/iZk4tvffiKA2yKLRCrB+O8M1VIAPdS9hHZerxeuWTJ5Kx7QWnsJW9/DTpj5TszdYX/b9FkZGsj54KHfxyHHv0DHf2QK5YRxNltYpiGBqofo6i9huG+YoMNLOj4TaJk7fyw4wu6BAzsZntYR/9Asw+IHTpl/QTWFAIGEsxIIAzxOYqNDeMNe0fNGig4gyBxmMVneLSN7iDQ06wmh47Idhrsf+oHyeWMiiGe8SJ6wDwc7qZNGZ/z9bl/8JJvBYIEE5gtyyb45nXY1QZVoFR3+HQt8/y2we/y8PNXeeq/IKiGzGPhm4eVXVyRJdv9yZGrpO/HSpfbW0eJWQbK0od1q5b8tO+jcrz/D8+EqxfnNvI5TStjcPjKP0FIFjZbYQy2GvOxV//Sx35ghhWG8tE8853Xun1IhGLOK2+KQv40KYHx04/grr2SUr7mI+i6JPs5g3m/tI1ox/GQeHbpPKqbnhfaKT+hz82yGvmQ14P4ExycylmMUd2FONuQincF1D4DPDNU7wdAI59ei0ds/oD853w+azJ+3R/dybf/F8Bnah8rNEf7sOiAFliOQ6cYFm2FkX7y5RlKfhMa6MtOnR8DZgyLNS6XzAXxdvd9n8Aix98AfkRqkx2sbz+1aJFtRdnHYXcH2CaKWdZyXUjodhLbPHnW61K1HDCeWsWNDpWztf9PGPJxfsoJLCGf3VdwH9j7ysyWK1b8
 n3aXpmIo
 K9yFltSO6fsebuRhNuhkCBEbFSy93i/lQfu1iMLe5CrUwOe1Qkj+Vh9PlHBdIMTaE3M9BvgBFzqBPM+SO5tprZ9PQ3pThl1W/HTzBa4Lysx+kcy29notMSZd0AYdSsEZCtcuEFsV3gv+tI+Q5VCGHAoRhH+fmPvGHCB/nNa4F2LNs8Bpv8JwOvOvyqiPhj4DVwEZfKHjzQWDR3O1nQfJtU1Q15a059RlCkNy4E7fuoSpuUo7iVTgQ8TnPAq/0Deo+d9+VRcHuBEkpS232q/6ipoGjEro2WsGfxGiwulFR0G+QyWi6AAPNpjlv1R53sdoT/947lzAPsh60GyLFCCfwNAq05ZWRXOnkkuePugEoDILQzRwBnSH5Hl9iY2RkevTusPBHPYokM8fF650mxZh0mKUXk4BbfrTt2vNEkPGC4c/S9ilV1Vt5MI1DXGkl4s5IJ+PIFz3KihJhjGybAQun7c+o1fD9Z8UJ5iLtbzc0qWwq0lPq5vmUjMHoHrRUTlzUtpitHIGV+lxg7I9p8u00RJ0ahlXXAgtgAiA2iQPe/Vpxz8JZWKT2DX6IdYxNsU4uJYN21vbAXAQyHJcQA7kCsx0n3lglNuWmlyhSMTGd9DceCkZ1qy5mRQTuVAygUMu4cNyMMstn0HVQjLQlBXaLTFcoLN8wHe69/7BEY7QKXB6mBI1fGGZS5C83RXOnRj2U7I7Xa2IngvbqwTEhcoHOaTLmcb9yY0HcSvShmY9dKx5fa/SQH0KzOXMhFDvxllf7L01dG+B2VG/pzfp+7BDrZ97vpVhGU3UZrdEcHEN6ZYLMCRlXsFLrjp47aDlyECuO9Hr/2tfGxW6LrnSetAZp3eImS/iFLx4UK5Lf6OD4bUueTJW1/4BDKyw1nvRnAuxUfQoERYhPYVbWVWrWuZ/KDvpuYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: extable: merging KACCESS_ERR_ZERO breaks
  kaccess/uaccess SEA split
- [Low] arm64: extable: duplicated UACCESS_ERR_ZERO and KACCESS_ERR_ZERO
  macros
--

commit 770e390d707bb88f38fe626fe07a20231f1369d8
Author: Ruidong Tian <tianruidong@linux.alibaba.com>

arm64: extable: merge UACCESS_ERR_ZERO and KACCESS_ERR_ZERO into ACCESS_ERR=
_ZERO

This commit merges EX_TYPE_UACCESS_ERR_ZERO and EX_TYPE_KACCESS_ERR_ZERO
into a single EX_TYPE_ACCESS_ERR_ZERO exception table type and updates the
extable macros and fixup_exception() accordingly.

> diff --git a/arch/arm64/include/asm/asm-extable.h b/arch/arm64/include/as=
m/asm-extable.h
> index d67e2fdd1aee5..06b19023939be 100644
> --- a/arch/arm64/include/asm/asm-extable.h
> +++ b/arch/arm64/include/asm/asm-extable.h
> @@ -7,12 +7,11 @@
> =20
>  #define EX_TYPE_NONE			0
>  #define EX_TYPE_BPF			1
> -#define EX_TYPE_UACCESS_ERR_ZERO	2
> -#define EX_TYPE_KACCESS_ERR_ZERO	3
> -#define EX_TYPE_UACCESS_CPY		4
> -#define EX_TYPE_LOAD_UNALIGNED_ZEROPAD	5
> +#define EX_TYPE_ACCESS_ERR_ZERO		2
> +#define EX_TYPE_UACCESS_CPY		3
> +#define EX_TYPE_LOAD_UNALIGNED_ZEROPAD	4
> =20
> -/* Data fields for EX_TYPE_UACCESS_ERR_ZERO */
> +/* Data fields for EX_TYPE_ACCESS_ERR_ZERO */

[Severity: Medium]
Does merging EX_TYPE_KACCESS_ERR_ZERO into EX_TYPE_ACCESS_ERR_ZERO break
the separation between user and kernel nofault accesses needed for
synchronous external abort recovery?

Commit 4953fc3d3270 ("arm64: extable: add new extable type
EX_TYPE_KACCESS_ERR_ZERO support") split these two types so machine check
handling can distinguish __get_kernel_nofault() and __put_kernel_nofault()
from user accesses.

In the follow-up commit "arm64: enable recover from synchronous external
abort in kernel context", fixup_exception_me() handles
EX_TYPE_ACCESS_ERR_ZERO unconditionally without checking ESR_ELx_WNR, so
an abort on copy_to_kernel_nofault() is silently fixed up.

For example, text_poke_memcpy() ignores the return value of
copy_to_kernel_nofault(), so fixing up an abort there lets __text_poke()
flush icache and return success over partially patched kernel text.

Collapsing the two types also prevents insn_may_access_user() from
rejecting _ASM_EXTABLE_KACCESS* entries as kernel accesses.

[ ... ]

> @@ -96,7 +95,7 @@
>  #define _ASM_EXTABLE_UACCESS_ERR_ZERO(insn, fixup, err, zero)		\
>  	__DEFINE_ASM_GPR_NUMS						\
>  	__ASM_EXTABLE_RAW(#insn, #fixup, 				\
> -			  __stringify(EX_TYPE_UACCESS_ERR_ZERO),	\
> +			  __stringify(EX_TYPE_ACCESS_ERR_ZERO),	\
>  			  "("						\
>  			    EX_DATA_REG(ERR, err) " | "			\
>  			    EX_DATA_REG(ZERO, zero)			\
> @@ -105,7 +104,7 @@
>  #define _ASM_EXTABLE_KACCESS_ERR_ZERO(insn, fixup, err, zero)		\
>  	__DEFINE_ASM_GPR_NUMS						\
>  	__ASM_EXTABLE_RAW(#insn, #fixup, 				\
> -			  __stringify(EX_TYPE_KACCESS_ERR_ZERO),	\
> +			  __stringify(EX_TYPE_ACCESS_ERR_ZERO),	\
>  			  "("						\
>  			    EX_DATA_REG(ERR, err) " | "			\
>  			    EX_DATA_REG(ZERO, zero)			\

[Severity: Low]
This isn't a bug, but _ASM_EXTABLE_UACCESS_ERR_ZERO and
_ASM_EXTABLE_KACCESS_ERR_ZERO now have identical bodies.  If these types
stay merged, could both expand to a shared _ASM_EXTABLE_ACCESS_ERR_ZERO
helper macro to avoid duplicating the definition?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205012435.1406=
255-1-jiangtianfeng@linux.alibaba.com?part=3D3

