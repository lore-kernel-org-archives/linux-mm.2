Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4108606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 11:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJSKaa/t
Received: by kanga.kvack.org (Postfix)
	id DF18E6B05B2; Thu, 17 Dec 2026 06:23:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA1E16B05B3; Thu, 17 Dec 2026 06:23:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C90876B05B4; Thu, 17 Dec 2026 06:23:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F70F6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:23:15 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9645B1402BE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:23:14 +0000 (UTC)
X-FDA: 85553238708.15.588B99D
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9D97EA000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:23:12 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="fJSKaa/t";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf25.hostedemail.com: domain of liusamera@gmail.com designates 209.85.208.49 as permitted sender) smtp.mailfrom=liusamera@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797506592;
	b=1g4Mmy3lAeC4ywONLY81IHgpnO4ODfrBu9F/doCT3s019aG5+qCpaqjvJYHKXvDpHUD3b/
	3YOXM5454yBOIaEKNaGOLF/Qp7nB4siDSFhO/hPTvxSdQsBWjWtHoAfBsoF9mu0QO68Puo
	0/ZLch7XliV+KsbEALzYw19HMYkGxdY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797506592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
	b=QP6Slyx4Hh88ULcdxGCo3HzSFovVOP1WNkeDI9RrbFo1Oo1+7GZOVucgnl5Pmxb20nLLu9
	E6io8jJxCqC35EmgWgIc4bdM3tI/dh2ufG0GeEzKbB7eABejZzLn4HRN0VCbS/4j0H6tFm
	5X1C6qb3GVfuZXiHzCad2avPbWRWLeY=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="fJSKaa/t";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf25.hostedemail.com: domain of liusamera@gmail.com designates 209.85.208.49 as permitted sender) smtp.mailfrom=liusamera@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so675678a12.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:23:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506591; cv=none;
        d=google.com; s=arc-20260327;
        b=XPSZac6eyhyNTaYsCRa2HqvBDwGSDkLsf8KB1kbj+X4zRhTyxnBKNn0wyfFRAx4PVq
         M4RvOC1gHSK12KMt1wpz8NXSg75nRHIr1RiYmOHzgslNskdG1FKvPKJnJK9snOzGBU+Q
         SyCzrnGCqgttUa37aqlr5+TYTyKyql4COqyusF3D5KYApqLoj+aV4n4JM8fxrDLFaFCf
         HzYXkDSoHkN1PZ1ihoqxPHuNtG2hagGOCaEBgoYRh4vJikTfX3Ng03gctvfFGZhBFIet
         at3hf/hEPXGCq+VH3ByRYwL9y3W21h3GApmiGb9ZN+EP8eX19o73sduhx8t48Qh9gTzY
         MqKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
        fh=nMm8XcR2gv0OpiZhVDXrAyjmakVLgo2USggyW1pKEB0=;
        b=qSPuEPFJeQXUmkG/6wFeZEzCyYnZVlyAw3Sov8TNpTOm5/LPTHVKhh5SdIXqoMNC1J
         RJIVzCuMby5eM6m98/s/0KZRa7AinV3JU3D92x4W6uT8zXldly4CFuZmW1xUrtEWo2c8
         pkgBMvBWpJ9D3/ja5BqLxbBz5sZPVvi868K74lNxU5sVuc7yIUG2lWxwYImwCPY63XWC
         MKLmVcuNcDTOqv2pEsx1zv9bis8gV/8yncmYNZ7Zj+fkV5/uXsPrI1DETyf1Dosnzgj0
         U9f1m+KP/WfqtCM5crvxplzwpZKTArgITo3t6eAhhSSSk9/KysH4zDnYMEbk+WFhZIYt
         38Bg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506591; x=1798111391; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
        b=fJSKaa/tkHixnJI4eNI8aUwm1EmqBm9L+bOEmmWGA89//seuRfgmLDdsOuYXmitZ0y
         iob84KMlU+YtxL9S70wVaK03jw4BFvFRVlex6hECtm+LaGLSGVvRfni0QGX90UWeMu0f
         +x7FnD3bwapR5nbWis+nxZlwfug6B3FK7K53d/4IyZZTyFSsrGZczByLZZNSegnFIxNS
         bafsOYGZq2qXgkZ6RELJlxVL8nwzAUFR8ZNxmI5mFbQQTPqGU6ba25w7fvjVkxtD4LLA
         VOqdUN0eyxxU/vTKbTR2/2EODGa/9Td6P3ndOYddrGuptnDTFqdJh7r6h/rGvABCI+EB
         z/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506591; x=1798111391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIW4jtmB8rcpKwbrXJFaJ9IQit8xEiX6P8vqACB1WcM=;
        b=U43YTXFnV8FTSaX6cVc0XqSoIHcLnKOqNl5KgGyEWKzssm8sFCfWuQS23/h2zsMdKJ
         OH3XSLuvjoUEq7mn/VLhNhx/tBG6dhhWdgLBTA3yb/2tgqhouB77NPhCIZ94QdN31R17
         TzUclXJTG41stdvzH6CFgNAWF9q4RmIsqaoKqGwt1wso78NQSq5lVr6KM7zWMDin7E4r
         wf+JWoeKFDFyjDeKF45g0QtQKop9f4cAVkwLC8D0xXB8I9C2hfJVk9CbzsWrLi3XO+fr
         f9+cY6fusMFbelZuPc/AsrcegPkbhGtXfmVkVJsFv4kpwD2rpfPen/sO+1LB61QX4tzi
         OZUg==
