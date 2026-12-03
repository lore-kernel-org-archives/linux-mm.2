Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4AF1606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAyL1xcB
Received: by kanga.kvack.org (Postfix)
	id EB6FA6B05B2; Thu,  3 Dec 2026 05:02:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8D406B05B3; Thu,  3 Dec 2026 05:02:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA3E06B05B5; Thu,  3 Dec 2026 05:02:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AF0426B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:02:23 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 11AB11A05F2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:02:21 +0000 (UTC)
X-FDA: 85502231682.15.DC3B663
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	by imf26.hostedemail.com (Postfix) with ESMTP id 198CD140010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:02:18 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uAyL1xcB;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of shijujose2008@gmail.com designates 209.85.161.44 as permitted sender) smtp.mailfrom=shijujose2008@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796292139;
	b=Tb6LShVghnkeaKDr5C7rZ54E/WLjs1QEvG0di6VRA3hbME8iTUL6xEwJjCoQB7zZMHhprx
	AE/M3cGvQ2f7qkNTNr5rajthsTQZqtfBpr2ayOwMUHJ8yXzNpFwbUvw8mwpVcHXEodjIJ/
	6Bc83KK5Ilyh8guDTrDOLz344mfkS1Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292139;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
	b=JzUp0R2keFiiX0mz4PwfLS3euzAlWymiaowCllDMzM/sa8FGO8q9x4ncb6mAIpA9nBwk49
	gPgWawU7Fc6eQD1F5DKjuuLDt5oep34KtBD6YUmtsB3/W4FMtG//upqC+KysE46GIdJMW5
	aTyHfZKBnZyP9CFCSZ/t9tokyNXUu6A=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uAyL1xcB;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of shijujose2008@gmail.com designates 209.85.161.44 as permitted sender) smtp.mailfrom=shijujose2008@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-7190d9bdb2cso8672880eaf.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 02:02:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796292138; cv=none;
        d=google.com; s=arc-20260327;
        b=i9Y3O51Rq/LLXCAvkZk+qRc1qLPC4jASfZnFsU8nBUPlkqLv2Gr/SOH7cX47kkphGn
         Jb1yyZZW9saAuUOtb6TD1PWB8iDoV1kxEoppjvSBz5M1oOrVpYeAKsZvbsWZqq8Xf6vz
         ABdyUDuHFqCJ2Uq/Fc71TCEnkZihWvBTpUvVCwJTjscuXVui4RtPql+3FhG2A9mPk756
         1eFi9Nv+Wsf8azmEo3LRkhNkJbgcsXVGyCxy75YFR+e11S1nr1RvbLXWr1E2pbjpyL7e
         rGnGFLinNid8Os5G1h1TM5GGvwadYauDxhhrjZSXRG0JUqSxn1SeChtROidzrNPU9ujV
         QJYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        fh=2MCvGkRLxgN5MiqW18WPjflJhIRx6SavnivkSlDnDTw=;
        b=Fj/7ZtygV6WJX/rCnRKtZwlJk0UiizIinRnLkGVoS+J/nhPKExhlPGIpfF7YJk0hcP
         bXejKCZCWhxRY341Oogc2RcRc1iEx/WUteubcZ2M9C8YywHHSugx8fQwo9t7UYW32ePb
         t0gNosk6Cc+Xoq/zVL5yLfRzRCQcCXezpRUyI9JDlm5KKtHZD6aEg1fDEOFXMvvg9X6S
         7cP4z51fribLmFpOlWdNJTog2sr6WeB/lsRypoU4loCTAXpI5xpPCNcGLl+Vi6RfFCWf
         KKshaPOHLRHq2s5TmGTfUrc9IrxYHF1X8y3FByAs6C6mxA5CWzBJBTMsQsBClWG7T1la
         QErA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796292138; x=1796896938; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        b=uAyL1xcBsk0GhwnJK1E4H09t63dO7QbNlTfxcO2gxWwfVOCU4MKLjXIL0aiEm0se9L
         805Wz48Y7hCrb9juro91ZdAquXW4JzNZxs4r7t35SREGdIF9S5U16qsTY6+vpR7B0+Yc
         N7b5xWowWe7UW0hYelEp0PKB8yWQ+r0VblxSuMXShl/m1Vjiw3FOkhqpsa3WYN3C8wnl
         DGaDVKLR1c6ZTY3b8zxHqAQEI/1TpvYjO6mPZbjpCUs/7HZgG5ylPdhTWnHmOJXKP8rV
         h104sEk2f3I5WMn1WxklppyD57jxmmyZrQw17XIYINXNH+f8sXNo8kdoc7ay/OwOzW1y
         uUAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292138; x=1796896938;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        b=y0IS+AZAG190qFWlnBSDMK4nUPWQ2ozo/5/A6cT/Yl+mEfUpkPR+rzsbGwJTyNxGNV
         FeVqSjkLjk4VIx4F9W17e0wWrNWZZCJPqwrVKb20+gz5INohConqR8Le93IFZVkkktty
         lcZ7nFG2S4+pweopJBcq7GXPmyfj1Azgg1N7MTqHVOG1qUDQ2OvnLgcwFsKU8h2k9luG
         Z77eUJSxZuOwdzsae6Vcc+zpzC/w8HktPBFNcJPZrkrhp2x/91iOnyujMSVZLDKAnbRa
         tCtYnvbsAEDOGQjLV5HWJzNn6m1dDbglE8x57tHHYnu39Hcj1Hw48FjGY3J+LuYqSAGG
         76bg==
