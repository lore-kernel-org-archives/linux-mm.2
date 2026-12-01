Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08F2D606A334
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wa8jtMis
Received: by kanga.kvack.org (Postfix)
	id 037E56B00EF; Tue,  1 Dec 2026 03:36:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2B6D6B05BB; Tue,  1 Dec 2026 03:36:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E40766B05BC; Tue,  1 Dec 2026 03:36:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BE5DB6B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:36:14 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3F8C6A872D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:36:14 +0000 (UTC)
X-FDA: 85494757068.07.5F8472E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 985521C0003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:36:12 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wa8jtMis;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796114172;
	b=pY57kRCEiV500l2tGnb2VtSNO8i95xgCS0UPMlQpoE1/ghZb8fT8LfxwUdpDQAc43tYDk/
	qJ4IuqyRZmbT9EBmq4+R4AK0fLC+UsKVbIqctVdVqmigkLQ+ZyirYraHaPbcOKWnxdweci
	GcibabLu6uABumY8qUX56voRnbRN7GY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796114172;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zwp9Wcy4/Zw+4E5p/c3IpdHI/1PtJ3tg02XvccDQrCM=;
	b=idIf6FlGYltX4h6hNmE3fs3+g3Y0YwmfTa8WM7UQudGWTo7q/2EKYC/cSTSBGPQzG+8kpx
	WdNK3sA3+orMvuc5Dw3kqnLRoVa+f0GeDBa3FBXGtjLsiPAMjdxUXw1ygA0VO2E6ArhRF3
	uPWzWMd1IHxlPvskRxcxJKX15PsZ7z4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wa8jtMis;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7FD0C62043;
	Tue,  1 Dec 2026 08:36:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 158031F00899;
	Tue,  1 Dec 2026 08:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114171;
	bh=zwp9Wcy4/Zw+4E5p/c3IpdHI/1PtJ3tg02XvccDQrCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wa8jtMisnFbwA58phnhwjTPIieiHN34sbN+veAzIe+iymTP5Hm2+PfHdiLZ25V7sE
	 M6vpRE6+1P54VfwbAIJH48X3lrGlo/gdaAYyWlD8RuOf2tIq9oAl27j1XHWraWUzSp
	 0eNH7r1666OU18QZYIoPKLvfXtRTN7XXaspi3ncFa4mP77rrcqMfQO9rTSlFpKWlPP
	 LgOA9bZ5gHn7zsqhhyJ6jmeKxzZW+7wJnA28elnZy6HtYKy+BlpC4oWjbbivsNHFEE
	 Ke4nbpTDEbLIl8jDZNraEOqozgaKpQdNj/rCq8WSK1JGbhfkddSEXdhb+sE3D2aZBh
	 C+OtH+4KazPCA==
Message-ID: <sashiko-outbox-242853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 1/4] mm: introduce VM_VOLATILE and
 MADV_VOLATILE/MADV_NONVOLATILE VMA handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hirotaka Yamagata" <hiro@pisnp.net>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, "John
 Stultz" <jstultz@google.com>, "Minchan Kim" <minchan@kernel.org>, "Alexandre
 Marciano Gimenez" <raging@google.com>, "Tatsuyuki Ishi" <ishitatsuyuki@google.com>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261130083407.2669584-2-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <20261130083407.2669584-2-hiro@pisnp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:36:09 +0000
