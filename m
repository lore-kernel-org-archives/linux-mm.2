Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A72BA606A689
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtkmYDTn
Received: by kanga.kvack.org (Postfix)
	id 9DE596B0913; Thu, 10 Dec 2026 13:04:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B5B46B0915; Thu, 10 Dec 2026 13:04:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A43C6B0916; Thu, 10 Dec 2026 13:04:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1CCE46B0913
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:04:42 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 32C6D40750
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:04:41 +0000 (UTC)
X-FDA: 85528848762.28.FA16107
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	by imf13.hostedemail.com (Postfix) with ESMTP id 382D420010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:04:39 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jtkmYDTn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of cyyzero16@gmail.com designates 209.85.208.47 as permitted sender) smtp.mailfrom=cyyzero16@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796925879;
	b=lqrNxtm/vwbJFTrk+aqiB1TwzzmxtB2GH/pQSuFuNFM0n6fijptxvUDr21F+Tan4vV2Z4R
	CUcpSMEc1TEheKg7zVdHYskZUh9rYCACZ3QfnVcSyHPkKcANfBtcp3YxOvDIeMcMHB3puO
	fBtvk4ZsFx8WtkFZUoxGVBpxD43ULRo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925879;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
	b=XCkC1p3gLvBhwkLZDzMbvdIQ+x/OsiDXAK+Ng8HPdZ1RWo2OqOEQ3UzDq9Bor26mTYXQNE
	/VoHhH/pZr2M0pcxYbXGh8wJ+61ZhasMYPNkcBOsarh9hWyq27HCDNQfUywUViTa3We/5P
	41xyNdNgcnc/yZ0Sn0+IppYwcCjBVtE=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jtkmYDTn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of cyyzero16@gmail.com designates 209.85.208.47 as permitted sender) smtp.mailfrom=cyyzero16@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1329813a12.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:04:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925878; cv=none;
        d=google.com; s=arc-20260327;
        b=VOLREbCQooRRe/1zKOwnR4Z3DrXwGe19sa4lqrlUTYdcG3R2DAuNfap5dreTo/gEz8
         d4CtEyu1gHMi6qQDQc4eSSjBzLqiP3EMBBvSzNpiKtzpJv7MP/oZiBE0VcflR5TFVGz8
         iTqrRuTjw5q53xaa9UkN1HpK/OILLWhUwWeaaFE5HlTGgB73MRCbUopGCiX3hu3l4O4u
         Mr8VTU14pEYS0iYySUfRVXubS4C/Xjcj6APooR8fj6EhTZ5kt2u3FTtu0Y6HVyIVAAgv
         IupBZGWvpoKUVbjch6eEKX6Dwoo025JVNin2KOfZK+0mO3pyYuEd4oprjr25Zu8kyvwi
         fOqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
        fh=RB7+6kl0TZvpRdxvpFjgnB6mtwy/qYFL/9xOWGXR+2g=;
        b=qoXUDv36Q03cIW3Pz781WUmQBS+PvUwHCCgml3GVjhkFlJD0QVYQkBweoDxmZv9CPk
         Mp9b4/xAtbbgjtzE7af3oF9z/f4Mwb5bLCk7VF937CZvgFRu4MWvLJ6DqQuk/VnMX2o6
         Rmfjqohr58apEiXwXIUjJChCN6ASqyGq3e8MWblb4mgWv3lGevG7dTotKJj28wYUmLgN
         a/fPZ2BQW0Vzi2ZCuIMR4njzxcOPjiEtszTl+pRPnbvOoc/1mMUgcdKxAg58U80EAhph
         BO7N54eZq1lfibUIEOdm8XsS3jF0nZMsojXvP9Shglaz322eNPH0als3xnQJL97Uiln+
         dc4g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796925878; x=1797530678; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
        b=jtkmYDTnWJYjuVlDiLPV2DlSP3dfXo5pXgsD1deReGvX4Mk0PfPdS3rKKzov4iFXpA
         jwP/7788tuZxp2V6cHOcok5XoMsE4wOiMzm2vu3TL9hYldLs32sj1vTLl5oN8pWyvvRD
         rLKtEtetP/tuzp45xqG0+sAufiTEyP5jbDYiAjuivD761c5pSijN8yQPoZjjEOIP60AV
         1zOif1aZcJHEcWx5sVQUr1+m+NyMVSz0PFC3X+HAZPjT9Z90r8TkszrTqDde9mRnu2r6
         NJaLYPAWpu8IaKivsQK2FeeJ0pXztQSkitq0w2TBzOyaQ9nRmSUnU37tcXKLLfI/kH8f
         wJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925878; x=1797530678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
        b=RXjuJc/LJM6uHt/YhgJLlrJGYEWAiUQ1zjmaFCK0TvWPvndZ4f5Wq+jafPFdhG7Oti
         XYdLq2Zrpqlf4MtGuj31V91vJG0Ss0sCotXx/G0oi653dJ8t/T7EC//2znEUnAFPaPxY
         CGXOhVZXcSEWgiQq3/rW6yAj5UxhmydYpbUsB6aQ2iDzKQZM3qztke2/uagRl7KBpzXO
         o4EL7sSFW+TGV2h1juOKdwT2dzaomQU5LgrdhnMp4LBBo18uF6RQRoWO5TvkqzffZn+m
         s9KF40Mph6gmXlTCs1iWefVyeNgdPzxEd+kLbYEjpzfD11VL4V0hnZNuyjQb+4Z4ikWI
         yDsg==
