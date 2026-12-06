Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB24C606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrBPhLDY
Received: by kanga.kvack.org (Postfix)
	id A6C996B00EF; Sat,  5 Dec 2026 20:26:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1D6C6B05B1; Sat,  5 Dec 2026 20:26:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E7706B05B2; Sat,  5 Dec 2026 20:26:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5969D6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:26:20 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C8E6B1606B6
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:26:19 +0000 (UTC)
X-FDA: 85511817678.03.75D35FE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 3C99E1C0006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:26:18 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=hrBPhLDY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796520378;
	b=aD6eeu/TMKUWAReWPmD42vJezpqSL0UeCWWFJHkPi4qACPJ6dX2Nl3FLCMMLlepjQFwZOX
	Dma4mWMa2OR/O8AhEoyK3JEUJv450SSb4lQyZtKxtoZgXJqxocbvnqyUbcmSbskSpGwwQv
	I6gZiltPRIVUsjRKe8dVa01Az7dM4e0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796520378;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w+tOscpNM1XZRtHhUwVu20Mb9RiGV/Kho7jsaP1q7/g=;
	b=0AO0VoKkKSXMiXz7x5pA17kKTlmuTjc3KCpbYUfcrN8R3JDbnX9oB40hv4n57krT9Q6JIh
	dnKtbwjCkdXmeyMgIQOa4hgu9q9ZxIzSC4G4gG0xUJtvyDHYWixVN251ZO2w3/F1RnoxFV
	KiNeS87U9Di7+kXIt6wf4mBhp5u2lH4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=hrBPhLDY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCA8A60136;
	Sun,  6 Dec 2026 01:26:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E4901F0092B;
	Sun,  6 Dec 2026 01:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796520376;
	bh=w+tOscpNM1XZRtHhUwVu20Mb9RiGV/Kho7jsaP1q7/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hrBPhLDYJ/2nigwQ9d+Vll+uoaK1msIa/vzWNbZ//EvGNX8Xv55bMOo681kX3vkMQ
	 lSzDRfIhEU1OiixjLV14p97U7zqepnDChf+qUk94wyFPo1vlZtxl6FTx/1olElwttV
	 M+3QKIxPXFgUinKmaUxnnKykgAOb9PRb31IEEyMieE13aacAwrVa616DiZe2l2KxdN
	 TjNDpQSNIIzITyDkieo0Tlma8w3WedNBWh5LvyXgL2YdLB8oGMUy/CW8Rm6cnx889B
	 VUwUzcxyXIlFIs9qeskD3hpwB9WqiY/gzxvFEPfueMAvxykGiJ02/qVOCLT26R3soN
	 7bKPFQWRnkHnQ==
Message-ID: <sashiko-outbox-252028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 1/9] uaccess: add generic fallback version of
 copy_mc_to_user()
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
	linux-mm@kvack.org, kasan-dev@googlegroups.com, x86@kernel.org,
	"Mauro  Carvalho Chehab" <mchehab+huawei@kernel.org>,
	"Jonathan Cameron" <Jonathan.Cameron@huawei.com>
In-Reply-To: <20261205012435.1406255-2-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
 <20261205012435.1406255-2-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 01:26:13 +0000
