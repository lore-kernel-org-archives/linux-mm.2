Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5C23606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6aKEWfB
Received: by kanga.kvack.org (Postfix)
	id B49466B05B0; Tue,  8 Dec 2026 21:52:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFA296B05B3; Tue,  8 Dec 2026 21:52:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A10066B05B4; Tue,  8 Dec 2026 21:52:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 77BB86B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:52:11 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D95E1A7A65
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:10 +0000 (UTC)
X-FDA: 85522920420.18.C67FFA0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3BDBF40009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:09 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C6aKEWfB;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796784729;
	b=fpfTuHv1Lkg65aYGvDt0/k66TtEggP2e+cWW/LUNR4XKLk4bU17+faOaY5nt2dsE3xsG/0
	jtyR+UgvRCEQoikBpKQ+KkHfJzIt8h2XdamhuuMiFk7L7uwE7dpg2UPMm6s9/EnKmsdIvE
	vskZCt2SovcQ/uDyQtv+7NRj7z7BEK8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796784729;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/UioXWRzsgkuruwRSSGDgYJT4jzHnBiyvPqftDiM69s=;
	b=go9V8YAkxleyqIj0Aw+k58XPUmQ/zSvPhPC2ogdMYjQfopf8KElFHwksTybErhj0sXp8mI
	X7EV8Ol7gGSLpl7FBKTCPRI743lfnG9s/+mkpYbf3xz0gHAdEsSoKsbD2YWQ3avjQkYGx5
	8HTs72DHIC4k4tRDed35ydwFb3yduxk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C6aKEWfB;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6816A440E3;
	Wed,  9 Dec 2026 02:52:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C541F00936;
	Wed,  9 Dec 2026 02:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784728;
	bh=/UioXWRzsgkuruwRSSGDgYJT4jzHnBiyvPqftDiM69s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C6aKEWfBnDHIDBfSSzst/+GSKqLlditCS34R1cR0A4AZr9FUK0G6bPbARuTsR+wWZ
	 83VIQKyABsNMCaaxrIQXDFRFeznuIMLe/g/jtnqe7UPNaDPUTK8ioHoO7y81CyAIi3
	 3EHXuylXFr095yIieU2RmKxVsajhk9+P20wsMclhsK5YJ9NBh+97ZG3DAWkCai8I+l
	 6FdUhvJslFaF43ud6vATeqw71owgx0H5idHTWqYe7gce7LRMqysy5zKsrETcm9BnXA
	 ZMXOZtwWzyAfuM6Z4tXQw/QACia8nn45mq+2wwx+RA8X4A74y/dIewmCkwVKlrY8TD
	 JHH29XnBh8BWg==