X-Forwarded-Encrypted: i=1; AL+hErEdRoP8dLO2P5NwkaOuM7enoTslQ+wwfDJ/nNz350l/pvD7WXwCahLkOpx17pSLjcIFDmQMSQhu6w==@kvack.org
X-Gm-Message-State: AB4q+uEIlnMmobLBT5Wc+Oh4Y9+GBO9zoPj1t7BGMq7Zm8MePyuKgpjC
	TXnTN8FD78LzNZa+Euo8woFoJSo//E1w7aAKN1BsuT1qcBoRggr5z36mjv4rQEnRfNN6r/IM1pf
	7U+RJFLwhI9x+oz0HJe3joFQrhXMmkMA=
X-Gm-Gg: AZFdTZeP+/SoFZRpTxT9EfFxehptjkDPp/lVc8HUzukA/Uy1PZENQzsCbtHv+IS3+kd
	jJctgPGZDQ1cC7NFKo5vH1RepqHmpb9x+9+K/EG0MlK7G0KDB6gQe74CgU7mfS55z/OkgElIXRx
	89rJVzHGvXlctoVZLt9+fLGct8vUD0wYQD6x+A33taPEndxy0KZat22MeNs0airsmg9nrxAEK2l
	6eaItJwHlBmZ+PEuHFxjKIVyqApVa/PqIPS7keoqJzs9Cat4BdgmvSmydXMeM6WiyuJBh+gxkt0
	kyG/4T0slaqGD7RsSVKVcXIj3NZVJ0tv4SokMhUfDZWfjd2It8MxGX3R8XDkMcbMQF1S0fqxasG
	x1av7pzMXI8V0+EIxyGYSrkBsjfFB1RCReUMyLXaiU5DdILbhBWI3PemiMmR0FGENUR0Q
X-Received: by 2002:a05:6402:2807:b0:6ba:d1e3:17a9 with SMTP id
 4fb4d7f45d1cf-6c16be0c614mr103430a12.22.1796925877234; Thu, 10 Dec 2026
 10:04:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209162423.843454-1-bradley.morgan@linux.dev> <20261209162423.843454-3-bradley.morgan@linux.dev>
