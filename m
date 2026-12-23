Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C586606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 15:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6P4cePJ
Received: by kanga.kvack.org (Postfix)
	id 168256B05B5; Wed, 23 Dec 2026 10:48:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1198B6B05B7; Wed, 23 Dec 2026 10:48:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 007836B05BC; Wed, 23 Dec 2026 10:48:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B83676B05B5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:48:50 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DAE2AC0853
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:48:46 +0000 (UTC)
X-FDA: 85575680652.10.430B363
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	by imf22.hostedemail.com (Postfix) with ESMTP id B6D45C0014
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:48:41 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t6P4cePJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of francesco149@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=francesco149@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798040922;
	b=ODPtKBWFj7Lt5s2AA7T84fdW/qQEMdsuqwrX1bWAjF4arINR5wUWnbZ2zh4fN7eouxu58q
	qvPyfFkxWN9gDnGRoTuqXUgDEhoIYQU9lTXyLMNknADpLVkym+vDYeLGqhP0F7FGAQyku2
	PxdmUbb66ujycmgfOYzsjHeDdES2nHw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798040922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=vOdwup1eROTcSYW/SOLGJJdLwTOd677EIFy28dhOQi8=;
	b=mzglJF/MtHqfD58qyKntRqAhaasBcF1tF+Tky8l7PY01RP7vyReV+axuDPS/tQXpljGezs
	ANbzz1iCN8BjnZosQg4q/wV19JeCnfhHZHgBWbjn3e5k813LHozx16COs0E9ux2znhSEBI
	3Z7tx6Pm595wJMSP+JkpY/E8DmlC/b8=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t6P4cePJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of francesco149@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=francesco149@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d01d7e090so1287212eec.1
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:48:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798040920; cv=none;
        d=google.com; s=arc-20260327;
        b=n3BTD+nm/O2ielZ0W0woQG83ieoD55cKfHzgn2yUMng8ZViAsNb6iLckZIegPPWEn0
         azrapBkZrgea3K4qEW6asPPuFJyqeh5A5G7x9dFZQCxEm8CL5GpF5bjE6n8B+ykhEPrD
         b3wTQw2ZWzBNtK+plgHgZa1Elv39F+kOFW/wzXuBg9uUnKt1i1Row7NVj2NRqzvPjhb6
         N78F7M7L1Bzc7J8nNj4Oqi2v+75bdNcALmp5PhkQ27SYfLkQuuUCbpgnkq6iAiXIQxAm
         NY6Ei6DTbqlWPv1ehOJJjYW47qKRPmyUmSyJXt20rUxYbBykn4W7hyOrYPeV9eKeJdwx
         AmkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vOdwup1eROTcSYW/SOLGJJdLwTOd677EIFy28dhOQi8=;
        fh=+sucIde/4VTAyYBZDIJ866FGT93376SEuVd8Y+wRVFU=;
        b=NohpYlV8dnc28re7jKouwt+XLUkQe3X5FIHnyvYFE5x5Nw09T+X4apCeOGBZ51ux5m
         cpKumB2/ciuMnhgRxImTXk0cMe6GP038rJRurbt7vs9sJkgVqWJSjb7PfrLkjsR0i+Jc
         Q0t68Em/XadZc+ZdoPyvsm6lhrAvZirD2sCh8N5zgrXmQW8JhuQlIzbPe41qNNtvRKS2
         NvBj0dPoLgpuvlPlpiac0zrIbdGp2y+9GVD39rM3t8GsGr21An3+PebuD+DkJU2G7WDR
         YaXMQ59Vyi5q7xlE3nSq/6BOZSHG7t3tMlkJ2xE0m6keK7uZD302uaWKwfJtBtpBXPAs
         HD9A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040920; x=1798645720; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vOdwup1eROTcSYW/SOLGJJdLwTOd677EIFy28dhOQi8=;
        b=t6P4cePJzH5748DldC/jBnP7PLHWQllTvwsJhtcwWn4rsooSq/KqkKJOr7gCjf/Rj0
         N8c19+nzQ70SQF7dvU7wW55f+qmBv2A7yCWjNgV7g/ws/XzBaVm9jrOzRK8EnR7nt2lS
         AZzj/hs00NpKGFYzMACpcvwyI7C3Jb4KNLSSqg3Aatg5jCpteFueOb4tNUUrPepuzavL
         6l9bLXBHA96K8OirqwWL3vzJvGSVtc6piqK7bX8D+EnrKTLQbKkLVVRUgI0T1F2MFAsq
         omF6b2FW8b/3oAdiYOyjHTD463NQ+d3lbR3aGYNAUxPzZEcGTSoK8gh9i+XkkacwbmM+
         bspw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040920; x=1798645720;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vOdwup1eROTcSYW/SOLGJJdLwTOd677EIFy28dhOQi8=;
        b=S8QBd3+9JEJhTr4IkSUlM7kobvUkjbc9keuMQ5odzkw665Sl1Ewuyjx7Z6ObPc9Xwx
         G1QPfl8voqanYcrr3ZINAXHYKyTmrk6bHLFtkrby/HJupCYVEITdfY964WajjRUyHiYe
         p7T4jQevs2F8Z3MK2YtBaDOwAt755aYRAtBDuCwunRl5eWo2eIwNfe6JPXK8N9XvRvJH
         TmuoLwky22Y5WPKEMgqYyYcz+J2jx7+vGYOIfmSoicDROrvgudplypAnhateRsugEo1E
         BEq8+TeY8Z/nchx70w9awzz6Kbt2DjSlTP+G6NqxKNINxxnmdNn+BDy73iFlxpyGMCot
         cVXg==
