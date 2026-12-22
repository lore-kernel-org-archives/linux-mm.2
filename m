Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99F85606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 11:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pSk6zNDZ
Received: by kanga.kvack.org (Postfix)
	id 377E26B05B0; Tue, 22 Dec 2026 06:53:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 327B66B05B1; Tue, 22 Dec 2026 06:53:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23DB06B05B2; Tue, 22 Dec 2026 06:53:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EF97A6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:53:35 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 17DD4817ED
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:53:35 +0000 (UTC)
X-FDA: 85571459190.25.3318FEC
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	by imf22.hostedemail.com (Postfix) with ESMTP id 743E8C000C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:53:31 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=pSk6zNDZ;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf22.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797940413;
	b=zusWQazIo89gMf1mQPExeMFGrwptZXdaCDaG6cKO1BpuQleXQlg5D74SIWlzWrSqOuRU0Y
	+2CxMDcMq31kK8jWpYhKQ9ZzOLB96JJK5P6IlQUrjqlvjI611MF3TrrsvmGRDYgZQz0Hrs
	koe0K2xkWS5sWhtJorWc183p2RCjwzU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797940413;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KzAO91N59Hk3BGAr44NkD8PTtlWPNMOmZcQ/c4iF2/8=;
	b=tpJSBPETlNiTkM/P0jeJBKuVkzpILYqD7Vj98T5zt+CQOlTq9vQcA4I0zm/opwqFNBLA8F
	0N3uik/g3lk/kTVK70b/w2kQYi4ku3I3w+Ol478UmJCqYMOrp6598oxm8bxvrNMoQBMm7j
	fp7lnbARUFOMLrLINt2s6nOMcKIWs4E=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=pSk6zNDZ;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf22.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=KzAO91N59Hk3BGAr44NkD8PTtlWPNMOmZcQ/c4iF2/8=;
	b=pSk6zNDZjcvKbKQy3xgjBDVa5uZBthgTCClfBjQtLVIwAkZRWQTrylDcJxBH0xOxrx6jLjSFv
	gz1KJbCYbv8b157ongSKrdGMjpDx6l/j3QspAt0Ck8iI7VBkVJSa657BLTk71o9zHQ1XF8hdPBb
	7PbKMQiRaE1CbdOrV5FHInc=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jttlH1XmJz1T4Fx;
	Tue, 22 Dec 2026 19:51:55 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C95FC4057F;
	Tue, 22 Dec 2026 19:53:23 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 19:53:23 +0800
Message-ID: <dc04c59e-4bfd-4b65-be13-aacea5b9d965@huawei.com>
Date: Tue, 22 Dec 2026 19:53:22 +0800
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
 <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
 <aypUeq1iDFLIDPKA@willie-the-truck>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <aypUeq1iDFLIDPKA@willie-the-truck>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Stat-Signature: ajb6os1sz4wo9rjerg4wobgki1c7mxru
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 743E8C000C
X-HE-Tag: 1797940411-869808
X-HE-Meta: U2FsdGVkX1+hYvMYKb1Cp0Xq87qQXltoWpbYZA11sSiiRDTkalCIXNWRh7BQeUkzdWQI2pkhAquBBRWPToHG68q2JR5jZ9mMe13VqIhsYgt60o8DPDBFh5aRBjXhcNWJt5ovTZEGlY5GbquHQhxNG0VY//WkrtOq0uGRTN+8vblHIA4g6gkvB6qzMs7NZvo3atHKUjGDSLikikbYkeYZgf4ijxdm2U+6vC/hPo1aoTM/JQPG5n+YjLYBB5JDCjCQiKLK3gHzl/3SIFjEr9l6ma71dWQkq0KC394Ad/KvM2aa+gy19amkZO4JEVZk68jfG/wlfys12HPx1aBqgd2KrAd9YCm2vb2C6fU1ua5QlOCWTZoiye1O1TKbUuieElDbXd1xd/Hc8wuuEJlfEQGXMixEI/wVeewEwcpVm7Nt5PdqtQ/piNmSCPM2UvGReIPx7NcpaIj1hyHJGP7k3sZr/Li3LXS1rWVCCqcY97BOz/J8IiWIihRp/FPazz+c/0j8KrkaAs4FA3zmaeSsVbfrOilx5mMGZvWqJm1BbXz+6WrNqS9zlPgsC10MhF+da9xRZuVaksPLXg0X+xbHr3Ub6TNbrlzqtcqTtQHjXOop6qgx9m/q61UIJnC9F1tOLAN8duZ17+y/xoRoVC8+r6v0R2EoALuWTIxOkMwfFYFB6GQrf6g3Fa55yEi2ixvm9kLKNdzeWV/amdeN3o+jY8RaeZfkaxZtrSjcozvG+nV2oZxF1AhLWkgiqgvuOM63FuuDUxwXdzGhpozQgUChd4mzz9AhguYkHgZBtYGzSrFo1Ok80E3k9KoSP7j4KG+J4MNRX48WzCKS4UHFsZrsqircX6E+nEsxl2P5cRq07uARXePZoGLV1bD/YVgPTnpLp9Yiczv8JYAaR3OAufFxfeYV1Hfs6kt5ahpeKfd/TE2tAV5nYVf6GNcGQRdK8Ch8CLcKvvLzHOYayXbFCWNijAg
 D/C26Xft
 4X7ysjr4UlUyR5umpsI4m296Wuvczg4My6LpmcCzXTNn+bXZLoZ14SC2cKb6d4vv8XKpbBfhZI5IDOmqJrLbFvSFPdydd5+h2QOWbnLCcuFLL/4WRJTs+JYr6ySsnp95faCNwhZCPUe/VPyqneCLw9jwV4KAqBt3iUH/CP9IuRdl/9/rIXvquBu8px3+im0u6FIehJExLE9hVY62VS9dnNWSUfOyfYk68CxBl1AQ3IUbF741kLt1eDS4OaXvpSQ6MsjVQ6qXfDvXkACyJ2Bwj585bb4rs4+2NdDFA/6qV8960eNG++FL80rProSh4fUNmpWrND6VDcalgW3w1HFchtgy1eBQc47MAo5NHdIECaOKbZr39flM3OAl3vEh1nVDIYPUCKz/GzMweKL3LtPKy4np6N+Bs3wtcNhyjDGlNEWzl0fleo4dZP2Bt+ASSnJTdMuNL3vqGlLxvu4vVgAfOVDtGetwts84ODU/RjOIXM4hYmY+mS4Pu32SdAzYNsR0MEsyGnVDsdSLWN1Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Will,

