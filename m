Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FF4A606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=VkZWYolL
Received: by kanga.kvack.org (Postfix)
	id D3C716B05B4; Sun, 29 Nov 2026 20:41:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CECF56B05B5; Sun, 29 Nov 2026 20:41:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDCAA6B05B6; Sun, 29 Nov 2026 20:41:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 382936B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:41:14 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F319DC060C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:41:12 +0000 (UTC)
X-FDA: 85490082384.16.9924C34
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8CCD020002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:41:09 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=VkZWYolL;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf31.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796002871;
	b=w+UgFWxJEwwV7c+1LBk9AixpT7AqbIBw+i0accsKXMbNH3H/+jKyj+uhfnVd2rSSZ2zfpG
	/ihuRYRc/fl1+FJ3kxlAK9qTmfi1ZnIVT7LhUwt73Ni/1lR/PiNe+ZsYh0s4gcQe45twvQ
	DHg1dPkEYGwMzoKYCDf33STzsHFknA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796002871;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5p++3BbZOLiKFbBt2uiAD5N5qNjI2HzPqHxBDD9tzVM=;
	b=m2DxnTeRCrLSKabtl4oTYrgVnwcubwu0tWiBJaPoRCA+e1AOjvwChthDqaDJrlden7s47c
	r/Ztxfvc0ZjT9Ss5p9UHW8HwTJ6Z/s+1b4qEel068u82xfNrjLzTn9tTWxWI4tnV08BCf1
	xesZ3mkujcnX8tZlfzGdoSfkCHUea2Q=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=VkZWYolL;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf31.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=5p++3BbZOLiKFbBt2uiAD5N5qNjI2HzPqHxBDD9tzVM=;
	b=VkZWYolL02ByufeWnvE9r7iABd+JU4XlDkQhLHOSTErLZpTvjq8z2wnPI3elMHn1D+HXM/pvT
	701zkhz8mqS+DenX3TWIQ/GXiHi7ga3ihpWbDn3llWT/eKXitPj2d+L4iBegbU+Tp4hCgB9R2bv
	aIEcStDHTnUGpD34crCAm8A=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jd6Cj4XWsznTZb;
	Mon, 30 Nov 2026 09:40:17 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id EA88D4057A;
	Mon, 30 Nov 2026 09:41:03 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 09:41:03 +0800
Message-ID: <f1a2bae7-eacf-47d2-928f-a801fd7374f6@huawei.com>
Date: Mon, 30 Nov 2026 09:41:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] selftests/liveupdate: add seal-after-preserve kexec
 test
To: <sashiko-reviews@lists.linux.dev>, <rppt@kernel.org>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>
CC: <shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <hewenliang4@huawei.com>
References: <20261128072444.1114964-1-longwei27@huawei.com>
 <20261128072444.1114964-3-longwei27@huawei.com>
 <sashiko-outbox-239362@kernel.org>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <sashiko-outbox-239362@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Stat-Signature: spbbq1e9mesjrnonm1fsx6oktjgcwgiy