X-Forwarded-Encrypted: i=1; AL+hErE40o2r44NVmoZW0Jw5fG0P9ThwjluFKbuhVKODEK3oRRcnFolw47U0bzRbid+bM1ImGgtXRxB6gA==@kvack.org
X-Gm-Message-State: AB4q+uFdGLpkjgwmYcA1Zjccrgi6XKVwlxi2ii7ZJUqH+vcFCvzbwyKa
	F3PlvJUQEsxJr6tA+IBCSjT++ZC7Jt2RUIEO2qbDHikbGjQJrLohHs4mE4qVOaVs1UuP5h2yHI8
	jjQGJcdrGM0WZtPxxloZmbqczxTau84A=
X-Gm-Gg: AZFdTZeroO7v3deYo6SdyLuWjQV9fnZYAr92vRninNnXnfj0fiM1UdhVJxcZ94v8RUn
	CJv20V1OF+EjAeSuqKxUN4IAkDji/KYGkBCMAWNc2mHxnC302RjxGTgNFUumSc7D9ZEmE3nsgdh
	O2cjllhpHx0pAAK0avOmaJatOWZW9m3MFo60cPu7sK1zQPwea9HzeB5PCrzWrhX+IC1Jz1iHHHJ
	8WaXDJDFbhli4ISt0VmZuJsXH+tp0vFGcm7BsTpaUqwOsFhaPRMspgDQsAHeJz2MQIhuezyOW+B
	m9nEBy35rwLU0qnhgTICaYWEcn2/1jjdWDcgml0Nc+f4ALZHZmUfBAREXg0O7c3GTpQkO92Br+r
	YuQINKIL6iRqvtL2uykcgoKdKdECm+p1sZMhYvUWSMpIjAiVLjBraIkzG
X-Received: by 2002:a05:7301:dd94:b0:389:f4b7:eb47 with SMTP id
 5a478bee46e88-38ad4b28864mr7305747eec.16.1798040920090; Wed, 23 Dec 2026
 07:48:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Francesco Francesco <francesco149@gmail.com>
Date: Wed, 23 Dec 2026 16:48:28 +0100
X-Gm-Features: Aa3M54rCnk4L0DiDVLObCCTAvlBEunDaFQ2rXaSIHfRPLq2hjFyPFC7fGDpcY1c
Message-ID: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>
Subject: [BUG] fs/proc/task_mmu: clear_refs loses soft-dirty tracking of a
 page under migration Attachments: clear_refs_migrate.c, fix.diff
