Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9835B606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=c0eZywAK
Received: by kanga.kvack.org (Postfix)
	id 493656B05B9; Mon, 14 Dec 2026 01:37:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 443B06B05BA; Mon, 14 Dec 2026 01:37:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 359F76B05BB; Mon, 14 Dec 2026 01:37:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E167A6B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:37:56 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 390F01A02BF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:37:56 +0000 (UTC)
X-FDA: 85541633352.15.7A85CE6
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2D0BD40006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:37:53 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=c0eZywAK;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf04.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797230274;
	b=IsYGItvg6chSSPcAQtoOtV32o9Cwp1caxXetq77nbuL9+igG79AwrZqMb4Tf+YQ+PhrUhp
	ZhkbQ6lXok5dVXBZnpuwpC86X48NVvZHpHCYlNAZHJDWm456sR/JD5dYuHEDYo03/puSuY
	gIvbnESYm6MkCYYh6x7v66K4qCawQJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797230274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IZQG2gNrG0iPviaQog7SFiapdWI0MVVZiID+HNN0XxU=;
	b=PzCeYmUGPoFkS/ML4BactLjaPiIzz7UiaM/+3rstW68s/ZED9IxkfTzu2DXAIQKMYVNajo
	9cZH4yjmguhIg/N1Uqp/qVobIKTs8/Oc9k169qnSoqBYSU4HGRjwE3w1L2He5LrNwGXCaB
	/eQLZO2BtA4cDF/0TZw79ViPJwfOO0U=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=c0eZywAK;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf04.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=IZQG2gNrG0iPviaQog7SFiapdWI0MVVZiID+HNN0XxU=;
	b=c0eZywAKoH6RRoyCS2ExlFSI06twxPkGFN8PNjHY0GlWNidEGqDA5LUYRdQbYribsuF1aN3xn
	1ttwTYtZihyIGFWJCIGNYJ7I+S7HJ92s6EAyGfQ14MDl+N/oRFVSBeRPOCNte4Y1aMRmJ3H/HkC
	1FHQuUL9A9vqe1H0NxhukF8=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jnr6k1yZLz1K9Cb;
	Mon, 14 Dec 2026 14:36:14 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 45FEA40586;
	Mon, 14 Dec 2026 14:37:45 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 14:37:44 +0800
Message-ID: <7020550c-a2e3-4308-8758-faf578937aa4@huawei.com>
Date: Mon, 14 Dec 2026 14:37:43 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] selftests/liveupdate: add seal-after-preserve
 kexec test