X-Forwarded-Encrypted: i=1; AL+hErF+DqbdlaFdd961tBZjlwezTUarHOIW5AlLUfdNuoS5DmH749ynWdcsAk0O7yJyzicDvmqCFkL7pg==@kvack.org
X-Gm-Message-State: APuU4Z/d2EYb38dlXQkY7Hawlt83TE1gIBsKmqRMNglV/KtHFU5TgAxy
	s0iaBOBvvR0loz42sqAfWjqr+T6tJTInqmnplXoGuW2YU0Cojc7b8gUjatlxarwgK3GAiUKXXik
	ASp8efvteusYBkDq7bP6z3EXx+gPQ82Y=
X-Gm-Gg: AZFdTZdJVBFplIoMtcGWLvcmslwDGiGIpT8WawF/xZ03DOIzPjyZgwJLkff0RQp8B3D
	Rq++KE5rYoB3WxXB23s7v98p/ZDYn0ldwu19rlyYVz56yBiJJzeHIIQpZbtJAqZQzMMBgfyPo2c
	jglmE2n6tJYHiI6BBUEOu2zmYpIrDmY/xvXZkkWGqVs3ncHhvmesB0hzC0/0D1/lWtoKvGzhk+D
	JbUylLFfJtKj4DJxUjZnJ9AbydzI5cIy20I3P3uw4svT5z1S1HhEzOZg39tcv2PA6wFfVynnTtO
	zjzEpwwJF+wchfHgRqyS0aeKradeUHi1d1RCkfBp/9IiaAohGGMUHrJ5PNEgijCe3Dn0L35f+x1
	rQZwZDBptYIjatCPQ+6Zb+z5HFWpHTaXKdjpe
X-Received: by 2002:a05:6820:6fd0:b0:71a:f390:ae61 with SMTP id
 006d021491bc7-71b39605c7amr28425794eaf.86.1796292137990; Thu, 03 Dec 2026
 02:02:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com> <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
