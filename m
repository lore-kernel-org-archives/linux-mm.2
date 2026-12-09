Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE2EE606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jo+liFRk
Received: by kanga.kvack.org (Postfix)
	id A15956B05B4; Wed,  9 Dec 2026 12:55:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9ED7B6B05B5; Wed,  9 Dec 2026 12:55:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90B576B05B6; Wed,  9 Dec 2026 12:55:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5DBDA6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:55:03 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D1C05A7E10
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:55:02 +0000 (UTC)
X-FDA: 85525195644.17.E582605
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	by imf02.hostedemail.com (Postfix) with ESMTP id D388380016
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:55:00 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jo+liFRk;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf02.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796838901;
	b=1K2qa4WFqFRv1qQMyjqhVaat7lJ89+i6TAWAjDB+MIwLR65Tn4dz573bm9Pk6Q2YWlPmGN
	R1Osr26IZW1/oM4HDeecTaS+meKYLx96gSPwTlkpvmGD8AdbXJD3MfqyLPInTlE3PUvvoX
	7USnS/abPV9gSzsmURl5WJ94lVrzNM0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796838901;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
	b=UH3TeD+jaLA0ssfkVdVwwfOkkxXkJ4cU6HP+DvG8rJCph9Dv/2spPO6KQmbU2lNdRzz7Ni
	ACOW3oyQzJWbz/tNQ0PjPyd9mGJ4TYmj0hMcv1+CLHMOI1L77c1ZpQv93A1bfjhmeJJNTJ
	jZYlryrk8MKVUl98M/amees7wO+9sjA=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jo+liFRk;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf02.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559e9bf774so101118766b.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838899; cv=none;
        d=google.com; s=arc-20260327;
        b=YWsMSfWxVDKriC6AOljT1ZwDCsLPqSHFQiGKFHsAbxohHSks5Hr7yhyzIbT56Vg2pR
         hCcGtK0ZX+PyTcCh8sfR8NGTdNtMlwawqM3eCP7L46rtkY0YUZZ41waRTFLchTec6zk8
         L/PgDSZ+21+rI2KZotbRSL7IPC8JlWGaJuGSitwobyTpA3DaFK4/1YwnWk9lgySuBKc5
         XHNpg/f2tyhfdU19L32jnkuVKyiRq4aRozmaif9BW7uR8AU0QbsHd2u4rhBvKSU7+TmN
         dgRp1W7oojEx6B7MqaeuzCKx2cWzyzKdKf1XL1Joh866oqJ93c1wNirLHkUIXKNE7zDZ
         kn0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        fh=MRcQHlnxDwi2iYa5wn3M8nWuSpPPnE55CHsP19alMwM=;
        b=U8MV57VtbkybZ7z2j4MQoI17MCs3aPvCAB+l7N01l2yHdnnueHm3CXaDhX3NBiiuHX
         HyPl68TbP03PLC7j19JvwYMPLVRbtMUJofA01Ft+DqTxhhCn+MOtF3PX0NpnghcAReiW
         4lp/lhRDTSa3Ny/ctBb2nVRpC7PiOZPp5/P4MgbEL2G1ea8SfHEybQYyECUwM/x5kIUm
         GTk2S8qO4dzX8P8rpeGvAZ4YzYC0HOol6vASvMhOUbrFfkSLYV4bqcxVyvgFwFxK603M
         qkkCqFEO/L2R7qFzXiekHvrin4g4QhprNktZ4xJBuFWjty5VJePVLcMkVg88NvKtbmWL
         2OCg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838899; x=1797443699; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=jo+liFRkFhtiVTbpXJfurtd+OdMkT0rc1ZmfF1iZcmeDvVmoC6c6qs7YgvbzMUikK/
         FnEQea1x7/kVpa2LxVSu6Owu5Nh1Q1Bl6UxPQGw/lgVjD9FSfXut3r7mXUmwPjqv7KED
         wPK2CwwvfvjpcafkVd0J/DvrvhYHisEklp8ARz9dQrlzXue3pdSzHQMezfxzPibaciC3
         K1HrqA3/hSzCig/fHPrBdxgPi+SlE1jcUtXjs2nhCFcRmAPe/gJDYgI3p9cvfCB8vSzo
         IsZUacWgfNG3CO0fEhm9CPzGPrH8u49jm542NjFQoJUmsICVxyWKdJG7n40tbJiXhpXV
         YkaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838899; x=1797443699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=hiB0guYIhKtEjzT5cpWMHQqdTpyjZMqy7w1pRKwhrBPK8dD8KnPCtLaGpv2u7wak6P
         ftbN7wpkdqUga+yKOOv4UHE/T8eHncsPiktDKejK3hGXZOJ4MgbQdxWYO+pJoRiljFN6
         rLitzS4ltIQRPA79cn7u9M/qrXRTsR/1X3QMrIJT/q4v6ItifOVqmqRpqQULy2Oy+5i5
         mZLaww5Q3erMyYBszKe76mSZ/i87hemVBxDDe5r8wMUW3nOTIshMjLMBHqN5QJu/FFSK
         NxdE1WhMXnmJiXGFQlD7ZTW2aQrKubIuDYZyZbqgwU/fFHj4PgipGMFooR2s2Dvr/bJw
         /DaA==
