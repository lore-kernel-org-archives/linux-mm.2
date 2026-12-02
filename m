Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 917D2606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0EvpO+09
Received: by kanga.kvack.org (Postfix)
	id A9C036B061C; Tue,  1 Dec 2026 23:20:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A4BC16B061F; Tue,  1 Dec 2026 23:20:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9149F6B0622; Tue,  1 Dec 2026 23:20:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 638786B061C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:20:24 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DA858401BC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:20:23 +0000 (UTC)
X-FDA: 85497741126.03.83CEC50
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	by imf16.hostedemail.com (Postfix) with ESMTP id D5450180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:20:21 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0EvpO+09;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.47 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796185222;
	b=rW3PV2/rHSPlRcjWi1GmstZ5tnN+lk9yapKZhSvoHNan71QG0GOScmxsjqEcEQDlqoKoBh
	8KExnet3kK/2PK4Mv4zil5Ty2OLSndLLTnMLh4+v+eq22PDLuTO64xW3em/7Kf+fKRxnwd
	2eyIQ7JGCY5ImRR8st73JCPaqZtCYtA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796185222;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9GR3JwPIR4ysAYHWA7dZJx3NDOh0RT8eXMHG6tNH5rk=;
	b=MJNenSgpzJkAPwS9+6SolFLCCqXY2f0cVYSbteqUK9rJuFK7qfsMOB5ZfeS31L432SpBnt
	kiFdm2aAUg0aFn2+Wj+jebmc7XrFlUIUHAq6KPISAcFbNuViZhQzfk3c1kt0d/rLFENesK
	xIlweWDojG+opLbdRcVNK2s6HpnABEM=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0EvpO+09;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.47 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so283963e87.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:20:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796185220; cv=none;
        d=google.com; s=arc-20260327;
        b=FYs2vdHI4Avm9yrOZr44flAgtFYUxw47hF8h15+S1+r4jADqr52Y/IjLMxJZWON3r5
         IJLZXJZ6YrqSqexLcykukA282xlBAmwaXHuiC97FxUoevBHthRVv09COEH1dqqk1X8Qp
         6q6HdaQEvOomV97KFeCQ7mBa/UJsNxkbpmPwd1fEFJ+qA38ICP23VmC6oyx0+EnmtQvT
         f5sirpQF1kgOoN4NF+jZoMJ08LsGBYd91B4Ttwbl2zrC/xrzhqRBZ8JfGY6P9ctRWwSn
         t272rEqeliFnIhCjPtVkxHP3ExDA9aWdsFrZBiv3o3SmZ2dBQbN9IgGaCOzAmmZJpDZC
         r0bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9GR3JwPIR4ysAYHWA7dZJx3NDOh0RT8eXMHG6tNH5rk=;
        fh=sJuEe1U8YQuL/haTru7R9eW0AN71gs2qq9E0Gxf6kIg=;
        b=PXkk5rb5mVrFMTAAtvoGZAXaWirQSEJS7H8XwYvcWGhUSuh0s9rOXS/2XmQMCFCdEl
         Qy+/kfbTooUA52xKHWY9iE/7IxftAC5g+r+tR8bfatCbVY/1Z5jMTD2KoNJb8n3fj/jR
         mLTjPPK4iQijbtrMWXXl1ZE+c9qFEWV7B5KDtezYQ+n0eQHsS9H8JYVC3MTHgT3FIvhQ
         ZN9C12F1qnfxwVh3JOi/OPVIgh8dlD8glZNE05amxmCmZeveYw4e6ZEmNcr1/wZBq5lt
         Hmw01Mok48HjK5Mkx2FIlx6TacldyNMnV8NdX660UksQ0kRuWJKbFIt55pA3GgJnskVx
         SGBg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796185220; x=1796790020; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9GR3JwPIR4ysAYHWA7dZJx3NDOh0RT8eXMHG6tNH5rk=;
        b=0EvpO+09lfkrxqwZax+Bb3szUauaseW2+gD57WmbWWoXHg7ap231D9n/1KTzeZ4z/Z
         SbTfDb3M58U36RqhbR38dtgdxQi86fPEJOXWq3DHhA789/wNzZY99N+POQIJpqEdH1IY
         eJqooEPl2GHrokERj9SBfwLSUV1Dkmb9hE24zFADLGH5p9n9zslXXO2r+6FWfzg9drI6
         udBAi+oEGsiKdVyBMGP41mS+0R29A+xlZ0lToPF93XARH2wKbfpZSF0FKtBG2Y3vdZLW
         iBdDSLwXAyCsdRqnQyRsyp/24f8vIk9eGZfT4TGVvjVZS7LAN1g6/H14y59Ti6lkTrFO
         Zxcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185220; x=1796790020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GR3JwPIR4ysAYHWA7dZJx3NDOh0RT8eXMHG6tNH5rk=;
        b=wK2bWLF5qaOk9v1ps/dphdXZeumLk6Wm63ah+ky8m0Xul6QwUTftVatCmJ5qLniCUF
         +OBri0JC+2Pk3K1qDcdPI5sqIMdBRI+HPBbl4xd3kpNBpoEhgl3w9lNAL6IaqMtGb1+U
         Qs+agv7Urm5fnkrL3to3qRJVCSZgldbpuEGcRgPBkbpIAZIDbc7ZMqODBR4A3my8ARxR
         iZXpz7yRiHonKL7dC1AJb72WM+R9Lmiev471du5qmhdkAA5bzYzguQGmYvIG9QzVqERo
         it1U1vtR+ExMjMBCqKjqryVPfd/RGSMjcioHhuS/99pUrSwCkGY8s+dVrnh4EV9iq9Dq
         15fQ==