In-Reply-To: <20261209162423.843454-3-bradley.morgan@linux.dev>
From: Yiyang Chen <cyyzero16@gmail.com>
Date: Fri, 11 Dec 2026 02:04:24 +0800
X-Gm-Features: Aa3M54pCNHlbljC3uwqj5PG_thEG_bBuQZuWG2c9z13gJ62Yb3JX32Ncqjf2s-s
Message-ID: <CAD_b0521Dp_xP1rPrFU0TixGWf2qzOOdtLa=Vi-jM+HdkHKbng@mail.gmail.com>
Subject: Re: [RFC PATCH 2/3] taskstats: fill missing fields in TGID accounting
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: akpm@linux-foundation.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org, balbirs@nvidia.com, 
	bsingharora@gmail.com, oleg@redhat.com, thomas.orgis@uni-hamburg.de, 
	shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: xhf6aisi6s86ki4bwdmfi6i4q8qkzyuz
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 382D420010
X-HE-Tag: 1796925879-719926
X-HE-Meta: U2FsdGVkX1+RuiZ+35aQjAvrTu1daWZhJycOePAvXu7V8h4ctwjRLgk9pmPKJbN2G0/fsXYJTbOXkAzwP2pcWx5X3h8CoNA0gQe2LmGbgMhVg9roZ903i3OromJEl8g3A0blII30de45moYIuOO+gqFaZAirn1zpVoUDjWufRkfAdWXk0fMcpl4oa9qnnqGW6tB0Y1Kxxv6ZGZ4+eXEZAjz+ZEphtd7MuW2SuHO6Fw/iwduk+AqaRUnTHN9yH6hKMmI/N6IPWTTG7egRIL6FpQj426j4biJ/8YGCCx9KzYU6TqcAVvVrX5UjMqz1heH8VtXpo9Cjoj9feFfw2au62HR8npbMSwvsR11owQ6d6EMFBuS7O79iD4+HnezGhqBSsp23aHZ8n9XduqNaBmMdgLh5qdb7MiOQf42npwyzAWd1qXKKr+y/HBXA7igocp24DUo8TDIKtJ9p1dsG1GrCRVLTtCfJWVwDm+GHWaq5s4F6E1oPLnxJ/79gwl3ovgP+hhU/gdyGmDEpPDmWKMyL80YOIx2k8xu3T2j0NjRQLPXKPe9wYE13czfGmz4/J4uRRXFUZxjAUNIi3mA4F+Bo0CWIlrN/yhQl0iy0/ASz7/lFLn5tvQN3sqzTEdHdhK3zW5OQeEEfjUMtEEqJsR9AQNhst0Sq5d8pfnGsQpH9A9ALfU3lYrjLiOlBOnckLyKuT3aGwN/ju5Wmd7RBwf3AljWPegXER7upaFEHH/QrTqSD9D+7dPWeRAFe5L2dw5SIUvTjsZPIX3IF/oO3HduwSpiWix2468utHXdJ/KBc4NSFY6Bjv7VEu0lBMWWY2a44l//KYUoyfURpe3oYurMTN+8RK/99Lkysz3gOSnQ38VvCO6AInU82lWiWXIT2Gqu6gqJ60Ezhzjy1cYQHBqO56DGMTyo6ZJ+4A8nfBsg1UkwqXCL37bRIoknigvBCrMviofph02rAhKq2CLWR9BO
 By6E4mdC
 TxOdhO7EqYrubZ50kfClha0ecr1daer600Db1ZSmKw8tTk7EdPVaOm1s8OPoS24/2DMWJS477vY0TV5EeQ5Ng7BKbQaAnI/z8SkEOXmvBML7GeIr9mRZWwiCOKw6zzTESnj/wXZF1ECZynIIbBe8Dn+d6FwMF16yxw06pyDjMUpQ7QOj4rv15qxrVP/vuaxQ8daWjXro1WjFOnOjz8R52MlfiVKqO9qyCSWxw/6zUIu52hxIuTricokePI9pUOheDQxBh0ZgU3CBS+cuuyYq7Qvy4sg/v55eZZ1Rtn1a323z9xyZtWQCmNfoq+LUU/HSjVDf2DWFeS+oQfZ/RHgVRjNchppCDfqB4NMwg0Is8CmBJGSQ++kd3gBtzs90/zH3HAbBjHNCr1OLP+Ge3D4rXkTWFXowYnksQ5MdxZTrFqE5SbNNJYuR6DSTnrQ2v3YlEOygOy29R5HUzW1wpLetlJpQm/WN95gb/gcUkTnwQvhaGMxn3oxLliP/agCklgTIQCrIBtWZsmX01aU27WOlT3gorbflOBOiASNFx/soUrPUmW4QWk4RZdefe+SxyrVrhYwNgtXCuQoOSQ3ABDAki+Bu5vTDgo5eLod37Yr/owinf9kS5P5o/IEimoO1N44vk+j6QtlUGV49QkecCZ0ZKxvoSvAFFfMpP3xCvyizMMRoRYGYX3Qo56pvLLYSgXHAoSTVI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bradley,

Thanks for picking this up! I've also been wanting to unify the
accounting fields between the PID and TGID paths, just haven't found
the time to work on it.