X-Stat-Signature: qpuaoj3xcur15fiaiedai9zfxfu4a6jc
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3C99E1C0006
X-Rspamd-Server: rspam07
X-HE-Tag: 1796520378-190510
X-HE-Meta: U2FsdGVkX1/ro9T7CVRQPmX2F/Ft67wjb8lSUhkkzFhRZsIKItiP3BfwXKC5vHGn2A3Nlq/Jn0LDx7NQgw53Hku9zqdJeVD9EDTM62m47OY8oN1xE5pCGgF5fRSynaaOlFVtl18qKlyd4NmALLJAevDBDJf8Gxp7y3sS0Jqg983uBe1YTaKkyI3kXRX2TE7tzt3LmpoJEOWKI4UQ2Vzt5hCOt/6vXcRtoCbMsgtIBZyd+W5c0p9A8FayRqygliaIN/RE4gDWXYLiLBJQhhIJbE9UtXsFftCEGkLd5fJNi2DGfjEE2TcU2uOss5aNYvoba0Zo1HiRo+/QQ9GbNU3qkRsKmbLRDYCi4kFpMUaYfnujcdSLt0CQC/cnvznOUUN7O50f5uT88tuo7R72d1N3gI5gxxDnH/6S6g/E7CXg9V7aFGe3gnNdu4JXyuF9B+qWY4PDL5ijUDBZRFFvMf1RYTRS+Aq3Y/nO2b0rmJhQXrOD6XVo/YM0HPUcc4KdyXflsM3AUlqaNgRHsa6cwIlOjlXIOPIepc+959dm3JTyorlXuqtMgD62q0BMDFsUyNJEuJcd/UNuigCF3Lh8AHLrBI4z3W35AZbV89OpLfJbDD1GtsSh/t9TSXRKFeojx009jdC7bxqrYWzu66iMsigA19dawIa1CiJEPMsYIaCc0ri5zPtrPyUshdXCSfPPCIJZPu7IE5yfRWTZtgVlqA7A/YgS+ybRSpuAVcZj+veusmzTEUI/E7rc5tW/EP1YEI4otvlplpNtHu8xsWcPA68VHWnb7q6V24ejkO9fr60S8YxUbR6M2sGo0WmwPqAqyATNaitv0lkT9I1jEzw892+YfTUHCSOge7+GRhDtDwr/11BYWBglRIdAZ9NMcjDl2gIX6mKL1w81PJ4ddu0p/+HIaAlOyFJvUsxGWAmcY1sy0XuAGOO2CFwxTt0xKf/K1QLWut+6YAwQCgB62ebqqVK
 vGU5Vm6T
 8PFgtIPRtARBXGpjNdSVnJD7TXU88WJFzFLqsA7yD0ucQitiYRWmSe3q1577n42PLM7xmzSLrPOA9NLlO093RbIYT8SFnYT3Vp5o7y/SDjfTsEDf6J0pviAMcAwRjjo5rJEfwJ7bwjLJyiKS0UvuxW8zJ7AFUxwUmL+RbSgPVfwtSQvevV2LPzTGX0/SLaJHqdfZfWa3BLaeoK2sh9UA7985X3kaPu8zDnc5tmhMz/HBm483n0swsUBb7PcifHcZzTBKY4/u82TJcoyLlf5o0JB7D8IZswHgs3xRSVr6Mve3yVQcq4cnHS9a5GjKLelY7WiCFJO/IuY2lMuKFR4XjYRbpriHELKzhM1zP0LaBKVufTvh6VkHqToIjr9f/+M7Mdo/pK2b6+w1gIMtFdIJN4HKmtiaO7k32OWMEKqZwY2qZYLj0WIRQ56MwM3rJ7isYl6grkw7IkVt7jpNWh0i+EylggULRPl+e3VbBU1W2lHUgdN+AO6yTkoa9iEw9P2p9JbAiwl/bSNbL1G228FuypVpXu5FV/flqH8qY0HSjZfKrotZ8XxdbNpodHAAXhTioyfq2Je7/GgCYK0eZVCupGbbKiLJ50SDVcIC4oR02DNCt7iGgCJnQJYlSrC/xFxUDN8zQ8X4TPS+gdqwnXUIcIB3efcKlruPAavo+zUb+3/6coKma8ZDrenmR9SJo5VHYocNNBgBQdOO9hOp1W7PeNdtWQ4nNbknG5YYXwXHu7Y6ksKED4FQv+D4KSpCPqJvRccinAhx4w4s6NfFg3PtYH0FEFqjz3eX0bIsjX0QFwIuNJme3bbN0+TVOk7ToNCYicekEdlofyRMMgFsTLDfFuYyK5pf6wHS5AEyZDevWjii4Q0e5w6xYAnET/jxZ45+YiGEDMpPI66eiwk+MAxVNd+d+gFnVvDFD0B4VYFQlpEOK8lyxKbGUkD5ju3MM8Knm3ew1+YH2+IRaTy07QgTQ6w4CzQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] uaccess: generic copy_mc_to_user() invokes check_copy_size() on
  DAX reads
--

commit fe89ceb6da809d920129fc15fabc391ee6be64d2
Author: Tong Tiangen <tongtiangen@huawei.com>

uaccess: add generic fallback version of copy_mc_to_user()

This commit adds a generic copy_mc_to_user() fallback in
include/linux/uaccess.h that calls copy_to_user(), and defines
copy_mc_to_user macros on powerpc and x86 so those architectures keep
their existing implementations.

> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 67cdb0a4f5839..689604cb590c4 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -243,6 +243,14 @@ copy_mc_to_kernel(void *dst, const void *src, size_t=
 cnt)
>  }
>  #endif
> =20
> +#ifndef copy_mc_to_user
> +static inline unsigned long __must_check
> +copy_mc_to_user(void __user *dst, const void *src, unsigned long cnt)
> +{
> +	return copy_to_user(dst, src, cnt);
> +}
> +#endif

[Severity: High]
Can calling copy_to_user() here trigger a usercopy_abort() BUG() on
FS-DAX reads?

copy_mc_to_user() is only called from lib/iov_iter.c:copy_to_user_iter_mc()
via _copy_mc_to_iter().  Unlike raw_copy_to_user() or x86's
copy_mc_to_user(), copy_to_user() invokes check_copy_size() under
CONFIG_HARDENED_USERCOPY and repeats access_ok() and instrumentation.

When an architecture enables CONFIG_ARCH_HAS_COPY_MC without its own
copy_mc_to_user() (as arm64 does in commit "arm64: support
copy_mc_[user]_highpage()"), devm_memremap_pages() clears MEMBLOCK_NOMAP
in arch_add_memory() so virt_addr_valid() is true for pmem addresses.

After mmap faults in a PMD-mapped FS-DAX compound folio via
dax_folio_init(), an unprivileged read(2) crossing that folio boundary
runs dax_copy_to_iter() -> _copy_mc_to_iter() -> copy_mc_to_user() ->
check_heap_object() and crashes the kernel with BUG().

Using raw_copy_to_user() here (or _copy_to_user() if direct callers
outside lib/iov_iter.c need access_ok()) avoids running
check_copy_size() inside _copy_mc_to_iter().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205012435.1406=
255-1-jiangtianfeng@linux.alibaba.com?part=3D1