To: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
	Tal Zussman <tz2294@columbia.edu>, Paul Gofman <pgofman@codeweavers.com>, 
	Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="00000000000055e7c406634f06cf"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: kfeozh9eopgaqtci7oymi6ht45d9i5ns
X-Rspamd-Queue-Id: B6D45C0014
X-HE-Tag: 1798040921-463872
X-HE-Meta: U2FsdGVkX1+7w5piSuSJW5wVcNOOG5Q8Xzz7d7rHbiM9ugg4Gef0vpcQ/8B3gOYxF+rUeoZ8+9RLa91+OlMWI2enOQmpewW6jvVpFkKlulvEsASP3NrSBErl5KJmHJ6LUpDqYnURK/lo9J+SR3OAUTV5ChCKxh468njxC0GpLjcRrawHDnyK/86e7wsA6cQOA0Z2efHAVRIZVqDFAFBo7UaVVY+adP2I+gW6mCZQWRoxNsKLe2UTDPXW9GtSJXcN68kBxbZfVPK8kLAVXjDWjHTKXFc+c1RVcTgqg920I/09hk00JfxojfS6SbTnX57YJ82hMEnmsAYLEeaVqmSDg2bbRIITZa+x7uOvBMy87f4V1WqY7tdZCbRIjisPyNZW2cgILuLvS7HJWMqkauSet3thrQcSmrBYRRI0DUe6CCEV2RHDJbMb2L63T+IcgJE3iqaZKeOlQwVv+ON2e85qTEPZfmLDGwOr9Qd7Q89lC1bHTNVRl0zww6oQzQdQCSOf7RB/ZNwaBjPYC3HdUk3NM21a6wxwb0B0gqvtGJOCpGZQ9qRa105yAwyDXZkHMgR0M7dpyC53FvbC+fw8gBKMONroilyIqDBcvgetNVBZZiNGgJ7MAFreoGRxM5YqG4r6cS/n7sxgDl5yK/F6HlULnhUItug91WJW6mCGzvvZgS0yQz++QZs6barrNQu4hJA9VOEQNNkqR08MSY/MTs5KuxdwKEDPZvvfC1zRtyIpFPfStHz7l5x5jsbeOlAtDeB9gNxCxqF1FNxH2SLgDxgHAu5FC93OaLpfa7R1CFYfQ4wpFusWSL24AcI9wxusoJY5R8QfE74h8FAAmGOy7BQ/+MzyNldmzvJuLjWekwpJR6DmGllTG/UL+6QjP1Q9OScg8IOQyaANjItfczzqW2IJL/f/vDBFAQ5rRngmz32HiQwIJ0nv8W6KMQE0pm/mB90WeRhDJE05yiMfKT/MfRb
 lST+b1xP
 SMikfHMIa0+7FhoD9yFk537JY/1xaD7XjGs0ndSGdXimMsgCi43zS+br1vC+8MFBwvfdDQs/WnyCT5jw42kLIfiKhRSF+92pbMOE1gOUFCdO5aIhSCCvEvjbBOkCdXpnhP4II88SN5RlCiId6nTzzcBufcpWVbLhbMc78I9NUyUD64JG5FCiexNQvmArH6OXgyHVxGs3WKosRZaGtTZJAjBKZR1kymR4CjJZT7fNLA7aJvHBlerinfwEy2h991HJYo70dYo4aeqoH+uOc0FRiMbS6/c3YtHSsJcxgRO2gkMeiewAFvVkzW9Vs74V08vepiYv4C7SVSMBilZP8yKD2nMtJ5TWwPkovE9q/0iV2xL0UBH3WbpWZObs62UcohjDpVr5gqUHABMAGfaPZ7JT+qlmbNIpni2IJOIY22ioWQsVE2ybjF26TZ02CBdPHIje8R/Yp+3XkwrFzpO5LCJndJibwjNHWub5e4pa0andQgfIXsz+u4cK53ZG25mOhoFZxx1h7GC1zHUQhyRdlfJrDFFFsPPUzMomodE1NcshSK1o7RG4jCkod0KQi5NdGJtPlKZBuQ0hKbvj7gwKj7fiqewvc9FmAYVqr39AKLGM5LehvEbUIDZewT+3yyUnfnldpGi5dkVmfqs3wRVbOjt1wjw7s8G+UE8fDnCtKAObgDMARkGK6zWzqGkhsoHPWuD9n6Cq4uRrK+HpKiyVeusXsvQHA9BRzrgWG2DVl7T7+/4ra0HIeSNjMlJFjyGef/pw2ddP0xTM16f3g/C/jzqQgk0IN5LMBmD9EigahfOTBxtM5Qp5h8EsWzPkZBfootvZL3ngwm3PTcaMu1W7+xu+ZwJKN2z4p5JwtFmCf86Uar0LDcz2iavdCtsx4BFld731T6+cCUfVXlU3hH+BBk0eaf+oPcqm9QKprCkwQEnkb38DWSAbVK+U8GhdnOAeB7j/2bV7Ez916hEUsTcgy9rfwtQZ5vhvi
 zBz7qqpL
 eZ4AnM3k4mLFgTN/r7GwDhpqhhpEc4UGBkcty67wvP2YwaAaL1bA0C6i7N1eMRluqtNC07yoLkyIgKzIqosX0+NTtHC6ZtQVlV41sxJ7BqFn4I8mYbWYILRevVZVfa8uKrJrSw8OeQazyZwRI4RVdUgpdAI6FxGKtsPRhX+diPPkG3EgJa+DNQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000055e7c406634f06cf
