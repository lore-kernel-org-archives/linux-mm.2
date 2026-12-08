Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2450606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kK/CqfPC
Received: by kanga.kvack.org (Postfix)
	id E94006B05B7; Tue,  8 Dec 2026 04:16:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6BA46B05BB; Tue,  8 Dec 2026 04:16:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D81056B05BC; Tue,  8 Dec 2026 04:16:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B59E86B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:16:51 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 476D6120B9A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:16:51 +0000 (UTC)
X-FDA: 85520261022.30.04DE29D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 97F65C0003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:16:49 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kK/CqfPC";
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796721409;
	b=FW0xGUoK8ofT1Ii0SroSSPTUg6oi5iLtC11vsVGqgzV4Y4nD4aW9SRang6KRcbuOVd6Ld2
	wFTMV+thEZp8ZlhQrj9T1DUiSsKmWqUKY3/cuBITGMo633iVJoJJZPe2IqYhJiK9ejS56F
	hylA4HN5HOFALQExyp+mX1hcCQzH/oo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796721409;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7XdRUUfMlT45JBssRJRojX51wcOcUtdNHwCETMqFWK4=;
	b=NL5r86f6PQ2FLx5te9A01zLS+LKEsvAl/ygReFhl6TXXN5TjxnmBT0ZAhfOVGe8xcMDgDe
	78XGbaIScVcntzhPgE4sr7PRal+O1Pjcm00A0asg/kxZAw5Tz9Ctlg7KfT+zSlLrrhrvZC
	6K/HvCXKjKw01zxqVgSnW//Lcx5iM4U=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kK/CqfPC";
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 97CAA6186B;
	Tue,  8 Dec 2026 09:16:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81C31F00936;
	Tue,  8 Dec 2026 09:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721408;
	bh=7XdRUUfMlT45JBssRJRojX51wcOcUtdNHwCETMqFWK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kK/CqfPCMV70aEQn9BKNkwDhFPtlHQ5vC6oW6b4KSe65m+0BQWZaRFhiVIyvyxYC0
	 rulTUvSlDfzP8r5mlsqw/9rHLsdg9hpc90yVI9/E4NhIx6pJiOQg8G428MEMnq65TL
	 IrAWa4Uc1X8hL6maknvadqjFq4bSp5o4AvsPF/QAHb1LTwb2HehtupDFCgQPeBit4k
	 MEO1VF8QnAFckRyGTvuegJIuA6TOASumtPk+7Qw3XcP57zqnXvAI3aU67fqu1Zqvfe
	 p9IKAguvzFEuG9d9kcxijuWdhPkMw6xYTxj/Di5M2JE5XGt1pzNRiIt5eNYw1Pnzql
	 cBpxlSSFKYPXg==
Message-ID: <sashiko-outbox-256063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hugetlbfs: report MF_DELAYED from
 hugetlbfs_error_remove_folio()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongfu Li" <hongfu.li@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "David Hildenbrand" <david@kernel.org>, "James
 Houghton" <jthoughton@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Yang
 Shi" <shy828301@gmail.com>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Mike
 Kravetz" <mike.kravetz@oracle.com>
