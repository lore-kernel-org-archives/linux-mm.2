Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A305E606A337
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Swcr4u2H
Received: by kanga.kvack.org (Postfix)
	id 9ED566B05BD; Mon, 21 Dec 2026 06:56:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C4D06B05BE; Mon, 21 Dec 2026 06:56:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DAFD6B05BF; Mon, 21 Dec 2026 06:56:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 682B26B05BD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:56:59 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CAD2A8147E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:58 +0000 (UTC)
X-FDA: 85567838916.26.2D058BA
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	by imf09.hostedemail.com (Postfix) with ESMTP id D7C0B140010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:54 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Swcr4u2H;
	spf=pass (imf09.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.221 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797854217;
	b=FkXdcHvwBucjS3MhbSdROf4ZUZy/XqlaMIOIRKydRC7vqfxqIH38zOsbXMF1PQHzmqRg8+
	lT3MPqvFw/xknf+XxZW8Z32UURFMmCgGVmWxq2OrmgYxyf8CFyJBuuruaw6hmJyD1RADmC
	uNX7UZZOz2tv5n9B+JIufZz/Lriwqg0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797854217;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j56lW60jhV0WDyh/m29w1fSijVtsaNE4iQglZdC29LY=;
	b=TNjcUI6GnThbfVvOhNKGPb3IkBniBkPgO8YODCXLxRR9sKVGbn6DGYHw2O/zIod3Ooc+jj
	dxxEWbRs+RpryjeNuMAbgQcv3H85l/gNv2724LpgYrktIbnV3FSDBbVr47jIwsJyPFGMxB
	LVl09/9+U2pcPWYQMcgB1Rmp0ccBBPM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Swcr4u2H;
	spf=pass (imf09.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.221 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=j56lW60jhV0WDyh/m29w1fSijVtsaNE4iQglZdC29LY=;
	b=Swcr4u2HsoIzuXfm2Z+hu7nCJK5Ow+xvbiGvuQmAxifUinN0gaqUZVvUktLIt0s0NIl7wlwhf
	Q/IRal4ecAK3fUgxIlRnUgWLb/+HVcNM8BxZdv/f9GICCvzJMcgbifgb6CMP3OMyzdUp5b5gtP9
	jB+WkmdVqj0xt6s9S7I6U10=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jtGsY2X8yzRhWb;
	Mon, 21 Dec 2026 19:55:13 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 7320840538;
	Mon, 21 Dec 2026 19:56:49 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 19:56:48 +0800
Message-ID: <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
Date: Mon, 21 Dec 2026 19:56:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
To: Will Deacon <will@kernel.org>
CC: <catalin.marinas@arm.com>, <mark.rutland@arm.com>, <kees@kernel.org>,
	<shuah@kernel.org>, <maz@kernel.org>, <thomas.weissschuh@linutronix.de>,
	<ebiggers@kernel.org>, <tglx@kernel.org>, <kmal@cock.li>,
	<yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
 <aykLUq5PNfLitGn2@willie-the-truck>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <aykLUq5PNfLitGn2@willie-the-truck>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Stat-Signature: ieaogqfipawgg9ukbmqgo5jfybuzu77z
X-Rspam-User:
X-Rspamd-Queue-Id: D7C0B140010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797854214-79490
X-HE-Meta: U2FsdGVkX19aKEUiHiR9GoELAFzFOY0V7M7Ahf8Kf/bMkaNihKSqiloKVGNBn9XKQ2/nLjVbCEsT589UILXEAGAh2KQuBVetwsmehgCvts7Hi+x67csu/8eY2LhSuZ8juKM3EU0XdxezAJDtjfqhv/wktNso5zcwvOPxYWsKbXmBMqZgzNfYvtZ1lf6B2d+W8cqwFy7+wXqyFRCrUJI2BpdqPN2abbjfyB1T0uq0MzXifgWAsuI7Y8hhRXxOlQ1fad9lGJU8oYGzrxOgC2pgEWhgVamtuLsXC3CSxWR53LTxEroc9KZr+OA6dHraRC9wHm9fxclcQUEre3Pa3PMNgtHnujGaNNcJa+w2j3Yn+XtFAIA8ztfBrljOIdcbv7wr5K3PVYFPi1DBJtffos+oZN9kljITbO/QIjsdFhcpWM3vZgC+bdqpqWV/twzLqHWfJsovqLxJyRC1z3lstLwKcv4RflAzM8ra58rPionVEtn6WHbkHSj3HVhxnK5YX7t5Kk9qz5VKH6Jg5JQDkRrUKbGP/pFSHVr5XPRR8Kx/nyudSX9Q/XQiQ9vSvlEeVx7MXcxfYmD0HuBJTURzpSCS3qXkdNmRYy/xWqfWiSiT2OTtzJADoor/FdDt9rGeVWB5WjrPCnpB1uva9+rqunFifn2oyxUAMz9Ow31NsuyjXmacUK2klY5v1R2vwuZiQElF3M7er4UxDSpoAgxxeRaEz2V4chpd4WU/3GVO3hqkolOt5nd7vUCaLJJ3IMMGSodTjbjXTAw/meeYScvG27wrKPCF2QA+wT4LJyzJNcFev2dxKu2bP+R4Uz5BW++4fML+IDK69Y8fqCDpH/bNUIhNLiEi56OcuQewC8PV1Km3GDCdWUynjGnIyeLh6wLGImZ/9rjVeaUUxmn5RjDOZTDQUe+aCfksI79qZu87VjTLNZMqgjkoZzynZieD97zxB0STjyjpKuhRUMyIsnq0CZ1
 O0kNQ9y/
 lgRta42tca7E10JACy6HWotTneDGy8UI2dFbKd4zuCs52NZ5VIynvVjBS7CSe5lORSX0Y/7hHnjDa6wRlrr6G7X18lY/iJrb9oYnVvgAjQxrDwMGuve8mOOMNya2hwJwvRC/gnqbreXsng82LZIfxdwpFr7aSIIP3mTj5ndFxW5jxIKAem/xe4i+aFfOwDy9Gls9t70JDFjd+g54QaBgN2upiDSQdcho4DxXoUPuGJ5SOLmFpOtYvZ8WtNTN43Wm8gD7qhcig8OVhNI8rHycMGJZJPqDz6JgZHdvmkPD3jCgxcllqL51VPtc2TYQfXUwAcMoqPDd29G+SAmVnlrN5O5t2KulKJVDzCFeSWmDErF2uzuNUBltRl/vvldNbUybqlzsIfA/tUYmCWg1jlsWK7BTfrMqNt3zdQ8xIjN3ys4nJAKCkcbiy1AlqL79M0e6azbVLhZ3KqrUsie48YtTaq5oTkhrUUMtlZuIe/pmh9igbF0u4COT1BTjrSmuA5XIbImz59VgoVsHDviU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Will,

在 2026/12/21 19:19, Will Deacon 写道:
> On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
>> Syscall User Dispatch (SUD) redirects syscalls issued outside a
>> userspace-specified address range to a signal handler.  Returning from a
>> signal while SUD is active executes the sigreturn syscall from the signal
>> trampoline, which must not be dispatched; with a locked selector this
>> recurses infinitely into the handler.
> 
> ... but why? This thing is basically a rootkit in a trenchcoat. Why do
> we want it on arm64? The original motivation for x86 was, I believe,
> related to running Windows games but we've already got enough craziness
> kicking around for that (e.g. broken emulation of split lock atomics)
> and so I don't think we should be adding more crap like this for a
> use-case that I frankly couldn't care less about.

SUD is not only a Windows-games feature: gVisor's systrap platform uses
PR_SET_SYSCALL_USER_DISPATCH to trap syscalls:

https://github.com/google/gvisor/commit/a45d6227b521012109cde9a942d644d778eb773b

gVisor is a container sandboxing runtime and already supports arm64;
without SUD, systrap has to fall back to a slower seccomp syscall
interception path on arm64.

The patch does not add a new feature or a new ABI. SUD is already
provided by the generic kernel code; the patch only implements the arm64
hook (so sigreturn from the vDSO/sigpage is not dispatched) and selects
ARCH_SUPPORTS_SYSCALL_USER_DISPATCH.

SUD is per-thread, opt-in and does not grant any privilege beyond what
the thread already has.

Measured on arm64 in a KVM Firecracker microVM with pinned vCPUs, gVisor
systrap getpid benchmark (1M calls, SUD vs no-SUD):

    2 vCPU: 4509.5 -> 4269.8 ns/op (5.3% savings)
    4 vCPU: 4369.1 -> 4175.4 ns/op (4.4% savings)
    8 vCPU: 4485.4 -> 4352.6 ns/op (3.0% savings)

Thanks,
Jinjie

> 
> Will