In-Reply-To: <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
From: Shiju Jose <shijujose2008@gmail.com>
Date: Thu, 3 Dec 2026 10:02:07 +0000
X-Gm-Features: Aa3M54rwuvp3Yux4sfjS4cn9kWSWuinTU9-N7lwYDDtX4Iv6R5gc_B2-Ak7Qwj4
Message-ID: <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
To: Borislav Petkov <bp@alien8.de>
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org, 
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	tony.luck@intel.com, lenb@kernel.org, Yazen.Ghannam@amd.com, 
	mchehab@kernel.org, ashok.raj@oss.qualcomm.com, jic23@kernel.org, 
	linuxarm@huawei.com, rientjes@google.com, jiaqiyan@google.com, 
	Jon.Grimm@amd.com, dave.hansen@linux.intel.com, naoya.horiguchi@nec.com, 
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com, 
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com, 
	gthelen@google.com, wschwartz@amperecomputing.com, wbs@os.amperecomputing.com, 
	nifan.cxl@gmail.com, tanxiaofei@huawei.com, prime.zeng@hisilicon.com, 
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com, 
	wanghuiqiang@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Stat-Signature: baqudurnd35nn6zfmopdq6n63nd89t4p
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 198CD140010
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796292138-310789
X-HE-Meta: U2FsdGVkX1/cnewBEMBYXkNgF9D28LgfwqxfUqkgPavj5yOu0AhMH31HYl/UT3+HVlCutVwTR/2i0l//h1rpnavdhGD5GVhUdjYzQTfJowFQc8k0Hg2GFnNuV6JHBh/lXQifYWJL5Hidtk8JxNLEoliXBP+Aa1Ke/97XvtIzE7CFd3SM+YfDfqnzfmR+wllLeFzg8heW9vgJws/915F0Izb6JSnRQkaDPlKIc/ka7Ir0FSzea/VQPBaxHfj7MNmgHf+ZAvMubiVYfEWKyc3fS1SpW728j6g5jxjEerkBjZAlQXMtyBoZOGItiM3DaFry+zRN3OB4PZPwtd2VSkqDKllyPC7qLN6vLZZu/4cxXli1wDdj8P4T6BZqV17PJ2FMBLKQ5TdrioxNyvW1ClFweve+jYQQvL52b3X2rmyvCZzwcSXSWcyqpadj0monFd6exOuhZIuYG2r5bViw19AgN2Q7iJViRUvwm1G0jN0yINRGIeIF5tpQGRhY3DSKESqcnrUjYuhWF3FuWZoSs43DqqksO+SLeD+27Z3vgjmIhz1UjtkMIjfKS4VQF4niOnOygmcMOnH/iTllcFhF+NscrK0qGpXFzYr77GNR7X6LvQD5Ors0KhcBQTbuysVyKBnoz0Ezw/auO3dtTUQD7VZgfqruWdplCAmzSf6GiRGKcBLcI9+isacrvihaO1Ip4EmFGw7Bb5R+/NC06hpx5nCup6smRuX43AHUbizGYeVUcAApDMh8CrJQB6AGvHnLCdqiwfC8HbbzcKSxuhQJV7ddjzQlGkWK6qK798l7gUUjtDEae9+161F5PyaVYKF741n73o3slTfh4NNh3V+/95DSRrXK7wgO9HMDtBt5XEAvxkFCeXAOlU9HPM2MQearLJwwE8R5BuwIt9uASyiCVJG5mg4lU/nuePaLCoLnjrNSE3J+5g8mFcTIjJ0oaxaLbZoKtnwFzjInQ85dQXS/QFf
 xl8YU9ft
 Kj7ineypgHwrZ+4LY/tAokx1VDYdXng1kNd5ON51N6IeRVHdt2SwWvZpte98IGNLjofT1tP+Xi8CSiuj6a24LhS6udNnb0kVx+RN6wWt59bzodGGBjrqTWVaMItKy9AiQDkLkMml7GfA5xDnsUZ9eDXvwa+GEjA5zdRtLWcA4lgepR+fEwF+cXGDcIUMLJJBDD9dq1p/Zx2C6OcxYb4OjIDEoO+O5396mQsis5hLVFHjieCJnyvYyQ+Rf7K+JDnmV6e6j6qmOp13YjYsfMeS2eeT605SLUztObzlWgZGGgZwptEUZCrN7S800eAw1gRkSNdRuffarEYb8ZbJdhil7dRnSfEPLz10dERh/dZmUCnvYqsC8FXPYiBO4vyGaqDQVvp7q6T21ln3Dc0a4gGG1HMCYMh9BWOZx8Ox28ZPUCJEflixkc07f4T/HrWMRuolG07eSAF+dppClVFDnpki7Q6R88De+QiXK/QeRrQDQJ/fuuCcORB+BIvVUoKyqNyUK7hN31hkkqTCCWvMgfpZ93zQizNjoqGdL9krxEFSUwy6K/nx9z6YAbw2ijheJn4u3kFEsC5hFJvcWeEQRgRHZ1rpviIKPAYEss7K/DugP+Idn3I3NjVqKEVfVS0PAs7DZJaAZHCT1vXblLZkl/BGiseTvby9QjXeb1Tu6akKDzWrqTuLoghYdqyd0R5gWitLlSP0/qHq4LwWPcpxh8+1kwHVlKzDcAOnhkYj3BgF2rgLFSdpD4W3KPj9khg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 6:34=E2=80=AFAM Borislav Petkov <bp@alien8.de> wrote=
