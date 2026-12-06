Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2A60606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogAkEt2W
Received: by kanga.kvack.org (Postfix)
	id 4A09D6B05B7; Sat,  5 Dec 2026 20:26:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 450656B05B8; Sat,  5 Dec 2026 20:26:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33F5E6B05B9; Sat,  5 Dec 2026 20:26:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0D5FC6B05B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:26:34 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 59DF480323
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:26:33 +0000 (UTC)
X-FDA: 85511818266.02.E50FC75
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9EDB1100008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:26:31 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=ogAkEt2W;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796520391;
	b=kDV+PFAVYFj4P2/mD2/UmWa8SPcGymZERmDTBWUcXpJUQh/P8+fDHns2ggnRzUTEvB5qos
	1T9s7kxs3Y6eWupplcfu1WLxcv+ZGMgPfM+MFBvyxyC52YALckFmNywUKZHS5zlwxVJSOf
	AlnUDQRQlya1B3ejxjPwuQOLPOdTXs8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796520391;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+vUxI0+PEJQKQU77ei4AksbcpGEBAMUAiIZD5FTsDIc=;
	b=8NUFWvYnC0aB69//8mLQKoP6Rt4t50RM/yhrSDnDelsnoz5Ki5m+qZ6dlK1oKiFPVZF7xd
	BgNlij+K+BAQkeTK3gOG3GUx8Db9hTE4nCutwbqoOsMJzgj6esXaIznBHcvOYG4wh8jQzJ
	kot2xJeZhCVVqgBUs2HpaZ1Ovz7PZVA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=ogAkEt2W;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0664C43CDA;
	Sun,  6 Dec 2026 01:26:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49ED1F0092B;
	Sun,  6 Dec 2026 01:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796520390;
	bh=+vUxI0+PEJQKQU77ei4AksbcpGEBAMUAiIZD5FTsDIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ogAkEt2WF+2RTXw02xAsY92fp5VsWo9PR3nrCiMpEmX5chHs4isI/TDFQreA1wkLb
	 jq4QqZBe3LiNWWxvE3t5LZApNvEjcwhBcHF3yCmBpu4+TipP7KD+qx3JyeskYmqxq+
	 rsjHnhQe6VlwFlPzUr1+QE4XMX7ZRXUbA8om8xxZ3O89qMWp3jsLRA/BsV3G5ul2J5
	 JYcntzlf2OY8I4Yr370BximEwrQEVIvT/sBxNoM5Fxp7Sp6NzpKLEzu7JqLDCixXT9
	 QzI/nnVKdcMNcLxTkgop0BDCbClkVGvjXUiy/S83w/3q4aTGjlMQq1GefAA58OBCvH
	 QJqe60o4zPg8w==
Message-ID: <sashiko-outbox-252034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 7/9] arm64: introduce copy_mc_to_kernel()
 implementation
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
In-Reply-To: <20261205012435.1406255-8-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
 <20261205012435.1406255-8-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 01:26:28 +0000
