Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7039B606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SItcknwH
Received: by kanga.kvack.org (Postfix)
	id 42B076B05C2; Fri,  4 Dec 2026 23:02:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4024E6B05C3; Fri,  4 Dec 2026 23:02:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3408B6B05C4; Fri,  4 Dec 2026 23:02:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E8F5A6B05C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:02:24 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 45772120270
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:24 +0000 (UTC)
X-FDA: 85508582208.13.F8776C4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id B19C480010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:22 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=SItcknwH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443342;
	b=6iEhQGnjRfZclQqyW24MTxwb/b5q5Omn4QHby1EOvLVZxSsAywHGQM3Mt6c7YMa6Gv1Zjb
	Ra00tszOTOO3GMVGse9H+awgF+2RkMm0pCPxwpzKGP0kOtBLOTEjC8Z6KwJ0jus0x9B4B3
	16h6//2iKO3zShZmk158eC5WupRieJk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443342;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ce2YWfnNrqm/Fb+i31YRQalsDq9zawwc4ATLBW8zv5U=;
	b=fsa0ZAwGGl/QOg32x974SEDeRjrgNrgEQr7m+elg7o40ujXw35M4BQ/rn/H9wHrd7P9sPp
	7o/OozYFBeyDn8BkVi4vQTNBwHTt91j4PzLgu1Fbydgj9zXGm1i2Tq99Y984cPkeGW6jfH
	0TPLghOnFjzrf1t35w0aR1zpAQggE+k=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=SItcknwH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECA36440BB;
	Sat,  5 Dec 2026 04:02:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 528F41F00A14;
	Sat,  5 Dec 2026 04:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443341;
	bh=Ce2YWfnNrqm/Fb+i31YRQalsDq9zawwc4ATLBW8zv5U=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=SItcknwHikqakHKEu5fUqSTV0fOu4Y59+FreTr2fQLg8+7ytwA/3MT6XoOfeAcYRz
	 WyIKhSyDX8b7uRYV3P7J4kWf2Cu+V45mPtesHetVIZtqtNRg1573VePiBKRkg0S2PT
	 vKfuIL+sphTFVRAvoyujzy0Xwo9B8qyVoraqfcD/9AkK73BH64AVgXPeqcRbBt+l+y
	 c3BQEXvi3y4tiPezDWJ6trKGELW0yhkftd4lLfG3chpEteALS2ZYjKF2xYkmf0OnuQ
	 iU8rvM/WOwL298E5JoXPXdqJjCQambZErWgqrMIf0X3KoUKRQR3L1P/HAt71NEa05X
	 r44IdRQqX5iVQ==
Content-Type: multipart/mixed; boundary="===============2721074207364235698=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <9cfea1e9e9863ed370abcbaef8b4e28c3daf810eebf6dc4c8c54a09a99c27853@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-18-jarkko@kernel.org>
References: <20261205032633.1702772-18-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 17/28] signal: Support run fds in pidfd_send_signal()
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org, a.com@kvack.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev,
	mason@kernel.org, ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:02:15 +0000 (UTC)