To: Mike Rapoport <rppt@kernel.org>
CC: <pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <shuah@kernel.org>,
	<akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-3-longwei27@huawei.com>
 <179716038182.3624414.15183538167807587048.b4-review@b4>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <179716038182.3624414.15183538167807587048.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Stat-Signature: mk9py6ii1w3chgcqjh55fnarberg8n6h
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2D0BD40006
X-HE-Tag: 1797230273-196914
X-HE-Meta: U2FsdGVkX1+ES88dGH6aEorkag1+4WYVooPaGkiUESkBNKB/13Te/SjMKEgOwhf1WrRAFFJMx+fMNl4xFnea/SkNk48O/gFvCmOmFGgarvnn7w5exIDmrZk1CDmb4fQd/K7XnGJdeyiAfbyuSN5SiSW3uY7e16hMZtibf5UIPtId7UlFBVl944hf3z5dlMjbE4yfqkUs43l+dHtNgXPZgGpbYIC92ZS+EYg6C7uAwDqKZiVJr9MKXfFIvFqy8GjvWN0VjImqqHX2E/YPsvYCdU09njpvkqMoACimRo5RACNURGYyhwHhFH61HHMJ8eSkCW8AM51YgyKaMy9vP7xSecBW8E2gzb4wXKOfUwj9lopuTZ+vc3tuwnS080RAgELDyrz+wCFh7UBHsKHJ8HvrCNUrCaQbiz5M4M9s75Fz4JfN9y/W10+V6RfLYRauTEIUQqTqf8M94cqrV+6ECavhaMVIC/Ag/NqQY3YVuZboZdbRPp3D2/SJ+eux/z1RvaN9Uve7e69yrntgxQQVTiQ/SHjs2JmBVf6NG3keym00DxWGKYqnIJDU2CvI25VMLW4A0Me/pm8AFs1TOTkzsOgQ8Zhubm4263HgrvIqdmvoJissIokFN4eLrTyFu7djurIldbM2D9exb3gjpLNU9rm4ViDjt4yMPU1TdU11dj+pKyJMviCi51jaowWsgDa+PnSi5umPABHdhpt1n4UW9V+YZtkNEGpM1klNoDY2FKjYSKPtPbxV5Axoi9BAPdvMA0YVAXtH5H27ylSACeq1e2L1JXQvrNPSGQeuCz0I54ivOqSocm0LCkVkly8hYe+nyT8o4oAKg4nDEq54Xz9jWsn/9aOpWKvvexUQv6gEdk3fE5SQVtWSp9Y9VRZ949uifQchPOezrltQ2I/p/AKw6x3HG54RWIWQn/XBzuUHiHxcianmr6nBVvKrrom5zAwcY86TRkTScl/IjpKhCH0IYZ1
 blPeWXh1
 zKrNYjnS0BN6pU+DGyOGLTH/7W893FmsKcZpufDA1B39B3IFx94uaA5EKFCMmmiqKFF8dtl1/axXAO4BPG9ahpBR07xByzFhg1g25Ff1tQ1WSFZlFAxBmin4i4UCNPe9I2ZxUwMcAjREQquDV3oq07kzHNT/WP1qeCRdhQYmrLsdrSQ3taYZvD9K/IybDjT8QvtfNfh4vx5BABQ8EwTMdbYKJ++pL6Fz+ny9kYkdauNxFyQ8K307fnfxnckssafYtPjLfcE26G/7GhqTH4gBGwd7NVg+aff6aDRmF/M0zYLxnqFYWEBfbRW80+5cI23HeUdCr9O6YCCHYWMwM9DrgJbgN3k8bW8qC/AcAheSL2JrcwXoxu/WvmugedgzVxIZ6VtcoOvnsJuHtY2UMP3q94kYdYLJuzh1jOYmSTx1vjkmPouZS6g6v0qFfOZhKXEGtp3ogA9JaqMjpa+wyS+mXbSJlKrpnUvCCjgFbTCCjDAL576o1rFdh7yyge+HPVepLL7Afylr6JoPsyR1z2+SOn0v1gA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Thanks for the review.

=E5=9C=A8 2026/12/13 19:13, Mike Rapoport =E5=86=99=E9=81=93:
> Hi,
>=20
>> Add luo_seal_after_preserve, a kexec test that preserves an unsealed
>> memfd, adds F_SEAL_GROW *after* the preserve (which used to be silentl=
y
>> lost across the handover), and verifies after the kexec reboot that
>> both the data and the seal survived.
>>
>> The test creates its own memfd instead of using the
>> create_and_preserve_memfd() helper because the helper creates the memf=
d
>> without MFD_ALLOW_SEALING, which makes it unsealable forever.  It is
>> registered in TEST_GEN_PROGS_EXTENDED and TEST_NAMES so it runs in the=

