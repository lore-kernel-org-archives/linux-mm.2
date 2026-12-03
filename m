Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26F4D606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBu6xsUs
Received: by kanga.kvack.org (Postfix)
	id 314C16B05B2; Thu,  3 Dec 2026 08:45:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C5676B05B3; Thu,  3 Dec 2026 08:45:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 202C76B05BB; Thu,  3 Dec 2026 08:45:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C1A216B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:45:19 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 547888068E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:45:19 +0000 (UTC)
X-FDA: 85502793558.07.29157AF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id A52A84000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:45:17 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QBu6xsUs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796305517;
	b=uETjOEUvW4i8axC19FUU7zycQPRNLBqe84mh4p7594GFw2uXf7pEASlOP6ESEjSDZu5hPm
	rxqFh3xy609OiPGQFg82DywVsHbeCvp6AtHl41X+ZIRbGMJjSU1d9BUV6pC2JMTjOR2eDR
	Joa8XQu2F0Mee0KfOZ4OJCmL/s8alxM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796305517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2QZ68MSJDZckcLPMRmWvyAzgtudjhkTr8zxYF46H4tQ=;
	b=ayJy7FfXtdxBLagqYoSNsPRcmn7JxAoyZioK4vKZxDxpFJxnM+OsAzZPYxaTUQH3l9iSfF
	FCfZcmtezmTi80xcQWRMsvJwCJU1BbNaOm2LhlHqIGtLHXwbcETTzfjprX8LhVyD5AQSqP
	CcVAV7l5iKysgUoviHfRu4k8UaUZtoI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QBu6xsUs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED0AA443E1;
	Thu,  3 Dec 2026 13:45:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DD801F000C1;
	Thu,  3 Dec 2026 13:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305515;
	bh=2QZ68MSJDZckcLPMRmWvyAzgtudjhkTr8zxYF46H4tQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QBu6xsUsIFFS71CWWpg7moIcMr+nzrxbXmWWJhf6Lfae/wuyCfI+4OTi0ZPCb3O1O
	 CysydcFIhOsZDDHRGAMKrjPHZ6rRhTIuy0Rhh1aJBkwJIbu2j4sBh9Y9t6T+vMEC8M
	 SHLyeQUaC1fiQVbE75sZc3/dRLYaAjIUy21ZgOQkgx6Ee5zEpe/971bur/Cs1Ma/7N
	 5Priuo651HDWr63ZXohb6NvLZcfHaQHQrUW2KwZoNOS+VWPEWoKPwxyUFM3RiPzz8F
	 0XcRnWWrPX8gonuM/pARpGy/JfHOJfydtifKdBoCyxheVtZMB+28OioNBUbL+QN2G2
	 gCU38dhenzFbg==