在 2026/12/22 18:44, Will Deacon 写道:
> On Mon, Dec 21, 2026 at 07:56:48PM +0800, Jinjie Ruan wrote:
>> 在 2026/12/21 19:19, Will Deacon 写道:
>>> On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
>>>> Syscall User Dispatch (SUD) redirects syscalls issued outside a
>>>> userspace-specified address range to a signal handler.  Returning from a
>>>> signal while SUD is active executes the sigreturn syscall from the signal
>>>> trampoline, which must not be dispatched; with a locked selector this
>>>> recurses infinitely into the handler.
>>>
>>> ... but why? This thing is basically a rootkit in a trenchcoat. Why do
>>> we want it on arm64? The original motivation for x86 was, I believe,
>>> related to running Windows games but we've already got enough craziness
>>> kicking around for that (e.g. broken emulation of split lock atomics)
>>> and so I don't think we should be adding more crap like this for a
>>> use-case that I frankly couldn't care less about.
>>
>> SUD is not only a Windows-games feature: gVisor's systrap platform uses
>> PR_SET_SYSCALL_USER_DISPATCH to trap syscalls:
>>
>> https://github.com/google/gvisor/commit/a45d6227b521012109cde9a942d644d778eb773b
>>
>> gVisor is a container sandboxing runtime and already supports arm64;
>> without SUD, systrap has to fall back to a slower seccomp syscall
>> interception path on arm64.
> 
> So this is an optimisation for gvisor? Another piece of quality software.
> That's not exactly moving the needle for me, sorry.
> 
>> The patch does not add a new feature or a new ABI. SUD is already
>> provided by the generic kernel code; the patch only implements the arm64
>> hook (so sigreturn from the vDSO/sigpage is not dispatched) and selects
>> ARCH_SUPPORTS_SYSCALL_USER_DISPATCH.
> 
> Of course it does. PR_SET_SYSCALL_USER_DISPATCH doesn't currently exist
> for arm64 and you're adding it. That is the definition of new ABI. One of
> the reasons I merged the move to the generic entry code for arm64 was
> precisely because it no longer dragged in SUD.
> 
>> SUD is per-thread, opt-in and does not grant any privilege beyond what
>> the thread already has.
> 
> When did I mention privilege? It's about being able to quietly intercept
> system calls in a way that can't easily be detected or disabled. I don't
> think that's a great feature to have and so I'm against enabling this
> for arm64.

Fair enough, understood. I'll drop the arm64 SUD patches.

Thanks,
Jinjie

> 
> Will


