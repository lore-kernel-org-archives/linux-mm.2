Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9AC3606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKQ5iQRo
Received: by kanga.kvack.org (Postfix)
	id C51B66B05B3; Mon,  7 Dec 2026 17:42:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB4926B05B4; Mon,  7 Dec 2026 17:42:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA4036B05B5; Mon,  7 Dec 2026 17:42:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 79EFE6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:42:46 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 047FE809F8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:42:45 +0000 (UTC)
X-FDA: 85518663132.26.C409B56
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 3BD6AC0018
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:42:43 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LKQ5iQRo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796683363;
	b=U4DjXUay9Byq71FRFl2d/5gSJExvdYZDtgr/dGLqFuvRbPyclOXdr89kjRHc/xkQOkN4TO
	rVj1W1rLntk1VNtjAPbhTj9u/az/+7P4nZh5jNPqQUEyFE2CinQ6suh84GWSjI0/NMQcHx
	KaGcyur0V2LP29v7KgWyDehLAUsMAh4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796683363;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eU2WqKgeY7q16tPPpu08mehYHTesb9iuCk6Yb6zyFx4=;
	b=mhcAYBb5JHO5CDKhKcaM3lEQvAl0FPWn8DlnkKNzLZ0agHy+FEoLO2Pob/0erH4uzMmqq6
	04z25v7NkO+2FzuklSq48YeMaANZcmjygGHo2/giy99lVzU51AA+s+r7ReZg0i0g21W7Fh
	4yMmFBh3ByzwGQ3MoYWjdJR/f829E4I=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LKQ5iQRo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 697F040434;
	Mon,  7 Dec 2026 22:42:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFD3C1F00936;
	Mon,  7 Dec 2026 22:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683362;
	bh=eU2WqKgeY7q16tPPpu08mehYHTesb9iuCk6Yb6zyFx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKQ5iQRovwzedkzSEvf+44H8ULfl52X9hLejopd8QXxcF0Y1lOvflj2EUkMKePBhm
	 bd5iptP4EaQkRueBiPgFko3qMzRRivP78Gn8JAaUPSD4Cbg14KRKlyTyfqgbLDa/xb
	 Ipv0Om7aY6803zGXw1moFbz1eHXT+ceGkc8UQaqx6IzAlzdzfvrh5C0+XP8Y8sO+5d
	 PAq/YAOm5WKLbhK+XnivZq6DfFvFb1WB1gILQFXBibSZ0OUatEF88bpk8YzmTJDHgj
	 hPMQfmAdwIIMZJuMWY4wpLzaMDQ8GbSp4SAX6ilEULdhb/qxMNMtY/ft6dgKTMkCZi
	 TSvj3sr8QwiZw==
Message-ID: <sashiko-outbox-255322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 08/21] selftests/exec: test exec with a task
 sleeping in a page fault
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-8-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-8-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:42:41 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: si1qy41wg9g4tw5dh531uzq7ju3csnzs
X-Rspamd-Queue-Id: 3BD6AC0018
X-HE-Tag: 1796683363-444986
X-HE-Meta: U2FsdGVkX18jtCYQgzdpEoManbGlJicW3znH0BNd84gdvTSIu6I0LJDq2yiJGlQ2Pp4UYyFikxcQ/VuJirFRvhgwFhJLbQiLt5phj3qn8N//7YW1+WaKpr7/DRgU7cn8zGLYIi71Ie5LmtwWtEE1AmD09f+Vm/rJ7HyMNigLzyzv0vDetzH8/yh3JvNxMTF3+JNF/CfTG7jpTOUyws1hVti7zuVfkF2PAQ/7DpAOS9uihoRQ4uuxmvXfNv475TENMJ8xf7Gk00KKXQJMTg0WOPRxuZzmkPjhN3aF4WjS0yWlRxa+gJdHZB2kfgIt651tT43ijuT9pLE131Cnz/vvpR5ywlD8mF4b9CFlQ7i/lgoq2Va23z2i7pxGPie+T7jNS4DVsegGu99rFPMboMME+ZpDWNhGCU++vZf7Bw2YeIfGAHo4ItJBTLCUiDK9nThPZtpiF+WdIpfWxYE0F3AuJAyrhx1p0581zPKF5QYnJEbywDxiIz4a6+fX4ldEE2SpFBHWaeFOzWK2o624Q42UxDK1A6camfLnlDwgRRVZlLR2pAsfvBSSuM8TIPg92isKWNRq+AtfrZqNFGFf552haDskG8dZHSD2Sw2guWVipy50mExtHkcI3S4W887MqIMPzdjZLyi0Ere5fQrqT+vzXJ09WxdKyeFdby/+deoPkTbiW19CgkqgYhBihZb1NYe9vnzF0oKR4nhdfmno2/lUtiizj5cVkqMRbUu541SjPbbiOTV3wJfxva0tlq9gNWorkzNe/8SlnRHx/DddaoK9wl2xSQIDzl2CY+nIsRdIwPsVGuWU9q1tHaP67XNTu6wvNJ4DwdT2cSUixi7ebc0PGwKz0P6cS1y1J3Q7wJCnyfRUrgEJNhxEiPdOagCgjCic0YJ7WRgXAjTFODfP5UmXAjIy7vJ6mGJbUZeeMUt9Bb103/ioisGkYJwbuTye0U+pakDBOAqZwan8A5OubGV
 bwooGOdd
 WpqY3tBG+QZDae/secYeEH+PTnjl1x2KL9b/LCWEQHOTK7aD66s4YVBSOHVaQwVijhRD8A8rUkR/JQsFQcs+ZMEatClwcIOiGhjNyae2LdNXfoHjUXNK+cCjmvfwXBy6u15WnWvATLwk9364LzF+eVKjfsyCP7wVGiy2YB8y3wiOEnvnvsVqI/8mnDbAiRvHZA2EmjySRO7sfjefKPiX1dTJhHPEOwX8r3TgvavzAjE5hwWBsXJvJFg0GG3E7l5qdyPyI+umX47DqK4bDNw5LW6Gq/0k+f5AV93IDe78QLyzvA6CDFotdq4L+71jOveadgWTtc2dlGX6AsBa3TVruXq62xa35Iq6Y11NQj2wCSop5IFDJYNfeCGsfmLDRiU8CL7NkEnYMAu0Wc/lJ0Ko1I2gmUnWDr2Ey+t5Xm5rHqtlq02ABAYHuki5n5O00zbRgEIQcFN+7lPb3JFVCShML586OF605XhKg2PgpCyWraXqcQl1PMcwqoD44rjBLvxYip7tuhQkNDEfygdzlv5fQrDkXBqk+pke7NQQyIpvUzxX4X4NOo4c2Chqld1OfGXULR20qcsc2fCrM1iC+dmUGiDGfgagKT+BLHaQlrrP+G7yTzTp5Y2g05+faQBnSMVTsPoAaVIlH9QqiHQYFxD20zPPt/RGBlYLwRKiuANxtufs3NTv4536aCztcyyClqo/26hwzDsffoZAA447ufPgPoUzJkLP3fbIDC8Xw1dyIkqQHF6aRPq6Iv9YCHqBlvL1sCTuMxr8znAtD2ArbcYu40DHAfOms/DZpaHJ2NaHgXeyW0CU2SeJ9+8wmrLPLN/lp+YO4H+5tmhvBOb0TNbD5x+MC7xy9Wd8QuxW5HoksDMlMjlARBVduSli0sQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/exec: TOCTOU race in caller_wait_sleeping() turns
  kcmp() errors into SKIP
