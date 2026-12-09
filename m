Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8599606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NaR4I/e2
Received: by kanga.kvack.org (Postfix)
	id 19C2E6B05B0; Wed,  9 Dec 2026 12:45:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14CD06B05B6; Wed,  9 Dec 2026 12:45:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03BD56B05B7; Wed,  9 Dec 2026 12:45:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C14506B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:45:30 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 600F3A801C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:45:30 +0000 (UTC)
X-FDA: 85525171620.12.5E8A896
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	by imf01.hostedemail.com (Postfix) with ESMTP id 618774000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:45:28 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="NaR4I/e2";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf01.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.46 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796838328;
	b=JFJf9Grx7dAlI8tkahkPZ6MUK5j116Np8jpEz3x80DCyd84wMwse6eFxFr7f2asLj/z1Gi
	WQrY8mZZWnsLUEdp8+rk9iOhoyc2jzvjkf9wP+xbPEMzJTyh/HNGGeiefUWZui5Xi7LSKF
	EgT8BsLTlDkUiZD8cTc4py3eyGEtBm8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796838328;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
	b=qGYVDHbgAqAElqJVeAb1c4/f7Exj3PaKhYTu0TSuEXw8mYSNTEPF6sZ+YmaA0HRZo6Z2SF
	dYjQiTX7RZVK3e5bHAepQkBw1A0wN8yc/JjlVDuKXRRUXF3BQaEQEOwhBbU3s0Y61K9vid
	2tzq2X2zbncWRoqblClqVVsSE1ElN6E=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="NaR4I/e2";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf01.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.46 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c525b413cceso190814766b.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:45:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838327; cv=none;
        d=google.com; s=arc-20260327;
        b=AFsXbV/yj0dx6gIC7ZmguW8WsocTcbSW+94cY0BsxuU3GL43F6YGwV5Icrr6Kw1Cjk
         yUCUJjgi4+HwyetOhSTjMcfvf4HN5Rk9E6/jCTg5CDxjbPAkZohQ6iO6qmcVp5DBCUBh
         LiYxxPnsfr+umbOoP+HFK7ctWgsfJWZCL8R4k+4mASSq+7otORhDa8opEVFalyfWTEZ4
         KhPcjchsgm8Zh8P4+oTbRKJR16FhU307ZkWicgQKSFitjAf7giSjd9dFnlDZKCTOu6Rn
         hx0EMePQ61XMACJ14/CSkE3iHTIJjh8NP1FPuXLjLwLb59Wd4QGtsD8J56589cG++vA9
         0W6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        fh=b/U4OJ3L31YpiwlY1O6MTfjcmjupro+KmEK5xYj6hgc=;
        b=ZzOr5Qosr2Sg4CguZ8Z76a7BsnNlYf0+4X4uTUVbwH9c3nC3PBl5Ci1MmQ8OJ/muEr
         SmNDSR41WjmpjE6K47YXp3EblMHzOQDEoOkh++Yf3WUSxDEB5TKTKLwqlvGvDKfV8Jkv
         XFgORSys0UX8PPN8VUqT5YcnSp59MurrV9BdnfE93t8ZGsbDY/4SiVE35ffE1obuuroV
         qvUsm1J2tSUYvla19yJXLePHksDmgOX3JcwtiQgmEc19C9h6KkYmvCCLd4l0klYQUWGH
         8mrP21CIx8ImbpgEo84jHf8OYvY3GILZnV72M2I02O/9HjfJL0VM8deEiH9/liLXjGHa
         1fqA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838327; x=1797443127; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=NaR4I/e2FXIiyHW98tEfHn7uuaOXIUTdMyxyWg7BKZ2YlIV1S96sGRgOffLjL2ojfd
         5njA8Ni09b/HjD3HX6gbRkT2Cwvbml/gyFascj4QMmLsBOONumELTdeQTcSSgTzBrsNs
         8WoaKBmQ20DZl7mht7+AksCqVLqDiD6hYRNSCTeaIfkJyd3vu16ISNi6YBiPqdkMlDUV
         RGVGWzb3oosY1ZapbS8fp5T9sDh1g6DwCJ3LVsZQJc3jON2wlthWmvmb/Hf47S78snug
         N8OhncLQq05SFqgeQO3dkEer5SRuSXEU98H23IuyBXQQaIMY+PQlPoupzNUiMy+CV7Sc
         ae3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838327; x=1797443127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=LljWk4XJR4SgZB2BK/mMVel85UpsPg5k4uqXrzy7lKVYAvJifdxCWi6Bx19RrvLO/8
         6yPEl9f6X3ip9CidtgIQkIZg1yyl6dN+AHvCC5tR0f/HwY5uWNv/MTprdG444I+5OrQH
         qrM/e+2nfE7Awfm2bIf67/kff1FA9cRdmVe4VPou0jISwIZfvHgwk42FIqbfN0Q0h60d
         PHF39FD7ycmnDXxOIDgP43alCZa4myvQTy85VtcYXEG8y3T3/EbM3eEvbETxNDXMtdcG
         Kd9UoJXoZqAMi+WX1BX/B4hYVRwCKu9OV/cxHZvN/RM1YbwOsVOUsRxpRXp/t0GRnABV
         zANQ==