X-Forwarded-Encrypted: i=1; AL+hErGtuPYt5IlBWiXlw8vpqiZnYyoZB3TPGDTOoot1V5fKOypeFl2dDBanX0We1VyNzJNoA/vPQOYxJw==@kvack.org
X-Gm-Message-State: AB4q+uEHfJntsgEJkoXndVH+vDxGbF4TpNTJf7GW3F9Xi4CRckdp4z7y
	CJnHizDB5dceWqwGqMItAgijtS8PZtSjG/3XLxT6FPOniU3S8stDriklzwx4SrM5cAGb9PCC0TZ
	yNwfVez8GxQbgdqe2B82EUXxxrXFWoOSOG5PcL5Jy
X-Gm-Gg: AZFdTZcTyGFsI7X/ngUlYDNfkf/VPVvw6QMUHB8AxzjfuzB+vp1q5eXExB9fUfZtjNq
	ZFYZCfz7cg/ZV3IuNKbpyY3UvLHUC3g4Ww1/x2VPs1B/1s0reM+zYnR7D/6r9ra7grl/a2uI2TC
	RF2f07y8j/TH00raLxTrBqVMbf/gc0EAuH4ct3enyPW4vYo1z3JpNtBpqn8T00Hbw1mWIdExl8h
	5uZf7oLAMAST3xmqNg+cA6NE1qBkFzGokcIN8pxW4LWy6dAqEp7oewAmPzd9PHmJgIKW4xImMEb
	imE8sk+0GkyEXhjkmkVIEbnUXs+tSn3OzSFpn37GmWBU0+raKTAaVuM966qBWo5JUcYK5DVhssE
	I3BzmJ1KAm3Z3h0A8WODvvnhrPc+NL1Cn/0AM/NGKQywpVK/VceCBv1C27VhsSk4n05RKzY0/82
	BLQIuXLWalgVqxMMGzSZjr9qEWcxUfhSm5TJa82LL6uAJWyOVC7mSe0PD4o3eqzv60KzNE6eMQD
	VdmW5b1aGxlJVBCvqV2JFUZD5lGxuOkrw==
X-Received: by 2002:a17:907:934e:b0:c50:79a1:2a9f with SMTP id
 a640c23a62f3a-c5596244316mr271070566b.38.1796838898980; Wed, 09 Dec 2026
 09:54:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <sashiko-outbox-259234@kernel.org>
