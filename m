Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4299B606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hf9x2C/b
Received: by kanga.kvack.org (Postfix)
	id 08F466B0639; Fri, 18 Dec 2026 14:39:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 068126B063B; Fri, 18 Dec 2026 14:39:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE64F6B063C; Fri, 18 Dec 2026 14:39:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CEDE46B0639
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:39:38 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 527A1A093E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:39:38 +0000 (UTC)
X-FDA: 85558118436.15.BFC35E8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id A0AFE140010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:39:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hf9x2C/b";
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622776;
	b=lIkSzfs6MzaqL8PQ2hMN2/fRa/tCqgvp0s0lRR4ygv7ul3DAXlbpchw93x88xIP1c/th+V
	xMU8C1Pr9fRWGnHqLc64ayTXmuXiBGvi+mXhIcPg+8t18HVAB5lhvjB7ykse/0eJyaE24f
	W4XbBx7DvTqzXPDkDvbi4iI0Dj1zRqc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622776;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gLg11xHBWc3Nal1JeTtmWHC7m32Wai+5U9rs0fNJUzY=;
	b=oypPD0A7eyAQKGoknxzLEtCkkHE5J9CCU3PbqcGXfnEG3RTvMw+Q2bgSQwJYvfqvZfaksG
	E3azu9GQtrIvzV9i0XaER7l3UWXCSUWudAhm7P7X7hmjIzao1zpJedhXKIe8UjXT9pzjlM
	tk27cNhnJpte4tMnywTFfVxrg8/MP9A=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hf9x2C/b";
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D31160A78;
	Fri, 18 Dec 2026 19:39:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1800C1F000D9;
	Fri, 18 Dec 2026 19:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622775;
	bh=gLg11xHBWc3Nal1JeTtmWHC7m32Wai+5U9rs0fNJUzY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hf9x2C/b0wFQiSJvxSIPPW1gsuYMBne1sinFcaMe+CmavOTk2gt7S+n2oerehPGkZ
	 EpCdrn8gkTo0WhE9nRetne9xQyVrZAnQ1m/rKlzz7W/Lv7tjZaaGscgPscJsyzD+Hn
	 PJ2SJ8OPsKgdqrhfe74LVmC0EBANsN9wSRoFI+5NGupISWvYzIWhl3Cu7YdKFvzS2v
	 TYzc6UwgHM//UBls1UYmgQnM/ySMapnPX/lFuLbjIn5G3LHDc2BzpgAyIDCPK4vcyt
	 qkQftW5AFAKg6lSrT5aJ/YRppO6M14g583bzWq0Nq8YGTbAMl9tE/+s2/fbPX93YB3
	 eDM2nvCXApfFw==
Message-ID: <sashiko-outbox-278547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 14/83] pipe: top up the page pool when a write has
 waited for space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-14-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-14-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:39:34 +0000
