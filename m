Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2E61606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 10:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhRncmpe
Received: by kanga.kvack.org (Postfix)
	id BDCDC6B05B0; Tue, 22 Dec 2026 05:44:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB5956B05B1; Tue, 22 Dec 2026 05:44:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF1EB6B05B2; Tue, 22 Dec 2026 05:44:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8BA176B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:44:20 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 16FCB160263
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:44:20 +0000 (UTC)
X-FDA: 85571284680.28.5E49924
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 54899180010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:44:18 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dhRncmpe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of will@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=will@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797936258;
	b=jxfp9k8nTam5wUYcnbpqN9OiKHC3E2Z71R8Xu0ANaGNdpO0wDEV1rfE3hMmCAsrb7STkut
	9dUSxi8gAaqfqXJi6f/49fuIXruuDwbNo2AHkQCz554l/Frf+RI2vfYHnFWjIiQRbXWlaw
	R38G1uPSCZzutZxQWailOPmHS8B+n0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797936258;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UkiIiiPI28Nvd7YtsE4a77FSZiI6qVnKAWZ8BGAuvVQ=;
	b=KJ5xAmg04O5wDpGVpEh7pXRcM8mCCuQ555O+5wwx6dy2mqMpmCpHJQYfUM3+3BzhNQczWz
	ofWPs3rJ9SaAyTte81OpnwLZNM5+JzfWzQ5gjhCoO4iMkVpz44u06hFumoZelDxPIeVYoW
	T1jCqZ7Mv3KPp7DVDeKm7xqVPfPAf18=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dhRncmpe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of will@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=will@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8620742F26;
	Tue, 22 Dec 2026 10:44:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C551F000D9;
	Tue, 22 Dec 2026 10:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936257;
	bh=UkiIiiPI28Nvd7YtsE4a77FSZiI6qVnKAWZ8BGAuvVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dhRncmpeN4vFR/CIyuVsm97I6cx1bGmU2vdK+GQy3Jo8Ee8gOgfIeGo6gk5VYob7J
	 aQOEitnAMBhiTpvAU8mE66K39Jbv9izJodDpOTqPZffhopymL/wH12aYz0PnXhhonD
	 rJFELGeBxRy6t39L2vb9IOZeUGtPcTRUo1oU73bBzYb2aBlkutFd/jmHARpVp4Budx
	 JVVlL4mowXFNSu8XfYE+KuqV8IhyoRlSbEHvLmLhQvy5yQjqZq8s8+e+yZfJ+iGIOR
	 2JVm1C853VNnNFqSzGwR/EHAgTQvoeiRYhWvuBqefNnRrPIqsNow07vrrzuJPSg5WY
	 J6D/BhzK68V0g==
Date: Tue, 22 Dec 2026 10:44:10 +0000
From: Will Deacon <will@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kees@kernel.org,
	shuah@kernel.org, maz@kernel.org, thomas.weissschuh@linutronix.de,
	ebiggers@kernel.org, tglx@kernel.org, kmal@cock.li,
	yeoreum.yun@arm.com, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
Message-ID: <aypUeq1iDFLIDPKA@willie-the-truck>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
 <aykLUq5PNfLitGn2@willie-the-truck>
 <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
