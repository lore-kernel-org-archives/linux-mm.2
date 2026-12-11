Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FC04606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RM6+SdrV
Received: by kanga.kvack.org (Postfix)
	id 1D0646B05BA; Fri, 11 Dec 2026 10:33:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A8036B05BB; Fri, 11 Dec 2026 10:33:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BEAC6B05BC; Fri, 11 Dec 2026 10:33:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 88D8B6B05BA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:33:08 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CB95480AB0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:33:07 +0000 (UTC)
X-FDA: 85532095614.12.27DD254
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	by imf03.hostedemail.com (Postfix) with ESMTP id CB23920011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RM6+SdrV;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=jthoughton@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797003185;
	b=xw8qH4S4+7jnnDtHjjwOn25GnHUbV+KSerD5KA0e16KE/sjUZb/TgG8YzFr6uPzzc1sPJf
	OwnmTHOz64XUC8joxAHWagS2q49PKn/ool1TTC3XLnalfFydmrsxBK8rPa//B0lJaxBCO4
	DfHgYpZVVVuRY8WXt9Rl8gcIPV5eOVI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797003185;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=qDBUWkqSbU7R6Xel649ME9kVBBZriTJ6YVIjQOWac6LBUbzG36owR4Hv6S/p8UzX38CImv
	wRqg7VtNeg+PDSZQFHT2UrLSfgsFnXM95GdzHMR4P5uq5nkDcCDYyDfcuoozYtLF0hlaM7
	Pfba7JZ5oueE9ZkzLVYmDDHIXzZK3K8=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RM6+SdrV;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=jthoughton@google.com
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55b2b09e44so174634666b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=aDBzSPL6subrHXNn761G/QeT+sSQf3ZejwImoLeK6c7pNw2n/Lzwvqh5f/n5uUn7md
         SO5XpZUotyiFQcDjgBVThE4LjkcOswOOdDXtg1c1St/IvbBsqKGrY1NSmLWLXrT22f5X
         gJfcAEBDojK1PVOm3SA7DHkijz/Jk57w9bg50wgIpxJ98rQ+yHHtTMEYPMNrApJ8K/j3
         yOSxftiJggNoELpY3eHTUkT9XcRJ7ETOPRLmWohQzO3AoSuIE/tGUs7DlPJg+7zfPRkc
         l5Ar8ZEd56g4/lq74Gn/qkKdw/cbD8HQi237zS37Ylt7PvgjPtNQhcqP1qUFIndsESVc
         3Ibg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=rtipMSwL5rKaGoiMnLOxVhhOOuLOwAt89GKVtQ3Gy9M=;
        b=J24WfuAu6HLlyrks8xWQlCmD8rhRgV2gdL4PNKidGJiPRRivcpOONYMvtBydRC6eM3
         Y4Mk0tGYSjpYf4MucFglWvHReI8FXNCTsmlVX4d1qFqwW/LzHcCGob8mxF1Vm6YhunEK
         aXhFrrMFI4mYFGGYZrDHtrif5/Bk3oMoa3VHduvgmNqe5IfTG7TicBrc3XlRuChOd3y6
         jU6HcKur2k3GuV5ViTm/xFfM8rNKVgC58kRJke8qGmxYgxTxuNzKbkK74TCbOQkyEhhu
         t6sKXW0P//3c5LAXvd7H3IbCvKcab+ONw78z2XV7jQ4gIpxnTR4bLYAzrZYd/YbKqiJI
         sW9w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=RM6+SdrVbU8sDG9K13dKyKsKKQ43pnwj/8w9jWiurDwv1gWTpUqSeqyKazi+GFKDH4
         lNuSunWXNwRrbIqinepPShjV1CLWCmRZVvGM3z0Cu5czlZga3xaV1rWV0fnJMD//APVQ
         GiPX+fxLKw0exoJ0m0+H40IUVC1fzXJiJ4fZLjHj9je5W5b1vWnYkL90UwXRynRRufde
         oU7Ad3uwk5XfsX/65CEt+36Wj1sKC+zwt4AnTZulfQpjdEZG1+7sAPlwXkzhWwPjxGYP
         Ve7Ec1dzGo1XSwnoEs9B02eRahXxwUDdvMEe7Lk35SzX9LbQ3jocZ7JfTkglquBrSHM5
         6V1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=ORsdMf6PSdHNygiXLCRNxBSFtFcH5e+jEyKZxzijqpUhfYv5aLSIKssugmHVPlXnr7
         +WhUiouXfczcWQA3WUek82z+vXOAJpUBSwoF4gIKFeVwHG9cd8SNXtk/dgB8vabDbSqX
         YjQiQAADCxL+Yf2hK+kmDAAyYFKX4SIut4YslbOBK7hzo6gMQOtKfznIs9R1OZkf+LRt
         WP+NSOPczaoJ0MbCUQK5Mky9wgKAAxa/L+SmrGMIA451pHRuETL87OjQsrieaW7ix5js
         eIV7pVxDnk/oFQdbQD+3ynxfU3bHm9tmPYVB2LWjzrfEXkTt/gTHLUnAzsumE+zrVuAJ
         lpXQ==
X-Forwarded-Encrypted: i=1; AL+hErHWhfJrFRBM6NbweioQkN73H2gHXc6FUKfaFWQDnMqe/nf/Pa1VSc4zsF3iye4nihfy0DgNVJEf6g==@kvack.org
X-Gm-Message-State: APuU4Z++xwl1xi96Lx91huapU18Lkwp0MnubPINnhnOhpF/D9u+8zg5a
	o2VWHZXRhp0DLQKNIUR4HU5W4pKnOr7UppeRY9tkT3QcTVGB8eReACv5XBwvZSwJfmuuYf9lPZB
	q6LeSOMxQwVCv3li9CVbclqzE7aII+smYWX5sULmN
