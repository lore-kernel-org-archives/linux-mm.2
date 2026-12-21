Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E64A606A330
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 16:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XbzNw8ED
Received: by kanga.kvack.org (Postfix)
	id 66B6F6B05B0; Mon, 21 Dec 2026 11:56:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 61C856B05B1; Mon, 21 Dec 2026 11:56:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50BA26B05B2; Mon, 21 Dec 2026 11:56:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D04A66B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:33 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 447AF815DE
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:56:33 +0000 (UTC)
X-FDA: 85568593866.02.2C5FC11
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf03.hostedemail.com (Postfix) with ESMTP id B184220005
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:56:29 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=XbzNw8ED;
	spf=pass (imf03.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797872191;
	b=BazkKxZThoDn95/bo1Jly17cKmDNiLiztLFAqSx1jzay51QmGUn6Ep76RCVIl7IwCjdwij
	or5P3jhdZGS8ZcNu/MBiUyPCQNK4RCFwxwWjMCuw9NHufrMoBsprvqiwjeCMDdbbUlpXmm
	ydrqtLTLPS4Z5fx6kFUiX4xmQqNbSkY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797872191;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IdvUrqAQC6Okqnf8v/Xlh3bxT+RfkNfAuzE/0t2pnK0=;
	b=eSOuhny8M9WB2wQMUfK8KsmjA5zUMdmuG6n0ix2QfM38g2W+XX2467niBl7/3Ba0Y3LiI1
	qrUiMpKwqWSPUGTv/rL8vuUWRnRcz9w56kbwYHCWKj9vzxYFFJxqEFEHll1y+WKU7aZEJ1
	K0L2Mk1/QkxBBZxLYjyoZfyQQB7+L2o=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=XbzNw8ED;
	spf=pass (imf03.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C0CD41576;
	Mon, 21 Dec 2026 08:56:25 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C59883F86F;
	Mon, 21 Dec 2026 08:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797872188; bh=ffSLZSw+uUb6vbpayGu0o707SEAuT7YgE9tt8tB4870=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=XbzNw8EDe/KjAv+LnKQd3H+gTiUBWSyUrOHRv0LYHoNbCalcAxD324cRTQyRb2ZYH
	 7dX7MRg/54oDgMjCxaZPjj9f701ihGUYzoaqNInzKHHW4KTAT1URHwrvs035kOvIxN
	 ejywJLj0nrH2eEOlFh58xcbLmfhHnBCYYztnz3kY=
Date: Mon, 21 Dec 2026 16:56:25 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/kmemleak: serialize scan_thread lifetime without
 holding scan_mutex
Message-ID: <aylaOYJgQz74oFxq@arm.com>
References: <179782980660.186134.4965535990944003511@whu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179782980660.186134.4965535990944003511@whu.edu.cn>
X-Rspam-User:
X-Rspamd-Queue-Id: B184220005
X-Rspamd-Server: rspam03
X-Stat-Signature: 95khjqsx5eji7f84fqbmwfyw5pykuh51
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797872189-813669
X-HE-Meta: U2FsdGVkX19APC0KlPWcAphDh3lgDp/aMwHOJKRHmQh5KhGz4hWmYZ0AM0oq5mBePFz/o+TYbOAYhZeXyJmMQi+xwbZdZ1bZmAc58leLijVVV7nwpL0j/X8OaBilv/MGKOlR0hg7Cy2Evc6vjGOnXPN1mhXf5Ab39LLWZisg5mBgJgqy4xieO3bfuPXtvbOpPxE4AotiPQevQYbmWCQlbDziZUXxYE6HaiZjZmqdl8jUQ9JwG3o2yWbxLuiqHtxtgnDf4aFsfeyl3cKTd9dWIcz6RPa4quziHCO0//0kMtz0x74IGxCkT5+L06oto+7v8aaq2gw5RLfehmEZO6TSW6gy9uM/qpV5QPlK4QfHUWF2hS64bmwr79TdE3+jGdsDAV6Ioz3dvp9isMPr9CPxorbcSnk0sCUlg9dAj4d9OCW07gKj4X/CCiMxasPdXgIQ5CfSUo5OBJ3uevMODa/4aiDJrc/Tgf/39h8li8Tmcjtf8hmKGrMvIWOJQSEPr1tUiPkhNxyXexHFrinNLzJHRRopKv4C157GYuSRXpp0nZI/hr30mt3Vby6yhMaWlpbQkd08aM5TMGHkUJUIl/2GJexz3/7RXVCH7KCHvhVlOpd6nuRBMe3SdDxHlb726cFSTsKdCC28ri6GeoU3IzlOVx0x7b+Bk2uvtfCjvlRXwQSUxzoKzVN7DFR1n7z7N6rpRaTFHuzRMg+XcPr0JuxHaDOm1sQWjKVaMEc4okvo9YZaw/B7EVmr4P9Q3ZuFMSCZz+hc+5U7R6pEfK2CZ7Wt+aqTnEf6uJT53n2kkaAzLK+TW+x+ACzmkdkTWTuZw/1HUGgAr8Z7njXwvaDMRqLfEXbYOWWLBxSmQF9mct9eBy9dpzzzr4BF1Wyndto5vCCCfcN2LDXjg8eyd0xGqFiycBtvGFdfNFmqPH5eY/+L7+Qrku8g8PmhNTunJvG4BpjM53XNe0cM9r1Dirru4cg
 wxU/CwDK
 Q/8/KpQG63nu0ndReLBHitJ6RQA1UIf/AYE/ELU1FKo6zxmMEFeoKcai4xqAfJMi5cp52AzWKnu7sQ6K7gFvhYIxdZN3StF2Bqn1LutEPd6lvZzh31BcxjJREHKsiariZgFXmhrRcGWYBZk7wLXDm3LJdxjedlI1Z7MkjGxjreEc8hwf+dkuj0cUrqGpZ1ctcxbK2iAWWKR4mx0eHp92ofFxJ68/5eOAhrl7vKNTkDOIlAgKnYd9cIT+kz4XkZoGAwQIds6AgJoDgdmSbFIh0XdBrkTKjaqXu41UHsWry7arPtAlQ4R5qabyueNaQmfJyjXBFAJhSCw5aOk+HtcKfb/4eF8C94t5+oOmk06ic3dlXYtusup3q8QQfiP6JkGgLup42k/ppwYLt7QiuzsJALa9KwobefzuEfO8rdxv5NZ8hXM9/o6AWH706Yv0l09ZK6j6zEUQtgwB+lsWdeTouxhWLckGBSCYVC8nXG5VVPLPBhQ1a793VQPS+KWu4ZyRrLZ9hEW648D3dIboPvg4S9l4MaYw9nEiWDqde5MdYwp/tTqV+ycixX+dnnw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Keqin,

On Mon, Dec 21, 2026 at 01:10:06PM +0800, Keqin Zhang wrote:
> Writing "scan=off" or "scan=<secs>" to /sys/kernel/debug/kmemleak
> acquires scan_mutex in kmemleak_write() and then calls
> stop_scan_thread() -> kthread_stop(scan_thread).  Meanwhile,
> kmemleak_scan_thread() acquires scan_mutex inside its loop before
> re-checking kthread_should_stop().  If kmemleak_scan_thread() enters
> mutex_lock(&scan_mutex) while kmemleak_write() holds scan_mutex and
> waits in kthread_stop(), both tasks deadlock permanently (reproduced in
> QEMU with CONFIG_DETECT_HUNG_TASK).
> 
> Introduce a dedicated scan_thread_mutex to serialize start_scan_thread()
> and stop_scan_thread() across kmemleak_write(), kmemleak_do_cleanup(),
> and kmemleak_late_init() without holding scan_mutex during
> kthread_stop().  Check READ_ONCE(kmemleak_enabled) under
> scan_thread_mutex in start_scan_thread() so a concurrent
> kmemleak_disable() cannot race to leave an orphaned scan thread running.

Thanks for this. It's on my radar already as it has been reported by
Sashiko:

https://sashiko.dev/#/bug/linux-ebeb15e5-7e6f-4398-8d28-5a750a157d70.

On current mainline (and a few stable kernels), kthread_stop() sets
TIF_NOTIFY_SIGNAL (since a7c01fa93aeb), which interrupts
mutex_lock_interruptible(). The small fix I have is to use
mutex_lock_interruptible() in the scan thread and recheck
kthread_should_stop(). No need for an additional mutex.

I have two more fixes in this area, one of them relying on the cleanup
worker holding the scan_mutex during reclamation and the interruptible
lock above comes in handy.

I was planning to wait until -rc1 but I can post the patches earlier
(they are all fixes, though not recent regressions).

-- 
Catalin