X-Stat-Signature: 6qs9chyfj4acsnmu8a46e11ypcqoy7wd
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 54899180010
X-HE-Tag: 1797936258-509075
X-HE-Meta: U2FsdGVkX1+RbIumpJbbX1scPeCMNkdSS2l9Kfc03dcGliDYBqTbm3/HxVrDupFFeNvVmjT95mV/2aPJLYDHZetK8Pz6TggBzsTUvaJ2QNef5UGDBTX6Vov1ZyfOd3CHqPixP+qNKU5aXHNtJDNA67TziUNyFWkB1J/vxTgAEc97oJmPbikHgeH1hpezMUrIqFaBxWKhK5BvmBQC5qG7FJNfoPPaOieqj6DCBirS36u74KV1Mzy0kB9i6gAjJE+ZQK5aw0cJX33RaVlZlJbHUKNidhfkT8CISGPKZt+R29TKqE7YVPAyoHy5V3cqW66KGmvlJR8kk62ZBsX+2ncDQXIvippnBiLjly6p/u3Xt9NzB8isHbVHdRSxjy0eL9cwfvFEKU4bgSjEgxwoHP1Auq06n4zMhITFju8tWyqzBcgRaMnt5+rqBx3baFg+SwYQizQ2cjSjO/rAAsPTCsarAPWMuYivZv8r+0AAicjI0/tsg70drgvJinncndSORtelhURnW5wVqlD1YBtrGzJFcwd39BrnxCoVaHNm6CXLFfH0SJoPcKqHN+MNT/gFYGEyk3Izhjfv7mBWXeazhFT9GkbDaP6jzZZdgX5rG26k+NgQNWyvdlVMdgQ4HhlnASlJ7x1ZWX/lzM8sdpCwZfIuLmOFBuk3918AbLEHfVxOjgwRSfSkXIsWTaXNxJb0aXUtD/FMjHALm9eHHjIZ83z9OFyKoJozenTmtsnsHny9wXlQTWPK6u1v49LUgmXr4GcLX0HLF0cYgmntykU5xQmRZRUSFTiQU908SXQ4TrfjEasMMjZelnOKO5Agm6M0uZdMBHxlzmSjk0Fh1helJ8dthbMyVN3NG8zzug6N9eA/fxJ2GbSbxE+iUccEFtRfusArDODjJPAQslLiVN4GAsd02NkqMt9RrSKFvyyje3R4EqgpeRmlKrs+pRd8ol4Y44EaW064hjpKr6my+cAYxRh
 Nu04+BFD
 ic+DXoPuczjMnJy/Ele4C4PU24aFxzGzEcOhN5qW5FImFjkzTttcItlVeZitGBWdAnpox3yruWJjncdvZTP9pCdkbJgVxhhmSXa97jZ9dlBtstbGUVgJqROjRrGNDaeNAtah8VmedRzkmjtwGmIEEwYyle4HSZBiMeViieUrCfx0i5rrZxQz5nFAOMcaQrLWAInZVCiYvH/ahcK3321P7HWOyUT4YfIU1tALayJxHYyoIgUQt91eaqiUWBKc6a7NUkimBve4rPHKjZzeJrTDlKA4jIaEY6cFmeSTonn9pckCiS3RsTvHa+as3lVC60Euxc1vaJCot7+xjLAAyEJjojy2u42yqYp6+RSgEB6ObBKJywGC1nszmMkeunspWeXVh511IqGrhaImZ8R3PYcR/JFct1jfKyjtjHR473Ju2eBkoEqOK13oF1IYzezNNOApHaxoQRCHJf9Db1Mg1w0ZgvpDCblmALi7L6GJQooE5FbXCetztp6hGFt+cbIb0q+oRVocRB0N0p57Z0xR3e1B5dMnZiQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 07:56:48PM +0800, Jinjie Ruan wrote:
> 在 2026/12/21 19:19, Will Deacon 写道:
> > On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
> >> Syscall User Dispatch (SUD) redirects syscalls issued outside a
> >> userspace-specified address range to a signal handler.  Returning from a
> >> signal while SUD is active executes the sigreturn syscall from the signal
> >> trampoline, which must not be dispatched; with a locked selector this
> >> recurses infinitely into the handler.
> > 
> > ... but why? This thing is basically a rootkit in a trenchcoat. Why do
> > we want it on arm64? The original motivation for x86 was, I believe,
> > related to running Windows games but we've already got enough craziness
> > kicking around for that (e.g. broken emulation of split lock atomics)
> > and so I don't think we should be adding more crap like this for a
> > use-case that I frankly couldn't care less about.
> 
> SUD is not only a Windows-games feature: gVisor's systrap platform uses
> PR_SET_SYSCALL_USER_DISPATCH to trap syscalls:
> 
> https://github.com/google/gvisor/commit/a45d6227b521012109cde9a942d644d778eb773b
> 
> gVisor is a container sandboxing runtime and already supports arm64;
> without SUD, systrap has to fall back to a slower seccomp syscall
> interception path on arm64.

So this is an optimisation for gvisor? Another piece of quality software.
That's not exactly moving the needle for me, sorry.

> The patch does not add a new feature or a new ABI. SUD is already
> provided by the generic kernel code; the patch only implements the arm64
> hook (so sigreturn from the vDSO/sigpage is not dispatched) and selects
> ARCH_SUPPORTS_SYSCALL_USER_DISPATCH.

Of course it does. PR_SET_SYSCALL_USER_DISPATCH doesn't currently exist
for arm64 and you're adding it. That is the definition of new ABI. One of
the reasons I merged the move to the generic entry code for arm64 was
precisely because it no longer dragged in SUD.

> SUD is per-thread, opt-in and does not grant any privilege beyond what
> the thread already has.

When did I mention privilege? It's about being able to quietly intercept
system calls in a way that can't easily be detected or disabled. I don't
think that's a great feature to have and so I'm against enabling this
for arm64.

Will