Date: Thu, 3 Dec 2026 15:45:10 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/userfaultfd: validate context for range operations
Message-ID: <axFyZiSIJyXqFLEI@kernel.org>
References: <20261202131600.3164107-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202131600.3164107-1-shawnq1@163.com>
X-TUID: D5D1WvtzmQdp
X-Stat-Signature: yswfrae8whucqrr1b1ujsr4tss6a4wwr
X-Rspamd-Queue-Id: A52A84000F
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796305517-513208
X-HE-Meta: U2FsdGVkX19fWuein9uJNf/qx+gBDMe5D8ZctSZ1oKSVJuamIV974ugPnEkZIgcmQXNpwCpIl+heGujbuW0yJCvb4TMM9JxnQDjBwDza+o5xjcVzi2VjcH4XjbbVipDtiwYc8oahi9ECCU8BdQt765EDAV0aDssD1GOp8VBLT4fM1NpuOsDrvH25bdpSaZxCE5ge0QN0zpgswb1GklqK8gFWNDan2uM/Vlg8QlMlxSVgyGATFNhuHIJU5AWPh8XKXjx3IOnGsEHM6izlDYH+Y+TgWQKI9xH3jTI/jgIECEBGlTApsO7r5ShHWY64OVl0A+gOfVEw2Tfzdb+YVKU9WobJXO9WgPZZiF6OTKeq9rAJuHeB/bDi3OcR3vbVn2x569BZMFCQRfrsifPl41zetZhFtQkO8PGuFmMrPuUA3tksZjgZCd9WEEOv5up0uxD1oAphJINhvBirPHcvUynj3gIcezDqv3xU2fkaxFVv4zHORO+dmWwunubd+mNMLocGsgc8/6ZYU0ABUn98pTeWgX/aVbwrmpT7GqwUSPivSCVMAyg8UcGaUj7blIeG0ufWlP5F8aoo7fGvlkw4GviaV9I0WAF/yKEh+JOYsj7JXTAy7K/75JplUdZLHCxzIFfDpUmXKqv9p349PBUdXo+jutxPkX2lwly3/QQJSa4YmFzfuvCZ35uN3ckJ9TCJT7Z5kJSqtBf30WATnCYyE6CKB5Vf07s0f3RxY7i9gN+lwsJVLBC/6y9Mi1iq5iJbmAVQ3ypMJOW230cJikENmIg07shyKaf3yk1XNl+gD0BLjpw9txUcWwptm1T4Rh3IB+OynHXSnd5o+fMlAlRbEDQweETvx/6QqlrZdWOrpm9w+rD1ZGXVFianNt/bn61TNBLNbfhyvzZJ8dq8aYQghZxONSB7pVRtCWGS4vcwbHB1r3jIgWJXKrXssrw1C+pQ9pq6/Gjm+pOwvZLzAavu3bx
 aJQNA7WC
 m/JV2MPCsbPLXaz+k2ukSOWh1b54cG+tf4cSI6BGRlgkLA04QVmrb2B4Obi1RIBVMBmgL23F/XUQ3kp5uE5Cm+76dXRyizAkKtH2grp/HFy25aVgoez/M58WBjdjHjrQCT3y272k6r2eb6TnJTwrE/uPVYadEl1SsDpeZxUJO94a9edjN7rrnbjtjJIQvt2xyZWsB8Jym+U0QP6dyNNW5LQITw6hG7CvaLlNAKQJ8JEiIff53/ukP6mQBpwFnsOqrrVjeARmMWZoUI1zrc0/gxoRzMtmm1SP9ngNVi77wGTdInTQIFLBgorJS7bYDXQbBK0dk4C6zKJVF8lWH/D124M5p8xPM/ia3+kdT951HXKfKbGhYY6aDMuHqo1aMPQDqfiwpaJcr5m3L5cE0LKZQteJw+RB2wNiWUTeQ9ygHGRwEcoF9uBMrm2Vc+Fxj9bY844qRM0PJoT7YnHu+sQaozQpfo1W7jaKOUoQcF5XASoQM+5qdFGW1g7BG5PA5cwBcIkKj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shawn,

On Wed, Dec 02, 2026 at 01:16:00PM +0000, Shawn Shao wrote:
> Hello,
>
> userfaultfd range operations locate destination VMAs through ctx->mm, but
> they do not consistently verify that the VMA is registered through the
> context issuing the operation. A fill or protection operation can therefore
> cross the VMA's context boundary and can route a fault wakeup through a
> different context.

What is the actual problem? Operations on a range registered with another
userfaultfd of the same mm were allowed from the beginning, the check that
the range is registered was there to catch userspace errors (see the
comment c1a4de99fada added to __mcopy_atomic()).

The only real issue with that I'm aware of is a race between close() of a
userfaultfd and UFFDIO_COPY on another userfaultfd, and it's fixed by
write-locking the VMA before clearing the uffd state:

https://lore.kernel.org/all/20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org

If you see something else that breaks, please describe in the changelog
what happens, how it can be triggered and what is the effect.

And making such operations fail with -ENOENT is a user visible change,
the changelog should say so and explain why it's safe.

> Require an exact context match in the shared fill validation and in the
> write-protect and read-write-protect range walks. Keep the same validation
> on the hugetlb fill retry path.
>
> HEAD commit:    693c2e04e3f1d4c59af236e1211b7b8cb165a790
> git tree:       c2ddff65ad678839e4004d5e4f7f5d28aadd0e80
> source version: Linux 7.4.0-rc5
> architecture:   x86-64
> compiler:       gcc 11.4.0, GNU ld 2.38
>
> The issue reproduces on Linux 7.4.0-rc4 at commit
> 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046, with git tree
> 194227446ae61b4971eea1b7bed06856fe3cc477. The affected code is present in
> the HEAD revision above. The patch was built and tested on that revision.
>
> A source reproducer and positive/control results are available for private
> review.

None of this belongs in a changelog. If the reproducer triggers a bug,
describe what it does and what it shows.

> Fixes: 86039bd3b4e6 ("userfaultfd: add new syscall to provide memory externalization")
> Fixes: ffd05793963a ("userfaultfd: wp: support write protection for userfault vma range")
> Fixes: 6eab8f2cc646 ("userfaultfd: add UFFDIO_REGISTER_MODE_RWP and UFFDIO_RWPROTECT plumbing")

I doubt these are accurate.

-- 
Sincerely yours,
Mike.