Content-Type: multipart/alternative; boundary="00000000000055e7c306634f06cd"

--00000000000055e7c306634f06cd
Content-Type: text/plain; charset="UTF-8"

Hi,

writing 4 to /proc/PID/clear_refs while a page is under migration can
lose all later writes to that page: the soft-dirty bit stays clear,
until the next clear_refs. A user of soft-dirty then misses changed
memory without any sign of it.

Cause, as far as I can tell: clear_soft_dirty() write-protects a present
PTE, but for a migration entry it only clears the soft-dirty bit. The
entry stays a writable one, so remove_migration_pte() installs a PTE
that is writable and not soft-dirty. The next write does not fault, and
nothing sets the bit.

It is the same problem that 0bd74db2c585 ("fs/proc/task_mmu: downgrade
writable migration entries in PAGEMAP_SCAN write-protect") fixed for
PAGEMAP_SCAN. The clear_refs path still has it in mainline.

From reading the code, it became visible with 055267feaecc ("mm/migrate:
preserve exact soft-dirty state", v6.9). Before that, pte_mkdirty() in
remove_migration_pte() set the bit again on x86. I have not tested older
kernels.

Reproducer attached: one thread moves a buffer between two NUMA nodes
with move_pages(), another repeats clear_refs, write to every page, read
pagemap. In a two-node QEMU VM, x86-64, 20 seconds each:

  7.3.6 (Arch)                  684709 of 20193280 writes not marked
  mainline 204d9a62039b        1038076 of 23494656 writes not marked
  mainline + attached fix.diff       0 of  7909376 writes not marked
  any of them, no page moves         0

I first met it on a normal desktop, single node, while the kernel was
compacting memory: about one lost page in 4 million writes.

The attached diff makes the entry readable, as change_softleaf_pte()
does. It was tested only with this reproducer, with CONFIG_DEBUG_VM and
CONFIG_PAGE_TABLE_CHECK on and no warnings. clear_soft_dirty_pmd() has
the same pattern, but I could not make it lose a write on x86:
pmd_mkdirty() in remove_migration_pmd() sets the bit again. The diff
leaves it alone. Feel free to use the diff in any way, or to fix it
differently.

Disclosure: an AI assistant (Claude Opus 5.6) found the cause and wrote
the reproducer, the diff and most of this mail. It was hunting a random
failure in a test tool of mine that uses soft-dirty.

Thanks, Francesco Noferi

--00000000000055e7c306634f06cd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi,<br><br>writing 4 to /proc/PID/clear_refs while a =
page is under migration can<br>lose all later writes to that page: the soft=
-dirty bit stays clear,<br>until the next clear_refs. A user of soft-dirty =
then misses changed<br>memory without any sign of it.<br><br>Cause, as far =
as I can tell: clear_soft_dirty() write-protects a present<br>PTE, but for =
a migration entry it only clears the soft-dirty bit. The<br>entry stays a w=
ritable one, so remove_migration_pte() installs a PTE<br>that is writable a=
nd not soft-dirty. The next write does not fault, and<br>nothing sets the b=
it.<br><br>It is the same problem that 0bd74db2c585 (&quot;fs/proc/task_mmu=
: downgrade<br>writable migration entries in PAGEMAP_SCAN write-protect&quo=
t;) fixed for<br>PAGEMAP_SCAN. The clear_refs path still has it in mainline=
.<br><br>From reading the code, it became visible with 055267feaecc (&quot;=
mm/migrate:<br>preserve exact soft-dirty state&quot;, v6.9). Before that, p=
te_mkdirty() in<br>remove_migration_pte() set the bit again on x86. I have =
not tested older<br>kernels.<br><br>Reproducer attached: one thread moves a=
 buffer between two NUMA nodes<br>with move_pages(), another repeats clear_=
refs, write to every page, read<br>pagemap. In a two-node QEMU VM, x86-64, =
20 seconds each:<br><br>=C2=A0 7.3.6 (Arch) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0684709 of 20193280 writes not marked<br>=C2=
=A0 mainline 204d9a62039b =C2=A0 =C2=A0 =C2=A0 =C2=A01038076 of 23494656 wr=
ites not marked<br>=C2=A0 mainline + attached fix.diff =C2=A0 =C2=A0 =C2=A0=
 0 of =C2=A07909376 writes not marked<br>=C2=A0 any of them, no page moves =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 0<br><br>I first met it on a normal desktop, si=
ngle node, while the kernel was<br>compacting memory: about one lost page i=
n 4 million writes.<br><br>The attached diff makes the entry readable, as c=
hange_softleaf_pte()<br>does. It was tested only with this reproducer, with=
 CONFIG_DEBUG_VM and<br>CONFIG_PAGE_TABLE_CHECK on and no warnings. clear_s=
oft_dirty_pmd() has<br>the same pattern, but I could not make it lose a wri=
te on x86:<br>pmd_mkdirty() in remove_migration_pmd() sets the bit again. T=
he diff<br>leaves it alone. Feel free to use the diff in any way, or to fix=
 it<br>differently.<br><br>Disclosure: an AI assistant (Claude Opus 5.6) fo=
und the cause and wrote<br>the reproducer, the diff and most of this mail. =
It was hunting a random<br>failure in a test tool of mine that uses soft-di=
rty.<br><br>Thanks, Francesco Noferi<br><br clear=3D"all"></div></div>

--00000000000055e7c306634f06cd--
--00000000000055e7c406634f06cf
Content-Type: text/x-patch; charset="US-ASCII"; name="fix.diff"
Content-Disposition: attachment; filename="fix.diff"
Content-Transfer-Encoding: base64
Content-ID: <f_my0b38gu0>
X-Attachment-Id: f_my0b38gu0

LS0tIGEvZnMvcHJvYy90YXNrX21tdS5jCisrKyBiL2ZzL3Byb2MvdGFza19tbXUuYwpAQCAtMTYz
MCw3ICsxNjMwLDIyIEBACiAJCXB0ZW50ID0gcHRlX2NsZWFyX3NvZnRfZGlydHkocHRlbnQpOwog
CQlwdGVwX21vZGlmeV9wcm90X2NvbW1pdCh2bWEsIGFkZHIsIHB0ZSwgb2xkX3B0ZSwgcHRlbnQp
OwogCX0gZWxzZSB7Ci0JCXB0ZW50ID0gcHRlX3N3cF9jbGVhcl9zb2Z0X2RpcnR5KHB0ZW50KTsK
KwkJY29uc3Qgc29mdGxlYWZfdCBlbnRyeSA9IHNvZnRsZWFmX2Zyb21fcHRlKHB0ZW50KTsKKwor
CQkvKgorCQkgKiBBIHdyaXRhYmxlIGVudHJ5IHdvdWxkIGNvbWUgYmFjayBhcyBhIHdyaXRhYmxl
IFBURSB3aXRob3V0CisJCSAqIHRoZSBzb2Z0LWRpcnR5IGJpdCwgYW5kIHdyaXRlcyB3b3VsZCBu
byBsb25nZXIgZmF1bHQ6IG1ha2UKKwkJICogaXQgcmVhZGFibGUsIGFzIGNoYW5nZV9zb2Z0bGVh
Zl9wdGUoKSBkb2VzLgorCQkgKi8KKwkJaWYgKHNvZnRsZWFmX2lzX3dyaXRhYmxlKGVudHJ5KSkg
eworCQkJY29uc3QgYm9vbCB1ZmZkID0gcHRlX3N3cF91ZmZkKHB0ZW50KTsKKworCQkJcHRlbnQg
PSBzb2Z0bGVhZl90b19wdGUoc29mdGxlYWZfbWtyZWFkYWJsZShlbnRyeSkpOworCQkJaWYgKHVm
ZmQpCisJCQkJcHRlbnQgPSBwdGVfc3dwX21rdWZmZChwdGVudCk7CisJCX0gZWxzZSB7CisJCQlw
dGVudCA9IHB0ZV9zd3BfY2xlYXJfc29mdF9kaXJ0eShwdGVudCk7CisJCX0KIAkJc2V0X3B0ZV9h
dCh2bWEtPnZtX21tLCBhZGRyLCBwdGUsIHB0ZW50KTsKIAl9CiB9Cg==
--00000000000055e7c406634f06cf
Content-Type: text/x-csrc; charset="US-ASCII"; name="clear_refs_migrate.c"
Content-Disposition: attachment; filename="clear_refs_migrate.c"
Content-Transfer-Encoding: base64
Content-ID: <f_my0b38hi1>
X-Attachment-Id: f_my0b38hi1

LyogY2xlYXJfcmVmcyBsb3NlcyBzb2Z0LWRpcnR5IHRyYWNraW5nIG9mIGEgcGFnZSB0aGF0IGlz
IHVuZGVyIG1pZ3JhdGlvbi4KICoKICogICBnY2MgLU8yIC1wdGhyZWFkIC1zdGF0aWMgLW8gY2xl
YXJfcmVmc19taWdyYXRlIGNsZWFyX3JlZnNfbWlncmF0ZS5jCiAqICAgLi9jbGVhcl9yZWZzX21p
Z3JhdGUgW3NlY29uZHMgW21vdmUgW2h1Z2VdXV0KICoKICogTmVlZHMgdHdvIE5VTUEgbm9kZXM7
IGEgVk0gd2lsbCBkbzogcWVtdSAtc21wIDQgLW0gMTAyNCAtb2JqZWN0IG1lbW9yeS1iYWNrZW5k
LXJhbSxpZD1hLHNpemU9NTEyTSAtb2JqZWN0IG1lbW9yeS1iYWNrZW5kLXJhbSxpZD1iLHNpemU9
NTEyTQogKiAgIC1udW1hIG5vZGUsY3B1cz0wLTEsbWVtZGV2PWEgLW51bWEgbm9kZSxjcHVzPTIt
MyxtZW1kZXY9YiAuLgogKgogKiBPbmUgdGhyZWFkIG1vdmVzIHRoZSBwYWdlcyBvZiBhIGJ1ZmZl
ciBiZXR3ZWVuIG5vZGUgMCBhbmQgbm9kZSAxIHdpdGggbW92ZV9wYWdlcygyKS4gVGhlIG90aGVy
IHJlcGVhdHM6IHdyaXRlIDQgdG8gL3Byb2Mvc2VsZi9jbGVhcl9yZWZzLCB3cml0ZSB0bwogKiBl
dmVyeSBwYWdlLCBsb29rIGF0IGJpdCA1NSBvZiAvcHJvYy9zZWxmL3BhZ2VtYXAuIFRoZSBiaXQg
aGFzIHRvIGJlIHNldCBmb3IgZXZlcnkgcGFnZSwgZWFjaCB3YXMgd3JpdHRlbiBhZnRlciB0aGUg
Y2xlYXIuCiAqIFdpdGhvdXQgdGhlIG1vdmluZyB0aHJlYWQgKG1vdmUgPSAwKSBub25lIGlzIGxv
c3QuIGh1Z2UgPSAxOiB0aGUgc2FtZSBvbiB0cmFuc3BhcmVudCBodWdlIHBhZ2VzICh0aGUgUE1E
IHBhdGgpLiAqLwojZGVmaW5lIF9HTlVfU09VUkNFCiNpbmNsdWRlIDxmY250bC5oPgojaW5jbHVk
ZSA8cHRocmVhZC5oPgojaW5jbHVkZSA8c3RkaW50Lmg+CiNpbmNsdWRlIDxzdGRpby5oPgojaW5j
bHVkZSA8c3RkbGliLmg+CiNpbmNsdWRlIDxzeXMvbW1hbi5oPgojaW5jbHVkZSA8c3lzL3N5c2Nh
bGwuaD4KI2luY2x1ZGUgPHRpbWUuaD4KI2luY2x1ZGUgPHVuaXN0ZC5oPgojZGVmaW5lIFBBR0VT
IDQwOTYKc3RhdGljIHZvbGF0aWxlIHVpbnQ4X3QgKm07IHN0YXRpYyB2b2xhdGlsZSBpbnQgc3Rv
cDsgc3RhdGljIHZvbGF0aWxlIGxvbmcgbW92ZWQ7CnN0YXRpYyB2b2lkICptb3Zlcih2b2lkICp1
KQp7CiAgICBzdGF0aWMgdm9pZCAqcFtQQUdFU107IHN0YXRpYyBpbnQgbm9kZVtQQUdFU10sIHN0
W1BBR0VTXTsKICAgIGZvciAoaW50IGkgPSAwOyBpIDwgUEFHRVM7IGkrKykgcFtpXSA9ICh2b2lk
ICopKG0gKyBpICogNDA5NkwpOwogICAgZm9yIChpbnQgdG8gPSAxOyAhc3RvcDsgdG8gXj0gMSkg
ewogICAgICAgIGZvciAoaW50IGkgPSAwOyBpIDwgUEFHRVM7IGkrKykgbm9kZVtpXSA9IHRvOwog
ICAgICAgIGlmIChzeXNjYWxsKFNZU19tb3ZlX3BhZ2VzLCAwLCBQQUdFUywgcCwgbm9kZSwgc3Qs
IDIgLyogTVBPTF9NRl9NT1ZFICovKSA8IDApIHsgcGVycm9yKCJtb3ZlX3BhZ2VzIik7IGV4aXQo
Mik7IH0KICAgICAgICBmb3IgKGludCBpID0gMDsgaSA8IFBBR0VTOyBpKyspIG1vdmVkICs9IHN0
W2ldID09IHRvOwogICAgfQogICAgcmV0dXJuIHU7Cn0KaW50IG1haW4oaW50IGMsIGNoYXIgKip2
KQp7CiAgICBjb25zdCBpbnQgc2VjcyA9IGMgPiAxID8gYXRvaSh2WzFdKSA6IDEwLCBtb3ZlID0g
YyA+IDIgPyBhdG9pKHZbMl0pIDogMSwgaHVnZSA9IGMgPiAzICYmIGF0b2kodlszXSk7IHB0aHJl
YWRfdCB0OyBzdGF0aWMgdWludDY0X3QgbWFwW1BBR0VTXTsKICAgIGxvbmcgcm91bmRzID0gMCwg
bG9zdCA9IDAsIHN0aWxsID0gMDsgY29uc3QgdGltZV90IGVuZCA9IHRpbWUoMCkgKyBzZWNzOwog
ICAgbSA9IG1tYXAoMCwgUEFHRVMgKiA0MDk2TCArICgyIDw8IDIwKSwgUFJPVF9SRUFEIHwgUFJP
VF9XUklURSwgTUFQX1BSSVZBVEUgfCBNQVBfQU5PTllNT1VTLCAtMSwgMCk7CiAgICBtID0gKHZv
aWQgKikoKCh1aW50cHRyX3QpbSArICgyIDw8IDIwKSAtIDEpICYgfih1aW50cHRyX3QpKCgyIDw8
IDIwKSAtIDEpKTsKICAgIG1hZHZpc2UoKHZvaWQgKiltLCBQQUdFUyAqIDQwOTZMLCBodWdlID8g
TUFEVl9IVUdFUEFHRSA6IE1BRFZfTk9IVUdFUEFHRSk7CiAgICBmb3IgKGludCBpID0gMDsgaSA8
IFBBR0VTOyBpKyspIG1baSAqIDQwOTZMXSA9IDE7CiAgICBjb25zdCBpbnQgY2wgPSBvcGVuKCIv
cHJvYy9zZWxmL2NsZWFyX3JlZnMiLCBPX1dST05MWSksIHBtID0gb3BlbigiL3Byb2Mvc2VsZi9w
YWdlbWFwIiwgT19SRE9OTFkpOyBjb25zdCBvZmZfdCBhdCA9IChvZmZfdCkoKHVpbnRwdHJfdClt
ID4+IDEyKSAqIDg7CiAgICBpZiAobW92ZSkgcHRocmVhZF9jcmVhdGUoJnQsIDAsIG1vdmVyLCAw
KTsKICAgIGZvciAoOyB0aW1lKDApIDwgZW5kOyByb3VuZHMrKykgewogICAgICAgIGlmICh3cml0
ZShjbCwgIjQiLCAxKSAhPSAxKSB7IHBlcnJvcigiY2xlYXJfcmVmcyIpOyByZXR1cm4gMjsgfQog
ICAgICAgIGZvciAoaW50IGkgPSAwOyBpIDwgUEFHRVM7IGkrKykgbVtpICogNDA5NkxdKys7CiAg
ICAgICAgaWYgKHByZWFkKHBtLCBtYXAsIHNpemVvZiBtYXAsIGF0KSAhPSBzaXplb2YgbWFwKSB7
IHBlcnJvcigicGFnZW1hcCIpOyByZXR1cm4gMjsgfQogICAgICAgIGZvciAoaW50IGkgPSAwOyBp
IDwgUEFHRVM7IGkrKykgaWYgKCEobWFwW2ldID4+IDU1ICYgMSkpIHsKICAgICAgICAgICAgdWlu
dDY0X3QgZTsgbG9zdCsrOyBtW2kgKiA0MDk2TF0rKzsgICAgICAgICAgICAgICAgICAgICAgLyog
YW5kIG9uY2UgbW9yZTogc3RpbGwgbm8gZmF1bHQsIHN0aWxsIG5vIG1hcmsgKi8KICAgICAgICAg
ICAgaWYgKHByZWFkKHBtLCAmZSwgOCwgYXQgKyBpICogOEwpID09IDggJiYgIShlID4+IDU1ICYg
MSkpIHN0aWxsKys7CiAgICAgICAgfQogICAgfQogICAgc3RvcCA9IDE7IGlmIChtb3ZlKSBwdGhy
ZWFkX2pvaW4odCwgMCk7CiAgICBwcmludGYoIiVzLCAlczogJWxkIHBhZ2Ugd3JpdGVzLCAlbGQg
bm90IG1hcmtlZCBzb2Z0LWRpcnR5ICglbGQgb2YgdGhlbSBub3QgYWZ0ZXIgYSBzZWNvbmQgd3Jp
dGUgZWl0aGVyKTsgJWxkIHBhZ2UgbW92ZXNcbiIsIGh1Z2UgPyAiaHVnZSBwYWdlcyIgOiAiNCBL
QiBwYWdlcyIsIG1vdmUgPyAibW92aW5nIiA6ICJub3QgbW92aW5nIiwgcm91bmRzICogUEFHRVMs
IGxvc3QsIHN0aWxsLCBtb3ZlZCk7CiAgICByZXR1cm4gbG9zdCAhPSAwOwp9Cg==
--00000000000055e7c406634f06cf--