X-Forwarded-Encrypted: i=1; AL+hErHpYk6dShLyWX6BgwCSMAD2tHKtw9ZbHz7CoQKLRRuqt8mPjgUwv4hjd7DpMvUHw5RZ615+4p3pig==@kvack.org
X-Gm-Message-State: AB4q+uHDut/YhKJB7xbUCBpM2iEbqc+47y+CeVdGakUAYy/dX1D2d1aT
	CYIbqMRb2A5YhhvQHrBZVVEbzLfaGSDJuDuziZKZfg9oJrvDCN1KrTgwr9Ra12TvD7oauDT6k16
	zmwGxni2VnlNsB2BZsuyrM4CS979Kh4M=
X-Gm-Gg: AZFdTZcVzkaMmW+J4ewihIbyn4dBtSjnjloun2qjWlEKS9SjobLc9XUR3naIKCd98YA
	E3ySh0g+5B5qLRKzTltU1e1ayypDpmfKPvTZBgbSPPT2F4J+ykoWoMp3sbaE6F9olUrDu4YzPB1
	X7+DzTvjYj0XU8a/xxk7xYVuGapfn69HOmNri5uKepmMDbSrLxF90f/Z9h6VvP/kkpKDnfg3yk7
	+PN6GqdpRwwdlYlSRfhaJ5asDjqxds+qr1Yp2Po5RU0Saf6LiUB6Ude1BL2DY5ukWjROS0Zl5d9
	D7lyYRxanm+d+aSSes5XNjma8wXHMlNU2ke86vYr9d6Sw2YtMvco5SQ/6t8bdOyWOjiPi+kS818
	/f4T5vLFegMOf1RWwkC1XMvdh2J9lc07rxUPJhyRGyEaloE0mIO2Awa7JE4E=
X-Received: by 2002:a05:6402:2347:b0:6bd:2ed4:d103 with SMTP id
 4fb4d7f45d1cf-6cb3595d52emr981208a12.33.1797506590664; Thu, 17 Dec 2026
 03:23:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org>
