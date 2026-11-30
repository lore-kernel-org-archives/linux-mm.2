Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 570C9606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=der5Li71
Received: by kanga.kvack.org (Postfix)
	id 2954F6B05B9; Mon, 30 Nov 2026 12:41:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26D476B05BA; Mon, 30 Nov 2026 12:41:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1840D6B05BF; Mon, 30 Nov 2026 12:41:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AA9A66B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:41:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 185FA120BA9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:41:15 +0000 (UTC)
X-FDA: 85492501710.19.9BFA330
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	by imf19.hostedemail.com (Postfix) with ESMTP id 20A431A0010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:41:12 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=der5Li71;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796060473;
	b=vOGepFlDFdx1d0oFQ7Fj6nYtNXX8DmHyjbfcrXLInY96FxOqJg5j28YgvnhONfm31qVARJ
	yLY44v9YNefj5yJ1bHqf5iZLZZSklL5DnAd7RjA9ygcFw+miizyCfKXEyErXXNrBdvpfsi
	LIOaS6zGnMHneTu2H7sFJqudSryd1eg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060473;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
	b=dlCs83JbdeIV9x/IfStVzShk6CvQ06TB/qrp+xS8nmygTuK1DYGMA3DUmNjz0kT/11pm+c
	/Fw6q3LlWmy39ZJ4CIKWRdBYKvncg/oqexsIygx0qfo4aoXFRbv9Kzi8RSrYDpA2o4vqNu
	31a4IJd9eQtVKVfydO65gAhkCEl54p8=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=der5Li71;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57391a89682so3130513b6e.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:41:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060472; cv=none;
        d=google.com; s=arc-20260327;
        b=lgrOifoPHX9o/PEC2Ax9oDEgWcKZoLSOrI2n5tpP7xWkFkB1Zs3Ryjslb9hHPhKA0o
         Sd2w83Lkx8KwbfeP8tJX3m4kxsuJ/QlHO/QKB5W8/LzqiTi7RtuTOxcQTxSSJ4RzwL47
         LLQWfL0f3kmsLo51hZ/uFfDU77oDI9yqa2JvWU5DZOUVRDHwBfDto2BD+35ReAfd9/FT
         46atS1FmiPb/hfIBr0UmsO9Yc7zqT7Xj4Lkf2m5J0JXhVlrjxuVQ2naejEgeIjSI3vyG
         d1OTr5XvZK2EY5fIkD7UfPg4yl7lydCQm8mJ7GiKuusjHI+V7qDQ7kRQ9Xmsc8sxo9lY
         1m6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
        fh=nOfAIxvrq0FyQLgUMqSG9EX0EZZ5PIY5RmvoFrhojUI=;
        b=Z/okoPjGZCk/HQ21dv8j4XwMZ405s+tp58B+E+kP5PHcaQ17SYkJg01UfAMi4eEC6O
         /FnQTdUuzJvumRmTxT+2QmL3qHiz3oyeH2bb7aP1TeIlWWxReX2U5Tq8pbJqyQ+l5Qag
         a8s/rE/bVmPPCRi8XtGFj5hAPpTgvgnAMUF9J5u03mxvoEKWBcZrPf/KHv8Q4KVDmfJk
         FE0tou4LpdBbuBBBK4CrWYqbWWT6+ye3WHJ2VOcHsEDYCry25lZ6K+m+40koE8Zwp41F
         OhHAu2q9VvNRp7JsLf+WUSV1LwNyshDDPtK/LMZtv3VZwwcRiFejIZDxj5kmLCi8Eaji
         QnBQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060472; x=1796665272; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
        b=der5Li71iULf4ekX2BAqVAlxS0Vdn589fS1TE+NLO7fRdE8hJ3YeDluPOw5KMpoyTo
         SpYLZUHU/cah4mBPAg95dgusjVGvUlw8mjJjPMmLNqvK8Ab9nw3RSoGzPdSoYYz7Z459
         5n0twdxXfXDtMBaxAkBRwd/qabPL/vJ5f23Pdfq6/qSeirBSpwHmKOB0wENu2NXB+pw8
         6hzAjBgg8Bopm3tjQv4zZqXoL3yAfHgTtn5DpoZQq+jrHphQsX2iBTS5407/BjE/AHm2
         OUb6j3FkhuZRudTW+dOVyNE2AW5GsigC+YIJE5W1MD5sNjnTp/WGxCerugjPqtqUA5/i
         O1KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060472; x=1796665272;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
        b=yTFXjWsTIfdtMQQQG3d0wsLnbyjiHh69ZDZ0ye5mK9dVE5eCCDUT3hiRQK5pUBS1g4
         LJGYGK0dBNYzlhy9bJT+u6GuA12qxS4QxWVfDKjb/TJ+uPB7FPjtBnbmHKvzDeWKyjjb
         ZpKzb6rJ9opyU4bu5LFChDSWCGnpqsxj8tzZgQCc5DKhKYtMcD5E+6HyezB5W3zG6PiP
         BUfNveXO6c09fJEgKVHubgaU5s42ymd59ExqFvV/WMQbaZKTI/tM6DjUe1cA6WC7xGeT
         IKHBSxeS/tmbnZ2mw0kaa1h+zJSebZKNwHEzkwmaoqrRLhM/oGhMqpw/xGl7riwii0Ky
         TtOA==
