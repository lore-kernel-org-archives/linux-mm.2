Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE6E4606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfbzwTx/
Received: by kanga.kvack.org (Postfix)
	id B5A656B05B4; Sat, 28 Nov 2026 17:40:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE4456B05B7; Sat, 28 Nov 2026 17:40:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AB856B05B8; Sat, 28 Nov 2026 17:40:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 748DC6B05B4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:40:56 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CB6181A0718
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:40:55 +0000 (UTC)
X-FDA: 85485999270.13.27D03A4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4E08D80005
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:40:54 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ZfbzwTx/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of tglx@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tglx@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795905654;
	b=ibb3GMjJfSRRMGlVbyxVPl3C24NLrN8zGVD9eehMy2aaiFrmbbk71zriLkDehk65FLRISq
	eNrguhB6VfKxcMO6LOVOxckoBE0SLWMOyamiKdLR3ftvkOf+YQ6iwWQtMzgGqt6+ZQ/ypG
	R/OR706Lx8szmD5EnAJn7jDTBmqAdzY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795905654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t9xP0Mi9XvTSIs1ss562fs7B3bBkh4ZrZKjl/c5hhz0=;
	b=xEqOeXl/SNfktuAq2skNzXH28TvQ26ENK1Nv8+fzHRMK+2qh5fSlVrTMtrpezLx1L9JR3G
	gxZifSEphWg0oCGNdeNkrEYDifAwzMNIrsk3ZwbnccuBlZsS3XWxbrXvqw0UAmWBUKg2Pf
	gRq3sm8iPCCSSmptao0SSCGItC8GUwE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ZfbzwTx/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of tglx@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tglx@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 689F544206;
	Sat, 28 Nov 2026 22:40:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC8B1F000C1;
	Sat, 28 Nov 2026 22:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905653;
	bh=t9xP0Mi9XvTSIs1ss562fs7B3bBkh4ZrZKjl/c5hhz0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ZfbzwTx/klLQRdqZk/fWUbzXwlokhiT/ChaZQygaoUY1abZ5BYVXZajoVM4dck64x
	 5OQjVw/rOd0xHxW7NiDFgsBUEjtu4sre6GwczyDviVUbCy0jXibaBkH2iGNtppqgMO
	 y4H2fdGnpBbTAf0EsEi3Vh0l5T6pVwBbCGLDZLjEOkYBgN+lfpdSa9IAaJV99jXIcj
	 6R63OLKgnlR9FO8WbqN6/x2BQ5u66FJJejlRh3SJDUaBBpvQu46f/EVD1YagPnMenD
	 Sd/1jKiaA/sYCaCdJc4K/RByJctVtsDihiYaHAi734vjFCvj5kssVBLjDSRJ+6N+B1
	 69OHbOYKlaUDw==
From: Thomas Gleixner <tglx@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, peterz@infradead.org,
 linux-kernel@vger.kernel.org, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org,
 shuah@kernel.org, kees@kernel.org, viro@zeniv.linux.org.uk,
 brauner@kernel.org, jack@suse.cz, oleg@redhat.com, bestswngs@gmail.com,
 xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, Dominik
 Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and
 affinity
