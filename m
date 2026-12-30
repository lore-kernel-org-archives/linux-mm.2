Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6951E606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 14:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ym5Ca4kt
Received: by kanga.kvack.org (Postfix)
	id EB6BF6B05B1; Wed, 30 Dec 2026 09:19:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8ED36B05B2; Wed, 30 Dec 2026 09:19:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCB186B05B3; Wed, 30 Dec 2026 09:19:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C1CD16B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:19:16 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2D12C40536
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:19:16 +0000 (UTC)
X-FDA: 85600856712.05.CFE6E10
Received: from out-198.mta1.migadu.com (out-198.mta1.migadu.com [95.215.58.198])
	by imf14.hostedemail.com (Postfix) with ESMTP id EBB8E100003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:19:13 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Ym5Ca4kt;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.198 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798640354;
	b=KDuSc3FlBSt1xU9SQSGknnBpPfKnWuU7L2Xn+F5kgnzeNC5MvHtUh1uJ+9HOSBAJa1vcrh
	HEbmvaoQ+FS2DLbJKtGVjdRs4eFoJ11i0swYeCYuUvntzyfmsvaH4JcJiRp1LL2ofFR9h3
	9VtHt54BSjSH8s3ktwPw5xOfi8kmGQo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798640354;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=doclMJBFqVrTydMARbsGy2SJwBy81dSgL3zxay3YH9o=;
	b=L715PB7OYCQi5Ce86MdCegrd0mcbg/h/bRSeJ4t7FLoP5bg+mzchX1qwx0ST3JBZyhar5z
	EDU+RG+7jSNMRSFdprjH0riZHu3fCCjYDoRHD4vRmxzybLOsJzecD/JgocO7sFgBb3kEP4
	n9CzIkrcbp4OkpbujIbNal5P76gZQN0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Ym5Ca4kt;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.198 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=qevbkrujmuYM33c8zNVReH/+rf69GFS4PfCsKP77IP8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798640352; v=1; x=1799245152;
 b=Ym5Ca4ktOYsZ5GPJonKcQRodKJpKP+PXoGiHVEz1QWmk9V2ELwbeNkLBAsA0QluMKn51DFaV
 u9pQIuYUb+OMpt2YCObNdhuLPeN1oFJJGaLfX28b81plnyRX3UZGH43VDzXpCGKmH5X/9yjZ/Er
 trGKtjvb6zEzSm5BAoTmNP5c=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c7bd9333615fdc46;
	Wed, 30 Dec 2026 14:19:12 +0000
X-Mizu-Trace-ID: c7bd9333615fdc46
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf
 kernel PTEs
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
Date: Wed, 30 Dec 2026 22:18:54 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 alex@ghiti.fr,
 anup@brainfault.org,
 aou@eecs.berkeley.edu,
 cuiyunhui@bytedance.com,
 David Hildenbrand <david@kernel.org>,
 guoren@kernel.org,
 jszhang@kernel.org,
 kvm-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org,
 linux-riscv@lists.infradead.org,
 palmer@dabbelt.com,
 pjw@kernel.org,
 Mike Rapoport <rppt@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <39FDC55D-E63C-4FF0-B212-591C283C835A@linux.dev>
References: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
 <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
