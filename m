Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0204606A683
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 07:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uMrtSION
Received: by kanga.kvack.org (Postfix)
	id 9A9E96B05B0; Mon, 21 Dec 2026 02:06:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95B206B05B1; Mon, 21 Dec 2026 02:06:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 823356B05B2; Mon, 21 Dec 2026 02:06:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5E6076B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:06:03 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C465916131E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:06:02 +0000 (UTC)
X-FDA: 85567105764.11.37019D7
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	by imf04.hostedemail.com (Postfix) with ESMTP id CC28F40010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:05:59 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=uMrtSION;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf04.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.221 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797836761;
	b=OL/gjW6wv586U/gD5IOJnRgozUTwis1n5HmhhSB3OiGaK2+2QWsntr5/ZmwIiYOKHJ4W8U
	5Q2B5jg6BQgy4w982E+DEIlJT5ttpGPtDSXeorn3hgkuWfv7/Ln613cA4fQi3flNV6tWP6
	/Ujx2oHm5HpIIMVPxcHLbWj1RaQsmUU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797836761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=5XngbOrJ5tlqk7uKQRJ1XtvsMjqBNUve0BiICKwmC2o=;
	b=cdfVhuLSNkQLucwQuDeOIZhPmD12OTAYYbOu0vjFAPdoEtWzq/kIKB3OGlEhdUkYDzj+87
	vdRA0gcGwmT4SF1lnDm8UIpCyQ72jyCxqr3YLxi+N/+svXCP0ORQ7JGOA6Lf7/5N56qgKc
	etLtOk5T1Z5FAQc+i6XGsY27DKMUaOM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=uMrtSION;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf04.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.221 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=5XngbOrJ5tlqk7uKQRJ1XtvsMjqBNUve0BiICKwmC2o=;
	b=uMrtSIONIZDe23n9BaoKYKFcDI1VOCQ0odgeFEhOtf3De/cF09v6L6z2D08PV6ci+PktGmFQw
	T4Btpfx1hoQEycOc0ckUn02AOkvYCyXn+CysJh7KLuzfis6ItOYFk+D4vDymiramQGE6s0xLUic
	subo16HlW0Jny54VaaaqvWs=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jt8Ps2MynzRhR2;
	Mon, 21 Dec 2026 15:04:17 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 4F87C202E6;
	Mon, 21 Dec 2026 15:05:53 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 15:05:52 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kees@kernel.org>, <shuah@kernel.org>, <maz@kernel.org>,
	<thomas.weissschuh@linutronix.de>, <ebiggers@kernel.org>, <tglx@kernel.org>,
	<kmal@cock.li>, <yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