X-Stat-Signature: d57ax7qa7kd6zthnckua1qc76nahi54d
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B19C480010
X-HE-Tag: 1796443342-981853
X-HE-Meta: U2FsdGVkX1/WF73UYfi9t9aHQqxkqxNqerNDvKL8oq7uAY+OknCL2V3KNlDkLo5uJUV4WwaiTuxG8zESavU5JXRHBOi5zCiTQSoSLoQ0I321oEXMlGkAXodxjjphvUqs15tryDfD5K3lYtG4ND2umaYxiVsQDWX0oYdE734OKnMyabe+3VT4QMc2+WtJslIkxrvi+uGfWx14VgxWgBnhiZuxe5NyHj3p/IzyEZ0aIb+FDrIQS8sU5D27HUOWuEifqfJ/ylt5eQpPPS0h/qjvd9e3LukeRMgW2CYYehu0dK7OMXhIoADN8vJUjbS8Cbdo8NA+FVSoONXLJbWsOqOgi4Xs5PfjNbEi+djSl3Axb5vCq57T5W4I5SDig+GDLPSJPHyt1Uloccew53aO3Rzhhy7HsEv5VSyvLolGjBlYF9Un0tuuoVjfVzH7TwQWF4Lu+y1fChngXfNDexSdDRJoxRpChS4O71/hEcbIPS8MDfhi03cqHMoUhX4qMaQP+EFrzxIrimNqDJL29yD7//bEbHuVih8dpLeyxqUTzFft2+aZQUJsWc3OYsqApjNY0JNqI3CEfOnlB0KhcbICjlemjazGBCm6k0QBBdH4c+cseocIk4ek9rZcgaH6aaBmF9LouU8e5sMdt4Kc2NKf6PhUhQzpiuCdg2JL3MtIx88LkCmnPbIKi5SIvqVp9dxpRfSGHNyh2MAYUzKEvIdpgrBARcVJ8AktpilvA2G6uh6zWaISK1GeBoihiVta/5FxqrqKmcM3aoSVhOgIVDzWLj+NjjXReoYW2IMhkMKrBDGXXh8Duux7bcl90YRTdqher4d7mh+2+G0tuZ6VYX7oJ36lM8Vdxem2IRwQM2mnE+6hawBm4n4gHZRPvXCM1H4PPoExbcDLja1L45BiTVaGSeWBBk3/84BnxLU8grQjKBllmxFnWn6YpZzKauuoOx6+mPmxgdbcliaL+7+uCkxyAvf
 5thaFhqd
 omymO2LImK6lgdDFBMdh8RFxaj4dljdTJ/h0a74fcXpEx+AhvO8ZToFcIXPIoO0Grd/6ATVqBfUsVSfBlsLSNsiqiY97YHd1+mNAC4DS6ITaEwpJlU6ZxlG12XpKo8DLm9fYRw751W5iCHbSWOXaM3rZcXqCRnLZ17gOWobE8Bzi0thVy6iK1FOceacHRXsthgz+UCk9XLFVZOmpYx/5Rbi8+3N1NwyyInVT/Cgps68CkEi+0aLrsNjtq+zGADUn3SgOQgzVZ6lwTTvLVXj5aG5iEMfeABMFpa2rnMKxSbP7h/Uk4YphavX1EY/1GA24oQD289Pt7g3HxEet/fQn3udrAhcb3+G6SRAGN2Gy+gHBBwwwJracC0WD53Q5LyUh7ZGCQJZZkTQ6y56721ay7kOTsSCb+x2OKg5qLsMqq7FYHe5O7MgviDL4BHFig99WgyiGQmrMdeQhyz4OF5IpUZViHGfsFBNtc5ItlX4Ri+f3inkPRY3ieU+qCCXG2B+freIPDYTW414VTNu5umahIacHXU5Hue2cAKXzeqg1G5k+7vNxGp2klNJo9N1HAVdkAnncK2/hBHfZBEi8lB8MQ3q4EVIP8niW7YUOrC2hxDASEaEN1lZoqHdZXeW5s3LhnzbSe2+Z8EryESypj9G+rBmfzoRUM08N+FT76vZjRvTWX0W/tOiJqlzwDq6IcFOYqVFGG3Qi/t5esD4T/dwflatElWr8h2h/zXmE+GQx6o1v4XuWK+ZFIWcKB8S6imB91UHJa+xBKiu7DLhHp4/+N2tqvVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2721074207364235698==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> signal: Support run fds in pidfd_send_signal()

TL;DR: Nits only in runfd_send_signal(): the sig < 0 check is redundant with
valid_signal(), and the any_other flag duplicates other_err.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c

[ ... ]

> +int runfd_send_signal(struct file *file, int sig,
> +		      struct siginfo __user *info, unsigned int flags)
> +{
> +	struct run *run = file->private_data;
> +	struct pid_namespace *pid_ns = run->ns->pid_ns_for_children;
> +	bool any_success = false;
> +	bool any_other = false;
> +	bool any_perm = false;
> +	int other_err = 0;
> +	struct pid *pid;
> +	int nr;
> +
> +	if (info || flags || sig < 0 || !valid_signal(sig))
> +		return -EINVAL;

This isn't a bug, but is the sig < 0 test needed here?  valid_signal() takes
an unsigned long, so it already rejects negative values.

[ ... ]

> +			} else if (err != -ESRCH && !any_other) {
> +				any_other = true;
> +				other_err = err;
> +			}
> +		}
> +		read_unlock(&tasklist_lock);
> +	}
> +
> +	if (any_success)
> +		return 0;
> +	if (any_other)
> +		return other_err;

This isn't a bug, but could other_err stand on its own here (!other_err in
the loop and if (other_err) return other_err;)?  any_other is only set
together with a non-zero other_err, so it carries the same information.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============2721074207364235698==--