X-Rspamd-Queue-Id: 8CCD020002
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796002869-332496
X-HE-Meta: U2FsdGVkX1/fEBBKXINobFxq7uZNrcGctOJiF5a3xiWMMGmCG5b0jCGxS9Gt4hfcB4wWaSfGIm69vB0OC1OWZmV8tnru0itiluOFdd+++6TqQdCRF4kR5L3WfCgtPUxc5AsqSwgszJcubjSmC97Ehocxc1p3jardXvLEdxVrRM3G6OLepzrxhLqH96VVhWxsq6kKZGCel82NDvkgX8NT/YQqBXUUSOENVhZU7Gk0S/LVqi4fv51ScuA3kjYzh1U2T4eDz/GgS302bw3mjiPVokJxCL7xtdKl1RF5Ed6xMhMaD5urJRgPfY/W3q+zQ1UJuaW5bNlonUKbVpPSXLoGVgGaPhAtpjrW3k2XxDh/FYmkDlboUzSg8fYyHhg6r1neMIwt2kmxEoYdFNaiWgYlnHXXh+JbHTYPowt/2wzyULIhg+5UfUWdD8A18L+VA1P2QamiKGu03/5mSCYys/LJVc4U/omca4znu/kGc4xK7PrK0UqeytmvsvTCAc4Nlut4Le96FCo79jI2vuWfwAmdXKGdGc9U3GH+4yC9J2PNgfEfUHon16S1ZRlL/r2Q3X0KL5eaDH79J77sFKDFcXa1WT7Jsy17+QkFHsssEBYoDQruNGIRDfwQUwDSmCElgN6Xe4r1o7xRk/ZCEW/i/BRk5SJV6R4Q+0kegd6YPqYddoNOpRKOZz/iobhOeBKXSbPIxwA5LyMMSM0ZLLautf1by/EoO68WU8pFZIYKjYTxoacsrGOrmMHuo2HrMeJEUaN82nBbfPjg357aYIQloxgSfqkIfJR1bo8O4KPMr7OJM0XZjkEVqwI7+DpBGBvqPwEtArnHvO3BAY+lLso7J4Iuh3C2SR10cf1DuqwV2SY9ty717C6ZwUFFebH+hqVjYV2RXXabEzDB0Cwqs+9A6lA+gijeEVVdCb69RR4UGYxX8d1k3vnMZPZMbmU3X6Hx+DAwWsn+Duzpzm0faGITMda
 SRUYFsoj
 3DhuDVPJ4oZlD3jQg9TcC3nRY8Hvd/T5SxC9/rRea3SoB6hd/5LdHjEJiPitO27mYJT/HBwbeYYM6O5kIaIkqM72w4EfR/eoBrF+HA0doBWdtz1+gzzR8ELi2TiH/u9ztpR34kOYHdiodhfTcf5r8oTC6J0CZn6s4s/tl5N4yQve8F2Kt324nZ72Ws8VMG1ITVv9BrKewc3nPVHWWe6zyKA9FZhqcYoszME5waJ9ZboWgTwFxo0nWm51vRwLitUYBmZNUl+Jr28FY9N1NELrlEhVaieDAm/7yGs5fp8OaAEnyGVmMnlAaw4jVO03RnajGOoSyK9M42f4kPsngnyMGN8vS/A4Q1rkCopzutQ3q+bPsAnJy3ZJ9sxrIzrHlVPhceZLUTVhFs3GI8ZYV/MAKozKK8r2FZl5yBO41ygHmzr1+lYuWwmRD7E5w5YGa9+UBvMW6e6X/jGYdD1glOuPiNlrlOXksX5aim3l0pAln/votfEY5QApYW1E46xV92fspmsM9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review. This is a valid point =E2=80=94 32-bit architectur=
es
using the generic syscall table (riscv32, csky, nios2, ...) only define
__NR_fcntl64, not __NR_fcntl. I'll send a v2 of this selftest patch with
the fcntl64 fallback added.

=E5=9C=A8 2026/11/29 15:27, sashiko-bot@kernel.org =E5=86=99=E9=81=93:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/liveupdate: missing __NR_fcntl64 fallback in
>   LUO_FCNTL_NR
> --
>=20
> commit b099e7f10e3cdd248ce57bd488ae708e0afbe3d7
> Author: Long Wei <longwei27@huawei.com>
>=20
> selftests/liveupdate: add seal-after-preserve kexec test
>=20
> This commit adds a kexec selftest that preserves an unsealed memfd, add=
s
> F_SEAL_GROW after preservation, and verifies that both the memfd conten=
ts
> and the seal survive across a kexec reboot.
>=20
>> diff --git a/tools/testing/selftests/liveupdate/luo_seal_after_preserv=
e.c b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>> new file mode 100644
>> index 0000000000000..12e6731c9235a
>> --- /dev/null
>> +++ b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>> @@ -0,0 +1,170 @@
> [ ... ]
>> +/*
>> + * Prefer SYS_fcntl when the libc defines it (glibc, musl); fall back=
 to
>> + * __NR_fcntl which is the only name nolibc provides.
>> + */
>> +#ifdef SYS_fcntl
>> +#define LUO_FCNTL_NR SYS_fcntl
>> +#else
>> +#define LUO_FCNTL_NR __NR_fcntl
>> +#endif
>=20
> [Severity: Medium]
> Does LUO_FCNTL_NR fail to compile on 32-bit architectures that use the
> generic syscall table?
>=20
> In include/uapi/asm-generic/unistd.h, __NR_fcntl is only defined when
> __BITS_PER_LONG =3D=3D 64; 32-bit targets such as riscv32 only define
> __NR_fcntl64 (and SYS_fcntl64 in libc), as seen in
> tools/include/nolibc/sys.h:_sys_dup2().  Without falling back to
> SYS_fcntl64 or __NR_fcntl64, building kselftests on those architectures=

> fails with an undeclared __NR_fcntl identifier.
>=20