In-Reply-To: <20261128192202.93895-1-kmehltretter@gmail.com>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <87bj79s11m.ffs@fw13> <20261128192202.93895-1-kmehltretter@gmail.com>
Date: Sat, 28 Nov 2026 23:40:49 +0100
Message-ID: <875wxgshou.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: 4zqma13c48ajsikcf76c9bh5ensninh6
X-Rspamd-Queue-Id: 4E08D80005
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795905654-108248
X-HE-Meta: U2FsdGVkX18P+OYDy727KvFpdxHTJRM8QtLy8fJ3Ve18MXGI1qfo5xgxcukb6BR/CULI9+eYWvVSeXsAfo+7d2dU+UfIEYNInwbOQM6uNSRayArCnUQtu9lZJo5sKt9w39QUYh732/z5wDjKhYDOG6Mgp/ewSAzEmiIXjE8sKHmYayYKGWpP5WXZ3UrdsBW3WDFFHvvAnOgedpXcFnfW6ie3bwffg004kgbBro0Zx+nIeoD4J/AqRiwq+6VG/hTmfeL2ub4s1zBUPq2hfLKGWUEU1UXNuJYEEZerAHfwpyaiqeHTlrrAttaRFsqbasIhPT0i5HlpE3nWqIgRGKtLA2ZnHLhu/lTcpZoWYsWrLPXvr+6vw2Xs0vpbTPxk4POBXX5Qhmkf39mu1oAVl2OSpOyDqSuHMqO+cr/t332akMyJHSrdNoBUpHZyVVJ1630SVsj8IUHLU8ETHgtCX2pmMr/1y9BB5d9u4B4bttz6zRRWzqm8PnUN5UNN251qBfxAwfCizPR1OWz2Bv7qtPxGJ1MWsCP4M2GodZ3onp9+pE2YKMrvLcrBGE6mlP6IUovJsoAeJu7ssgkK/1z+uL1CUWgTOc+vcLLooGCX1n3lEif8aSsDblklI01u6XT+q5wjkngVgqcsfcshHr2lm0EfWjSlyPz+lZeiGVCYgrBG3CjR0VMBT4RXSIv1lbrsEXvIO89a6wIkOCykjILCqS5gwaB73YGQwlvv8zngL1wYD5LWKk5y1yxd4/346fMxqxY1szPVevUHsy6FlDkqPXRfhdU7SwmPmd+cU9holBWVCgIniMRQVmdPBWJgaOpreLI6XBTlZ0fzzXVKMlNUs4UIdVqM6RiycDCKRoIzD/0IqcgWjhA2f7rOHCjvejrznaF1BZsCnUqXHkhpYRFtIlRujrsMYW36ZU02zU8qiVsqiHHEGqqfGsYw8Uuocv3DE1/injUHAUQadu48/86FgHb
 OwXDnlEm
 VEwtchKSnGPOitKEgh8fy6ZHAdEXsp+JiSFNLsZl89zCSmEURYDX9zAB9GmEUWrT3b0qfIq1j4ezFyFb9T1grqvEfAxF7F81GO3yoyspDKbbBGWBbS008fcknAT4KhbGP5Hrox1I8bWrGEYBw9BHXuQXihuL1E+9ppGMT4vMw2nM5lb4hlROwDYFMA3zW1JO5DbL3JZWzgG0kyX9CtU+VtrSy8zC5rpiYwS3aT6A8/rcEd0LxXAr1J9NDVBzxJI50cWyBQFBQ3oE9eolmCKwIgFeLYhAwYrDwTWAEExzmby1um/ofPYqdi7jkQVvyVQ3JzfsOdobAyCrBIqh9wOh/YPtljFFpKmfx7rSZ0gNaGMHw03EYjXWc51nyDqajwPgabhiHzjBqyYed4rXlO0fNmQdemDupCdRY70Ra+dSr+bJ5DitnGPa7wx2Y/y1ZvpKqvYLj5nQ7gqgqCGpK1BJyXAvQIW06onK0FdfN7hDmaK3T26zhQ5XPau77vA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28 2026 at 20:22, Karl Mehltretter wrote:
> On Sat, 28 Nov 2026 11:28:05 +0100, Thomas Gleixner wrote:
>> +	/*
>> +	 * Reactivating MM CID is only required for the success case. The
>> +	 * exec()'ing task deactivates MM CID after bprm->point_of_no_return has
>> +	 * been set true, so any failure after that point will prevent the task
>> +	 * from going back to user space.
>> +	 */
>>  	sched_mm_cid_after_execve(current);
>
> That doesn't hold under ptrace.
>
> bprm_execve() uses force_fatal_sig(SIGSEGV), so a tracer can suppress the
> SIGSEGV with PTRACE_CONT(pid, 0) and let the task return to user space with
> mm_cid.active == 0 and mm_cid == MM_CID_UNSET.
>
> I reproduced this on tip/sched/core (arm64 KVM, RT and !RT). A traced
> child unregisters its rseq area and calls execve() on a static ELF with
> an invalid e_entry, which fails in load_elf_binary() after
> begin_new_exec() has already run. 
>
> The tracer catches SIGSEGV, sets PC to the mapped _start, and continues with
> signal 0. The child then registers a new rseq area and reads mm_cid:

TBH, I hate ptrace and the completely made up use cases which come with it.

I'll think about that tomorrow with brain awake, but I really want to
avoid all these corner case conditionals and the re-initialization. This
code has already grown too many warts again...

Thanks,

        tglx