X-Forwarded-Encrypted: i=1; AL+hErE8w86KUX4WRpDXCudMbeCDrpW1LR6r0P4hHhZQsNB/ZSGys/SUJmvS4Tm7qzqJ0UwzOesgoDtcmA==@kvack.org
X-Gm-Message-State: AB4q+uETK+YJkC5pav93f5Y7o4AX+e6thTz+k3MwiW2p0JJJWhFjYwaj
	vyrKyjzJEa/OjsboissQurhlQ8NLq27AeWtPkmFasswWhJEMyEwyQiNerIutkYu9xdlqD2iBc6J
	JYQ07nnarsILT/LtuCyih3A7b/DRdUnptzljGQ2Pj
X-Gm-Gg: AZFdTZe2FzpRjnaYor73M/33OgOrt/B7192Gpf/Vw8Km3SQlLE+SXQM2qnfIBQv3XuW
	5AmhFqbFdymCcvJuJBIasRDQNJTylUqkXv+NkTCF1LE/xTAczkYXE4OtjtzC93mPCo/4R43+pJg
	YxT+CjH/aoyAbtZkrw/3NiXAi9re41tDkJ7eU2lhT3grnD7kJivndl+chOKwMmh7MsgfwMRi5co
	3u7vlkImM+KTO6AG9B7GXAlQajYBk6lO3ix6EBIFpxE/kgRrf0bJIbSZHFqL0eFGlJcNsUq+4s7
	lU4HJhsBZaUl2YLbwslrBl1fdSRXMnO3RNwvv9VpmsigA/hkOdPWoBhMxiB9L5L8xNRd2Y1xgTP
	IGIjrDq9fnQhB67pdw/MkfDh2VSJyMcd9QB/uvlZ3tkMkx93KFOr+GdzALPaq72pNmBTMzy8ilH
	LEmYLHOoYSstVlFk1y8pOmxHXanfCYDpRMzdLF4hAVs4T5klGNgTG3o6U1ZLMFQdNxibwvmMikD
	0XsbUPfUaGUj/LI1xFO4ET/2FcWvpbvUg==
X-Received: by 2002:a17:907:eb06:b0:c55:8f9e:ad18 with SMTP id
 a640c23a62f3a-c55965bbc23mr187453266b.30.1796838326415; Wed, 09 Dec 2026
 09:45:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-9-jthoughton@google.com> <sashiko-outbox-259200@kernel.org>