X-Forwarded-Encrypted: i=1; AL+hErGzAywlTUNLmNkyxxnD01nusTsiQJoTvUum9V7/gw9NRTIbMRYMdTidi7rj9nBpah681gm7239oxQ==@kvack.org
X-Gm-Message-State: APuU4Z+Oeelc5w6f7+X56lsYDQPBNETB/prv8DJ7ehb+3IxWKD55if7I
	7Qk5D3RTAQGprnpCN9RcRm6m3q+a/mPGiG6E71KtweziFONz4ehugwbgk0Os8VTIosetZXQO74W
	Csh8DIVwB3cGD/qvXapuSgVwUK2Ywb1w=
X-Gm-Gg: AZFdTZcEmL45xtWqMG0x9mj4eZfoT+tAgXuAt8LucLqo0zbPH2jVHfPDxnW2cHzHSfj
	6bhFHEMjdMQ7ntvRX6yp4GToAWQJGawuAMRkfM9KEMgfFtJXpF/TZ50UnZEMaGISpgonuGjAWGt
	yAkI+IHgwrO+w3DBIK4sE6GWPcK7BO7zdBxIJRJ1dP85vc2rApladtzdGT/jaT1Udr+UmzmNW7V
	pgQAPRGsKqYiXgAkyzlv3F9roBkQk/lXTw2+48E43xIwlXkaNwQ47bxDky9fgqLech0Il5/fyik
	jq+lAXyJJQmuo26MHIU7UV6M1RnHueMHF80rdtNWxV8mYK7LjbGdcMwiAaGUcYd9Sbb0KY7n4Te
	xwqjvSPyjPyazTDkpD12uxMEAWpgPukVmFku9GyLCPf0wG24Lwlq5/AlCGAg=
X-Received: by 2002:a05:6512:12c7:b0:5bf:a48b:7827 with SMTP id
 2adb3069b0e04-5c1bc6bf385mr13713829e87.2.1796185219773; Tue, 01 Dec 2026
 20:20:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261201131135.2914944-2-hanchuanhua@xiaomi.com> <aw7IZ8i6pz9yHEYH@gremlin>
 <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com> <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com>
