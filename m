Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B22CF606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GGKeCXMW
Received: by kanga.kvack.org (Postfix)
	id C88946B08D9; Thu, 10 Dec 2026 12:02:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C5FCA6B08DB; Thu, 10 Dec 2026 12:02:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B75916B08DC; Thu, 10 Dec 2026 12:02:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 941426B08D9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:02:46 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 277AAC07D2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:02:40 +0000 (UTC)
X-FDA: 85528692480.18.DBC50A3
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	by imf22.hostedemail.com (Postfix) with ESMTP id F2F8AC0014
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:02:37 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GGKeCXMW;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of glider@google.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=glider@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796922158;
	b=DZgpLRZOwx0jc6KDIwF06sMiZ3hr/nfd6luRQv0GLoJ7CEBJxKbfB3dY/rPnZmiR3zzfM0
	PcRTBR8TSxPX0qF3YcjtAaAQFgpSjNMlO0512P6ZqrjmaQqVOe0kD9UN5cXL/Vn8auEDOl
	tGDp1OGCaqK7Wl+6lhGl1CoKS9Angxs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796922158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
	b=E0ZFAlP99u4HXfzXYq6BI0k3VcgDFUk9bcAZDoYGUjrN84I5fIVZKPFdN+Z7ORMfXdDZ8a
	Cy+FyTixf/njVDC7EYspKPl24C/O0qEyiXZ+728wZVT2qxZt4B1qR6yAT838c2QjyaT09W
	TOWgLY3wFiEHJBlCNLhboFgQBP+NhwA=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GGKeCXMW;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of glider@google.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=glider@google.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so117857c88.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796922156; cv=none;
        d=google.com; s=arc-20260327;
        b=blVTghh8LsaZt4H79qbk0PPfE0zNyqUVY+dFePKW2A30c3nI/tkBFScznWHrsbphta
         SmyBwuCE8GXUfoo7ScArvUXU5cc79FRAOQgBgdFH7939vCvqtSQNMh98wSbHPai3F8HZ
         GR+LbV1DWbGbjp8sammVRz/c4YfJtmPfUU67R6NEWJwTRvqIhQv5dtTac41PrvEjBHM+
         W70TbFYFvYHLvNJ7gcN5AyIDp/qdVNT/72skSisPyT+5H9ph+nk0VnglHxijn3p7nDrf
         xIoBn+SG2S5d/xNwwsTVGkd00vmBde3UoqHEouP3QYc9uO1zUWYsNHp5fJKz36wNzjrs
         vT2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
        fh=RhZ7/Rj/HUbLlEWgMw/oCiQ5avZeJ8ZpG7h+Isdmcco=;
        b=dBa+iForyWraY+Kz1mYy8zAjj/p9UktHZ9Rn1UQEr37El6Lr5PuwUvfYFnMtd+cqA4
         +bMLKv3P8NunVJN6YdLFBuQRPmvpUs71qh+lK51BI+hEaWzxSYFzbECjeyWuY6T4m/rs
         KxAJkBgd9bOZqW/hq/Btvb28IZ6mGj62mb8KQWIftnoezxAY+8rDabynnM1ycomFxmxP
         cwKitpFL//vhpMx4ZxwZqF74gteiphPygUUgFiWscDppQ7g4CjdYXiNZuOeIbcwniMf8
         4XRPKBRDkbSrvWbSdN7/wdoHgjz0ogkTN8LoxSvEByuuXUQbu4/+/wP18JlotsQ/+qbu
         255w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796922156; x=1797526956; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
        b=GGKeCXMWdb2P8WR4Pqax7olYIWSUcCMyQPXEDPj3f8VCxVfJoD6cZaX6IgStW+Z+2+
         D4MRTtsbvhTIibVMvq4hPK6RKgzUBEeThqz7e5LDuo1wcgT/LlSZBLN9GU61q86kJPnn
         WmilTDuSb2n+gcKJUMcUWeq2LFqLxuVo1V1ftXbh23kK6bBK1vV2RglL3YcKTFCzxLMD
         T6K7CzidspgGSNULaUxo5RaCdOU56mN8hM8mz1Hj2GJxKhZiw2BlqLLiEetfXaYirBdG
         ukY2Dpt2ydE9nmuDgHQlsgJShU/kcnNJmSIye974XHoD8zRj9CiuIBTHOy3YHPy1WeJ0
         kXfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922156; x=1797526956;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
        b=vgpIfPq10BPYX2bktHbKw2+lx73HjwaKWD6EZ0K82+xtdJfF8l91xNWarfWZpBUCrj
         YwMdZHRFZ7+nVfnJBUhJUqBM6H8E0HX5cXGYsxwMd61O7FmL7XWa8phdp6gtbpnBIvCi
         hHP0vHuoDN35XHEBlkzWPeOIEUdUDxgFeFIkYLOLLdBUUR69xSrg/5M8WQmaXJlDtvwg
         38P/9TsOKNLpMJCG0q/Gr1bK9bo6yvw/7oZn8B2QcPP15CXe2CgAusA+Uv2WWURWzBw2
         YUVUY1eEqCzVq6gISW6zjPxW87Qkoe3+eL6wrsojhxwJ7jRpIJZiflikeeGvxNUpbkZe
         IpHw==