X-Stat-Signature: qwsqnjtiu48bu586qztzs4aguc56eg4r
X-Rspam-User:
X-Rspamd-Queue-Id: 985521C0003
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796114172-918191
X-HE-Meta: U2FsdGVkX1/y6wUnt90O3kZ4kUezE0gH5UFd11MVW78iutKQzuCw9lz7Llm/+aUAQojOM05B4AkfLRZKIuQwReT9CjwNZ2MEJIIFrLH7nO2QwP5KWZtC5ndUOhY+ui4eT9rudoRy8JFHkwkGH24z4Y1Rb5q03xv8ioZRddltNJMtyZZrUL2uVDmewlTZzFIoDtKPGK9+3DnT/SJNyqG6uQ474TObExbku/PlsI5MJC4yT3PY4FGWZJEdbxxJw3OMw25wCyuFpOywwUTtLWLLi429DDEz0aP77InLBBzsPbOfrh0mSEMvQ6eBzX13Rz45O7UqpPqEddP0Gc6ONJme76YVLhacs2b0QMrnIiP6Xpg3qFeJCbd9Szq8vnBZfDG3EYiDMl9ET9V/o+JsfHjIRYS/+ocqXY622nIcheLlsQEF/ljq8/OmGaSypCz7LtwKpgZUMZHE2dRdR7BMcVMvJwd5OR1SnrqmpaCzbIjUhQCiSauBMPXvROuIKa2KXX/wluYfXPTzMU+kgCOykGrlgebXMR+nhpaF15heUZoCMD4XyqpJCEXqXNEqhzz5USBW+AK1J44Omts7kK0/38A//4zJTmiiOlqIZYx5QXuHCa/dsHy/Fd78otdFcBw+4ACbOF67y7IYkmyjd0+8EFF4ELSEHm0KLM/Suvjh5fF7LIcbavtgl17qC6GGz6f6gDtD9kwAVODPTQPUNw8bJGc6Xfqu0bs6PR4X987vS9nDFQO/SfdWUjxgPlnuyv77UHx76BWuV0AEUjDleZy9JA6kj7E6FuuxVn5qqoEpV58MoypViyHDP0CqiA+++aRUaOa/8zgyl93n+boV9S2g7TJfNxG9ax3p+cSe4Hhxt/CjLfBJ8ZPZRD98cftVyoQuUxe4IsK2F15Q0ShkDGCr+JR6AVGyQeesEe93wzVfkSFU2w5Vlm4xZ3m0vfx7C7mDGZIR7h4FHLGDFwI6tMsQa1I
 zjFlWF44
 5r157VXi0+Xvtv+9XGKpDCrjjGvuaXHk+3bWljpw2v29KjSlPHo4qNScrAarSEm+miOlN3WztVWjDIQLVUX1Bk7EthUSgHRzKszaBYQB437JRySYu2MyMbc9oVDkW6YDQDPvNJD5gIiY4sRoLv6/dADzKnelrfXmfA5uavwihaIUTxNRJMBB1qvkESy8NlyuuMHHtf4kMI0PJI8kBzK5l0YUuByFTQLtYtTNO0EYGOu6f/02iU9pRH2o8c1cT9qk7W7jSD6GrjbYNSWX2zXQjzF9CArFsrnweLJQ/n4re9m9nm3jRShUsktQD0/hPEzKSZUyPrhRaxhZ1sBrwhYKRy8M/5bhvmLfM2tKW97ZNtqszZ/0YBOZ5K1GfEW28OYxaDJHfYPHv1amKKIIJ6MFKl4kVDzFklqSNqF19SDnXeZHdqinxFIiv/6S/2f573ETFjvbTW41TmosmMLaWMWfqZ5flQLjvuWfF6DydbbzPSsiVBU4T0QY8UW50pJZcOhV2zAOd3pq5q+iYXWnRWzP3zPdcI0spxX/olCPxrMWqIo1hnO35eF+mSO1YCNigi6SjG8kwz1mEvDb2tjVnZRc+/5dRQCYf0LVB7S9PIv8BVxXTSrafWRp2S2jqlzSdxBqMBcBlAmtZprd08XS1B1VJ9yF3/634albe3hE9foy0GxAQK4sMvVZ1kCn2EHX6CWBzmPidTkGce1y+c+v6qWfQfUAR8Zdb8OImz7Md45HzBiEH6T909VF3xrAtJRXAj7SzSRlASOx51A/fVFRPcE8a4ZyKadwUh1Rg1XJCrqdScT+1mRaDc7+97ox/lBgRCWSmISojmqcHQHN8AcnPp1GWRRpcXjDkqbRzEX1Caxlzufd/qAkZGslhWeXjoeB1StiVu3SJJf09uEuoS36rReTkXdRm3/qHPn/wvEeEN+E9CIfUPVOFpkRjoSaDg02Qk0x9c20cFuGfTVcljERts/GUXVOp2tzl
 6M3ehIrP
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
- [High] mm: missing MADV_VOLATILE UAPI definitions on alpha, mips,
  parisc, xtensa
- [Low] mm: madvise_behavior_valid() accepts MADV_VOLATILE on
  !CONFIG_64BIT
--

commit ab93af5a4c34f06ecde808f11b3ce153dea7ddf6
Author: Hirotaka Yamagata <hiro@pisnp.net>

mm: introduce VM_VOLATILE and MADV_VOLATILE/MADV_NONVOLATILE VMA handling

This commit introduces the VM_VOLATILE VMA flag on 64-bit architectures and
adds VMA handling for the MADV_VOLATILE and MADV_NONVOLATILE madvise()
behaviors.

Link: https://lore.kernel.org/1398806483-19122-1-git-send-email-john.stultz=
@linaro.org

> diff --git a/include/uapi/asm-generic/mman-common.h b/include/uapi/asm-ge=
neric/mman-common.h
> index ef1c27fa3c570..cfaa94aea62af 100644
> --- a/include/uapi/asm-generic/mman-common.h
> +++ b/include/uapi/asm-generic/mman-common.h
> @@ -79,6 +79,9 @@
> =20
>  #define MADV_COLLAPSE	25		/* Synchronous hugepage collapse */
> =20
> +#define MADV_VOLATILE	26		/* Mark pages as volatile */
> +#define MADV_NONVOLATILE 27		/* Mark pages non-volatile, report if purge=
d */
> +
>  #define MADV_GUARD_INSTALL 102		/* fatal signal on access to range */
>  #define MADV_GUARD_REMOVE 103		/* unguard range */

[Severity: High]
Should MADV_VOLATILE and MADV_NONVOLATILE also be defined in the
arch-specific UAPI asm/mman.h headers for alpha, mips, parisc and xtensa?

Those four architectures define their MADV_* constants directly rather than
including asm-generic/mman-common.h, while mm/madvise.c and mm/mvolatile.c
reference MADV_VOLATILE and MADV_NONVOLATILE unconditionally, causing the
build to fail on alpha, mips, parisc and xtensa.

> diff --git a/mm/madvise.c b/mm/madvise.c
> index 96f2387b2f46d..d9d9d5a7221fa 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
[ ... ]
> @@ -1548,6 +1549,8 @@ madvise_behavior_valid(int behavior)
>  	case MADV_KEEPONFORK:
>  	case MADV_GUARD_INSTALL:
>  	case MADV_GUARD_REMOVE:
> +	case MADV_VOLATILE:
> +	case MADV_NONVOLATILE:
>  #ifdef CONFIG_MEMORY_FAILURE
>  	case MADV_SOFT_OFFLINE:
>  	case MADV_HWPOISON:

[Severity: Low]
Should MADV_VOLATILE and MADV_NONVOLATILE in madvise_behavior_valid() be
guarded by #ifdef CONFIG_64BIT?

On 32-bit kernels where volatile ranges are unsupported, do_madvise() checks
if (error || !len_in) return error; before reaching the !CONFIG_64BIT
madvise_volatile() stub, so a zero-length madvise(addr, 0, MADV_VOLATILE)
call returns 0 instead of -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130083407.2669=
584-1-hiro@pisnp.net?part=3D1