In-Reply-To: <sashiko-outbox-259234@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:54:21 -0500
X-Gm-Features: Aa3M54pCYXiDLJBQrV4Ml3gTPukSUT2SJWN0QzkNzyhqTSwa-NxLLKwaMAuj3Dc
Message-ID: <CADrL8HUMn5RMdTCUM_yE=HpqLp=uzgncmdajX-OikTw70vLBbA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: D388380016
X-Rspamd-Server: rspam03
X-Stat-Signature: btpo8porru4ce15xooztr5nkwhf871d9
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796838900-334122
X-HE-Meta: U2FsdGVkX19Xqz8MaQz3XnWHjNARk7ZQWypzm+VpxBOMxVy8ePuaQgESx/5tJ/+mYebZvRHdJDF7SklXhct9mfeszogYEY7g/lCE5FIRLwUnhP35VfxQlndXS38ByzXNk20m5Retjlse259LQh2CLigEtn4igPbftw6qe0P6rCgvHJPucJwQxml1qIice59OhFCyBloRF/hJ4hx+D987+OYvBnnhLSlGaM/sEfeSfo7utHtrSp9hqtS7PNnLEhUKqXH/KM5kVFoL26LvXxUJeNVrBQOXr289tt7DniKIhp2jwRCPOpJ01MAXdcIsNicimZIJdkeuYdP7xiJ5c5os/yuxNHNV+UiBI/lIWIitaaBWAscFhJ3MBwkeoj12WrNNrBCTSvVowyeary+5qdoJRe3O8qecgLx9HKKo11bTg1dVMvfW6lJcp4IJPdEvmmKhmy9vRFwU5hDJOQoHAfxsL+GfSQFNoOY5ys7F9hlV+9gSLBFl1hQft1xJyZKgwOmtpOzf17dk6fwFrac9gXiEW74PCUw+4yaDkggO9sQaqIeDn4R7jYYXwMNyM3Puz+CO1quqDvaILZquUMNqQR7va5vL4jeZcUjtfIOyXeaknzkn5uCMWRXL/q3bks0vTDL3EdDQGjKILvPsj+A+srYLDKDKtRua8fvzvPxFtflJjQ/8QnfIQDiKRNJsvt+vXGXPqWot70iiDIEWL0Y6Mlyu69GjxfTP2CfkuMAWoGYUlCu/T0OW3mN6cuz5+nECyxbbuvYpEOTVPYyJgywH8wI9Xk1JR1hPZeQRJyYA3+J+UKIyfWBC6Zc9LmiUckcna29LI3dsnyl64AmHXFD8g0ka/dfpU05PbjBV6ey9mv0k2mKNDdAwWLIUxYGFoXtyNc2dJcLYk0egpGT5+8iPp77+CQaHyNQqpuXzulb3TBsPO9KPW2TtrkCx3ZOi1UCd3RDxpknx/6DfULUEXEP5/a8
 jqMk6jDk
 l8/+5anSyZvwSMVV5sFdmIwRfvAuSlYL6bC339BJtTWEVqxT7be7TMbl3F8CzLxMkiqQC12mk9BM6MVofpt1JM21R2Pg7qIa1e4y305vNGF+x0psepBZSIViWiZDAlLSFKOdjalUraK8yIiyEZgqDGG9NlZVC3CaNzjvExw4hhXlJTXcqP9ld6ypK9mbgLkbkBv9VDGbgYZRHiCho+KfjTwEq6PNggcA3bYBu8fbB1P8R/d0fzlYZZaElfQ3aJwB4/nFH+h2nUxYEhuOnKVQGPzarwQX9/UQCv+9VuZSoAQCYfZHXjlIsTrPqyIOFiIlmJojvcNHOG6ED3rYmwyJsXPkMJuvlpu768GMxQJmykdjq1Pf/7sEYumjPRvIq+keKQu6WZK3NiiZzInWC5IjmMu3y8ZPAIYenhpu9e8V2uwrEraIXFpdPdBKlLv3DJ+3o8nG9SrZOouVk17AImUTZM3QJ32sYbBZ4gGsvwxaj+RIdOxYK6f15IAS7AUnZPdO9oHU9RvWpXYg0ELmG519dodeI2lL0f2txaastqNCuyupu659eV3k4EDVYKh3X3HNF01P7eUx7zw7Qhdo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 12:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] uaccess: uaccess_without_mm() calls empty exported helper under
