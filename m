Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE81C606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=IeDcb9v1
Received: by kanga.kvack.org (Postfix)
	id C31A46B0805; Thu, 10 Dec 2026 07:24:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C09106B0807; Thu, 10 Dec 2026 07:24:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF8A56B0808; Thu, 10 Dec 2026 07:24:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8E9836B0805
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:24:56 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 245CBC0708
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:24:56 +0000 (UTC)
X-FDA: 85527992592.28.0D1A04D
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3C11540005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:24:54 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=IeDcb9v1;
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf27.hostedemail.com: domain of avi@scylladb.com designates 209.85.217.54 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796905494;
	b=jBmdgFsdswbA/6CX9grfJiB0cudzuWCSK38ZSES4nhtQyOEV2Z08g8wm8oWvt6ZGI27chu
	svHw7mFbbMJMbkquZI7wOO8IQiP+HayhFVu2qM8axJ7DCr75oYG6VKQQweVhGDqcpTBpFK
	gxA+ShL+WGHGf25H+tS27OrQWzyOlSM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905494;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
	b=1iJ/g4Odd7I3T/MZpggSc8PhaUQ6tjcOgQl25rgSLR4/kCw7KRhM4XCLcCx7zo82Yh0IB7
	qKgrLpi3y2TXo0dPbwio+c/Urw4LnDmTW8FTo6WjpxQNPLJIRLLA8ZaJ4FleMRh+QeGDq+
	T2MY2J7BKKYJddQKTpzB2nv9Zbf62Ms=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=IeDcb9v1;
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf27.hostedemail.com: domain of avi@scylladb.com designates 209.85.217.54 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7dad1e3e649so630673137.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905493; cv=none;
        d=google.com; s=arc-20260327;
        b=XBt2Na3mc6kzO/FpeTKgIqnzHqBt1zeixJESZHz0ARmRCUS5C17eXpwd9iVrcDd3ug
         2OduR0PFmMu2fIciLe5w6zOEOPA6MNh31Mr7GUI6u3I3vp8RD6YJ4+Ut7LL/gv0y4Fq4
         I1GbG/75TjflrsHGOaqXc3A2xtB2rPOPtxB1nDEvqf6vZQzPRUnrrBy9YSDNx9ZQSpDr
         odIgeIkMAyLEBYMmrfp5gUjPxMmtEaOEAIfp0G9B8zWBWDVoMX0i6Gbn/P2PMSU6fPQy
         yypMA2943hc/NxgG2xwlUmZ8FcTURnCXEQJT2xAmeFLQzcPqr1G4TUNhPaE0Kj6GgcbN
         3AQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        fh=AlvSkdJDM0785kY/s95SYeUaNMKC3m8DRmcy7aSLVfQ=;
        b=h5V3EjaqJdymRS5egLQhAHre8vWsJf2KC2tb+OpcS+SIrg6ksImeujs8cHQMFAINh4
         H0fnKuj1+wFhm5TJNX97Mnn0dNgZjVPNz0mIpDTFpjkYDyQ4dLDt5rpLFwHiVJm6Etq/
         2l2PEdVWmFfLtdxJDPHXEX07xYS6d93S/5Q9mfhu4IO0KvPNOHGAWo3SiQYuKqjLq8p9
         V7QImITwhLI9xyDCvtnfjlyzZyivE7xo0Wz9BAjsOJM3rjnih0DxC4/sRJAGaDxeQUxM
         J9IRQUQdnbQ2AeSM1ILMZVQMB+aYfRzhl2dIjZ/uEFcZDZ5+Phx6Jp2iRDWQ/a03Gl9x
         BsWw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796905493; x=1797510293; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=IeDcb9v1W30aDjYSwjvdqz40MD8xcs2kl0XGl0PYFfpw4dXuw0dRy1y6JbEo0lRQzQ
         9Ol0uoVG2i6Rf//22TJ9edlg+UI8hbCZwsBIazNMSD+WPiuckwZhph11SMLOvAc16N8i
         vsgnWhYuCO41YW2K2qSe1PecJ9mALWdOKPKVBKC3VNynTSnO3WJ1QLi8jfJKQIVM8fow
         8tmdTQaN5iYKldtsQgtMKYwWbJSvcDTvE/r81wchWY21SAu13J+ix9qtmn+p+1MwT0Sz
         YNlg9q7kh4rmfqMaAIHQpLo8oDQ5VIhqoSA0JhUbyGFrP3A3GFU4y9YXwGFb6ZqMDjsK
         9vWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905493; x=1797510293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=vyWK9iLD3GFoYoKE0pEz7rTOEQAflgIoNQAc00ZXf15CCtHAck7RM0q+yrGXDB2n7y
         63vPHOitVy4o1GdyVWgCQvK9WlaYuqHRuyVZptXcc0KCfLVCOa88zjKIPTOBKmgd56qI
         Sx05sUZpXcQzBLB1uJIgTFnDEF+Zoxe+ZkOCuHErF2WRZDxJixy31q37XUabNCYrhQ8T
         JCUOR0+GdqE/3scQqJ1K1lBdGV18Iq45jygj5eiD6SLcJjAEhxAYqt3KAMUGa3EcU6hk
         O9jurUD+6Q1MvVU4UVqnLqLCZGkqWKE3y3jzmK4lKtbea76baDmIcgxM9shC1vuXm7fp
         DekQ==