X-Forwarded-Encrypted: i=1; AL+hErHOkXivUIRQ/FG/wv5E2lBRtBmKq48IdyHHJRn2LJnFIIeYuDoS6vyMOIWvKuxAJpHa3okHTHUh7A==@kvack.org
X-Gm-Message-State: APuU4Z/uV4gtg54u9STKc3sS2pgvqKut3jmZs73Xwee/rNphq5KAkw+3
	U4uf+UYdGukqghnXdSzoqWHua+vMMw3au/JaQ7eeuRL0N6yi8xgxHt44gmoHaJGLAH9ADhdJQC7
	XjeuTsuQK4fJWnBUVHcDbFZi+qz3C6p4RFQ39UKIsjIJoUzY=
X-Gm-Gg: AZFdTZc+a/dz09gYAjqunrjiLHOF2gGv7tInJO98i8IWkaJzjU0BXweLD3WHJg3HHuO
	eABbrbguON7xSOqj33D2py6t/DS+sTyVh7E5wAzUiVCvTAoo33ASjE11duuotd0iqhnzU/uIrI/
	OvFaL//BYmj6dsYf3ZkX5+qKdROCE9GacvqK4ufHv0FI0Ftr5/btC9jtT39i+36e8PQkoR6D112
	UNG8xM8WAjqsupB2YDBpKAKHHtaIckNONs2b4eONhmLwjqR+YtCDoxbzK6dX0lpjj8xIQWcV0zw
	iLWav222nsjwvmUi/JhqzkLoCmtX24RCwH1W1ATNtER8OWKYVd3VvfNl/cj2PwJqK3mt3Y4Jzv3
	5oLVMHR5R9saQ2qeLBdoQ8KJe05XFvqwjTZEeaX+7sf/qbCZxutbHwIaJfL2ApKlY7pvgaWOC7h
	W6mY9gkKL6hhUNjXhhhphnMAdMBbd/0Q==
X-Received: by 2002:a05:6808:250d:b0:572:f24f:c443 with SMTP id
 5614622812f47-57a056c81d6mr33652997b6e.8.1796060471992; Mon, 30 Nov 2026
 09:41:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com> <20261130155346.90801-1-sj@kernel.org>