>   CONFIG_BUG=3Dn
> - [Low] uaccess: uaccess_warn_without_mm() lacks noinline and can be
>   re-inlined
> --
>
> commit b9e25d48705306c9b8e1e4c4d2f6844e35888624
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Move the NULL mm warning out of line
>
> This commit moves the WARN_ON_ONCE() check in uaccess_without_mm() into
> a new out-of-line __cold helper, uaccess_warn_without_mm(), exported from
> lib/usercopy.c.
>
> > diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> > index 067f919e47321..bb8f5a111b3f4 100644
> > --- a/include/linux/uaccess.h
> > +++ b/include/linux/uaccess.h
> > @@ -25,9 +25,15 @@
> >   * that keeps user addresses belonging to a specific mm must check
> >   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
> >   */
> > +void __cold uaccess_warn_without_mm(void);
> > +
> >  static __always_inline bool uaccess_without_mm(void)
> >  {
> > -     return WARN_ON_ONCE(!current->mm);
> > +     if (likely(current->mm))
> > +             return false;
> > +     /* Warn out of line to keep inlined user copies small. */
> > +     uaccess_warn_without_mm();
> > +     return true;
> >  }
>
> [Severity: Low]
> Does this regress code size on CONFIG_BUG=3Dn kernels by emitting calls t=
o
> an empty uaccess_warn_without_mm()?
>
> Previously WARN_ON_ONCE(!current->mm) expanded to a plain condition check
> with no call when CONFIG_BUG=3Dn.  Now every inlined user copy emits a ca=
ll
> to uaccess_warn_without_mm(), and lib/usercopy.c still compiles and
> exports a no-op function and ksymtab entry.
>
> Gating the call with IS_ENABLED(CONFIG_BUG), like copy_overflow() in
> include/linux/ucopysize.h, and wrapping the definition and export under
> CONFIG_BUG would avoid this.

Reluctantly... okay. It's a small extra diff that I don't like, but
sure, I'll add it in v4 (unless someone tells me not to).

>
> > diff --git a/lib/usercopy.c b/lib/usercopy.c
> > index 9146c729c47ac..3d547ecb74df0 100644
> > --- a/lib/usercopy.c
> > +++ b/lib/usercopy.c
> > @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const v=
oid *from, unsigned long n)
> >  EXPORT_SYMBOL(_copy_to_user);
> >  #endif
> >
> > +void __cold uaccess_warn_without_mm(void)
> > +{
> > +     WARN_ON_ONCE(1);
> > +}
> > +EXPORT_SYMBOL(uaccess_warn_without_mm);
>
> [Severity: Low]
> Can the compiler still re-inline uaccess_warn_without_mm() since it is
> only marked __cold and lacks noinline?
>
> __cold does not forbid inlining (and expands to nothing on GCC when
> CONFIG_FUNCTION_ALIGNMENT > 0 without -fmin-function-alignment), and
> EXPORT_SYMBOL() does not prevent direct-call inlining.
>
> Under CONFIG_LTO_CLANG on arm64 or loongarch, where WARN_ON_ONCE(1) folds
> to a single inline asm plus ret, or for same-TU callers in lib/usercopy.c=
,
> re-inlining would duplicate __bug_table entries and defeat the size
> savings.
>
> Adding noinline to uaccess_warn_without_mm() would guarantee it stays out
> of line.

Thanks, but I think __cold is right. If the compiler wants to inline
it anyway, that's fine. There's no real need to override that decision
IMO.

