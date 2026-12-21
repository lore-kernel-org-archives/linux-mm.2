Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E15A606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjcPqdRu
Received: by kanga.kvack.org (Postfix)
	id 3AAB76B05B0; Mon, 21 Dec 2026 06:19:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 336E66B05B1; Mon, 21 Dec 2026 06:19:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 224496B05B2; Mon, 21 Dec 2026 06:19:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EB24F6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:19:56 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 78FA9A1221
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:19:56 +0000 (UTC)
X-FDA: 85567745592.25.B6AD537
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id CE1261C0009
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:19:54 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CjcPqdRu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of will@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=will@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797851994;
	b=WMGQDe7F1RRmKcXguPLsfuFIrMTLshHs9E/1K8biPRTyeGkFheSK/a4/s2fQ6zy2KMR4N3
	Iopq+HtGsVYRmszfSDN+Ei0cyg8HaeMgxT19XF5Mg9TADa+l9iVF0VAWqlJgIo+HSpZe8c
	FCRcOySK5C/Rv7tm9Y7f/ffIm4lXH5w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797851994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A5zbfz2GbEBTfIxwgTF1uZxRLsQJlAwMFvDqb2Tzt4o=;
	b=6f+gke5SLkbirP+uKpamnKrWLPYsPSio8SQHu+ywTEAvyNiTJEEhsRFtmpV/vRzC6g43sa
	oAVoBdrdAXxWFUyffLcMZ1HJ6cBRiHqcUvH8vX0UHcBZSXVvMMsGRmv9tD6+raeBDtWT/R
	qVIcU6B0VvlU/I0OS+xFKZYktnU0NiY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CjcPqdRu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of will@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=will@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3BBA61405;
	Mon, 21 Dec 2026 11:19:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EB691F000D9;
	Mon, 21 Dec 2026 11:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851993;
	bh=A5zbfz2GbEBTfIxwgTF1uZxRLsQJlAwMFvDqb2Tzt4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CjcPqdRu+aCzBf5GBY2S0St9c52K6TDO5qTVLHg5y/1bcpggM8Z5Z2iMFlJ+kOFpJ
	 4Z89OQGyRl9v6BPrdyRlIxOEMpIfgcxuCZQHEeJmNae5imhfhf5H1MvTl+jxv6/X8J
	 cEio9dq3aEGuIx/icM2Zdm4FkoUAoBxuJQgtL4q9Z2iKXT//yELhyb4E6JQmqUcKNF
	 P2A/N+kUsjdqQgqZfTRtEY6fIpvsBldiLSwcAoTTlqBMfu2WZojXC4AMuEbRDHVTch
	 2Nuz3JXqtORW9J2qM2yzkd6jW1mdt8PwLEQChA3FA16Q3IKTN9JBn5s4mDdfC6M/wr
	 IALyGakvzOIog==
Date: Mon, 21 Dec 2026 11:19:46 +0000
From: Will Deacon <will@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kees@kernel.org,
	shuah@kernel.org, maz@kernel.org, thomas.weissschuh@linutronix.de,
	ebiggers@kernel.org, tglx@kernel.org, kmal@cock.li,
	yeoreum.yun@arm.com, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
Message-ID: <aykLUq5PNfLitGn2@willie-the-truck>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221070607.1793569-1-ruanjinjie@huawei.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8uhzbfxxmejosypaogtno5iokbqj9yya
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CE1261C0009
X-HE-Tag: 1797851994-689473
X-HE-Meta: U2FsdGVkX1/GpAa0QL+ggedaDxJGw+675orW9I3sEDrJkKqrRBx1w/agAbpv6nyeYOUUv7hhCiS7PTIo+pXfTjFyMqRVj6at5o/i3+dBh/pwK0Ta2oFqDBCBQOEubcsgWA9pftzpCjEzqNiPMgP0PRJwLtIoV6KQwWpo1pL6d+k/QTj7y+ZTUy+B0nG+UISK83VKtWrhLYTzEU34Oxmj+IcPfwealm3w0Q9nTcpwnr3g7wSJ1hp+fjRXsqvZDtOaqG5Ixu57od0jbhl2lHzccyH3954SaOvqDpAHNlf6O8MHM0PgHoeDQppMeRXO7PoHtINjgH47JzgZNQLrPsGwDWh+FQlhLp0kj1BTmvG9BKA3ca0OoW5Hq2oXggsAT3VEhZ9SpvTrMGwl68LL7cqsLP1+DiydkJutS4zcidXnQDBMk7lI3Benwc5mfc1R989bO57M0S1dzWDd9BWjLF3NxVlmReKQ0v3rhG8aJsDAV22VeTMPwgaFGgH2JVC41Qzlebu0gX31E86vU/2A33vFUtUZ8fUvGKlCC+ydDdb025QEsNUZFwJm/tDBKS6cOw39LnFg5MsMTR714FQguTRxq1aMeFg/UkET0xFRmyw2pDAGqN5gJfrlZIVdFHAwSGipJ3x+IxtkY81QmCBeagD1ldYhcP4/xpwpQPqyrDts1UMronSabeV2njroXRNnl7pZ8jBSh7Q7v0aM5v5nMFfeygZ9uAvFGIYYXFTlWLJrig2U+0zBueIwUVScHylHiNOgJb2QveFGqRmGaxjbBdNiyrKdpLrw6yKfEp+v0PMLUcY5A4AujfohJPqxak3mB0j7yuczuGJluRdLMdLzuE+Dlokkn48rsUyh+Z5T66N2e5hqqBPbg137+x9ZiNKV5wtzVDa6BJ/fgGQ75eZuEfTwjlUFcVsLT9n9P9MTFsoYBqKF3aWbHMeUP1F3B/RRKRiNmDqRg+blUdfmHSoB8L9
 FI+4mD11
 PK5Kofksw7r9ZU4rFdF+cNpMjzED2s6HeCYVztn50ahm/NrOY0O0yMFHMjCtwLpggcCuhUoadRP4xA9Ss/wgmENm2mq2NOd9PJuhHcAUKWNaffWeoveHraE/1zFoaRV/QquokEz2kQKnnn5v4a2Ls/CkViO86EM7JDGkLS+q2nHPKXscuQGEkFVoABxJQUUP/VD8lOGmwzwrPc4cWQ8Pxqw89C0u6b30JMajRJxWzaC9qRVyMJ1PPJYMLQWLHyZcI4HbJvOOuTHnOtMCksZP5UpgoQvZ7UmybI89w3vbi+KCu2BoIyi99tYO4hdXZXEapeg4HuV7p+VJkb3SVQR5IB8OnUbpSXezSLvAvYHWlybf2GYBn24JVwY+jCWanwIWGdkS6rY0TNHcYaACPDlWD8brHAAYwBldl66CMdkWCWu+5CHCvRjoS5eQ///mdnAHjyZnWPQtYLvUrhcIwiCjTTx8Cf/uUXJ7qCSRvbwgmG6+J5dfkJFhX23BVTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
> Syscall User Dispatch (SUD) redirects syscalls issued outside a
> userspace-specified address range to a signal handler.  Returning from a
> signal while SUD is active executes the sigreturn syscall from the signal
> trampoline, which must not be dispatched; with a locked selector this
> recurses infinitely into the handler.

... but why? This thing is basically a rootkit in a trenchcoat. Why do
we want it on arm64? The original motivation for x86 was, I believe,
related to running Windows games but we've already got enough craziness
kicking around for that (e.g. broken emulation of split lock atomics)
and so I don't think we should be adding more crap like this for a
use-case that I frankly couldn't care less about.

Will