--

commit bed72ad4bb2d27408fa680ad1d0bf456cb8ce0cb
Author: Christian Brauner <brauner@kernel.org>

selftests/exec: test exec with a task sleeping in a page fault

This commit adds the update-lock-fault selftest to verify that a task
sleeping in a userfaultfd page fault during /proc/<pid>/ns/mnt readlink(),
kcmp(KCMP_EPOLL_TFD), or perf event read()/ioctl() does not block an
exec() of the target task.

> diff --git a/tools/testing/selftests/exec/update-lock-fault.c b/tools/tes=
ting/selftests/exec/update-lock-fault.c
> new file mode 100644
> index 0000000000000..d57a6703f56c5
> --- /dev/null
> +++ b/tools/testing/selftests/exec/update-lock-fault.c
> @@ -0,0 +1,547 @@

[ ... ]

> +static int caller_wait_sleeping(struct __test_metadata *_metadata,
> +				struct caller *caller, long nr)
> +{
> +	struct pollfd pfd =3D { .fd =3D caller->pipe[0], .events =3D POLLIN };
> +	int ret;
> +
> +	for (;;) {
> +		ret =3D poll(&pfd, 1, 0);
> +		ASSERT_GE(ret, 0);
> +		if (ret > 0)
> +			return 0;
> +		ret =3D thread_sleeps_in(caller->tid, nr);
> +		if (ret)
> +			return ret;
> +		sched_yield();
> +	}
> +}

[Severity: Medium]
Can caller_wait_sleeping() return -1 instead of 0 if the worker thread
finishes and exits between poll() and thread_sleeps_in()?

main thread                        comparer thread
caller_wait_sleeping()
  poll(&pfd, 1, 0) -> 0
                                   caller_thread()
                                     do_kcmp_epoll_mutex() -> error
                                     write(pipe[1], ...)
                                     exit and auto-reap
  thread_sleeps_in() -> -1  <-- ENOENT or -ESRCH on exited tid
  return -1

When a non-leader thread exits, it is auto-reaped without waiting for
pthread_join(), so /proc/self/task/<tid>/syscall disappears (ENOENT) or
returns -ESRCH on an already-open fd.  Because thread_sleeps_in() maps
both to -1, caller_wait_sleeping() returns -1 instead of 0.

In TEST(kcmp_epoll_mutex), the sleeping < 0 branch runs before
not_supported(&comparer) and ASSERT_EQ(comparer.err, 0), so a real kcmp()
failure can be silently turned into a SKIP() claiming /proc/<pid>/syscall
cannot be read.

Re-polling pfd when thread_sleeps_in() returns -1 and returning 0 if the
pipe is now readable would separate an exited worker from an unreadable
/proc file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D8

