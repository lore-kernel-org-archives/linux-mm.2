Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75BE0606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALwA30Fg
Received: by kanga.kvack.org (Postfix)
	id 4401A6B05B1; Sun, 13 Dec 2026 06:13:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 418316B05B2; Sun, 13 Dec 2026 06:13:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 355F56B05B3; Sun, 13 Dec 2026 06:13:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B01256B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:13:13 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2AEBEC0DA7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:13:13 +0000 (UTC)
X-FDA: 85538698266.02.44B63A2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 70168A0007
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:13:11 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ALwA30Fg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797160391;
	b=Gt4Dk9NNJlZO7Lams9xgKI+qi7bT/Mu4cHDeTF9Wlm/H9muVkbkKl0L5KgJ3UblGGDP4r6
	Bc/pGPo7nXC/QX7KQagdqMgVO/dPgc2GLddI81bKO93idfMW9W4wD5pg+SJYuXtEli6p4y
	fvzeyDeXODT0ZhMa+evx6Fyg7Fo/2DE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797160391;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/z6Qq8VORUWkobvNXwR5w6XIS1R1RNE8zkb5cgqd92c=;
	b=USpsWdLQEpXY3JYW137zwuIJfsN6t4JVUt2obGm8x2C0/OisxsQe66ZqaDJULmXfDNa+Kp
	XR7IpIrbz0ZeNDWLnIJ/Cb9V/f2oi8ODET7fRHfWLQ3cAY+y605eNNXKT4Q2Nz0+4uN02a
	WlMSIrrWnhVs8ZE0Kq+z6NejHZjbiYw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ALwA30Fg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CEF744DAC;
	Sun, 13 Dec 2026 11:13:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B25B1F01562;
	Sun, 13 Dec 2026 11:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797160390;
	bh=/z6Qq8VORUWkobvNXwR5w6XIS1R1RNE8zkb5cgqd92c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ALwA30FgqqD0NBOI4TvY91nM/9biltCqQCL1FWJ2+QJiuWe34rvKfE/RZTKVgESxQ
	 uIJ3QNUSzFcYmFGw9YBpLXJM8sz6QF3YW1Kom3/on0WlkeurZdSCqGhdg+tFWtUFHl
	 SD2CJ5xP0KUiUvziReqhelcP43mInIeW6ye4pxr2a68ey4BGJ3l7x+sDC2ikA2teFo
	 WK0S3R1Hiuk09JsiR2nonO7LgYjvfsvaM/LxUVYV1OS8G57u/YNnq0N9Ikv9HF3Yq+
	 Rild83rYFrzPeQs/GlvfgHO8T3gKTQn0uGz1VXv2fZdeVfS52HKo8lFzCY/DKnTvKr
	 oJXhSC8qH/d4w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] selftests/liveupdate: add seal-after-preserve
 kexec test
From: Mike Rapoport <rppt@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
 shuah@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
In-Reply-To: <20261130023247.2728481-3-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-3-longwei27@huawei.com>
Date: Sun, 13 Dec 2026 13:13:01 +0200
Message-Id: <179716038182.3624414.15183538167807587048.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: heyz9s8hhzro6f6bqunjbkd88stntcsi
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 70168A0007
X-HE-Tag: 1797160391-468847
X-HE-Meta: U2FsdGVkX19CxzR9Oq84ScwiPCesEH5FxFQKlsp1QmcbK9yC4GRF5RVW3KsWGjixfzpt4ibU9hOlZAf/qgi50mTNuiDnvax/wlkCE6UPDCnIdsjCnTmw5u9OI3ZhfQFGoikQyjBvFlAsVYf+95+ycpKLop7ygLxR1RohAdqfxlnElNrp7w0LPVuVAoT2pYND43hi1ZFuQjidAwkkkT9+m6SjXJViwiZe13Vffb0AD7JakyPFyhEs+/znJz04AKZ2DDiLzC1SyhMCvJvHQYkMtDmcGPZAk6cjCuBJ1mMSLD5iD1KKYgaYuykDEPMQULKMhu+gXGqJTZakuG+jItuVPMCmjtbjZTxttNF127YacjeUj+ycFd5lxO3V1v1ocRF7neeLXxKq+rMIffrNc/zrhaA8ecDqVW4hGEgrAk/MVcibOloo1HC83CpMr+mn4SpYABvNgwfqK0SSrwPY8cdfHGepRF/NWA/BJ08Uo7vYy3GhXTwcYEI8nYkbwie8K8DoK/squgrjqIvJU649tSUlrAh/bcGw0YU2BiwVMD3i4Zav+9A7fH8bv1Dqsva6RK7fNdpIkN3Ef/YdSZ9NKDZvdz39oNFD4GS2mVfxFj0Mc1lQ3rKS6JoT89rce3Z4q41Kaf8lb5dYUxOHRPesDf7bMhZO2MWO7oWiSt2Ei5fubRs7p0sbf8o1CiHV7keMJtfTj+5qUK9xbumNI6T9VQrglOrrUXn6Wvc1Iw2HfTMLj7OAzCJlpSwgfo6k7VPDNYZTD/5lhuS8oCaiuLrRku4Ua9mGnvDtqZfL29W54KarhszraT7GFHeWyeAAXWgql0HPwnkmc75jM3/xj5LACvtZu9clWSEnLb0NGDUq1BrsYNsIzIsivSLUzJ90gBiAJX0YOg009yw62Z1kgVR5E9m9Pf/0rZZnYE7ykstr7m8f07UNCp3RdcXK2fYCVzujPlJfdJkmv+I6svash7Lrbhk
 ShTFG3WX
 TEVcDoIz8QzEkSFeF2iL4Kg1HWyrqrbwjFKs4KriEq8EsmpEURlWyn4lW0DUMFrRCaLg7KAmoBUgMdNBch6iXztT+mTZc1kwRmvgnATyy/Iby8A6UgiyBgIDs1XAJMP2tGjiS46utirjkQGWMnImV0L4pcq3FsslcyTWcNi1y78YAC2e0Fj62VW5T//xLjIcnB8CnBzZUXphV9Ph0uSHiN+1/lk1ztiVD7aoRgJU3WbsPGdu+n+Ds2NrSrhJXpbL9RmfeHrIiCOJ8GYouxDdHZivX4Zpnlnoo4lo1NQ6scG4MqWY3Jmha+saLzRg5xGGVUlB1hWpybr6NNYKZX6YZlMUz/aQl+GeODN4bbNI2i63+Mqwl2zEmyPVL9ZyiQCo4bTuQkRSUnnvRO/61+6S2ynuGspW2VbExKun4xq04Upk0XRewRHncEvb/EuXi4Dco2CSROPOjzIu3KHg4ndCJQcJbg2JTXpKw+HukswTb+4QVKyp9HVOZTyCj0A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> Add luo_seal_after_preserve, a kexec test that preserves an unsealed