X-Forwarded-Encrypted: i=1; AL+hErG/0EpgqekgeYJeSMcSiL5vyBY93Triy28cx4W9ClvTdGUcJVPgo6AeZk8Ef/K2tQVqnUyVLTlZyQ==@kvack.org
X-Gm-Message-State: APuU4Z/uROnG+1DerM4gvd1rslYGpGl2a6V+uINgLHlKqHEMrSPj8PKQ
	QcEeAjyhBxz+Rpg7lrZG4XaEBa7a4vckEHyvqJCYiajJZ7Rc/zO6Bq+CYvBKCLB9u/9iKgWc5xA
	u8d/fHuD0xsd+fyDgajNzVyqQsD1/dAgC/molb+Md
X-Gm-Gg: AZFdTZcdkxTH7Qr2wtJO3jvyDtmT/v81FM7JQwZhY82RGwGDH+4XhcLfeY+Yr1bWhFn
	5DYf58sud8JK9MU7+5tcU5GDeLNNjrdZuz7MhapENMCoSp9SlQa4U4vnIKKMvlHd8DyyXtKXXIs
	nSytGaJAIZXuJxHaQ1TCuTSqRwIDMeGMlCpDTadK2VRjffmHHuuZOGZCqC/RS87gMh6KgNbNmeu
	972Utm7gP0Ji3rAOlQ/AojJeVWTsX23DqqH73vmX5w2LdTa7rpG0O9fvZ6jSxE5yqsrMrz7RET7
	Phfh9GZRv6vPFysVpg0MjZ3gS/Rs9fuR6PSIhJsNkJoFCgkkuodzqi9jkQBKzGvSq5ektIlg/o2
	5fymPJ1IADAPZZv6tpc53q46VW9/vHVbwjsEoGSpdlUdIomuRwgBbC6U3mHHhkE9cPzCE2DY3yC
	YVM8SuO+dRtsQLsw==
X-Received: by 2002:a05:7022:29c:20b0:1b5:7477:ff7d with SMTP id
 a92af1059eb24-1b614dba885mr191330c88.15.1796922155707; Thu, 10 Dec 2026
 09:02:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261111092231.2027735-1-arnd@kernel.org> <CANpmjNP5p-N6v=GiETYQMxgRMsOgKOdUjDCxSHj-6=pa4NkA8w@mail.gmail.com>
 <20261111102314.GM1779021@noisy.programming.kicks-ass.net>
In-Reply-To: <20261111102314.GM1779021@noisy.programming.kicks-ass.net>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 10 Dec 2026 18:01:58 +0100
X-Gm-Features: Aa3M54omxKVwcFoebPxn9D28DYR0CVRK2WqbuIbL-wIuQPd2jtF6JmIfwJl-mvg
Message-ID: <CAG_fn=UwSxRK1mHrHm2QJTfpJc8xB62vJz8XSVZoeJ0kBF2o6g@mail.gmail.com>
Subject: Re: [PATCH] [RFC] instrumented.h: mark instrument_write non-const
To: Peter Zijlstra <peterz@infradead.org>, Arnd Bergmann <arnd@kernel.org>
Cc: Marco Elver <elver@google.com>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Aleksei Nikiforov <aleksei.nikiforov@linux.ibm.com>, 
	Andreas Grapentin <gra@linux.ibm.com>, Finn Thain <fthain@linux-m68k.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: F2F8AC0014