In-Reply-To: <20261217050948.160703-1-sj@kernel.org>
From: samera liu <liusamera@gmail.com>
Date: Thu, 17 Dec 2026 19:22:59 +0800
X-Gm-Features: Aa3M54ob8qk061WhlzMdiFRdAxLEcRKwKkXS_dDrbgpip83FlyXV5PjH3W-yyGc
Message-ID: <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: SJ Park <sj@kernel.org>
Cc: david@kernel.org, peterz@infradead.org, mgorman@suse.de, 
	ying.huang@linux.alibaba.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 4bzwgohrheiac4qt9r7hdoad4nb5mb9c
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9D97EA000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797506592-296037
X-HE-Meta: U2FsdGVkX19on5TG5e5jvv+G7PATlDIdF6Wnj5zjTlzLISdtG1w5gboFFQvOoAEF3FT2ZD7U4FuqorfslPO2a9uZOEcBboaIk4H62zR/z2DzLFz0y50D7Ozlo9zhTBDe0yTt57wl8MYxIou+CHvKygasPmTBej+/UzH8WNYUeYn9s1PaP/aROclwRQ0hLvtaHG44LEVeX1Jla1ys+MAsFpp1i4NdkM91vdNkVHmMOEZlqfE6XRKTl9DpOwaXyM8e2eors0u2GUlGxqnBjNYPiZrgaMa3Cti7uzCvQcpt7cmlzRru7BAyV9lepGcIKmFJA0N4vL9GD4exbSdVmjNXWiQ8IHmQfzMLPWEM84hmcqrYOybFZn50IEXuAhWUXAnu3o3Sy/GU7j4iE1OVoP9rAL3jzp7aKeGMnO5PqJ66L1FAGBgnGos7CB8ReTYDzNMcPI4est06PymVVrTZvJzhnpTchwXUks56Ct9dGM2HDsbTartXTEZ8CHJqj2uZfC/XQ+7gbxjqgnANE5s4WGvRsjQ/jWJCWYSyUvH2HtjVusUeel6z1Dj75dCYF5ijCUIj7sbqxsI4WrgzBODSzAJV9sKIbCqf7tDE+ZitlZLF/KEhRL/21B6NTeHgcfXFgSxA5urN98tceeEa7rTDQCelcD80EzWfsT5PwwAZg5V5Qgmcwg56oBJBr6qquRvKy6GgwggaEdoO1e7cLw/sMCy1DYVO3+qBDEl+u9srFJfXQ1rm4hUYEDI6L/ee6MlJZcCYAnnovUa6LFW7GJLDmb7tZP9erqT0ucJg2cFsf0WjO3DuPtL5yNOTDgReHB6IOQQfnA+BBg/VsAyTFC9h+ugPeJWU1altLKo8pFTEQ36KlJdWTrg6BMth3j+8TgrD9hcyZbfhxFRCVMrBIvWZlb/z79yV1gUA44gm/R6kbF5OM83TU8WNpYVRqveJu5Vjhw4rOE+0Nq1MnRMpZH/LY0v
 dT92A7aU
 Z1R6SshgNK9feXKa9UMP4bMZyPYishMrwa2cqVD9ZRPBK7JI+No95p4CldEdn0Ng2SGAg2FWga3MX2UIQYPHAebNr4CzhEJiE25kx0BhyDMxjDnkmfyrUZkxeXMUC3avmsHG6FQ1g86hgR8NLEx4sjwp27WW7m0q0IIyR7GJMTwQR1lH+6AeDM6mnJPBInBylWG/ofP1Rg0vWmvvADljeLzDQZbnBcbv5k+UU56YgONnYMraEisS83OYkY3oG7ijUNjPdxulLP16lHwWDoDtQE+uCoPKkQNKg2BBbBlZjIkkuZkZEVi0KSpeW150qg+MJlULFBbMggCMNc1Tw70yFiR/zDMGdWEZYYP/gwrgbZDzUWx7+md6n1YtY6KEeJ/Wl/bAHrKJnoep0U8ooAD5oAuJ5RQ623JlchxN+dtLUpunA6hVW97GylH2fjxNXqEX0yCQymDeUiT6FB7U4Hkdh9x8V2edpIwG2iterEE/mqHdNl+vI7kFQbch0eDcxOdv685Rj4NwAIaWmGqrLp/x3jkvy31RyEXq6n1mU2B3QsD+APqY3UmmHP1Jt+k1PAF7T9QuydRNmi6rMMNohrwF0MG0V+a2StdOBPvv/v3FwOvXn3PyHoT28YG2KfcnsbNyh2ib9BVIqxUpH4Bv1Qn64To8JZJu1XrpzS3Q9xAc0CbWQ7UfytEKuj1BqE6PBxZ7ZvlAVmL0+1/HQPmuYKgycwtt+Fw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  Hi SJ,

  Yes, that's my understanding as well.

  The issue may affect other migration paths that bypass.
should_numa_migrate_memory(), including move_pages().
  The key point is that folio_migrate_flags() only resets the cpupid
on cross-tier migrations when memory tiering  is enabled. A stale
access timestamp could therefore be carried over to a top-    tier
folio after memory tiering has been disabled.

  Thanks for the suggestion. I'll try to reproduce this using
move_pages() on an unmodified upstream kernel and report back with the
results.

  Best regards,
  Samera Liu

On Thu, Dec 17, 2026 at 1:10=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> On Thu, 17 Dec 2026 11:15:52 +0800 samera liu <liusamera@gmail.com> wrote=
:
>
> > Hi,
> >
> > We hit a general protection fault in task_numa_group() on an x86-64 KVM
> > host running a vendor kernel based on Linux 6.6. We had changed
> > kernel.numa_balancing from 3 to 1 while two DAMOS migrate_hot schemes
> > targeting DRAM nodes 0 and 1 from CXL node 2 remained enabled. This
> > kernel includes a downstream implementation of DAMOS migration.
> [...]
> >   - DAMOS can call migrate_pages() independently of
> >     should_numa_migrate_memory(). A slow-tier folio could therefore mov=
e
> >     before normal NUMA balancing replaces its timestamp.
>
> I'm not sure how the downstream implementation of DAMOS migration is made=
.
> But, it sounds like according to the theory, the issue can happen with no=
t only
> DAMOS but also any should_numa_migrate_memory()-independent migrate_pages=
()
> callers.  For example, move_pages() syscall.  Am I correctly understandin=
g the
> theory?
>
> [...]
> > We have no per-folio trace linking the faulting page to DAMOS and have
> > not confirmed mem_node at the fault. The migration sequence above is a
> > hypothesis. We have not reproduced the crash on an unmodified upstream
> > kernel or tested an upstream fix.
>
> If my above guess is not incorrect, I think trying to reproduce the issue=
 with
> otheer migrate_pages() callers such as move_pages() syscall could help pr=
oving
> the theory.
>
>
> Thanks,
> SJ
>
> [...]