X-Stat-Signature: fnprxsquwen3b6coysebffd6rzsz1rec
X-Rspam-User:
X-Rspamd-Queue-Id: 9EDB1100008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796520391-627047
X-HE-Meta: U2FsdGVkX19jmlkCx+M8Y8Ta7gEM/+iaalLXWPtZIIWFa66UBsHORp+A9TEVoAz1kskb38caRxFxufRW74j0C6BzuTJSDqIDYusFlJQFR1vx5IM11xn6e3NbaWi54ojyVDksJet0freynM02Qf024WZJZ3dmgzNr6VgTnhUdF8tcT2hvX3hmBCo56RsU+pOH6Aq+uLd1CVkpAu39YlevH2PmZooZTESfESMyXH0UpYFJsHEKaevqmmMK1Gs/Bvplj9wSnYZdTLUjc/kTvGCmVUM0Ch5CIzqDSJezLY4yS1opeX+hifLHUoyiqqfJf9O9xUUIFF2tvywlgxmiQpjDwFPIeciDqNfxUseU0Mikl02V9aBamZV1LyVtzstwZNrVqK0qY4vkHSSAmgg//2Sbd6kixEaiW8Nt5qG/UkNpvt4fkMCnvtimsirnxOwlTddzaRybl+6adE2TqvTeVcyqemHD2ISqh1gm0dNfJcvqRWT7TBA+/IXSiaK81FiOYXo6TUoDnpvzliUIeNw1sb9q0eQrn8LgNKuiRKdVD5rW0WPo4IZH+p43X93hYkOAjTgPuCsGkcTNayClgHD/pG4Z07FPYZ2HlaUYqCpcLQ5TfxxH9DThmbZMYlixiPAXfhxohq2INnRW/d12Oh+oMIz0uZ3rNIw8I+Kniy/BBzw/2FDkMiSGM7rDopRhsxbJG9XGx+CxFFdxfokEdaDH2gHBQ3KsNmgwoF0DTWKxyKXUvbBsYko3oq/mYJ5Qf53Wfx3dmlNUlo7sU9JGyG7XyayG/os58IV/ruV775NyJ5/uq5q5cbXtkFNTgCTgdwZUL5M8+N6b3If7puPB2788TNMO38NSdiRNj54Nuy3wDe9T6f+kgSDEEgki6bg/QjvzBWfSft9EvVZEMjBeIY6lO9dyBAKWkv7jD4XbfLK9IuvfSXR23/RzEpqz4lK23g+xnP2n+N1h+K6hXBBMaKioMnA
 OxMeN8yF
 iMpDhRMtghh3DaaWELj039refRIzfNn1jJw0DtNO/uE8LdqGvTpdmNUZARkLK+bNQycamppOmG90XTWsx8dmwRjBCoU+2Wc9tXqvYdBbRcQLhHBYf+bvqOk3uTHh2lhO3kgTP5n+qs0Z5YJnxMf84Czvik8N14zFcO8DN6Oo/QEJjcFvUYxVEvwy+KEHR8gETwIB+Cfxi3Vay1wnE5PO1gpduB4RfCCV1T4smKoDczLSdgpicBuEHEVwq5xieVSTyCSPbTb3HRlQU1E9a55PPRk3eCGIJn1yAPUDvnRb5+/573LLZnHJoRl18TyyvT280QoyeyGYSDiSJuyhVVeZXUCg7ydFWwc7icuMypO5OYtcOjknLVjjS+UUeYf1MYUbIFyuveFjEtiyuxPeUynsBZALaUS3ZngL58ua6N5PR6uKXTYgJcOZ8JESBRnVnoI+2j0SRQ19ZAzJQZwFA+xoSJd3qz1WqO9DqwTLlH+K0f3KuAJIuTlsqKS/FxNu4g982qFmOXf/gG4hV3/LAcXZTyeQPuNzh2Y9isE/XmQoyfM09HI9oWX/MmJFLgES2KNttjfjPc8rMHzYtEYBDa7iwLy0EUqjklDTXJqWSGcgIA6es1Vi8spneWbcufpdPFJKwkBR4MQNMJC6Z3KbpjpXjw7gQOL255LziENXJAp4A+M6lK3O4208AZ6xOk2SkUxFUBK4iLELw2a9V5kxN+BQUDk6VgphfMHitpRZhD/mc94CsGgx77mizBZ3Lz9GFra4dcrfspK4n8PuHhHARg8/qitJReRn8YmDxd7Hs5g5BLwQFZ8zWTc4aZKsoidrlGyuNI7lepXSz8RpBjncJ1vhaJUWWEl/a3OonGwzuRk5ohd2l6sS0r35rlTYp0zhD62cD3Dy/YYNFraFJygLbdvo0Ec9+uwias6jbgePtsJYAM8DsJ3jRKYWVVruB3g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] arm64: copy_mc_to_kernel() omits KCSAN instrumentation
- [Low] arm64: unconfirmed privileged MOPS SEA progress in __memcpy_mc()
- [Low] arm64: unconfirmed ESR_EL1.WnR for MOPS SEAs in
  fixup_exception_me()
- [Low] arm64: copy_mc_to_kernel() skips instrument_memcpy_before() for
  KCSAN/KASAN
--

commit 6b62a64a134e02b524513d98d82bc0317b32a3bb
Author: Tong Tiangen <tongtiangen@huawei.com>

arm64: introduce copy_mc_to_kernel() implementation

This commit implements copy_mc_to_kernel() and memcpy_mc() for arm64
using the forward copy template with Synchronous External Abort (SEA)
fixups, along with a KASAN wrapper in mm/kasan/shadow.c.

> diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/ua=
ccess.h
> index 9f5bd9c69c249..734dde180a5a9 100644
> --- a/arch/arm64/include/asm/uaccess.h
> +++ b/arch/arm64/include/asm/uaccess.h
> @@ -498,5 +498,22 @@ static inline size_t probe_subpage_writeable(const c=
har __user *uaddr,
>  }
> =20
>  #endif /* CONFIG_ARCH_HAS_SUBPAGE_FAULTS */
> +#ifdef CONFIG_ARCH_HAS_COPY_MC
> +/**
> + * copy_mc_to_kernel - memory copy that handles source exceptions
> + *
> + * @to:		destination address
> + * @from:	source address
> + * @size:	number of bytes to copy
> + *
> + * Return 0 for success, or bytes not copied.
> + */
> +static inline unsigned long __must_check
> +copy_mc_to_kernel(void *to, const void *from, unsigned long size)
> +{
> +	return memcpy_mc(to, from, size);
> +}
> +#define copy_mc_to_kernel copy_mc_to_kernel
> +#endif

[Severity: Low]
Does copy_mc_to_kernel() lose KCSAN instrumentation when
CONFIG_ARCH_HAS_COPY_MC and CONFIG_KCSAN are both enabled?