Message-ID: <sashiko-outbox-257915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/8] crash_core: fold duplicated memblock arch hooks
 into the weak default
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-3-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-3-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:06 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3BDBF40009
X-Rspam-User:
X-Stat-Signature: 8ckukwoixbsi49retfyseapimi3sfbgg
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796784729-317445
X-HE-Meta: U2FsdGVkX1/oTAJncccxyjbzVKQa/At6mLzHzIo5CeQZUjYO0VtpW1hNh6FzshEIFAIfuGCjQrDwzLr5gOCemY2eJwoRsRlK53NT4cTEJ9BKs5Wqn5ouuHtCytt4sm8wWonFXQdH/fR+UzedgUfcuNVuttF1cdujoXsaFNTFnzo9NFTADeKoO2cGyPpMBAMYQMUA0f4pGBexzjzvXiaE3KxAOdSGHchVmXyo6TGz9FdIswZFb+qPdXR9/KkCc9cGDztBIItocSEU+V8t5DEMfRlVzBL9vus8qh4xws2P3AvQ9yYcj5LrOdVJyHchKb/Me1fOzu+HMwUgJViveFHcXz9k4wHD/SutIqyaE1dvT1AdUdswyo0W3Ztklb1BMXyKjFD/hCTDxgaPtSHgyA77fV6m1UysJVWNaBrpKPp1cVgJ77NEc/oc7MOwLYiEsM+7koXnJyX5/JgU8M8KISTSIPQZ3xGodiqLPtidc5rFwi8s24XmbiZh2MtG9nBmmooZKW1ZlMe98Ku6z8WaAvQrqRjbqVJSWSF5/Vri7CoQv9t76azqbLbevbtxfGOFyOru9VIqT47AEaLs7pxTdct6Iwa6RNRLoIIPRMJ1uX6aSp2wU8CKE1ga59mkpJjgxpB2xtwjyLn1v0+Pgqjj6g1KuFNUO+UMjzDzRlpGRO56JmReO3DoiQSrXv/89a7uhDA5qLTcAWd8xTtc+2nc4nfYstbQ+8chK21IH1iv0Cns8q6rfTGfQb858hSqljXdrvMNC4r9h6BeHZE+OGZSFWhPIfrYVbtBoHzPluxgGxYxsrHiqwYEo5I5RBwJW6DRz7L3vHzs5/x7/YXW+WlQ6Hdyf20efk6hHn5f1fXmd6P/b1YtJJWl/bekIuWiXGBnSq7GfIzqnKxwtQ9cBZx1d6lQi32LxBfyfZG3HJgJRcDhn3FXho/gK9VH2KeY+npxSGDWDKe40elEvM+YTm1r23b
 CnYOQJql
 uOZgXElZSYrMxDvNHOvWPFhgLPDPZmJBUdSF38f/j0mG0gzzPqyTrgHMCJnOdyNa/nuLh65ZWWt754utxi+hq0olZosVDfK7Q97HFxSq1T87qaUiqlc5TgFisN5tA4Nl8ayMxeNEVffa3l3lUxWd4WA+zItB9Pc+TO7q3IE2IV4+5STiEseoqfWVl0vNs5+ELWBqIFkhmQDpk6dfbVZvM1E+EdiFiTlGnwpZlO7yAZvII4XfpjytmxnDNcrISXyn0eegpDB9qXZGAcvTN9cezVI6kczqr68wCqn+KC6j0zDNEuK773Lco5eRzTMNzKkCunAWJxTmmpegqrPucHnBKsksh5CE0jhalY4MT4GS72Dt4jAxgkRQN24IsZAn/7F6CJyo6ELuUjQizULjI+XXT1yb7ho/jfVzvHu/9UJU4ivZczcN6tyLuUAzkaKCO+OYk1lQdD+YeqXppQFATIMw2Pwa4cFZWJEGKcr2AvB1IeFsloVx6jbMvzscwpoGdOgT62TxcoK6sKM+tZB6bZJ1KTO5/kvjIRs43xxSB2VQ0xcbwm3huC7LWWV5c+ryi7c+52VGXmh6TyRp3OU7V+u4BNwBlJk5BomHWGa+d0vc4kZBYBFopL89opFYPmdmOq5M+nTtBJ/+V8RRjfG+Y8LlTX5mSJqWAway7+bR93npDNnQ7Ci4iyjS/nzepln3Bi4PrYtDaAGKKKrDVJ/o8wPkrW+hiQix9/ESaKvM0Zrl5sVzS/ABrEKXbTtYYHyVD1sN8vghj3qYwRlkSc3ehHM922GUxQbiAIo9dQ/E57zpQxrjrv9k6lkHBs4SAoRF+NVR4ndBlfPGDAArZFjNAbgqOdyeC/QzKOvSDQ1UpId9IUTykcl9ku19kslmXmaO+fUEnHPNjghyXxVwsRDKFeB8NxldZKpDqnwz4sSY0kMG/dJks+BgNHrE6r+YEAC76OOcmIt4e4hEeSSnWgk5VEPScEmI2rft+
 bg+qouEX
 ZRKnamv3Ar4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crash_core: commit message claims no functional change despite
  riscv fix
--

commit df021fd0f2545bcaad7ffe4065f8fe16ffa772d1
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: fold duplicated memblock arch hooks into the weak default

This commit moves the duplicated memblock-based arch_get_system_nr_ranges()
and arch_crash_populate_cmem() hooks from arm64, loongarch, and riscv into
the weak defaults in kernel/crash_core.c under CONFIG_ARCH_KEEP_MEMBLOCK.

> No functional change.

[Severity: Low]
Is "No functional change." accurate for riscv builds with
CONFIG_CRASH_HOTPLUG=3Dy and CONFIG_KEXEC_FILE=3Dn?

Previously, riscv only compiled arch_get_system_nr_ranges() under
CONFIG_KEXEC_FILE, while arch_crash_handle_hotplug_event() in crash.c calls
crash_prepare_headers() under CONFIG_CRASH_HOTPLUG.  Without
CONFIG_KEXEC_FILE, it fell back to the weak stubs and returned -ENOMEM.

Because arch/riscv/Kconfig selects ARCH_KEEP_MEMBLOCK for CRASH_DUMP,
moving the memblock hooks into kernel/crash_core.c fixes riscv crash
hotplug elfcorehdr regeneration when CONFIG_KEXEC_FILE=3Dn.  Dropping
"No functional change." and noting this fix would keep the message accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D2