X-Gm-Message-State: AB4q+uHm7zgqVI+C2xehGposolpV2uej+VtWYGZIsacIF8ISXlA6D0rx
	JsKR3K0DJtnRvTl/RxbLodRORtcd/nR4qRGLMYciVxuSRwTnID/IN22aCkCl7ygjX5smt1DJKUy
	Wrxgs1Y7f6XjvBkc3VuTawKFwpcPZqDadbneMaon8uQ==
X-Gm-Gg: AZFdTZfP00e2LiMGVDRecyQThTeTGGu9ZlieFg4+kWKUgT+6xwwIavu5XVcO1pURcG4
	3QzvsBb4yXFS8BfyzSUDoW/2yFjsQKbxunmjBZa5d1cc3ooAiT8ibeMHZZAYUGOHC/7++yfeGpn
	xtj14GMUbW7a9nWKO2x9yOCBPEfjwIMew/jBNq4Oa967j5jh1S1Rt14xqncRfjLA1rrikdrn8AG
	ZJpFvWIWMmv72nMGQkeXQSmMUgqdbQCn5pLH7w4JeEOWOxGDKZOBZrI8SZ/aifu9P2SceRso36n
	fYd6h6C9/SrJqeySwNKgMFLSRWZVQjLDH/mUBsP90W+7YA4xLPSTOjusYUJzv2FApnv40keGPHl
	IRQyg4/boT+M4WfAWUVcxFA45j11leGhQKM0ED3ZmtcN1iaDYStpydzJHLF7TkSSNuArIEEE9l+
	cADPOD8H12SA==
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id
 ada2fe7eead31-7db49030c30mr2996317137.26.1796905493225; Thu, 10 Dec 2026
 04:24:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