To: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EBB8E100003
X-Stat-Signature: bnd4wa7xo81iwx6mt7d4yawdo4zqkcq9
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798640353-949581
X-HE-Meta: U2FsdGVkX1/mCsEGP29mQfOT1m4MKLgV6WWcqmJxlU0KdozDVRE4TsqRn6HaWOBq9vN7YjZHwH/om6yk9M3Y7sFTPpP5iHLfvwHJw9iKhTsoPrKA6kL20gx/aY4TOc5YCdirAq1ta6L7PbhrI4eJdAx7/6ej2c+Bz0Uv+tTn2iFf6NSJ2vu3BalUS7YMiehCzFjS2u7zfpfxg+iGlmMabc36cwWzhibmKX+Cpw+Hdi+MJQh4xVwCBXRZCAwXbu4gBOt7+0ojfFP+FC4iE0T+PyYI1qqYMYaxHLZwOyAJp5jDJD46/WMYYSq6n3W93NndZONIWsAa9DZzrrWh5sQBm5IwrEQf5nFTkGchD8LWO8eYWpsovV3D9A/zfveUcAgVgi9h4U0NowhU2x2JJPIMbgos+3aVcs9a1tPHX+drruTsup0VsduNQX2AejFQAb0CMBeDK7QTcwd8SBEaEjkhGyvFXpOnbLe9A6MhOHqV1CaZOQ0D0LKYbP2V3AWGGtMBtEUqc8kV+ytlEOQe+O4vb2CSuRiXLWBavHdkDRLw4B1aBX28ZxVXwSwZAyhSUdmvVeUb4HPEQ47DbV1QEc+176ts9fB1gg/Mv/Vi+R/3mULYQI4x9YHlHJCyW7C3mK52yRQ8ecnC+ne+G1dfOoYUCxv1YSiCfOMsyyVNX5dj3HyU4TNj1Y2b0r2exa9XFFgr+BErODiI1CyHuQYaerEIsiiM11M9frizMwlQvD8Lieeyeh7xss/sllIip5++xrQvwss8GKgAQDXZCSwqdTvr3kbQj8CuCcfWfoichCf7uvEKUgakcDk3j2lQ4zUHJnICfiEw78OqsiN72YVey3br55W3XRFf/47MeckcntCi+0dS/tGqVEM2EeQqnVv+oNUzdqX1HJW81gD3urW3vWTk670l5lkLKP91T9JY3TduQhDOppmRxSZ1FFRP0+FRTgUvdeOKlj5ex2HZrTJiHvI
 //MiDO63
 HRzBQ5y//jAhGt1dPtxdOoj2sRsOGe19vRH4elURKfAw1yLDw6gXH4MhVdUyFEfHalP5u3OlevFVpXoHK3aqP1fw3ozdfUBP+VtwiXEj7xmV7ukJeFwPFCjv3sWps04WeHgDzzdjCKtQyTgBq0ZYEY9uBMtKBNZ5oeoMxsVMedrNVeJM3jir0enqU3BmO7kZWc/Vnl70cclCYjo4ZpNNu214lUWEFprN0/RB9mY0Meksmw26p7OSPWoGTEBRoCRVDAZkfBazoCLS3m69hL4d12MJOnTnyuNoqaG+a+HQ99VQYOc/SiJFO7NIoTGjE1sJpEpFJPPZK3W3k9dubR5ogzO5d3UyUjmM+6mNwjmiYMiWwZcDVwE/5qpMYaYAh8KCFMwQZtd6CfVjw5jPmosnC676inIT8OyJwAvFjetJmQ6wPbrxYF7VbvuWqDa5sfWWbjMfm9L4VUorHOFUoyGFI/Apa4s9ZgEBHjNEb94IKoQky2NCmDHlXsPG8vqBZLTpZcHJWW47hzC9pJX4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 30, 2026, at 21:34, Fangyu Yu (XuanTie) =
<fangyu.yu@linux.alibaba.com> wrote:
>=20
> Thanks for your feedback.
>=20
>> Do you have any performance data to support this? As a distribution
>> vendor, it's hard to decide whether to enable a build-time config
>> tied to specific hardware behavior, since it breaks the generic =
nature
>> of a distro kernel.
>>=20
>=20
> I don't have performance data from real hardware yet. I hope to get
> access to suitable hardware in the future to evaluate the potential
> performance gains from this optimization.

As a performance optimization that applies by default, we really need
actual benchmark data to justify moving this forward=E2=80=94both to =
prove
the expected gains on page table walks and to ensure there are no
regressions. Happy to revisit this once you're able to test it on real
hardware.

>=20
>> If the worst case on unsupported hardware is simply no benefit (no
>> regression or functional issues), why not just enable it by default?
>> Otherwise, if it can hurt certain implementations, handling it =
dynamically
>> at runtime (e.g., via an extension or errata) would be much better
>> than adding a default-off Kconfig.
>>=20
>=20
> Regarding the Kconfig option, the RISC-V Privileged Architecture,
> Section 11.1.3.1, Addressing and Memory Protection [1], states that:
>=20
>  "For non-leaf PTEs, the global setting implies that all mappings
>  in the subsequent levels of the page table are global. Note that
>  failing to mark a global mapping as global merely reduces =
performance"
>=20
> Setting the G bit in a non-leaf PTE is already defined by the
> architecture and does not require an additional ISA extension.
>=20
> For implementations that do not take advantage of the G bit in
> non-leaf PTEs to reuse cached page table entries across ASIDs, I
> would expect this change to have no functional impact or performance
> penalty.

Theoretically, there should be a performance improvement. We'd better
have data support.

Thanks.

>=20
> Given that, I'm inclined to drop CONFIG_RISCV_NONLEAF_G and enable
> this optimization unconditionally for the selected shared kernel
> mappings on RV64 with an MMU.
>=20
> I'd also like to hear what others think about this approach.
>=20
> [1] =
https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html#transl=
ation
>=20
> Thanks,
> Fangyu
>=20
>> Thanks,
>> Muchun