Date: Mon, 21 Dec 2026 15:06:05 +0800
Message-ID: <20261221070607.1793569-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspamd-Queue-Id: CC28F40010
X-Stat-Signature: s9gfhcz6j6zicorpq7pg15rob8zmbwca
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797836759-962359
X-HE-Meta: U2FsdGVkX19SYYX7WfZyNT+sCRnkyF6X0sM+eMOru1BLXtEMr47uOK8CPMiYCM1gamZE9lNX0JPdnOgCH0er1Omr0gTXnF9KuNNYBYTi7ye7LJFFOQbe8I7lCkBrZ6y19temKBj5gZTZbg6CgAQ3vVUwiIKZS+ETwdmljO+jFQaZsoz8B54QFcdU1iuJ9g6q5Xid5mo5+4bOD2x6oaNDL7oSX1IKlamKHulVU9Nd+5r0yRRSAAnB3+oOohMPyHgUFsVrAIYVsoDM4SbrXx+FwbvldUAOtHOkG800U9AX/M/O3jSCRmc/AD6CFOE3Uob2y7fIOwCsNmW0SfTlPTfYgIdEVzrbZB0LMu8zDDir4aDyirloSlDZDs5KIflX6Nun2WEqg2Z9A1fdSjwGK3MN0BFnB8Hit3+vUTmC1GrRQmKqSRV5uFE2gJ96aPAAMDJII6TQygzA9azwnss3aDWgeJtUC8LndbgBte22BbS44OHfwxLMdphS5KlfSyDMezUR/2Pkzwhja7KO3djxGoFNiy39Pz71fA5oPsaZAx/rWPUJ3EnxCzntCrqFJqizbUXw+wDrPQImvMFvUSx/9+It1XuxTYb6e52c+awjSjzMDnXpPo6DEyzE6+2Aglelp3NwG58P/urN37QuH7LL3oJT88XeUK9YDtVl5emtPysnH3CRXCPutUpXP1QtxQSdAr0li6W2nXPwkH0MCZJqoulFRe/ijkKEDkXHb9eHgscyLF1gnaYVwojYBrSRSV0OKFV2p8C/3sBVhiE8aKUjWpR5tkGvnFV5Tlt3Eivj2WB/983quZFM2FXq3vXlBZSud0g/hISHIxP2yPDIHtcnGrOMbHGw/WREygKwYIF3JsT9nfut81oxcDUNESb5nrqa8jPiACfvAHcLdo7tgsCVs41WJ39tsunSNbwBtw5tFFOf+Hcxqr2Fjx7bIE/KKyKAXLuv+00AcEmD5jxf85eoOFQ
 HTk4Zi84
 ipyuuSoL2xDzh6Xxn3KsUQ8w4MxYDJEIJUJtYWZR60klHAqgl45+IUEaLORnOX9STMEzhsLcAyCff1mpBs6fTO1F0B2RiqOmzhGmsE5k3CyDXHATjRSA8JA3yDQIuyCUi5dWbt0aLj11GDfff5Utb27wCiRe6oTTFzpZEHd1WNfPGHVFCuZPglPS4go6oNOHUGOHPf+wrp2t9/1GnTb20R5LiX3POVukZkIUJqmiKNlPj0iNLKydMFu5wq7CGnJyCh81tAD4cW7iSHHcdCUmJsvaohuFKB3rl0g29m/uyaIkGcwmxkHQ4d4po/uHhVZrrlbbR1YpQ327CnVRQUgIcOECDLcekXuYJ5eJ5UXYiYEzELwtJjNTAeBAr34bKu/lLfpaOMiXu8/HWNtMgC3+tHtEYMufqFBZLHSsNwlhT65UzI+DZpp7MXIoIigHdVG56/ff690lEtT5ytU5DYif9+q4Yrme8p/6iN3xX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Syscall User Dispatch (SUD) redirects syscalls issued outside a
userspace-specified address range to a signal handler.  Returning from a
signal while SUD is active executes the sigreturn syscall from the signal
trampoline, which must not be dispatched; with a locked selector this
recurses infinitely into the handler.

This patch set is rebased on arm64 for-next/entry.

The patch organization is as follows:
- Patch 1 implements arch_syscall_is_vdso_sigreturn() for arm64.
- Patch 2 adds aarch64 support to the SUD selftests.

The SUD support patch is split out from the generic entry series [1].

Testing
=======

- sud_test in a Firecracker microVM (KVM, pinned vCPUs): 7/7 tests pass
  at 2, 4 and 8 vCPUs (3 runs each).
- sud_benchmark on the same setup (median of 3): interception overhead
  is +19ns (~5.6%) at 2, 4 and 8 vCPUs, e.g. 332ns -> 351ns at 2 vCPUs.
- gVisor systrap getpid benchmark (1M calls, pinned): SUD saves 5.3%,
  4.4% and 3.0% at 2, 4 and 8 vCPUs compared to no-SUD.

[1]: https://lore.kernel.org/all/20260721081858.1169276-16-ruanjinjie@huawei.com/

Jinjie Ruan (1):
  arm64: Add support for Syscall User Dispatch

kemal (1):
  selftests: sud_test: Support aarch64

 arch/arm64/Kconfig                               |  1 +
 arch/arm64/include/asm/elf.h                     |  1 +
 arch/arm64/kernel/vdso.c                         | 16 ++++++++++++++++
 arch/arm64/kernel/vdso/sigreturn.S               |  1 +
 arch/arm64/kernel/vdso/vdso.lds.S                |  1 +
 .../syscall_user_dispatch/sud_benchmark.c        |  2 +-
 .../selftests/syscall_user_dispatch/sud_test.c   |  4 ++++
 7 files changed, 25 insertions(+), 1 deletion(-)

-- 
2.34.1