X-Stat-Signature: msrma9zefasfgawos6i3yh84t87q41f1
X-Rspam-User:
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796922157-937998
X-HE-Meta: U2FsdGVkX19JIawBv3PJ2iMAG5YuHd8ainQ8cWXqRdr+FhORmQZbEaJWkrn0iT2cvigZlrSZqiKRzcBDwGVDiZoT1gckIrdV+kVjg1G24tAvZYjJqLzmfJeeSthf2c+dumFxo8Np00NLbY6gfBQYtaq7Qg1IwsaKkW0vmtX5uDDc3+an9xIFGWawSiA6QLcY0UfIob2EPUmn1jErq6BcVfilQ/pXuZA3x/J2dm9jYa54sdVjnpvxjBIMugOM/0hpWN4AdDMUSx0rU7KwI1L3xQ5JRAtuwq2jVCDPhXhbVAWgOdvJw+WfUboIW4nBotR1FE5wyBVf7Qzs0yPDXPImFpP7oozptw1dFgASVxcdj5BZ82xbpfCW3E50kD8BBdgNhWLCvxTQm/D3rXpKPL8bBVQzMUbvky85+GLLMnDMI69rHZUZzvsU2/Mlm6CkGXFRufdxCWqWKQeNKG7sc5MvrLFbqZ37v5rG+Czk2PK6xNhM7Goz5BZKHoPPfcjKQpZI12gH8llEg+riyIj7OjnKUHKVZRmekNZxDmz3S9/cYTyN467KcVu8gjdwVhA+KSJCo2bETq8F7f1KGyaLeo0LbyXzROKBF2cDSZX3beJsFe1Z/Mj2nA+hVmVG38pHnC9crcgKKfBw7tHEk7JtUy+tjbfc9VYGngcab8tpnCZUYVLUHnid2nK5pIIphf7CxRjaq2Yp1NPKWu7oHb5f8tUzjwOLqF3ieta4pN8Q2OkdKsDKgeabSo03uB1/EJvVYbpOITROp4nkk3wV1tKqqfnboOZxdRV6bQJjvB+O09NPvj14H8NpnI+D0S3OArZC5aiuVZCzb/JufnRS9NWogMg0WnZSiZBNnRrT6P7jzAjXoB691JhJr8IUZHoTXyJGlk7OSCUU2ywsrX2WAbe0JkwVUE31AowYPPCtap3/LsPdJ9B81owHsqEFpuil1kQtzcx2CanIuZU2GrxxRufNeUV
 72HqGoNW
 bZQHtwOnxyu0l8G4MCYtR0WE8qably/fHZ7BOzH+617h1xYPE4cxbps/wsf5BbJYHDR1nSEwNYxs4TNILuR6dgV5m/iPOSayzJjw2PDwqQQi60L8GP2qf/D8rlWiIgIGa7lFNr23Ig0V5C3IXPqhSYMDecIJvwTePsWP+2YB6bzcAngulejgDvkBHTt4biSfHIGzJjjsD/gvGjoM1V3UMQVJcUZ8oVoSIFl9+RNZxoDwanxqQh5Yu0EnMZn5V1y3+lv33IkRSvyywZTARRvP4PEwH6X5RCqyldJRhJDZowAZOAUZBMoR35kqt1b43Jg32o671ohZQ31kx9Y0O9qWWDJUylccVrjzQXX/htHvIXaVS6RC3fa2s+WsLtOtA4hfthv+4IAf7Zjd/SKcOgAyi0wdDrWHTBewkuNejs6bHz3VUMLhz40wvvPYrJKtl74wSjLo35YRFgtGngHSL5IA/XOdCmumxrN4/KiRFWxHjRXyPe8+6sV2sTcBhu9hspLKmn4JFSDEEs4N4FXNAh4LYceSR5FT2M4umA9pjBIGZjp5cmt3RpY22W5TxLhjN7Rd4rwXmzTmbAlaCqjoSOguNVZV+EDni93efTF4v
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > If there are no warnings that appear because of this elsewhere, then:
> >
> > Acked-by: Marco Elver <elver@google.com>
>
> Yeah, this looks sane enough for me too. Shall I take this (after s390
> acks it), or do we want to have it sit in a CI first?

I think it's fine to take it, but maybe we need to spin a non-RFC
version considering the Sashiko warnings and Marco's comments?

Arnd: can you please also drop const from
instrument_copy_from_user_after() so that it matches
instrument_copy_from_user_before() and instrument_memcpy_after()?


--
Alexander Potapenko
Software Engineer

Google Germany GmbH
Erika-Mann-Stra=C3=9Fe, 33
80636 M=C3=BCnchen

Gesch=C3=A4ftsf=C3=BChrer: Paul Manicle, Liana Sebastian
Registergericht und -nummer: Hamburg, HRB 86891
Sitz der Gesellschaft: Hamburg