In-Reply-To: <20261130155346.90801-1-sj@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 1 Dec 2026 04:41:01 +1100
X-Gm-Features: Aa3M54rY3N_klmZwHdTeU7BE6rW59gqu2t1od9y2bXUlC6In0QGvBU24v0VeWcE
Message-ID: <CANOyQmFV+1XDcQhkXuSynXbmqUcnrBNvtRxheVLA_g=nXwUU+g@mail.gmail.com>
Subject: Re: [PATCH RFC] mm/damon/core: preserve region age differences during merging
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 20A431A0010
X-Stat-Signature: asbgrgumsnjz6aw98qfzneeijkqx1s3u
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796060472-449258
X-HE-Meta: U2FsdGVkX1/gaWNfe+mWtXlAYsEM+kMXzlEv4PECr4/xdtqeXJa8AOKAOzWsqB7NHo8EjGdyyVhp5LOlPCKEAaE4wffKx1dKFDqqGYXcOZu9tjEpE7H9Wj0Y4wHFxZcwrPQLxjAp2qLdwkCDnwbcLZeBfu4gx0HQUhjz56V2C5DFwWfMz8i7TqCyXxrGrPFy5xwcUMZT80E2uCXQwS6B7M+c9TPFeHrmgOjN+iFj0x0Pf94Lnkf31nlZynoG7i+loaylQ33n3wN55lKCElAmyi+x6OPj4ue3YtH45xTp1idBHDVhxfmIfnfVlFNWb3l+SAikXjGk0ZE81qwZtKZGen+sK7n2mOMRw+V+FV0IUMnvbFThkyH4fyfd6RHnbK1L7l2K8grfAIPodK7UKdmU4gcUEoqk+9zpkOM174YgGsVU/aSV+2t+vy26oryfv/0B4RZTUBX1LiWB2sMIiK1wPJYq/6ei4t+dJj99usjZ3Pb/pPK4JpkiQ/0Ak+7AwvKknqqvQ8gzYk9pMRB13w8CRLudDY4mu1jhvm/WcCdhkIggIkwZOPOE6WlHx9GuSNyruvidVPWzmeC2wr8weMlxOvL9B5P9pad5wmpF+qDD2xkSTbnDQjR2KpxWJA7wUuunL6/bnPICqCr0cP+qUTIqG2EHo5su/SnZz6tNTHVbZwmMH8Frw9FknuY/a1o+8DPGX0svLgUORL1FA+mYfcKsVpb5+FzLTPF3irB2aWFnA8qvd8Hf0RJWUL/af4cxovCQuGev+WB8YDqtZz7o4yserLdVkB/EAD4ovJsa2fFojK0kfDQEEkuxG9gJ78YAIRVDAyTE9TmCxG0E5DG8ol4/qpYf82iTHGREWy9H2WwfsgEVDMwb4rjsdKlczL/b9nY4lIlMhgA0Z2H77PuslhK+2UbX6KCm/hyc+Ww0ti19JrQvM7f5oZEBKil7W0xSESDWlg2NldJrg9+QDI7H0Pt
 uXpABaen
 b1LU8gV/gQ7KSq8bZQU+3Sj9hurIplvz4MwIVQn6Qvqtu+hcWkzWrvnsihipspJS+cCoScMlSm6dERv2NvDKnlu19IjTipmKMk5gNhLaasjwtfQuxAeO7DrjOE3j6gIsRorbKdRIzcjLqwtFfpT3+9FCuLchjYi2xJYwiZCQjfNcMVOIUWYUPn1rRyJpK87iwJ8iW9Xgj44nvfhueWhs9E13dcuJUFMBNLJ7gfMGcxiE4Jb/AG4japoFZq3lLyPVgY/17rnQ6g5uPOPduN8lKQsxcfOmWqJ9iVnU8ZxWbzCNmyyR+Ehn80M+1WGYNXbQGNIIPJ1gTVuz+hyqB+xvqsN1LWsLmtmFtUIpEB7+Zqj1LLC3OKaNs1oRxC2Aj5vt3Dsld+JO+e/Cl+rp0M9qWONI7Uz+KQUzWJoPOgCZ5bsCOJxtYW4vug5K4s1hBSTVzmDD3rC5UrbbNDoe16NAHj/9ko3kmWJlzPPSir4bRyc/ZzrzfQrBAsQ9Bkqvx+qIS2uep6do+TKqlL4FvO+VXvX1N5lpxby+ZXdxSgvjcM7qnfO6eHa+x7iHEXJQw402pnwUxtt0MlCkZ5w6VMEfZkv2DAsWX0VJtFt48+eShHc9kgkZ6+b2m84lV82KYmrmBXfQFMk/svXj4V0EP0/7xO/dnC12G5Qkba7hL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,
Thanks for your reply

On Tue, Dec 1, 2026 at 2:53 AM SJ Park <sj@kernel.org> wrote:
>
> On Mon, 30 Nov 2026 23:25:42 +1100 Aveline Noir <jm5905938@gmail.com> wrote:
>
> > DAMOS can split a region to fit the remaining quota and reset the age of
> > the part it acts on. If the two parts still have similar access
> > frequencies, a merge can bring the size-weighted age below the scheme's
> > minimum age and delay work on the untouched part.
>
> But it will eventually be processed.  In real time workload that runs for
> long time, I don't feel like this could be a real problem.
> >
> > On the first merge pass, keep adjacent regions separate if either has no
> > accesses and their ages differ by more than both ten aggregation
> > intervals and the younger region's age.
>
> To me, this feels like an arbitrary heuristic that made without clear
> reasoning.  I'm concerned about the complexity.

Hmm. I think you're right.

> > I'm not sure how this change would behave in production. I ran an
> > eight-range SQLite workload for 900 seconds per run with PADDR, a
> > 120-second minimum age, and THP=never.
>
> Do you mean you ran DAMOS_PAGEOUT?

Yep

> With only given information, I understand this patch can make DAMOS more
> aggressive.  Correct me if I'm wrong.  This result concerns me, since users
> might show more memory saving but also performance regression.
>
> >
> > So I then tried lower limits.
>
> What is the lower limits?  Lower minimum age?
It's the maximum number of regions.  The minimum age stayed at 120 seconds.
> I'm not sure from where "300" regions came out.

I tried a few limits in this particular setup, and 300 seemed to strike
a good balance here.

> I'm not clearly understanding what this means.  I understand you are saying
> the impact of this patch can be tuned, though.  I don't feel like it is a
> good justification for the complexity of this patch.
>
...
>
> To me, unfortunately, this looks like adding too much complecity for unclear
> benefit.

Thanks for your advice SJ :)
Your opinions are helpful. Looks like blocking merges based on age isn't a
good approach after all, and tuning doesn't seem to help much either...
Maybe I'll try something else then.

Thanks~
Aveline