In-Reply-To: <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Wed, 2 Dec 2026 12:20:07 +0800
X-Gm-Features: Aa3M54rMyx9TqNgZTwExZ7zJMGFN9-zr7Im5GrBJyJm5LEsz9PpW29yDYOD9TOg
Message-ID: <CAD0eUrbPkMoe+yf5-zGQq1QF1cibN-8ARDv4g+9gLjgrkaj-6g@mail.gmail.com>
Subject: Re: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
To: Suren Baghdasaryan <surenb@google.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Michal Hocko <mhocko@kernel.org>, 
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: D5450180003
X-Rspam-User:
X-Stat-Signature: 3pyyxcgzrr47488bb1dtzu7raixzrs8y
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796185221-935675
X-HE-Meta: U2FsdGVkX19Q74BWtScPcpk4dNr621OmtzN79r1EsvpjL5oU9Ro9hTCyAiumq6J99v/cLORM1Efw0c/UkFmZOZmyOTlKZBVw/eD9egb16wGUXnKGkQucwZpySvHwvH7cfZUWaeTv2VkfZI1CcDo4C5TYj+xzKypJD1E3A0amakqPhkwFBMG7pHTRqMLTr8KfmL+JQq6B2LDnuevVA8HzkQqIYcxDxLYTac0otYHHXdlWzC+L+chE9sn48i+yZvwvannWuQSNVY6a3G/+Y5EdCgfSHm/lPKu5PZloG/xRqiijdTphhQAtoaCOXG/sWZG0nGpTxBTU11i4nEit/IxGELQwNvzNGvFbTNwcsM8UOMaGbFLHIND+clNmqCnZMbmvJ9kxdP0CJ/X6AEgXeL4lcbOaxJ45x6rXlrzk1WP5JS1m6g5LEbCJOMORYHvoLyXRuoJmPBF7YC59cClVh0WQARi3G8PhGJgd2DtiXzckJkastbXNFpqceXcm2TNF8EBWjbOkHCZi1I6fTiyDk8VrQhj4PuPgLsnQ4RWY59P5zlizXL4krZBRr6cUcqN60Uz+/kwsOPKnXh8Pd5R2dlmC+Q/FwRIxmtmdtG5uV5qu5vD+jKvUfNhTsK9Cdn+4k0QTIE6/FH1THgFdTWrICGzYW4+cG3Qs1EWXAuETwEhzxXSyCrjbZY4lJdNaKsz3Cvy6I7rH4WkoUB7Cnm1Ni63gd9B4u9zWlp+bWeWN4TL046scoA7n0yNORKKr7SK7eaL9WK4u7gOWONLneir4hC9zzRgjGjcZh5qifE4s5oTqEo4Snz6GXx3pkqNaNHT2P7Hfm2ivsFeaPdDZiue1mqQUiBYqLYGytmdZUZa3b0QARdcWlfzQi4JTcinuA1/LNlKq/llKwUmeHDNkxdCQb03o8lTU4B5H22Bt67g7o5YPqv9EaaENYLCqxDVFcLfgJp07WGjHd2hnKngqbygaNJF
 QlkzoVsk
 2+cHZkumspTshOUZl1o9s+gvM5wHf1Be7C5Z1bHpqNKmt8HLLSC3j5k8DBHNz0qJrCsuWaSpHOSjbsH6OSPNGOSZvyWP4ma8yjXP5rU9ohnvt3LUQFYQG5n7gKI1M2koeN0kYgs1bopqIzvst4KVx/5DD3V7xAfvSR1OX+T/3KpcMgFSVdUXrjFjqmslrt13PD0YF9+AvOg1KwNExg8j2EfF46M5yQNEEQCxZoePWEfBLwoH/ydgdTR77DTEXdPZ+NaRpzfmL3ETrjYd85HIOjtTQIilbO3UAEDKXHtPuhkZwryaoJ9iOYzJJig0M5tJHef1nnHzcXidqSpUNzS4HAatO9+aGGUI4Nwvy0OBHewLdLiszWnmEp4rzzEHEyDk74SsLQcPq1jhzKUC5qHx5wXW55fA1Ifd8AeZlMCBPfhDxS8fIR2oJrFeMEyWZFO1koV7635C8X7I9WVlWA38c98ucRmxFoIYvo8gL7ZTQSpS7bC6vz6733cF84lyOdussbTOm0Jm/GEX4jIV5IXInfWaHKshpCj61/cMCvZ5zbBVdtnA0WVul3pp2Xxyv0wGIjSnqdHY/JwhHvh703WUs1Dta1ih462gAJVk5lRefVDnZEeeTjJHvk4VJg8jAAi/VL+4irGILB2va1cxDlto3slYLbRBzsXJAZdj2ypWX3RJoN0nv3owgs9E6tFh8uwEpPci5JGtaEoT3eCCjTfWwqfj7nG376sSgsDMzNvrOetq4RSdmZVPuWL0Ma+0xxpDIMKnKB6FCafWMG6WapqwNcqoXvy+ME7mojSlG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 10:50=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> On Tue, Dec 1, 2026 at 5:24=E2=80=AFPM chuanhua han <hanchuanhua802@gmail=