X-Gm-Gg: AZFdTZe94byoElOevV8Walfx3inxK3U4V/EflQyQS2QDtTLiEzpcB/Jxs8kXsMoDq4o
	0Eb8L1lXMDgcbZsAOQupfCOQqqyK3D4EDc7iChaU2JlXvdaUvikaj7MyRe1Mli4JJQkI97iV1W0
	6uitZVhiMGmYAVdQP3yxll5RWqXG1M9jpaZ7f9KpHbntPqlAZ+5zZkMCmltre6GFnGeYMiBxmMQ
	E54703VpwFuYW3M/7KgNi/xaMeiIyq9LMyCLqK/myhJzJ6aoHfZSqnDeOBY/PvMgjid727e43pr
	nmAQDJF0b/ijh3PscPotjYaaA3dc9ZqL0pC06+2zBPUyV9PSawBa4G6t848WtUSV7eV9d70uS7W
	ZVF1CmNPh5A8Y2M8zkaBxNNLOp2ICG886/uNDYc21fkAk53sEdrnVFNfrpdkfANxpZgVWNH7eXK
	q3/5Q6QrXW3RGnR776DBNElKv188P27D0UUy1i9oDJqWoINwTnP/FAeY/JIQ1AZtObbwNZsc8h7
	f2h70YtECLhUeq8fukj5IyX8zhrWRu1hW2qsXr4xAzwvZar5eK/Melq
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: CB23920011
X-Stat-Signature: fkwmmj41ppo9dudezme9br4k9zupxusu
X-Rspam-User:
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797003185-401199
X-HE-Meta: U2FsdGVkX1+CQzYWyZpVhZxfDm/B8jiqutAzk2UyH4eEyS/3X8B1ISmKCz/TUQY05IcZPnVxRokR7fYg09gX/ki8oqHM9HLYKzV5NRhlTVwrZWJCmTnzf4obJtXoI76WYlmOx6mdpPQwU6unijCHHuaeVS6xXRiueeMOayCeXJy/69EQiqY2zltp9aGp3B40dEJwP+CGuc6Ak9kmeyMcpgYz6R9lg4DcJ65iQHbfksDnZRSdfZHYYFz2Iuc7FlQsbJX2v/ypzYdVEzi3poJXESMS4EGGGqs2iyK6oL8Mp3Dt5PGR6VnUWO86F3wowiC1qYIGNuKZP7IRPSl0e2/Pyn5VnPixYc3/o8vF3nS1pthfNCjrtf9Ob2xVzFn1iuv1JlLrqki0wgESyftnsA2sBJYEv03620v0vcQ1FzeAg3NA6aBbEKQyWfsgP4A7BiI+Zfb9HfkPEKva234UQPdQH+dzKEcmr4sGFywRc7L38Qxpwy4o1j3Ou8F5c68mSNVZ2OfjDxg50u4bqdgWuzQ7HiqsEWFBBmewR2ZwwBe/YjR9TJ2d9cdMwXNt122GGq4Fv/ZCzuCcUDtbFYiolX2xCRuX3zlvzhU4sCEodMzD7oHqLYe12mPiA7BoXT2Gp16/kOJUFQEtS+m+cLQ2SJxdGwM/T/h5oyrYnDYdfdb77p37ay4y9daVczhRwdQOpBZW02PBx0oLpVWKR81J/RSqCVPdol7snXWsYBntkA5tpmauwZOarLQkKLrXy2uCEKlTkhjuSFEcq/3Z2c5z3kJwq/wAD5N9R3rnGdvAmAQpe1bF9fHtpsKDktwgg3yNPuJRjBwx2NK7BbdDE03gBaeaXCKrn482YiyWj+i0AvxEVs4zV+DoXj4NN7KdJCii9jGfIIej3oDx5K7iUiME7at/ARyD4C1lfPbQMhrppn/iHIoKjR3KQecOwGYmKiodr2FuPyPWt11DNkJKQ03OTXF
 HHKZJyfK
 ClRGfH1QxhXu1L9F/nVcx6SUERk5/A5h2Y7YF/ya6Ko0AVeNEXxl3CVfADUqdoiScH0LsIz3sLWFp5cdH8GlnXas4nGB/BYtZXZMisKPsAWHLkrdPghh6BVeGg8Um3G9uXkKeaqptWE5Fm39GEMpa17d0+xxq32E6YxvYnHrbXgEI41doTJAgev2GhtUG/7OALl5yvD57aWdPjDBGbAJc30sZoMinjtXRjn/7rmweLA9SoHglXGzgiKhqqZ0ar0xCX/5zCimxxLmGQUO0Io6odEmwH9U0CisWIBdW+OnUFHLuJ59W0HtjO3OGsKJAbESseVufeM3S80wQHOOxlg3Qn78PwT56qUshRNgnD9ZohkMd0vThHXf2MvMul1mXIdLqUE3j1nXCb+lG9AhWniEeBQY0Ael9kea1WVq7Jy4RS16nduZQ4KMGI+iXgaK2p1pWixmq+7kmaKztwUGmoDffrQFdrwY6MQ3FAwJwNY0nGN0fj+IvyM4qjytLsleOCbDDKO2/iI26M4cncH+kRygUnfYb9BJBKo0drGIP1FTBVuLTTrCUlooEtur3ZsmbqwbONgDoqhB9u/1rVlc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James

