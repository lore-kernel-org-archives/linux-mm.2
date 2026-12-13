Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75B66606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 21:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=S3tvS72C
Received: by kanga.kvack.org (Postfix)
	id 0F17B6B00EF; Sun, 13 Dec 2026 16:23:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A25D6B05B1; Sun, 13 Dec 2026 16:23:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFAF46B05B2; Sun, 13 Dec 2026 16:23:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C6CEB6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 16:23:53 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3A954C01A7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:23:53 +0000 (UTC)
X-FDA: 85540237146.11.D13390A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 533D3100012
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:23:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=S3tvS72C;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797197031;
	b=YiwecVf/EWLIAm84zTaM0/F0i8eLS8HIBVp3YTfXkty4l/JUZYUNNVW00zb9a40TBUeqvl
	rshWD2sBUpg0IYFA1HVDkPQIIXb3Tip6AKMvAUQEA+qr9T0yU7Q7F3xEcu8jNt6aEVxfLR
	p9eoqvlOEQEfdEIxGfSYYtmrJTagwwA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797197031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g/3zPUxKgiO4SNpuSb8KL169mNkcup9n+lI3iI96Ebo=;
	b=nzI6+wQ5yWD34IsJX8Y91pGBjA2+o/39G/nXY9oB4WT2o33F1KSOgFgn2/VfIvviOqpWnh
	kyZBgaC6QhXI4ouWddHJZIo1ASnOQQD9wjJrlcB9NM/kVaUP+UXSF1PLYjGXdpGUseYalP
	D9e5Mp9AD1Zt/oSaemNe40QVGCfBwcM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=S3tvS72C;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8ACD061155;
	Sun, 13 Dec 2026 21:23:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DDDB1F00936;
	Sun, 13 Dec 2026 21:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797197030;
	bh=g/3zPUxKgiO4SNpuSb8KL169mNkcup9n+lI3iI96Ebo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=S3tvS72CDTt53qssnmIwQUxZv+v6UIJYTMvqcDFGHRV8/V4/B9N3jCQbx92EZa7uv
	 BHN50bQrxpGtjDJNAxecPTNn2Q9qjMctBtNqgAb7zYJ5aiATSzZ9A0QygcGDKXyG9g
	 VTMX93cWQR+jyEKnTz8lZ7ZfPfe08x0WmekWmYq4=
Date: Sun, 13 Dec 2026 13:23:49 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: Re: [mm:for-test 6/7] mm/userfaultfd.c:648:29: warning: variable
 'dst_ptep' is uninitialized when used here