Cc: linux-mm@kvack.org, "Hongfu Li" <lihongfu@kylinos.cn>
In-Reply-To: <20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn>
References: <20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 09:16:47 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 97F65C0003
X-Rspam-User:
X-Stat-Signature: adeobkisoa5pu49zgzbabu4x4qax3xcn
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796721409-1462
X-HE-Meta: U2FsdGVkX1+C3P5qrM3dmYBg/9Db66+mqEmJeWLvkhcSH7So4obQm9WZ7n7Qqgbz2KF1fQB2k5ngydqGtxGS9GfwmXwQnGow/kOYwlnLlxqRsH9oLXfgNH0Ur0Y3/e777r4wpuwAT3UtutubIGMKe8Tso5alg84PDvykYTBQIk0bQ+26G10MiR9TnrInfgbfws5LmiaXeEtSNlnq6xhXk1gHPfrHZoLdiZC6N6fS3o3KmQh+zP3pdAeFBkD6pufeOmozz9o8NWQ4utqW1d541KCSDvxW0mrqyuOsOsqY6MmPGFblCkKzCgoH7hyFM6CLsvPtv9TwSxBpi/yWdbBDy74cRN4uuz9hpyxfzyA5ehmdLruiHm1mguutOdIObbE50MrvW7TKUliGv+ykUVaVdSf3Gq5HUTpF7aKwbpKP5g8wRp0WVNpC8sg+kj+PC9GnzzdoCoc7Jl75g9T6ShdzZHq0RV6Y87cR+jxcD6C5vr5tdokSg5g6ybONSaX8jMxZulgYM390AS0qE8Dqcu7WHPWr95caaIkWs7O7V90MEeHLP2bO3xNYz1wf8gSnlbfJPIvQ7AUMw8+5CelyV4HoRPF4SGV5YFs9AyWbjRVqTRw7m/IGbo6R1sBp6d20iV0P4u2RTJ89svLw9d/MIwhDAqAvmBxgm+1WfObzZqPMEGQGCe1qwVZ6du+xjIHyQUWSbO0POdjooSv7oruRG7oKGzfav56FRFgA3RwND7JNxZPufAf/V4AtJR5lNA5TFtI6dMc7GN16tXzFyuZVQYLMc0AjMtPp1AwKWGB4YSYav1usA0CN90BaJGfQtCcjd3p2FwCs2mH/5g1ei+hm2NduJvLDFpk79kXkGlSiF2Xnuhn2uuzqpQ3bKv0Wi0O3kh736kf/43xS4vagqBVavulcUZZxvpXZLPSALTrQ9yw4xO7IVruRShjrVcnQVmYbfEGJmiMKkkbjDf87h85z4FW
 bpdmPVRj
 Gx5ldsJ7MX7HqtTlXJVNuJgKdpILSWoBAeEdXitGGmoQBpHWfC+0mr5HV1Z3zzYQbFJ6/VuBM7YKiBgXatPUVcZmI5IVOJrvIYcJhYJuinv+ieN21UH2NKdRq/96/9NxYmr/ViwwUm27sumaiFeXqAjSTEcn/kNAkdMKEpl8gnxZ4DMs1gTep/wLXynQ9mBr980qlZP97PXuRiQrlTOJ9EuumJRYOh8YbkBXIS6bxplaYF/GOSjMAAcD/13xBa18FdIeW5cR6CSX4RIDLztKXRp5FaTE2LvrRD8hSi7vBfHrOSkRLdCkEHw9lqgcqGvbtaEU8NdWJyoD+BrwGhQWqpdXLcEHOtFvmBfuIQd04JReLAIVH136OLHqSlMXnTUozvtQaqiRRAUzRx0nsfZ7YAtiZYJPu5lEXDE6VHUzhrt5ZDNXnilqn9Zu1vSbJGMEX95FN0febyLaQr1+uGxOlSH+GHAawGPtfh0arspw9vYDpm3w021t/JFyM5MccXnvTr93IysCZB3s2i/97qmRWOJF/aWCYP/0rOlNufybvwdvNdlIimtuumoBDRlgSXzoO6iKXV3dz/hp7jBTVTHB6TyrG7lwiNo7Ys2l65SplUZ1MyL8D0Bnw6aFNXc68VHCuwHLjhxgXgugLHeTq/eLzUtPLdNtz2L9n8CokzYc7KpIGqGm5SkDKVKvTp0tNqi4CjdjZ8A2n5q6jKmKjuFSg31M4MluLb6aMjWu+KIRHzJbc8rfICtYqjS1XBW4py2cpT0rfu1LkQnOf30YsT+QXwtQSuiI3CIp6XSteAtJdKtxTJMyfSlYGzOBy7gGmEU2jXY5xhrljRcwDdy5/nlNyO42qynjNjWNzz3eAgHARzcqo10M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hugetlbfs: wrong Fixes tag 8625147cafaa risks backport without
  9d442b019b0f
--

commit 8d89529ec66c8dd401f4893db945165060823777
Author: Hongfu Li <lihongfu@kylinos.cn>

> hugetlbfs: report MF_DELAYED from hugetlbfs_error_remove_folio()
>
> hugetlbfs_error_remove_folio() unconditionally returns 0 while the
> truncation of a hugetlbfs folio is actually deferred: me_huge_page()
> keeps the folio in the page cache and sets extra_pins unconditionally.
>
> Returning 0 makes truncate_error_folio() believe the folio was removed.
> It then calls filemap_release_folio(), which for hugetlb has nothing to
> release and returns success, so it reports MF_RECOVERED. The memory
> failure is therefore accounted, in the per-node statistics and the
> kernel log, as immediately and completely recovered even though the
> corrupted huge page is still around.
>
> The "return 0" is a leftover from commit 8625147cafaa ("hugetlbfs:
> don't delete error page from pagecache"), which stopped removing the
> poisoned folio from the page cache: keeping it there is what makes a
> later read() fail with -EIO and a later fault deliver SIGBUS, rather
> than silently allocating a fresh folio and hiding the corruption.
>
> hugetlbfs_error_remove_folio() should therefore return MF_DELAYED.
> truncate_error_folio() already has a code path handling this value:
> since commit 9d442b019b0f ("mm: memory_failure: Allow
> truncate_error_folio to return MF_DELAYED"), it checks the callback's
> return value for MF_DELAYED and passes it up unchanged instead of
> treating it as an error. me_huge_page() is written for exactly this
> situation, keeping the folio in the page cache and accounting for its
> extra pin.
>
> shmem and guest_memfd already report MF_DELAYED from their
> error_remove_folio handlers; hugetlbfs is the remaining one that keeps
> the folio but reports success.
>
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

[Severity: Low]
Should the Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from
pagecache") tag be dropped?

Before commit 9d442b019b0f ("mm: memory_failure: Allow truncate_error_folio
to return MF_DELAYED"), truncate_error_folio() treated any non-zero return
value from error_remove_folio() as a failure.

If this patch is backported to an older kernel without that commit,
hugetlbfs_error_remove_folio() returning MF_DELAYED will compile cleanly
but cause truncate_error_folio() to fail with MF_FAILED (-EBUSY from
action_result()), breaking hugetlbfs memory failure recovery.

Commit b9181977de32 ("mm: shmem: Update shmem handler to the MF_DELAYED
definition") omitted a Fixes: tag for this reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-for-trunca=
te_error-v1-1-c9325c3cd376@kylinos.cn?part=3D1