X-Stat-Signature: 5zegskckxrtiz64awxgtj3ppe16f7fky
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A0AFE140010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797622776-7970
X-HE-Meta: U2FsdGVkX1+7VdWDJ8c1iXVuMd5iK0AFsjIkRhf7mVGtzKWogfvIpUlhITbZmxwJX2pflWV04kfJrlOJjyTa+k4JgR9yiq7tPrbOb3Lp5WX3spJcsj4iqneCdV8zqm/4ecYRvBtGRAoBYuCdbj+/IyDdm4CfLS31YPfxlG9s7x89k/i/zhHeblJcQEL4eAE7RfvzT5qNL06OhNMhn/zEPOpX5mV4GZGEpx9kRjO2gRseXco2OeAyo2b4179H3URPnb9Jsa87Wla42JDur3wEbLXXJvS7NTxUd0hGxkz8x2R5Nu17dXvAPN/j5WTg5/VuTodpUo1iC4FplGyY2ADQmOvz805ZMVNpGEjs+k0K2XB7OXrlY1/U81EHo12CHVQ2W6XMEV1/n28lQw5GSA9D/tljpdazJZQJuPLwSKhh5FCN46KyhvtKUBn4jTeEcuClD4/CNdDwa6gFvGskrk06lPU8mfKQhrVrkDgc8pGzpL/EIptFD/YHM1LKrfSoVZmXne2BTEodzXfEh593WAe6Dd6fac65S2FxV0CDzsggSb4lTyg5yjvbZJmJi3ndeQO3gHjp54xJEw+QVh4oe/cLX9WNtt6GDLeHqajTcMtCkmedTijxtVOCUgH6f4pO1mSKHKaugG6XTmNQvt4AR9wLJDk6KrjW613rufCWQOp8Y5AkUQNOvBr5gI089lHawrNZjl56bF6ls/y2ed5uHRAr7aJNguFkj5DOT93fcNlUP/a5tWZZTLLJAdkabwFkbD+yDPu1LrJy+GDVrrfqPAwHEVMXVcuq8+dJcYR2PsXCYS+FVedrSZKPE79vSlFz6sdC6g8DB9SteCHQ8fsbJh3RW4DycJiojTbVnA1VWfBWfiUonEIKPasFbDT7nVP1Ee+2jiUshqsQ0WVrM6EH4vCEBXKy3jpKvt4n0Anh60Zl5KCxa73Ho6dFkTBt2Uxrd+JUW3BmS41HhfurSV7+kMN
 a2QCfYve
 paMy5sPU6UAh9aEyICIi3Yl2Xm5RZYvoPkxHKhNVaFnz2oeFpzu7jNLnNK4xz53P/LvRH6n8BKWW/f8nlRyx2p7swTUdlYWawNmr9ibvLEp8E1hGzUKeRTh4AqBEmPiHsbnDBVdcMqb2Ky682x/r0qBrrXJyVFbUYlO4N0OoLiSWqZqHpAxno8XQC4FVQUYyzxyB7kWXxatNUKXJHpxuiBe/GTF1UV7E3e0ud5zfFCucq4CjK9ZEkzsbRnH1Cn5xC+lYJEkJT3oFc4kqhL746WxTRzJSfVhqiK5ZiDD9cGjRRtySjgbk4zxNQo2tj9uNiG8OV0XhcK14gXuCsFRMP9mVk7X+3e1ME9U4ToovKBHdVtoMe3CHuOIL89V8lZWI4+BJR8hBFI1PgQKPtplgmKHacZ406QDBruLmZMslqJXHfZ5k0R6PfFTbyh1AtZKrUdRXU9ugVfpdKHnHyKAiHOZnK9MHJrAZCvOIKrxvYC56hGmidT4i1LPp34CPixBPSJNOuVUkQXtb4o/kBjJJ2Dr4EZ9DRbTkYReX5kaAeVtyDSCV4uqE5EBK7ulCUunjA0rkr3lzXT3vu6BEY6EaIOsimsGaNrPHjmtfAga9XsnY0NsaUjTM4Q5dIrolQabN/CSjBOnIK8p2oli3lIOPRBrxgc6JxCaB8PGuSdFU5pEqHq/NaOdGYZeEONyiarPEFO9s1hgGxLGGUIubwnE/BS3cklNb7sb/h2V9zcwuCql1HTJakxg8rj67sSYTJp4z0IAoDZpfVkh6slZ4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: unconditional page prefill after interrupted or EPIPE
  write wait
--

commit 4f1153b433bda499962f681057653cf014f9c2af
Author: Christian Brauner <brauner@kernel.org>

pipe: top up the page pool when a write has waited for space

This commit replaces the plain mutex_lock() after waiting for pipe space
in anon_pipe_write() with anon_pipe_prefill_and_lock(), so large writes
refill the per-pipe page pool outside pipe->mutex on subsequent rounds.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 1517cc492381c..ab00d4d822c78 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -606,7 +606,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *=
from)
>  			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM=
);
>  		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
>  		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
> -		mutex_lock(&pipe->mutex);
> +		/* The read that made space has trimmed the pool. */
> +		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
>  		was_empty =3D pipe_is_empty(pipe);
>  		wake_next_writer =3D true;
>  	}

[Severity: Medium]
Should anon_pipe_write() skip anon_pipe_prefill_and_lock() when the wait
wakes due to a signal or a closed reader?

When wait_event_interruptible_exclusive() returns -ERESTARTSYS on a full
pipe, anon_pipe_prefill_and_lock() still calls alloc_page(GFP_HIGHUSER |
__GFP_ACCOUNT).  That can stall a signal-interrupted writer in direct
reclaim or memcg throttling before it aborts on signal_pending(current).

Similarly, when the last reader closes, pipe_release() wakes all blocked
writers via wake_up_interruptible_all(&pipe->wr_wait).  Each writer
allocates up to PIPE_PREALLOC_MAX pages before aborting with -EPIPE,
leaving PIPE_PREALLOC_KEEP pages pinned in the readerless pipe.

Using mutex_lock(&pipe->mutex) instead of anon_pipe_prefill_and_lock()
when wait_event_interruptible_exclusive() returns non-zero or
!READ_ONCE(pipe->readers) would avoid these allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D14

