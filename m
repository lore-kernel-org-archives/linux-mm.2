Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 297E2606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hopx8x7k
Received: by kanga.kvack.org (Postfix)
	id 5172A6B05B0; Wed,  9 Dec 2026 16:27:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C7BB6B05B1; Wed,  9 Dec 2026 16:27:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3DE206B05B4; Wed,  9 Dec 2026 16:27:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 192CB6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:27:36 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8D25BC03CD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:27:35 +0000 (UTC)
X-FDA: 85525731270.13.C890ABA
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	by imf01.hostedemail.com (Postfix) with ESMTP id 9207D4000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hopx8x7k;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf01.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.45 as permitted sender) smtp.mailfrom=jthoughton@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796851653;
	b=8UAtgI+IGTINkzGg42bqdsKjpvdem92HeqmYD/cwP99lTTD0Q1EN4n+btyoeWeau/d1b1q
	nkGSa2XhWWEomhdNZJ0phh3X0bI2xytBC7ozchq9XMP71EVAn9cWWgfE7UJN/NJCyJ7epv
	Hl/zZXBW8NQvHkJLaJWnqKYv+r6lU84=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851653;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=Adms5UQbE8M6Pk+yhA3MlvwyNHxjF4aCh1BsQfnYjQ1nDX56eFQ+TMuaSxMEk/B9zYJiD3
	vz5uYOiCOQ2p+FJUEjlHeEUcNSs0QV66KzVboegLB6FexjjD4rgsQVtXD8WkcuQ8gFYN8P
	BBEHDFHLUhm4rgLYsVYLO1nDdexEhH8=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hopx8x7k;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf01.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.45 as permitted sender) smtp.mailfrom=jthoughton@google.com
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a574bffso220634766b.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=oSD5iDB99y268Wjohe18iKgjuwcVW7LqIgBz7QA6U448JFACt6Tomh+FTQbdDQZaKG
         2+/OIiiwHNGmqxAtxykoVYe7MUpzmAMG+qvpLI+nhe7n64SUW6hxuPvzugzP61+L2Plq
         OMEhi6iMFI+oCnsGjJpRr388Xg8NFhepmNBWdJF7Qi+QWLUIMnqSrl7fL+4PWqX9T7R+
         qYKJsOYiM//S9AahOXAIhZQ5VySfixJVr5CMBrFjLzG5uaycgduDeNDn34gJxF/Dt3tC
         bwwuZC8apX/WXhOPvOWDkJwGPGj5SP8n5MxsFjSb+nPWWHpJMYrZoNWrONS5EtXHbbHM
         JAQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=s1y9t9QZoHq2yWXWijXDQ3gq0aUNg9Xcn8V5JV6Ynok=;
        b=bvkTeDjiYX+MfG8T0YPOO9W4JJKqhUNajzQarDnc+/1jjspilQdjDv68TgpBMFEdWg
         NEKM8a5F8URZTEi4Bdjk83yMlRAm0v83APxhEX/53d9sgCjLzrM8yUYmhtwmNeNQXUTt
         u7GLxu9ITX/PfcRsPCN4w3gP52n+HDhsGafrr4AMnROUB2J6PnhNsYgkFe8JZSikr/Or
         u1Pn1klxL5AF4RaeBgKbMlkbt5/54nC8LdG7o7k7V2/TGSaqPv82IovEVo7bxrD8/vV3
         lDeDs4IHxhq0pPN6EC3rZFD7HLP5hGaXcKwp6xAWoChR90t0s5Txkm3bxGsAcSfcP/F5
         YsZQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=hopx8x7kObBkoiODFr4aeHw+fYfcqOo0/pOm2z84a4olfRZY5qAbZGGIC47rYQoDMf
         gZuXnYhPvrFREOgZZyQTmPqaQIr0h2e+UswN1b4/TySCSLz/4BrWJpdiFgq2TBlL1I/J
         pFwYo8IeDP6kWDTBdUNtt8xrZ5PPU55ExN+wL7KzG5qNiOSLQeMHqR+pZDJY2zzE5Gnx
         gg9Zm/IadsYi6KbmBB+QL+zuO3KVnuiRK2LS7cFPCbdiaVrXZ1BYuM1hzxS2dpDUaaH5
         SmevO1R+SSU3bnXCJKxV1SDQsyhVTnXAfYnTqSF8DLYArX52e9sfAkUiMeft1UVTuaqd
         09Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=VOAucqudFAWCOCmT7eTyluGIA2YR0+1GG0zl9vDvElWruwS4zWE/4e4DndmJobaGsm
         IN5azQDl2RlvwHQ11uy2GWCMDJvgRGWMBwrJk/FAVyax75IvaYiZ1l0e//m0dMa/ym7u
         2vVRsDe3TzPlI1i4nyS1cifYdV1031gG8mUH8YmXZ4xDF8UZENmY7zqAfBT6VPr76ph+
         gZ49jZYISeT61QPt40IUJI8/aQmH8LrK6BYgCCG5frdsnrg8QJhuyHAxigiM83jfHBhs
         BbRfdBSg+lDW5uJ9AfwE/AT/DF2hnQidPKz3l4610KJuIlazxGoqyie/3j1C2MmZLOre
         vvXw==
X-Forwarded-Encrypted: i=1; AL+hErGvPvmkJBfZiluWpn4j1ikEMHlIHf7A2Dn0JaSh3CWj+MTTZrrZ0kWN4Ht21Xa1qjbCafYwxPprSA==@kvack.org
X-Gm-Message-State: APuU4Z8N14EDpanMKT98UVcOH06xsqsn7b6phvAaTYdbaEeb9fkKE/3p
	PSX/Xms/TyMFdHLk1XKby17DR2plWxiucizIDVdOL35ZL3O/CMPZHgqjT/j9EEbIVQbluukt90g
	yX/0Q6pvwOYlT1h5hpLsZU+m7BC4B3IelNDuttlqF
X-Gm-Gg: AZFdTZcyu8jfO6gkH2FKSGdL/wxNC5dj1xLba43J7hZYTkX6US733OU9KElqG8zLuz+
	hYviYVFKArugRFIniPYRqokNkjmY2ZJtcACbQJGJbHP3WcnBVyPOti+edJKESrDefKu6TGJ3086
	B7ifixMwUmttFnJOBP18yz5brWpJahtLfJfAmvl3sus7SYpuuojP8h8w7hN9NTKA9aFsI6/6a5G
	zoyUF3MSfaSs7FuWNidW6qmduLzvGKPLekFd/o6PmkUvFEl3y1gKCRu0ktsldhQAvt+5/+Kvw2U
	7E+8LT7asmcwjkwnt0cdSsXN+okBV72WMSLqcpdoBrEPHu0+If8Bcs/W0NWis/zhIppxs0owTRU
	NqlQPiVLkgu9PJRO0VhR/jaVcaXuZHOimJ0ktrvNDo4Qv2xFbUiOXoHWuxH/a7IIlyjOlMyfUXE
	4hxUj/c0mcu+mUNwdSCrNxjyl1wDvIvFacYIvsnT2Own9MnMjhf/7a5w1x+SdiK95dZ3cIwv7z6
	rW1pfkG2Iwh+gKiMh1FFVZtc45uWgPZmYYlyjRuaFfkG6j+QHhG
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: x77nk345ewunuam56cdxdgoqm4c4815a
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9207D4000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796851653-537373
X-HE-Meta: U2FsdGVkX1/faHKbHoWlOt+RuHiVDALoacRkLfqrdnAgBkjOacwo3al3Y5GrytE2nnV+sAcsMHbUfgD8OIstc6MDEc5blGPH6wIBKJJM5jLTG3LVZpIc7+YOP+pVYpkSYw5OAFUpvZst19RtoSq2QIo5Foei+gX3C6CQQryC0cIq0PxrXtbcXgWV56vg8aJTpcF4UkeydJu+Sb6NDP52DSRiLoKL1gt3aAHiTBTUD5g40Hhy6nnbtoCb+zkbYhnEz18UoF9teEgMAbUOeSwnfirWjT7kVRxIjLqDnXvZSwDuytvqH/8peGorIRK4+m2cNaUvdbddFoR7dKKvfu3IAbBP8dZkQDXPVjIo21IKyzGyoI8hD/zLmxdjFuOHfOJsxsguQTx9Mb6YGlnOg8bBaKOM0BltpD2woW0EzalQM7EjcIfyOJvmuw3qqnR9M7gmtD+yfb/stVLIGmfrfYnwqoYms0IU20OQP+m0R5LYi8jdD3k6H05FAPvx9p/iciv0hKwE8n8VbdZ0QrN5iHpFWhGkbYwNqE4+ySITG1cBrN86ASmqaELVD9k5Tyt6HFR0B4gdwA6FosiK6L5iRkqgpxMfExmDhK/+0wRuzMHhHdX4Qsa4DWyNSTvMTjFyCfSW1hoYfFI2nBKlwLaztY6tIFtoNzz8ThKU3AO816IEJdvBuwSXoTKuZdZZ8SjX8MZw9Vz2R2w15lFW68cBY6ZP8sv5ZAtqAqNStB/krWGeBM0y/yBkyM5OgCbhRwjt0ZOj4j4v21jMMZl8YJiK+Di2mRyWdute1d5yJyMnSv6kp1p35tAR/dYxkhUrZwStLOdorIeP+0M8cT6gHIw99uTpwO/gnctHtSTkYYa11OLh4A1p3IpbKywKnjogZEkI3tEeTrHWT8zBHaV+XUtoOMKNf4Em23HFsECa9g+3UHs6SAt07SXAZ7LAPTMYDD4yGQFVlLBNuHxx0Tjx35nz6+w
 xKO+mjZ9
 PMQF9lPR9a/4ykoGx7UTiqd8CPOoUnZjgbokW6ErSGL4GaSzWFAeeHmzaIvtvtRFzwTs0brn1Kih0BTZYed0+1cuWEG3MS3pBkz+ZXIKeiqHo7/T2KhzgJnFTRVmJ3+a4w0/vfKtwhIXrOpUzt608CCDRJF5AyuHam8t0Yn1aPzne9nen+SnE2hVUxaqLASRLy6qyiuVek/WdIlCKLXhYa9RNKNrT6J0ccpmNeQuITY/ffnoesOPpS5YlkwVF51kFCHmpzvmcE0PWCjnyCA4v5gB4JgKG8x9n+WO9uE3ENKJMoWO01/VH0Bf1HMMZNwaYcvEHB2U2kwntpNx2g5I8KHFwDc5oQMtep7mz3EJc9tXCBLSnuA0tzkSdG4/5NMc/OmhEjk8RdF6GQjeB852tdP7b0GC9C1TrE3blyRMkAAVI0GNMy30F/ltZPWjhXoJ/dFptiqTquTvzibExI5ZqZNo6fA7S8UmsdQ+KSotCsc61n/1y95rVrsGj6ZGQqQrZlekmvEnZ8pEfu1kq07FmiHoBK2zHRMwMl5onDUCqY3T2NKPkhHw2Voos4r/K4KIedp6F6wkgGLbOrW6SsqWvPg0PfQRH9Jt6sN/ltjMHueDbBk09HbutuFY/LA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.