>> vmtest CI.
>>
>> Signed-off-by: Long Wei <longwei27@huawei.com>
>> ---
>>  tools/testing/selftests/liveupdate/Makefile   |   1 +
>>  .../liveupdate/luo_seal_after_preserve.c      | 170 +++++++++++++++++=
+
>>  .../selftests/liveupdate/run-vmtests.sh       |   1 +
>>  3 files changed, 172 insertions(+)
>>  create mode 100644 tools/testing/selftests/liveupdate/luo_seal_after_=
preserve.c
>>
>> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testi=
ng/selftests/liveupdate/Makefile
>> index 634211c666521..03bb09bb98674 100644
>> --- a/tools/testing/selftests/liveupdate/Makefile
>> +++ b/tools/testing/selftests/liveupdate/Makefile
>> @@ -6,6 +6,7 @@ TEST_GEN_PROGS_EXTENDED +=3D luo_kexec_simple
>>  TEST_GEN_PROGS_EXTENDED +=3D luo_multi_session
>>  TEST_GEN_PROGS_EXTENDED +=3D luo_stress_sessions
>>  TEST_GEN_PROGS_EXTENDED +=3D luo_stress_files
>> +TEST_GEN_PROGS_EXTENDED +=3D luo_seal_after_preserve
>> =20
>>  TEST_FILES +=3D do_kexec.sh
>> =20
>> diff --git a/tools/testing/selftests/liveupdate/luo_seal_after_preserv=
e.c b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>> new file mode 100644
>> index 0000000000000..19239a55ca371
>> --- /dev/null
>> +++ b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>> @@ -0,0 +1,170 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +
>> +/*
>> + * Copyright (c) 2026, Huawei.
>> + * Long Wei <longwei27@huawei.com>
>> + *
>> + * A selftest to validate that a seal added to a memfd with F_ADD_SEA=
LS
>> + * after the memfd is preserved is transferred across a kexec reboot.=

>> + *
>> + * Note: the create_and_preserve_memfd() helper cannot be used here b=
ecause
>> + * it creates the memfd without MFD_ALLOW_SEALING, which makes the me=
mfd
>> + * unsealable forever.
>> + */
>> +
>> +#include <errno.h>
>> +#include <fcntl.h>
>> +#include <stdio.h>
>> +#include <string.h>
>> +#include <sys/mman.h>
>> +#include <sys/syscall.h>
>> +#include <unistd.h>
>> +
>> +#include <libliveupdate.h>
>> +
>> +#ifndef F_ADD_SEALS
>> +#define F_ADD_SEALS 1033
>> +#endif
>> +#ifndef F_GET_SEALS
>> +#define F_GET_SEALS 1034
>> +#endif
>> +#ifndef F_SEAL_GROW
>> +#define F_SEAL_GROW 0x0004
>> +#endif
>> +#ifndef MFD_ALLOW_SEALING
>> +#define MFD_ALLOW_SEALING 0x0002U
>> +#endif
>> +
>> +/*
>> + * 32-bit architectures using the generic syscall table only have
>> + * __NR_fcntl64; 64-bit ones only have __NR_fcntl.
>> + */
>> +#ifdef __NR_fcntl64
>> +#define LUO_FCNTL_NR __NR_fcntl64
>> +#else
>> +#define LUO_FCNTL_NR __NR_fcntl
>> +#endif
>=20
> None of these fallbacks are needed. lib.mk builds selftests with
> -D_GNU_SOURCE, so <fcntl.h> already provides fcntl(), F_ADD_SEALS,
> F_GET_SEALS and F_SEAL_GROW, and <sys/mman.h> provides
> MFD_ALLOW_SEALING. Other selftests, such as drivers/dma-buf/udmabuf.c,
> just call fcntl(memfd, F_ADD_SEALS, ...).
>=20
> Please use the libc fcntl() wrapper and drop the #ifndef block and
> LUO_FCNTL_NR together with <sys/syscall.h>. libc already picks fcntl or=

> fcntl64 as needed on 32-bit architectures, so the problem that v2 fixed=

> goes away too.
>=20

Agreed. I'll drop the #ifndef block, LUO_FCNTL_NR and <sys/syscall.h>, an=
d
switch to the libc fcntl() wrapper.

Note that Pasha suggested testing this via a non-kexec case in
liveupdate.c instead of a new kexec selftest, since the restriction would=

reject F_ADD_SEALS while preserved rather than preserve the seal across
kexec. If we take that direction, this patch would be replaced rather tha=
n
just simplified. I've replied to Pasha separately to clarify the scope. I=
'll
wait for your and Pasha's input before respinning.

Thanks,
Long Wei