:
>
> On Sun, Jul 26, 2026 at 10:28:12PM +0100, shijujose2008@gmail.com wrote:
> > +static int ras2_scrub_monitor_thread(void *p)
> > +{
> > +     struct ras2_mem_ctx *ras2_ctx =3D (struct ras2_mem_ctx *)p;
> > +     bool running;
> > +     int ret;
> > +
> > +     while (!kthread_should_stop()) {
> > +             mutex_lock(ras2_ctx->pcc_lock);
> > +             if (!ras2_ctx->reenable_bg_scrub)
> > +                     goto exit;
> > +
> > +             /*
> > +              * If ras2_get_demand_scrub_running() fails here, re-enab=
ling background
> > +              * scrubbing immediately may not be possible or correct. =
In that case,
> > +              * the admin or firmware may need to re-enable background=
 scrubbing
> > +              * after demand scrubbing has finished.
> > +              */
> > +             ret =3D ras2_get_demand_scrub_running(ras2_ctx, &running)=
;
> > +             if (ret)
> > +                     goto exit;
> > +
> > +             if (!running) {
> > +                     ret =3D __ras2_hw_scrub_set_enabled_bg(ras2_ctx->=
dev, ras2_ctx, true);
> > +                     if (ret)
> > +                             dev_err(ras2_ctx->dev,
> > +                                     "Failed to enable background scru=
b ret=3D%d\n", ret);
> > +
> > +                     goto exit;
> > +             }
> > +
> > +             mutex_unlock(ras2_ctx->pcc_lock);
> > +             msleep(1000);
> > +     }
> > +
> > +     mutex_lock(ras2_ctx->pcc_lock);
> > +exit:
> > +     if (ras2_ctx->driver_active)
> > +             ras2_ctx->thread =3D NULL;
> > +     mutex_unlock(ras2_ctx->pcc_lock);
> > +
> > +     return 0;
> > +}
>
Hi Boris,
> Uuff, is that part of the functionality which is supposed to reenable
> background scrubbing once demand scrubbing is finished?
Yes.
>
> And it needs to be a kthread because you cannot know when on demand scrub=
bing
> will be over?
>
Yes.
> And that "logic" around kthread_run() is an unreadable mess for which goo=
d
> reason?
>
> What are we trying to achieve here with those gymnastics?
>
> Why is it so important to restart background scrub when demand scrub is o=
ver?
The restart background scrub was added log time ago based on the
feedback/requirement from the
Jonathan/community.
>
> If the reason is a good one, why don't you have a simple thread which che=
cks
> whether demand scrubbing is on and then doesn't do anything. If demand
> scrubbign is off, it would start background scrubbing again.
>
> What is that unnecessarily complicated synchronization even needed for he=
re?
These synchronizations were added in the kthread scrub monitor
function to fix the corner cases
reported by the AI based code review in the previous versions,
especially during/after simultaneous
cleanup in the ras2_mem_drv_remove().
>
> Thx.
>
> --
> Regards/Gruss,
>     Boris.
>
Thanks,
Shiju
> https://people.kernel.org/tglx/notes-about-netiquette