Previously arm64 used the generic fallback in include/linux/uaccess.h,
which calls memcpy() and is intercepted by KCSAN via __tsan_memcpy().
Because memcpy_mc() is an assembly routine rather than a builtin,
-fsanitize=3Dthread does not instrument calls to it.

As a result, data races in copy_mc_to_kernel() callers such as pmem or
dax reads go undetected under KCSAN.  Calling
instrument_memcpy_before() here, as arch/x86/lib/copy_mc.c does, would
preserve KCSAN coverage.

> diff --git a/arch/arm64/lib/memcpy_mc.S b/arch/arm64/lib/memcpy_mc.S
> new file mode 100644
> index 0000000000000..c7a217808feeb
> --- /dev/null
> +++ b/arch/arm64/lib/memcpy_mc.S

[ ... ]

> +	.macro cpy1 dst, src, count
> +	.arch_extension mops
> +	KERNEL_SEA(9997f, cpyfp [\dst]!, [\src]!, \count!)
> +	KERNEL_SEA(9996f, cpyfm [\dst]!, [\src]!, \count!)
> +	KERNEL_SEA(9996f, cpyfe [\dst]!, [\src]!, \count!)
> +	.endm

[Severity: Low]
For a Synchronous External Abort taken during privileged cpyfp, cpyfm,
or cpyfe, can ESR_EL1.WnR be 0 or unknown on a destination-write abort,
or 1 on a source-read abort?

This rests on an arm64 architecture detail that could not be confirmed
from the kernel source.  fixup_exception_me() in
arch/arm64/mm/extable.c handles EX_TYPE_KACCESS_SEA solely by testing
ESR_ELx_WNR.

If a destination-write SEA can report WnR as 0, fixup_exception_me()
will treat an unrecoverable destination-write error as a short copy
instead of failing; if a source-read SEA can report WnR as 1, it will
reject recovery and trigger an unnecessary panic.

> +
> +end	.req	x5
> +SYM_FUNC_START(__memcpy_mc)
> +	add	end, x0, x2
> +#include "copy_template.S"
> +	mov	x0, #0
> +	ret
> +
> +	// Exception fixups
> +9996:	b.cs	9997f
> +	// Registers are in Option A format
> +	add	dst, dst, count
> +9997:	sub	x0, end, dst			// bytes not copied
> +	ret
> +SYM_FUNC_END(__memcpy_mc)

[Severity: Low]
On a Synchronous External Abort during privileged cpyfm or cpyfe on a
source read, can destination bytes before the reported dst remain
unwritten, or can cpyfp take an SEA after transitioning dst into
Option A format?

This rests on an arm64 architecture detail that could not be confirmed
from the kernel source.  Commit fe59e0358d9b ("arm64: lib: Use MOPS for
usercopy routines") documents the fault-progress guarantee only for
unprivileged CPY variants, not for privileged cpyfp/cpyfm/cpyfe on SEA.

If bytes before dst can remain unwritten, sub x0, end, dst under-reports
the residual and callers such as _copy_mc_to_iter() will treat unwritten
destination bytes as copied.  If cpyfp can fault in Option A format,
branching straight to 9997 skips the Option A adjustment and returns 0.

> diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
> index d286e0a045437..da21a13151b9e 100644
> --- a/mm/kasan/shadow.c
> +++ b/mm/kasan/shadow.c
> @@ -79,6 +79,18 @@ void *memcpy(void *dest, const void *src, size_t len)
>  }
>  #endif
> =20
> +#ifdef __HAVE_ARCH_MEMCPY_MC
> +#undef memcpy_mc
> +unsigned long memcpy_mc(void *dest, const void *src, size_t len)
> +{
> +	if (!kasan_check_range(src, len, false, _RET_IP_) ||
> +	    !kasan_check_range(dest, len, true, _RET_IP_))
> +		return len;
> +
> +	return __memcpy_mc(dest, src, len);
> +}
> +#endif

[Severity: Low]
Should memcpy_mc() instrumentation use instrument_memcpy_before() and
instrument_memcpy_after() from include/linux/instrumented.h instead of
adding an arm64-only __HAVE_ARCH_MEMCPY_MC override to
mm/kasan/shadow.c?

This override sits in generic KASAN code outside the legacy
!CONFIG_CC_HAS_KASAN_MEMINTRINSIC_PREFIX && !CONFIG_GENERIC_ENTRY guard,
and because CONFIG_KCSAN depends on !KASAN, mm/kasan/shadow.c is not
built under KCSAN, leaving memcpy_mc() uninstrumented there.

Wrapping __memcpy_mc() with instrument_memcpy_before() and
instrument_memcpy_after() in arm64 code, as commit 61b258b0d2f6 ("x86:
call instrumentation hooks from copy_mc.c") does, would cover KASAN,
KCSAN, and KMSAN together without touching mm/kasan/shadow.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205012435.1406=
255-1-jiangtianfeng@linux.alibaba.com?part=3D7