On Thu, Dec 10, 2026 at 12:24=E2=80=AFAM Bradley Morgan
<bradley.morgan@linux.dev> wrote:
>
> The TGID record is still thin. tgid_stats_add_task() only
> accumulates delay accounting plus ac_etime, ac_utime, ac_stime,
> nvcsw and nivcsw, and everything else in the record stays zero.
> Thomas has to count every thread himself to get the rest, which
> is the exact overhead he wanted rid of.
>
> You cant just call bacct_add_tsk() and xacct_add_tsk() here, they
> assign instead of adding, and bacct sets per task identity fields
> that make no sense summed across a group. So this adds an accumulate
> version of the extended accounting in tsacct.c, xacct_add_tgid_tsk(),
> and does the rest in tgid_stats_add_task() itself.
>
> Sums across the group, ac_minflt, ac_majflt, the scaled times,
> coremem, virtmem and the read and write stats. Max, not sum, for
> hiwater_rss and hiwater_vm, a sum would be nonsense. Group walltime
> in ac_tgetime, set from the group leader, not summed. Exe dev and
> inode from the group leader only, every thread in the group shares
> the same exe. Well, the counter bit is a edge case within itself,
> dead threads counted once at exit, live threads counted on each
> query, the live scan is never written back so a thread is never
> counted twice..
>
> The highwater and exe reads happen at exit time too, before
> exit_mm() runs in do_exit(), so the mm is still there to read.
> Whether get_task_mm() and get_task_exe_file() are safe under the
> siglock there and under the sighand lock on the query path is an
> open question, see the cover letter.
>
> Link: https://lkml.indiana.edu/2603.3/10973.html
> Link: https://lkml.indiana.edu/2603.3/13249.html
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  include/linux/tsacct_kern.h |  3 +++
>  kernel/taskstats.c          | 24 +++++++++++++++++++++++-
>  kernel/tsacct.c             | 35 +++++++++++++++++++++++++++++++++++
>  3 files changed, 61 insertions(+), 1 deletion(-)
>
> diff --git a/include/linux/tsacct_kern.h b/include/linux/tsacct_kern.h
> index 000000000000..000000000000 100644
> --- a/include/linux/tsacct_kern.h
> +++ b/include/linux/tsacct_kern.h
> @@ -21,6 +21,7 @@ extern void bacct_add_tsk(struct user_namespace *user_n=
s,
>
>  #ifdef CONFIG_TASK_XACCT
>  extern void xacct_add_tsk(struct taskstats *stats, struct task_struct *p=
);
> +extern void xacct_add_tgid_tsk(struct taskstats *stats, struct task_stru=
ct *p);
>  extern void acct_update_integrals(struct task_struct *tsk);
>  extern void acct_account_cputime(struct task_struct *tsk);
>  extern void acct_clear_integrals(struct task_struct *tsk);
> @@ -28,5 +29,7 @@ extern void acct_clear_integrals(struct task_struct *ts=
k);
>  static inline void xacct_add_tsk(struct taskstats *stats, struct task_st=
ruct *p)
>  {}
> +static inline void xacct_add_tgid_tsk(struct taskstats *stats, struct ta=
sk_struct *p)
> +{}
>  static inline void acct_update_integrals(struct task_struct *tsk)
>  {}
>  static inline void acct_account_cputime(struct task_struct *tsk)
> diff --git a/kernel/taskstats.c b/kernel/taskstats.c
> index 000000000000..000000000000 100644
> --- a/kernel/taskstats.c
> +++ b/kernel/taskstats.c
> @@ -209,10 +209,10 @@ static int fill_stats_for_pid(pid_t pid, struct tas=
kstats *stats)
>         return 0;
>  }
>
>  static void tgid_stats_add_task(struct taskstats *stats,
>                                 struct task_struct *tsk, u64 now_ns)
>  {
> -       u64 delta, utime, stime;
> +       u64 delta, utime, stime, utimescaled, stimescaled;
>
>         /*
>          * Each accounting subsystem calls its functions here to
> @@ -226,15 +226,37 @@ static void tgid_stats_add_task(struct taskstats *s=
tats,
>         /* calculate task elapsed time in nsec */
>         delta =3D now_ns - tsk->start_time;
>         /* Convert to micro seconds */
>         do_div(delta, NSEC_PER_USEC);
>         stats->ac_etime +=3D delta;
>
> +       /* group walltime, same for every thread, set not summed */
> +       delta =3D now_ns - tsk->group_leader->start_time;
> +       do_div(delta, NSEC_PER_USEC);
> +       stats->ac_tgetime =3D delta;
> +
>         task_cputime(tsk, &utime, &stime);
>         stats->ac_utime +=3D div_u64(utime, NSEC_PER_USEC);
>         stats->ac_stime +=3D div_u64(stime, NSEC_PER_USEC);
>
> +       task_cputime_scaled(tsk, &utimescaled, &stimescaled);
> +       stats->ac_utimescaled +=3D div_u64(utimescaled, NSEC_PER_USEC);
> +       stats->ac_stimescaled +=3D div_u64(stimescaled, NSEC_PER_USEC);
> +
>         stats->nvcsw +=3D tsk->nvcsw;
>         stats->nivcsw +=3D tsk->nivcsw;
> +
> +       stats->ac_minflt +=3D tsk->min_flt;
> +       stats->ac_majflt +=3D tsk->maj_flt;
> +
> +       /* total tasks over the group lifetime, one per thread */
> +       stats->ac_tgid_tasks++;
> +
> +       /* extended accounting, summed except highwater which is a max */
> +       xacct_add_tgid_tsk(stats, tsk);
> +
> +       /* exe info comes from the leader only, every thread shares it */
> +       if (tsk =3D=3D tsk->group_leader)
> +               exe_add_tsk(stats, tsk);
>  }
>
>  static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 000000000000..000000000000 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -113,6 +113,41 @@ void xacct_add_tsk(struct taskstats *stats, struct t=
ask_struct *p)
>         stats->cancelled_write_bytes =3D 0;
>  #endif
>  }
> +
> +/* Same math as xacct_add_tsk(), summed, highwater is a max. */
> +void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
> +{
> +       struct mm_struct *mm;
> +       u64 coremem, virtmem, hiwater_rss, hiwater_vm;
> +
> +       /* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integ=
rals */
> +       coremem =3D p->acct_rss_mem1 * PAGE_SIZE;
> +       do_div(coremem, 1000 * KB);
> +       stats->coremem +=3D coremem;
> +       virtmem =3D p->acct_vm_mem1 * PAGE_SIZE;
> +       do_div(virtmem, 1000 * KB);
> +       stats->virtmem +=3D virtmem;
> +       mm =3D get_task_mm(p);
> +       if (mm) {
> +               /* adjust to KB unit */
> +               hiwater_rss =3D get_mm_hiwater_rss(mm) * PAGE_SIZE / KB;
> +               hiwater_vm =3D get_mm_hiwater_vm(mm) * PAGE_SIZE / KB;
> +               if (hiwater_rss > stats->hiwater_rss)
> +                       stats->hiwater_rss =3D hiwater_rss;
> +               if (hiwater_vm > stats->hiwater_vm)
> +                       stats->hiwater_vm =3D hiwater_vm;
> +               mmput(mm);
> +       }

All threads in a thread group share the same mm_struct, so
hiwater_rss and hiwater_vm are process-wide rather than per-thread
stats. Reading mm inside xacct_add_tgid_tsk() means
fill_stats_for_tgid() repeatedly acquires/releases alloc_lock and
mm_users on the exact same mm for every live thread in the
for_each_thread() loop.

Since mm is shared across the group, sampling hiwater_rss, hiwater_vm,
and exe_file once outside sighand->siglock avoids both the redundant per-ta=
sk
reads and the locking issues.

> +       stats->read_char +=3D p->ioac.rchar & KB_MASK;
> +       stats->write_char +=3D p->ioac.wchar & KB_MASK;
> +       stats->read_syscalls +=3D p->ioac.syscr & KB_MASK;
> +       stats->write_syscalls +=3D p->ioac.syscw & KB_MASK;
> +#ifdef CONFIG_TASK_IO_ACCOUNTING
> +       stats->read_bytes +=3D p->ioac.read_bytes & KB_MASK;
> +       stats->write_bytes +=3D p->ioac.write_bytes & KB_MASK;
> +       stats->cancelled_write_bytes +=3D p->ioac.cancelled_write_bytes &=
 KB_MASK;
> +#endif
> +}
>  #undef KB
>  #undef MB
>
> --
> 2.43.0

Thanks,
Yiyang Chen