In-Reply-To: <sashiko-outbox-259200@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:44:49 -0500
X-Gm-Features: Aa3M54osf88nE0Xx-jlRmz2nZRSHosyDyhZ2PmU4mD82WaMsspTVdgxFVNFbaSY
Message-ID: <CADrL8HU2XkchWg3dVFi+H4AyZhQ7FVGA9nUKc4nbJ4xf4eV=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses
 without an mm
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
X-Stat-Signature: bzsn5dc8uodzfn4kc4dupz4fxzcxttr7
X-Rspam-User:
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 618774000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796838328-224851
X-HE-Meta: U2FsdGVkX18ue8rmBJv75pyPOls3Bp7HIMsfX2Snjlx5aWFfK2qdXJLfc0lLmvlAWqvsSFSjGbF6/rIeCnxUzlhJVvqF1P8uMyYfiNVmiIjCF5iXZYianZEQ8+8CTi182LaHQ/ge+rsA6PcPEplbwNVPrNXtrpE8MM8qCUWlQqch+3j4oDPBEIx+YFPvGVXpzAd4yFYXGHKjMv/ybfuR8yrARBMD3NmMqA4QMq7M9RU0U9kJ3gTsBbSw353U33lWjdPhMTGzc3VMLDdAVxC12bZBi48wBaaqpeCa078GPkhad2pSqthiU0DbpR20ZBcdUmCuI9d6VxcAls8Fw8FyFP/ThvFg56kWzYT4jcnQFExD2JtT97LU/6xp5gvjL+QuNGqcSJi+WCB+HLdp1mAdfaCqEHCbAsjccJzB6nugraNcZshVF/ReK6bzt1rbggGGJLUDGJG7+LTIosPRy0mCTBpqNXsDFRfKqVs8T6tmYA4NLOpLVL9gxmC2UPaCUDsWw9XyXEBg7r6A5BX4DHhw++m7CiypxFmi0LeGKbwpu/obOFWBYoXeUSc07VHmlrWvHcbgFIqnOUjlrasZJWcHl1XN0LutRg2tNiBXErYPmuv1U5eCyaK8CHntIFm5LLBoMAd/WkJK0dq6Ko+/R9TiAMZd8lG5NHQlaG33HNbNodqzN9bmmITZLjK8PoZoaGD4LSPf9rQarayYcG6KlOBrMJ4VWnoBRigPdy++ta8tMfmpSWHvw5c7QNzbT/q8mDw/b0gDJMwC5RT91gNtRIYDaqx2jQY7UPVblEjA9nE5I3HnnCJIV6imiWXeGJzHncD8fsrNIJtnbwkZJKdZzmf/BdZmwmvnor+u/wmrlRPMbvqJfH9wIAhPtuKvfBcfIdSnHqRbRm2tKPrjfP5/sJ/4wycyU/DPhgJlwl/3cKmT/Trw+yblOwoiHETwz77aIIJhEz/kOVWtSgjARTZq5kW
 3yhofhhO
 F6EbuwSj47ay+C69tkTzBalY+V+apcM9Tlvzy8cY/I4yLOcBri6arH4Ws+gyei8rZ0sALdqjraYRoEfwoYzTFyec+FeEkGNEwFaKZ5zk2wa6YyE78nI1cdXC90+AaEB5Rl/ES+d7WYsegpGKPupEMclBDSyrVsmmCmf+7RvkwLqL/7tyY+NaSatTE2TM8H1EqtNpu7cZmesb0ksynBHH8ZD29KansKPl1Kuq2vy9JqFMbpxA5mdLYeZ8ZiM+ri4D4dx2hjqXerrjU0G4++FA98KJlzYZDzJ8sNaASEmULsQhjr9kNCEgXm5+9/A6ZOaDnTdSAuj3hXz1lL+r87xluzE2q8+RobyqLHGqQP4xeLQnLlQOEB86L/VsXECt3RE+oe1n0SmJhTO58v6ljb7FDdRktO827QJJmRwFy4HkEoVgerHMlOT8rYp0T22zjHDTv5lO1dVR6JIDGisE+re1nVuBUcDcViT2sjQQ4sWf1qqKMaUMEvSegi1CyhhplFcHmmXxSyhwAreTmqzO8Xy1jGcOV12SDTrsXThiNG8k9occ1OWGp5GlEAMSgVZrMk72kLaiLPWApPvjJYNg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 11:54=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] uaccess: missing uaccess_without_mm() in iov_iter csum user copy
>   helpers
> --
>
> commit 8fcfcc51ba3a57d7c9ce7ad32ca5fdb886abcd66
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn on more user accesses without an mm
>
> This commit adds uaccess_without_mm() checks to strnlen_user(),
> check_zeroed_user(), and four iov_iter user copy helpers in lib/iov_iter.=
c
> so they warn and fail when current->mm is NULL.
>
> > diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> > index 61055cce3f421..1738abf9a6131 100644
> > --- a/lib/iov_iter.c
> > +++ b/lib/iov_iter.c
> > @@ -204,6 +204,8 @@ static __always_inline
> >  size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
> >                           size_t len, void *from, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       if (access_ok(iter_to, len)) {
> >               from +=3D progress;
> >               instrument_copy_to_user(iter_to, from, len);
> > @@ -277,6 +279,8 @@ static __always_inline
> >  size_t copy_from_user_iter_nocache(void __user *iter_from, size_t prog=
ress,
> >                                  size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_inatomic_nontemporal(to + progress, iter_fr=
om, len);
> >  }
> >
> > @@ -296,6 +300,8 @@ static __always_inline
> >  size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t p=
rogress,
> >                                     size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_flushcache(to + progress, iter_from, len);
> >  }
> >
> > @@ -451,6 +457,8 @@ static __always_inline
> >  size_t zero_to_user_iter(void __user *iter_to, size_t progress,
> >                        size_t len, void *priv, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return clear_user(iter_to, len);
> >  }
> >
>
> [Severity: Low]
> Should copy_to_user_iter_csum() in net/core/datagram.c and
> copy_from_user_iter_csum() in net/core/skbuff.c also check
> uaccess_without_mm()?

Yeah probably, but I'd prefer not to change net code unless I really
have to. I'll leave these untouched unless I get feedback otherwise.