In-Reply-To: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 14:24:40 +0200
X-Gm-Features: Aa3M54pJQl-9fNjTgp8KlDxxOXE_9f-cSYrkg2CTPyp15JQEIrRSMFxNFQsgUWo
Message-ID: <CAF950WJO-8gKZk7cA8MFsnj0oBVRgq3E641GSOKeVg9fnc_3mA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: dzox9878qj6dcg6opqe1j87wzq1qweoz
X-Rspamd-Queue-Id: 3C11540005
X-HE-Tag: 1796905494-462648
X-HE-Meta: U2FsdGVkX19GVNvidyyTFypOE4Lrc2mndOaLguDlSekbUQ8DWbVDhIONEP0gbAQvk4M2z9aiml0foMg0uW1DDNKhl3hxgJRkxEEpPP6X0ejg3S+2NSS0V4Kk32e7eZ0isNs2Unyh53WUr41b2khmxg2s+nZErN1zhK59QlzuIHQI6e8AqdDpWcngEFg1kRDczVJFQh17ws87QRMWs++TxEA8TzRNFZ2wXtedPLSAFeZH3Xzrw1YARdjz3DYT755qZg27Wj+RiL7h1i8CK1ENd0izKPaE32Nz3sZjjuYdbW5yRVYA/VoaQ8y+12wUkBG7mQ9salgSnXS/MbnAT6O9fgk5T70ypbg0exT/VNPsNTGrS0u9Ok9Jb7U0L7KVicd67EEd58gWmak0itQlO82BunCLPlqTTpavlDbYYmEzEmnjiHVIY8w3f7RaQoyIUgOEqMR5XKSuLyGY+G/kPDKDs6EFJoCkobR+Hh8wFG2Ubz6nZvHF2TitKZJwDydTws3s8C3zjVw26npZETBfZvkh9vFGAOxOit+ZZf4kDsQUXicszlhIeP288yjYCK+9XbII0h7yFWf1YHvxkRrFCQLGyCixtS91vIadu0EGH/Ta/+gSHUGFHJGMauBg8ypjexkSBbZDg8zfKi9bojLuMCUdai6sfjNgnHFFk9x/Rn9L+f3JQo4pTn5tpmOUyf+mezofovtVabVsgsBJCGD4cEP5AWC0uGyqZAqs+6hnB1yeSyenvYxVuTRy7aNEFC/gqhW/hY7LbkQVGJ7f8eTCbhoaSxg/fT8rPxdjdk856Iv/eRYAbbIS1XejvtxH2opYoVR8mzwt4GTfZ7i3e9M7dEZEcmAxgCipjF8fhlcnptiBqMERw8DA9HV+9szaksEKtOeAE3OUt73kgUBxF7y022+cu48JryjtsgOoSC/BwbHq6e+Rqb+DirH5YW44zAzBw7oW+bJF4atEPnscRPXOup8
 JYwJJypR
 ZL4WZD9PJfvMQKipoVGgnXm5S2Q/1b+Ky/wC/9Vig6FZVWvJSB3xTFNPUYrJo+oppKi3whG3SD3oYYN+AayxGp34ZY1J0i2L/fGd+tI2AS/5dwi+G0FWpIUz3kA3HAG9T1KnKGnhHj2iIoCQT1izw6zdpNd84wWaIhiQvSRECSib1KMrJF+K/21sq9K9QhsBjidhNB5os5Vk3EREeGVpKxTjlYrunp3AaKIuAXFQ9jzs4SNIQ+lMchpUVodhQTklqOeP+zMnpbWmkm1pk7bvhfQp9HtREMRd6vIWSaPuKTSUt2I/gdb4AxblMX1VKAg8crCpC4PrUBPYz0kG3WtjG5H692aT8v+cu/Aa7g8vg89utJZXuoDt8H2vYHPcxbETmlxoLWjB7426IRiCzuapkHQnMOUBBOFQq5n80E6k01OXSzlFGnMYPQifhUmN1p7BQfSt8HhI7P8a0fD3U4F6hw3fwWpIdeYLEqRVuGlHwb1ll6FnQS99+Qbx2NA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 1:35=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 11:33, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> Find a simple way that does not require any core-mm changes.
>
> Like using a cmdline parameter. I know it's nasty, but so is having kho a=
s
> default in distributions.
>
> We won't hack around kho problems in core-mm.

I posted a v4 that makes the release an undo of the initialization. I
think it's cleaner. It does however add more code.

>
> --
> Cheers,
>
> David

