Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95097606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 21:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iEd87z8F
Received: by kanga.kvack.org (Postfix)
	id 765516B05B2; Fri, 18 Dec 2026 16:19:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73D866B062B; Fri, 18 Dec 2026 16:19:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 654476B062C; Fri, 18 Dec 2026 16:19:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3CF146B05B2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:19:21 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A4959A09C6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:19:20 +0000 (UTC)
X-FDA: 85558369680.15.F8E78EE
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6DE0814000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:19:18 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=iEd87z8F;
	spf=pass (imf23.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.208.43 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797628758;
	b=OzWMOUPMrYxbCfZr4LawKRX68SV2PFKKw4WCdqbikupk5qXS0ShHxW3eavvX1l9YOO4Mzj
	R+uhj0zd3avLQ+qCdHKPANyxf9es67KOUTvdZlTHZ5jfr1P6IUCg+mO1MN1KPC0yvIXekR
	PPWk4Gw8v1mdB//I6kRC+a+t1aPtJlQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797628758;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=CE55mm2/wrECFLv5fyPXklDE+U/gRsbEI1KHA8RvE5wAfy9sDZEM/2ZyozQ+ws4uxC9IUw
	uO1q6cONyJc/mBDMamEeORaN/0wI14ng3fV1aYwKGx+EkD5u1V/K1yoYqZpfCNaZN9LN6E
	yHdMarJ9YgU+kuqAKn2KNqqz7t9Q6ZM=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=iEd87z8F;
	spf=pass (imf23.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.208.43 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org;
	dmarc=none
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2996045a12.3
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628757; x=1798233557; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=iEd87z8FimDGfCDxaLcD1IlWzhL80BneS0COoOBLvmqViq8oEz6AJId0gOfIGoHRVi
         vPIRkqnI3gAet/KJ1W1K5Im/Fp+pR2ePWUzXXw1K7CzbDMT1wkSXVqd4SFQJ2wKxAzd8
         hvvv99JA2+70TcEgoNhyXBw1dqCLNBi7LEvvw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628757; x=1798233557;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=jLUVI0L4t9rsYB0B9NEmYdpyt7pF4bHBK/w7f0p/9GfaKyVlDXpKZJevQ0yTUY7sqj
         QmwrOZF9uEWuuHQcOgN6xHtIzmChMzz0kZCK1K33FQ+KVrbC89D/SHPlh6jE3XcUNTDm
         jXfseKBZTh5HPAxdpQFG26VF4kTOpwmcdyU3qixeEN51ULtyymcoJeJRO0UMMGjptrxy
         WvDAdp9KuT9mO3CNWlS4V4JCHjqKdDY6He9xZURO4oJn63WJdel+/vq7Lhc8I62czTF6
         fJmOiFqZFica+oj2a1SB2CwFXUzhAR3tRuO0iXk7VFhR93Tk+y85pzl7iqX9u7MCtr7P
         5UYg==
X-Forwarded-Encrypted: i=1; AL+hErHHrvWXWDl2d8kiiqBqHX5IB9z6/GKi0VddwCL9sAJ6CShjOHKsiW/y/h2Qec6XVPxMQ2cR+lhd2w==@kvack.org
X-Gm-Message-State: AB4q+uGHkvsWf6h7QaRx9an0krjcEvfzONii7WH7XW+MCqClkhrW7c6d
	yuAoddmJoIH4RKzecaNypJ2l6Jantwepd9diF25PukKNlnYR+DMig3KVnvd1HfvFK9PANaxEkZR
	uTxaVcoE=
X-Gm-Gg: AZFdTZcwNEVI0a0215f1yldJDvisReXQi6P+EiplN8QrirvO/r3VpcCABhG5n+fLDpr
	xgCq+vLyNnw/mBvP6I401rxrFqxO+VE/xlbneMsCt23Iq2Vz2c7toXsMGw/JoqA9VSwpJDuzbVc
	H7lzqdwhMYoZudNFPzhz4HQ7dj29DBfCM06OBKC6ng/cXUU2ZM46z7vtkf4kVVQ7CkEdsvXwBq9
	ISrtITBPERe3w7p9RRbyqaV9iS+Oe+PJHd0Dbt0jSu3tys0DsDvxHz38LB0IpWc/hGIaCXrAXtG
	Y7brTBh+FwO3M7fVXvPpmmQNzKsR2RzJH8gEOR5+jmTmXUuldvRsWuPGZf5k/Cfea7nUQlT2ZNR
	U8FkhQ1OlN4uIO23AqwDsKPWdODs2cvJRKKBejoEBQ5ktEhPUv0xc/3kWcUpqaOnViEhSVd/c+e
	jL5JcZo3c9EBLrJR4k5Gze/zPONVOrFXEFrx2F/oUgp/wH9TcHYxoYrdTtmU6jnupMxUMEDUYMQ
	JcbVHX9U5WaJQyQ/1yJ5VCOPji9ELXK3tpeiLd8R8hu6y4/I0xRWvC2afFYnDZFE4OJg0TQ1QAu
	EJUCB3sxhRYXFCgWV/5TAzFF1hH2xzwIepgdq4IrVao930eEs3KrLrMI61KqXDItZmtB7hfY3dB
	PxPQtSOlpTHzYHQRiFzNLg9dv
X-Received: by 2002:a05:6402:915:b0:6c8:2588:5e72 with SMTP id 4fb4d7f45d1cf-6cb35f32801mr4331552a12.29.1797628756665;
        Fri, 18 Dec 2026 13:19:16 -0800 (PST)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com. [209.85.208.54])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28470sm4316111a12.19.2026.12.18.13.19.16
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:19:16 -0800 (PST)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3074125a12.2
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:19:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF+CgYVWI5C+YJccdQjS8vavPSY0Qyo/Ukk78q23Wmv6eo2uhWmJnLkCzWO40hpV0jyNxQD1tFo3w==@kvack.org
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6DE0814000C
X-Stat-Signature: 6jzrgkwrenkmuzo3id4gdasw3mqfjhs4
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797628758-345587
X-HE-Meta: U2FsdGVkX1/MLhBByT0OB0HxwZp6bLpYjfvRt+3pSN+1MBdu6zKWngrLNl0OQzMbK5PMCBH0LnhmnPzMqRiwYtISPUN19TlsRoVv+5Rp/SMMqBtckuep91AzR/1OpkRitl/ssURruCJbnD5kLubRRROIG3i5jCDMSETYxaqq8P/JXk1WE2JHOnZvsPpf8j9WpFQJYa3vdM20y/MALYXEaygFGbqCWr/Cd/Cqtq6DGP1fkOTzvFxCNS6yInTrfhNLjvdwvgfPg8qP4Pjvtwoap8wIjRi/+Biq3fk6mqxLcNJ4W4UZlVFBAxd+06T299JdsVX6Hsp8wB+zLtsiCl4ArjK0nUuf2oGswvUnfYlvKF7Ee5M+v/Rb72CdtsIfwXP3H1unKXWFegOa7BrGYcV6XIcTOiNWFLH6VqtB7ZvEYLb6+t2QbRdzo2dLUWLeIW7pgG2UpqzNw/7h2m/rw/57eT97T21qEg2jEZAFagZ1Rai/f0b9T24/f26VMtVgcXNbjp6iOUWxXR0myUWqfqQykgREFPmBl35sfOJMegElqqrRP+CC4H3NO6RJfOfRFZYoRtsIQutvxF7XV0WEV8LqQx5zU5g6ZzldvX5K5JpqqQO26TKlqFaKxJ3TUrfy3r5CqbaoTQXr4xe7mIQrcU92Ry2DwQJc1MzmTBhMk13IyT3kstdXoAcvoK5n3sjQNWLn8BD1aVFm4mpwLnqyFRZIFDR276wP9h7nCDKhfAmKco+CMGPZAOh4lIMhMgLHA7YOYiidyZy6j0cnIDUo7mV7K4sc4SWzI/gYq5LKIdtu6hcwUUz9h+e3CwAQ/qRR/mz3/mrFrrciprKXOV+Vg1izVGgjWaRuRQPB7Hpfj6JbEUKNKIZpAe1N9exG+W49sWIpFhgecIXpHolntRs+xF0S2KTuBb/ugoZHDjoluUargQiXRjj8bjAH0X+3s8ghlO+mmcAAgdFK920mfReQp4j
 5KxF6SoF
 WTfItbb/F+DBQ5wQrkcff6V4EjtZ0JwKd/Ur6a2yqmQHWu0+14XUTYdjltCJyUjk+LCwIyt7bdhfa82XM3W1eYiBVw1BJ6sP64zoZC9FquJ9WpMwk92R1pFoPMQvm8ehM7CbvWtf3+NTvaT/zaJ8xVojpr+hl3GEuakT5Q38uW4w6GnA0rgX5kRq76Wj7J4xtaTLpOOYV64Ydr9OixLYUewXT1fjakY+5L2xVVaWnPrZY1E8cgk2vwkKMjWfs+MCc4b7JKqANobwJP7r/Y/fK3YIE3Et4/tDwWUO+xbbcO2fuzb6/NDHu0756KYWrAX280xMqG8ZyMUIAeFVFCuBDxJErCVP1qYXmttPKIBMhf9zIMHWR8V8SmTP88RhjCoce6NGiNlu0bkeflnISHBIRTFdD1DLJZz4/44InuX7MR/mUI8fpzZPQth3mDo7t6xD5lZjxfqDue0OP5kBVP4m6mUdKIDLUee+2P63wqud7XoBLr6Fuj7EJocRofH2cP4m+vnFAJYLmHgASVeLh606jRXSnIGxOiF8qhvcWscum2qP98fDOS4njmYgBY/jmsws3xwheTjthnYK188zUpxoGwnTiwIKlGo7FaG6aqVnWz4pQqBmop3/m7UndvgnNCj/5OULkFDGuEQieMbwT9B8UoARMj3efn9ew6ZKfjTyJBv7+ue+ppig0qU6/Qmg3MwDTBBNj7PMoBqAiDM2TO5OSP/XmQRI2BoytAJYbepVfM1IrILVP5fqxO2wHWHle3j0kZ2HzU3R+6zWUPLY+DCwX7iRBE8TvaTUtDS3vqL5h/bFG8Q4Du9MUxfu2swTZRpFYCq6NbMj5e5LMcdakMYgaPaRvhpYWNL0Yv4ElVsVxRtjMDQ+LnurZyw8JFWqtyVR1rqyGN+oMsdQmUiH0QqlgpPbo7aUulWKKGHPNtaNLbeVN3ZsWG+qMsHzQvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus

