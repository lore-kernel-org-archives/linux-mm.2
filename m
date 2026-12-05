Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BD16606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCCMaKyA
Received: by kanga.kvack.org (Postfix)
	id 7BDE16B00EF; Sat,  5 Dec 2026 08:04:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76EF46B05B1; Sat,  5 Dec 2026 08:04:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6378A6B05B4; Sat,  5 Dec 2026 08:04:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2CF636B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:04:26 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8C16DA7DF7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:04:25 +0000 (UTC)
X-FDA: 85509948090.01.7122E65
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	by imf11.hostedemail.com (Postfix) with ESMTP id 99DD340013
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:04:23 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QCCMaKyA;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf11.hostedemail.com: domain of daspreetam4@gmail.com designates 74.125.224.43 as permitted sender) smtp.mailfrom=daspreetam4@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796475863;
	b=fIkS0VHYZUaec/G6B6FQPNVdfEwGSmSnC34pgJ40XtpnRWLG0SOxxIML2hmPjQfRr+8CTa
	wZ/AE0fylmBPqmZgZ1eSiJaguJojX3OY0nuUuzzi+z3S3XiqiH57s0S32LXtxhIOY92Mte
	IE5Gh/BVOFvgTQSH5+UqO8EKq8pBoZM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796475863;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x1oWSYvVUR+O6V0krowGvzOnt606wqtCqU9IAIghfls=;
	b=iYGXhwzpNHHJ8Y9sD2DatEGhAZf2zTteU5526YFedY7IqE4ZYVdeooCf1l6W+0xdV2eWAN
	u03ay9j/A5x6szLOZGN5+7Ho3qVXq0iIeYRD7wkSSAHoNXXuoAdoJMX8DYCwH8LOaYuvt3
	VNKLL22SxkcsFVA3xeJCezk/Brw88Z0=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QCCMaKyA;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf11.hostedemail.com: domain of daspreetam4@gmail.com designates 74.125.224.43 as permitted sender) smtp.mailfrom=daspreetam4@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67c246c0c60so2284077d50.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 05:04:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796475863; cv=none;
        d=google.com; s=arc-20260327;
        b=Cp3sJSV4m5YjjndaYMPwk4gD9rshG8oVNU63BHJjf3UkS2YhFx74CWhzfYr0GsrBjy
         g8Bk/kdsqLyzGdT+Fzt3kiU6ob2bN8n5Xd1Aq73pFDj7lUUbevwTJZ8qMPJPvvQ71Cvr
         5aOM3ZS1dY1+RsWuZ82n+ckWgA1ELzUhqEz+bI23ELzvUndn3GcQqzaJnbTlc9mHaJg2
         cRbITKlCRkl22isjdXs4Mfu4qgj0HHeE/1f/kp5JpKIkox4QwGqCzgId/hueHnjkMBuU
         pp84ZV2qI+pK12Ce6FY3kYqrPvyYhR4HmoV3loDGzL8DhjtBuBnUzopHVnlPfj6pvLPZ
         +2Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x1oWSYvVUR+O6V0krowGvzOnt606wqtCqU9IAIghfls=;
        fh=lZuIlCzenMBcPJLCLTnJmJ++agNdbJ8USJvU6SP9+nw=;
        b=eS3hKMYRhhoRcXKa+wo8c0EF2+177ElGzFtVd7hZodVYwOqF70KlGz7Wsx41ugvW/g
         sG3KRLhcZ4x6WSqIjZgcFdvRbVuN7GlBNgCMT7xkwWGyVD0wl6z/gZSfviHIVKSjpss9
         EGmezIh+xNNgwCckV2kPm7WscDA2ft9552qURPJ7XBvOP0vpQmj8pVPiMcK4sODVo+OP
         BrxxXFchle6cuSGL0Di2rWM/Bb4wMwEqfOCjB68x8Mvm9QOI4hHxv7UgSHs3eulI8G4q
         cXjEDtf5gMP8YV0MQgZwiEoZ80YYxfzGWPPSUMmiHyk4oZiAX30gjM/NLETuFlY1J8SF
         e8zg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796475863; x=1797080663; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x1oWSYvVUR+O6V0krowGvzOnt606wqtCqU9IAIghfls=;
        b=QCCMaKyAfBDfNXFrjcW2fSgPl5Asy43ZtiAWqQUPpCwkfLfQFFU0kmww/Kq/tthNx7
         TA400B7vFEWUBTk6WlbP70FRp0OYMZQ/F1OMhQJCERgWBs7Q82lPs+AuKdHCsNq4H0vA
         0q2R5pMJIZlK22v29GFZxALVwFsC12AiUnVJth7JltJusl8Fjtnbp2T6caHN6n9LgK7b
         1sSbnxCIccu0n6nFJUgjYR/2osPKH20cDPGvLv1Xz8eqBWzFHiDC0scjm5ZC7MDsKK6n
         CXbWh9Wi2sHhWEvFvsSTpIQs0B+uRzMRteqgVbchLUnVGXxiuUgvf9mvY2hLGcT9dRL1
         DECw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475863; x=1797080663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1oWSYvVUR+O6V0krowGvzOnt606wqtCqU9IAIghfls=;
        b=vpdpjxqBnDrMAxp+6Bf+4Y+QnfarPXrUqLP5PasQryn7G2VkfgURkaz7jICzkPit4m
         8QeLwQj6Gb1m3Iq2hOf1RgwTn5kDaJDpbqg6AKk8FlrLaPP/kkA3EIyj5qD5MNeszj/q
         DoajXrQuerlo7y0PlR7riSan/j+nZnWmCNQfA0NptH4Yd3t8V/ivcnsjHxcNLsV3cXZ1
         ZRoz20i3klP6hbBinBmlz4CP2jHSlEpHdzoZSY3eQGC6tH3+GqG3yQUL/6vutMe9y1sJ
         zFORoEZl8PZmmkgdEP0T/B9Wqgofu38qX02T5A3mJE+CEH9oKb9tBFgVQJVb4u/bK+Jy
         kbDQ==
X-Forwarded-Encrypted: i=1; AL+hErGm8356j407PQNFNHzZQvMA4TVRDm09AL4kUMmN/fVlrEHBeMb9D4yZSKYg5PstWM0yEdm0tP0JKw==@kvack.org
X-Gm-Message-State: AB4q+uHSgz1ZO21dkIrWbj6bXEHxyHPfEyJEhdAbqfHHrkN941r3oSLb
	BRNCbE9Z+k4G2iVdABrJbuClGax2x2c33YgnaoAWTyPUEQ4GoicVPUGRBkbU8A9F8QpMH3eD+Gy
	FOwZ1V6vDHA6qZkED4+6lNcQCgcIxNVI=
X-Gm-Gg: AZFdTZcmI+0g7DRgPRVjfqsvIRfoCayuSKijFtNszgEAQ293mxqrWDSIAdb24MEvJj1
	C64DRcmev85rDdQyTqmFJGeDViXV3qD9ZYsNU9WTwxskn8ITLgNIo3g61NMJ+V4mLxIlgSt2NZw
	YZcttAUndE5tTeu/JQpIeatyL1qVbqcuxXiL4U1tZV3M2FwVnTMFtlNLA5MZPjdiIBps8/3zOBh
	r6qVslQ81fDZjygCZbh8GomQjEWXFSByjYoASl1KBydtMzkPu2fZ3ldJEPgYuPPNjKu1HlyFith
	1UG7JTXhg/6Er3Z4k1hXCdihpp9zzEquxL3MiHpRSpDeKV42pllZbvyWNzrPMBIaAHD5G3sj95z
	voghw3sU9iieD4TA6BWwmRGv+aXWuUcEq4+5Wz765VWktj0TbTXyGYjFJ6D9gZU1dme/ste3f6L
	1B73jivku7QHTZ143juuZIDh2a2dA5DLlFxpPtCslMpgJrDm8g
X-Received: by 2002:a05:690e:419a:b0:675:61ed:ae79 with SMTP id
 956f58d0204a3-67f6ec830admr1885821d50.40.1796475862722; Sat, 05 Dec 2026
 05:04:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204222623.50735-1-daspreetam4@gmail.com> <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
In-Reply-To: <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
From: Preetam Sundar Das <daspreetam4@gmail.com>
Date: Sat, 5 Dec 2026 18:34:10 +0530
X-Gm-Features: Aa3M54px2CYVUJxcO6Q5svHqrYKvkDo6Ab_XGiXKacUZ0GsmIW9fiujNr791grc
Message-ID: <CAJK7woN62PzgzFc8e1L11gpAK+BdxF-+Pp=nPN-76ezcYbcOOg@mail.gmail.com>
Subject: Re: [PATCH] selftests/cachestat: test unaligned and zero-length ranges
To: Nhat Pham <nphamcs@gmail.com>
Cc: hannes@cmpxchg.org, shuah@kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 99DD340013
X-Rspam-User:
X-Stat-Signature: 54nani4w8i9qxjupmekt7h3593rgyxui
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796475863-499482
X-HE-Meta: U2FsdGVkX18/0Tkddaz0nNDBs5gKq5urgvhGNJLXUF039IGOsQbwu1OrBre0m1Ed/cRGI/WKuy1qFgOQuE/Li5eWzl3eleFnX0UXhx1HfDEgbFKdbXIvJXJXBo3PL10qOCAL4PoUKFy/nsEz31hLBoyQXTWSNhY+XERx6A/5rcupt2/3ep6ee2EEqKYgsCykGTBaN5PFilbi2JWUqzk6R8R86p/3ckvxPOxI4CyPuPG97vLDrN2LrlWYL/FaWXXQytt8Km2PaMj4gVTyjKhfWmsv1ukvTbE/QGdEd+Q0JvzPfIXlKr9tp/IenYcYxTBbpPm2DD7tODXUG/Zfrj252QaQ7NDYJMuBER50ZeNVZM/b0lKEYGNVRBc5J3d8SFXibdYxMG30p/zvzZuXVSGOaoy/UGAZEnJJbNjM9j6lMFAWrAZG9Y04QLlJNTZNa1bgsbN0sX3vaVD6uZFMjIyXTlqB2vgirB8xRo9DA36bXqHcmNeH2pRGSiZ/079382bQtKpjlwMKgoDGtZlZGkzYXtvVspzPf0DLPSwz/1rqeF7FK9uXbnq4GwsjIB02FEcKC8UEn8IzhpRbAjToVwMx1leRKE43TffbBXRbEOdKpiYphb54MNxHjQkFVVi5cCaFzZ+jDHUalHNXiXZVt7WlaNSzRGKwMr4w2+BF5nK6ANiL/IqmgQpTGCgO+PotkCKPOFX/wnmU+dN7+i0FE2fysD6yQA/TyWJLXMw/sQ2ymF6lG4v/ZEYGcfN2CGV1/A/xb36m6NUWU9nGZdPFwD3HQJaD+/rk/FZUjNBqv/EFeICQVE5v3OdNZd0T+Q4cdSdoI4gkXLgVWBxhVz0dqSEvxNeuFICdkYNUohYhn2R761aGhzyjf2/tLms09ePYbvZ8M/HkqdqRo0jIU+n0095BZ9ttPAGrsz+HbgboUm9xMF5+usbCvh9xCLKc/N9Y1VJOVdQ8W68D6FbrFFB8DfU
 ulkyB6uY
 reEBruiFCF3skffJ1YmJmh7G8gpIggIJEBbrkXYIYXRedm+9QA3NhGJd1kkEvjizpf6I5l5A7h3ESaudPP9DtBOaDGpAhryQ1OFn+9Y5qRmHpXjbq/LyCzjitKh5uzOpFmsdbyilzFeestTU+oYFq5IK32A82wnWoBggrd0B4RjtCu1bIZ2aGHZCMUzvw67g+Zcn3uvUTFJwLa703etufm2udY/QhUlOWaEpdg40Uw1icH7+fB9kGrl6NeSEnkOdcch0J3QfaHc2OuOpBdIP3nmtIg9IwmIio/NbbCi71Sqt6Z/e1BM/RaDZ0v8QNqg/gP9xrNbf8v5GpG32F8EWqiACZSo6NscjPUO9n/boT0OzC+lVloLVo2F3cZKDQnYr0HAvouixQgrvbZ4HRmfIQlewhIepe+F8VOEpqkgDYo1fYqM/hIWfsrdRlixpXB0aV0Cqh7zZ6QfvwDewFLlUo7WLe9Q1Jct0kjBbMHYaQcYQ/Z6es50u+e5xSSx7NLjDFxFzTGmXbhRlTVq9+NxyIDcUbhPiypVAybJPfGPUzZWDsFNktzikG7ed51nJZa33eG9BCaVbyd7M2685+037cxrX/mD5/5SsWlrBX5dTjh4a5uYnWdrXNjTmTsu+WeNToCVWO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the reply. Let me elaborate.

The patch adds coverage for the following boundary cases:

First test: Unaligned range =E2=80=93 Queries a two-byte range spanning a p=
age
boundary and verifies that both pages are accounted for.

Second test: Zero-length range =E2=80=93 The cachestat API explicitly defin=
es
len =3D=3D 0 as querying from off to the end of the file. Here, we verify
that querying from the beginning of page 1 to EOF in a four-page file
accounts for the remaining three pages.

Permission handling =E2=80=93 The existing device-file tests treated all
cachestat() errors as failures, including EPERM caused by permission
checks on certain devices. This change allows expected EPERM responses
for selected device cases (the last two entries) while continuing to
fail on other unexpected syscall errors. The regular-file tests still
treat EPERM as a failure.

On Sat, Dec 5, 2026 at 4:09=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Fri, Dec 4, 2026 at 3:26=E2=80=AFPM Preetam Sundar Das <daspreetam4@gm=
ail.com> wrote:
> >
>
> Seems a bit terse? Why is this test case interesting? What's the
> intended effect/output?