.com> wrote:
> >
> >
> >
> > Lorenzo Stoakes (ARM) <ljs@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=881=E6=97=A5=E5=91=A8=E4=BA=8C 21:24=E5=86=99=E9=81=93=EF=BC=9A
> >>
> >> NAK. You're not doing this. Any of it, sorry.
> >
> >
> > Understood, and thanks for taking the time to reply.
> >
> >>
> >> On Tue, Dec 01, 2026 at 09:11:31PM +0800, Chuanhua Han wrote:
> >> > A later patch makes the MGLRU aging walk lock VMAs one at a time ins=
tead
> >> > of holding mmap_lock for the whole mm. The walk only tries to read-l=
ock
> >> > each VMA it finds under RCU, and skips the VMA if its lock is held f=
or
> >> > write, rather than waiting for the writer. It does so in two places:
> >>
> >> No.
> >>
> >> >
> >> >  - While iterating the VMA tree under RCU.
> >> >
> >> >  - While holding a PTE lock, inside the RCU read side critical secti=
on
> >> >    of pte_offset_map(), to hand the VMA lock off to the next VMA in
> >> >    the same PTE table without dropping the PTE lock. Waiting there
> >> >    could deadlock: a writer such as mprotect() takes the PTE lock
> >> >    after the VMA write lock.
> >> >
> >>
> >> No.
> >>
> >> > vma_start_read() does not fit the second place, and is awkward in th=
e
> >> > first. When it fails, it leaves the RCU read side critical section,
> >> > which the PTE table mapped by pte_offset_map() depends on, and the
> >> > iteration has to look the next VMA up again. If the VMA has been
> >> > recycled for another mm, it also mmdrop()s that mm, and __mmdrop() i=
s
> >> > heavy enough that vma_start_read() already defers it until after RCU=
;
> >> > it should not run under a PTE lock either. lock_vma_under_rcu() and
> >> > lock_next_vma() build on vma_start_read() and, on failure, retry or
> >> > fall back to mmap_lock. The walk cannot open code the locking, which
> >> > relies on helpers private to mm/mmap_lock.c.
> >>
> >> NO.
> >>
> >> >
> >> > Move the body of vma_start_read() into __vma_start_read(), which sta=
ys
> >> > in the RCU read side critical section and returns the other mm throu=
gh
> >> > @drop_mm instead of dropping it, and rebuild vma_start_read() on top
> >> > of it with the same behavior.
> >>
> >> No.
> >>
> >> >
> >> > Add vma_start_read_rcu() on top of __vma_start_read(). It returns NU=
LL
> >> > both when the VMA cannot be locked and when it is detached, since th=
e
> >> > walk skips it either way. The caller mmdrop()s the mm returned in
> >> > @drop_mm after dropping its spinlocks and leaving RCU, and, as with
> >> > any VMA found under RCU, checks that the locked VMA still covers the
> >> > range it expects.
> >>
> >> No.
> >>
> >> >
> >> > No functional change.
> >>
> >> Not true, you're creating a brand new API and expecting VMA maintainer=
s to
> >> maintain it indefinitely.
> >
> >
> > Yes, it does add a new API.
> >
> >>
> >> Also to give you free review time.
> >>
> >> >
> >> > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> >>
> >> No thanks.
> >>
> >> As VMA co-maintainer let me just make this simple - I am not intereste=
d in
> >> changes like this from unknown people, at all. Sorry.
> >>
> >> LLMs have changed the landscape. Do smaller changes first. I have no
> >> confidence you understand any of it.
> >
> >
> > I did use an AI assistant for this series and should have said so, sorr=
y. I'll start with smaller MGLRU patches.
> >
> > The mmap_lock waits behind the MGLRU walk do cause frame drops on our
> > phones, so I'd still like to fix that at some point. If the MGLRU
> > maintainers have a preferred direction, I'm happy to hear it.
>
> I looked ahead at what you are doing later in the patchset and yeah,
> that's definitely not something I'm comfortable with. Lockless VMA
> walks are quite complex, just look at the lock_next_vma()
> implementation. Speaking of which, from a quick look at your
> walk_trylock_next_vma(), I think it might have been much easier to add
> an option for lock_next_vma() to not fall back to mmap_lock, which I
> think would have been enough to fit your usecase. I didn't spend much
> time exploring that direction but it might be a much simpler change.

Thanks, that does look much simpler. Something like this?

    struct vma_rcu_iter {
        ...
        bool no_fallback;  /* return -EBUSY, never take mmap_lock */
    };

    lock_next_vma():
        if (!vma) {
            if (rvmi->no_fallback || !may_have_skipped(...))
                return NULL;
            ...
        }
        next =3D vma_iter_end(vmi);
        vma =3D vma_start_read(mm, vma);
        ...
    fallback:
        if (rvmi->no_fallback) {
            rcu_read_lock();
            vma_iter_set(vmi, next);  /* caller skips this VMA */
            return ERR_PTR(-EBUSY);
        }
        ...

The walk would then skip a VMA on -EBUSY and go on from its end.

>
> Also a side-note about drop_mm part in this patch. In [1] Lorenzo
> recently changed vma_start_read() to use mmdrop_async(), so that
> "mmdrop() is a heavy operation" thing does not apply anymore.
>
> [1] https://lore.kernel.org/all/20261124-vma-read-lock-mmdrop-async-v1-1-=
257f99f551de@kernel.org/

Thanks, I missed that. With it and the option above, patch 1 would
not be needed at all.

>
> >
> > Thanks,
> > Chuanhua



--=20
Thanks,
Chuanhua