Message-Id: <20261213132349.ab95faeeeaa9dd5100caecab@linux-foundation.org>
In-Reply-To: <20261213214650.Rkq3PdLG-lkp@intel.com>
References: <20261213214650.Rkq3PdLG-lkp@intel.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 533D3100012
X-Rspam-User:
X-Stat-Signature: d5dqk8km3z6nuf3t5eqiawcbpw41y3pb
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797197031-492202
X-HE-Meta: U2FsdGVkX1+y03KnL6QpRlZKEqZ7OlvNoqrAwGSTfWJxyP/zjJeyG/Ki3km5/MpXtQf7WUOJmlc80OnxSzJdYnMIIXAW0bM3FnTyWUz3i0G51m1mnrOJs22JPKzvlSjqAL55l3r28jj/1wdL9+2tSlGJ1Tuwqt5O3YBX3+vrHmkALow7lZ3esYkHV5yg/6xkBskmS8ld0cEmzBiJHk+aQgsNhbwSUkkTqCtf4DOd7QqTaVX7qVAxZU3a75FrOE5YBz6MvhEH3QHA5SyE/9k1bcwGF4ox3jq4ow7ppEn1q0v0s5ZDeLxkMHdsd6mjUXYtpaKDJ5ZkSpNIicVWugHlXA2eJTEKbeLz2xcnzIvvH959XZGT0oHUK7w+vv1SxjC4py+rRXxyb8+AUG1K7d76GZCoFonIbEES49zKKsoUVnmmxgRkmz852/Fi6LOb17cEtXGMDVYBAL4+LIdFSL7hr6eVOZVkzA8e8eggjMMXA1oxIzglDP8X3hZPLXpXA6YAdetIdA2EmGaHOsMRii7bBCF1dmtF6rBVMR/rqtsjFnvGIj46/osdovUyvT8ctz7JccCWZtb6awRocsvwDPX6ZbuA7uqolb6gxXd03K7zAuBe4UJZjtfvbBTh/4y3Oj9seG95TVazcaQnauUp4WB59xuLFTD+zTTy5Loo/5q47a3sfR27mILRpv42F18V3exoYIjSc7kaFuLIBp/aT29ubwVmyANdo9L3bA+vjPdlM9vq2xHlYdXNmxApiX/IpntGfhmhKeqF70wBAk7hsovtqRpEeMuPPq15EN+PwjFDlEftgNmEA7pA64OvUmxGcB0lZ0vh539QodIue1tx/cLscg0J43g7fW8IrfSIJf7Rban02TB8sGv0i9V7ZqmpP0R4zhIc++vK0mZfvq0RduXbjKDYFrWXap531XZg4eGjSOHHBIyIqlWV+0ss91LM0//oLx1czry2DcdNR15YfK2
 MdvIM2PJ
 I4uD/bxKuzOY5Huxyx6o/YPgoA/hTagWRwRwnEnKSbi+iN3PiACr4eeVLmbh//No4F+iw8OrySawG0h1Bsa41PT0jb3mmPqnUXVlupus4ic4I8FdvI6GdzWSqiD92panE8esfcNZPplehWDzlc0jLaB9kPR3t+9+EWMfkpb/WNKEeMNKgDEF0iTdASM5BUI7ttRCSkLZU7nNNQ68HNvMZZx6fVXZnnWeT0AmPLM4PAPd/LP1PXSBxNI2Q4o4qsBLPu2IksxGQOLkYtb8KpQwHPKt9GIjcI2ibNO5AB5Gkzp82vCCZ7WJl+BuLX8kpdoYKXHKIGESJim0AKmWw5DKpn5kF/3TiafVSny4rVF68q60WPL5pSp7e+gaG/Owmh3NOIhBHDbLYdvC81PMStGsroAiArMKJikNP3kj0uHW4lllOP9nvaS7xFmWz5OWy0pXVIVIqZL8jNMgkMvHHDqDoph0VLiSnTeLR3kwnJQSV+UqMj5rcat1xhazF/j8i+FYoF+z32LJvOZ76lL50uk1wi9npLlz5xUeBwX55ihFW8Tqt7EFMM1VyNm58E+g9sc9LecOizLozd8Ok2xCZCbKPI5FYnyKCh2LyUXDv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 21:50:29 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git for-test
> head:   68784161be9b7c5c6e1be441163f41ef137c9477
> commit: 5c0e1e8a9b6bdb94774c81baffc50e64a4ebc1f2 [6/7] Merge https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new into for-test
> config: powerpc-randconfig-2200-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213214650.Rkq3PdLG-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213214650.Rkq3PdLG-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213214650.Rkq3PdLG-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
> >> mm/userfaultfd.c:648:29: warning: variable 'dst_ptep' is uninitialized when used here [-Wuninitialized]
>      648 |                 if (pte_is_uffd_wp_marker(dst_ptep))
>          |                                           ^~~~~~~~
>    mm/userfaultfd.c:627:36: note: initialize the variable 'dst_ptep' to silence this warning
>      627 |         pte_t _dst_pte, *dst_pte, dst_ptep;
>          |                                           ^
>          |                                            = 0
>    1 warning generated.

hm, for-test seemed to pick up an intermediate version of that patch.

is OK, I'll disable that series while waiting for reviewers to chew on it.