> memfd, adds F_SEAL_GROW *after* the preserve (which used to be silently
> lost across the handover), and verifies after the kexec reboot that
> both the data and the seal survived.
> 
> The test creates its own memfd instead of using the
> create_and_preserve_memfd() helper because the helper creates the memfd
> without MFD_ALLOW_SEALING, which makes it unsealable forever.  It is
> registered in TEST_GEN_PROGS_EXTENDED and TEST_NAMES so it runs in the
> vmtest CI.
> 
> Signed-off-by: Long Wei <longwei27@huawei.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile   |   1 +
>  .../liveupdate/luo_seal_after_preserve.c      | 170 ++++++++++++++++++
>  .../selftests/liveupdate/run-vmtests.sh       |   1 +
>  3 files changed, 172 insertions(+)
>  create mode 100644 tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 634211c666521..03bb09bb98674 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -6,6 +6,7 @@ TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
>  TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
>  TEST_GEN_PROGS_EXTENDED += luo_stress_files
> +TEST_GEN_PROGS_EXTENDED += luo_seal_after_preserve
>  
>  TEST_FILES += do_kexec.sh
>  
> diff --git a/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
> new file mode 100644
> index 0000000000000..19239a55ca371
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
> @@ -0,0 +1,170 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (c) 2026, Huawei.
> + * Long Wei <longwei27@huawei.com>
> + *
> + * A selftest to validate that a seal added to a memfd with F_ADD_SEALS
> + * after the memfd is preserved is transferred across a kexec reboot.
> + *
> + * Note: the create_and_preserve_memfd() helper cannot be used here because
> + * it creates the memfd without MFD_ALLOW_SEALING, which makes the memfd
> + * unsealable forever.
> + */
> +
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <sys/mman.h>
> +#include <sys/syscall.h>
> +#include <unistd.h>
> +
> +#include <libliveupdate.h>
> +
> +#ifndef F_ADD_SEALS
> +#define F_ADD_SEALS 1033
> +#endif
> +#ifndef F_GET_SEALS
> +#define F_GET_SEALS 1034
> +#endif
> +#ifndef F_SEAL_GROW
> +#define F_SEAL_GROW 0x0004
> +#endif
> +#ifndef MFD_ALLOW_SEALING
> +#define MFD_ALLOW_SEALING 0x0002U
> +#endif
> +
> +/*
> + * 32-bit architectures using the generic syscall table only have
> + * __NR_fcntl64; 64-bit ones only have __NR_fcntl.
> + */
> +#ifdef __NR_fcntl64
> +#define LUO_FCNTL_NR __NR_fcntl64
> +#else
> +#define LUO_FCNTL_NR __NR_fcntl
> +#endif

None of these fallbacks are needed. lib.mk builds selftests with
-D_GNU_SOURCE, so <fcntl.h> already provides fcntl(), F_ADD_SEALS,
F_GET_SEALS and F_SEAL_GROW, and <sys/mman.h> provides
MFD_ALLOW_SEALING. Other selftests, such as drivers/dma-buf/udmabuf.c,
just call fcntl(memfd, F_ADD_SEALS, ...).

Please use the libc fcntl() wrapper and drop the #ifndef block and
LUO_FCNTL_NR together with <sys/syscall.h>. libc already picks fcntl or
fcntl64 as needed on 32-bit architectures, so the problem that v2 fixed
goes away too.

-- 
Sincerely yours,
Mike.


