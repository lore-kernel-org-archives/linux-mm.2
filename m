Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 089A3606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 11:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huZx2h1P
Received: by kanga.kvack.org (Postfix)
	id E40546B00EF; Thu, 24 Dec 2026 06:54:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF1006B05B6; Thu, 24 Dec 2026 06:54:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB8E26B05B7; Thu, 24 Dec 2026 06:54:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A87966B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:54:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 95A4280BC2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:54:20 +0000 (UTC)
X-FDA: 85578718680.27.9840930
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	by imf31.hostedemail.com (Postfix) with ESMTP id A28142000B
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:54:18 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=huZx2h1P;
	spf=pass (imf31.hostedemail.com: domain of jiangshanlai@gmail.com designates 209.85.222.172 as permitted sender) smtp.mailfrom=jiangshanlai@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798113258;
	b=s3FZtwguKgnfIguJRJBA81VkP3FYiqnKYz0rluJuE+LBK2LMrrgL/v5JLpLUq7yB88kOmZ
	0NDUoBfLAH+DTKAkzMf24dfnXx1EWUOtoGMzIPO8d83GibsQrb7lOLg0p/e+WOnriHQFo/
	/vHazNlZVQZLLQz7QFe+w93+YicJKSQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798113258;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
	b=fU1bIJ6yo1ZeJBcHo/mGLQpNRlxh+ZHT7jlJQCERGgTypeKyHaVTM6dVuoBq4k9+zwQwCv
	66+K4rqgm5i/HtpugCg61AGiZH7Imi6lN09jeHMjlCwywB2u0iWwMmAAWgpOsTD479kmaF
	94Z+/Ca/IizYZ47bk38whoc1kKQbqjs=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=huZx2h1P;
	spf=pass (imf31.hostedemail.com: domain of jiangshanlai@gmail.com designates 209.85.222.172 as permitted sender) smtp.mailfrom=jiangshanlai@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b0361b7cfso259063685a.3
        for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:54:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798113258; cv=none;
        d=google.com; s=arc-20260327;
        b=Mliu8Ivc/+ODXKZhgp8L9k+jYFd2RkDpgtakAkdPlPOCbHYz5+UidWFvuzF4z34/lZ
         lzXaq9WxetxehFSTJEYDkrpXOilVxhatO414rEqL09FRX7RaIE+PnUIb9nUFNAQtgDst
         vkFBGptyVCNBPGdeU30ii70oAHaxVIE6r3iygb0WmCVFZCjjF2MSpgr9Cq0vHWquEj5A
         EyL1OU/k3BPufXOrxd9A5Ml5cz6p7/n2ukPadJpVYWGQIIkx9jbGzjJkd9XL94uQT4sg
         tDtLqd1SCuq4Ui71r+nrH/NSgroQHkVtfL7O8nBWFAUZXNO8+XRo3aTcPZaaOukYIOHt
         WE1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
        fh=L9M7no3KU2oxhlQXUxo7GfV46IF9nVaZnQKzN6HnvxY=;
        b=gLSGHyTmW3SPLnk/IrDWbh4dVryCrhRE8IU4ZjtboXbvGlFMEQu9Tp2W2NXhgZRAKt
         wtA+DevcfvuEijDEOYDbXiG5+9OyuYfHw8OlZPtDVB0Ima6ZCrKOu0Bocj0vDC8/h2oB
         YKSZe92dYCKwX0242Jm8cnpZtzBO2OOMzGkf1NT/gEsGgopPayvyocYPBhG6lW6y+gf1
         QztG2eRt8W/YzwQtxFFbCF2lWc0eegw98NN1qvcOOVT9N8n3jGBXNfk4wgcyhFI0z8ys
         sZupPL5SZMe+WHvpfGfiAKPGQcNraDDGqt1eBfRiJy4JqA2w8N7VL/Y9HLsVG43zAH4U
         80ew==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113258; x=1798718058; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
        b=huZx2h1PFzw8hQgyZQbUT6ZU/iszG+u3zK3J37Y3T+wz+8MY7C3RFlo6lCjpe0xMTo
         uRs+nOPcEwxZP34yIkVIpbW/hqdxbEb3CkbHVNCN3EQQBOBGF9IxHsyCpAiO82kcv5OM
         B1MPgTsDglvzMhddHF7u5ncYJQPuaxHrGHHz+j6d7UmMRaFEwOX6DspCA3ugbG7nibUO
         EpKrmNeN37HQ6FwanSk8dd3AsqOXlpacklAIAGMrItp8DqF1vRcMWv9ltNdRv7K2jfkz
         TaNC6oS8felsDxnS0jpbPd9Vh6q5I3BpC2jWhBc38CXFyNvPXIIW6juut3z6G58BvOa2
         P4fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113258; x=1798718058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
        b=gaTh8Qtj6v9bTw4UcUyt7qNW6DvrMRjM0mGb91k5QjBvmI4FqT0PMrO0jNhestiqUB
         +VfHpv2KB1XqkRaVNedH1q19i1tyLtguG1iMB+7QQpmpEuPShPbwdq9J9lUDTvI+GCcw
         7XHcIDRSKp8mk6QvxwwciDaogVHhAA33ah0J6DL82zAHtILLh32igwZaXqxq/KnNJocS
         qSJgP4KE/B5vYQv6Eex0APQV2djPbqF2tyNyT6cZV4ngu94Tg5l8uUt7bu9GuWACMb9/
         IrL+o3cxKr2rzFFxSbk9WKUD+DXj7a/tD7vuzcaVxwlZTazkcpgbxY4qxiYmU1w0eCGZ
         0PXw==
X-Forwarded-Encrypted: i=1; AL+hErGfYOLEZXGmAgngDEukFYaZxcy5xsUwRDDooeAgbcd6D5FOE1HccZY6iIwb6EMWl3mh9Ksaen7tRw==@kvack.org
X-Gm-Message-State: AB4q+uEwk81m5TpBnJuFJYKogetl8f+fJUhdnIeTQrn4NzCXwplQo509
	3+ILz8Clpm7ABQ6H9Sbju+atpDmBH/vfzBvKP37WmqyJ/Znw8NGBq/3BiTfhdy6R0Y0LVPpykDI
	w5ep+CN9nAyzNKZKuS5BKReWBWbA+ds4=
X-Gm-Gg: AZFdTZdh3WY+cQmuF6c9NIPNpWi/r6jOoekx2hQPTBHAZaHchBKGvXbkjMEn047LuDe
	QMDlm3e3kEV+r2obiZcKaoN2bwNsLkXpKTz8/0BlpiNXfXfkIoXaWM3FvseOs1OVMaelqmxbH3J
	WmFhF1Jz5aHQhGpDuWsEUMH49RdT6GLwKovMy4UUOlEh/z4SW2GyihRGNCZOoope1bHf5C2kVze
	o4U8U18SL07/Nqsgho8JJq+8eV4znp/mrtyBZyb3R8raxjFTl8w52b2SLZCOBNjaaS/6ex8qXzs
	52X3WLVvjVIsjlh2P+Wveimg6shUE0RZAHRziebYu9P39aDUsdi0JousYt2zq72ZH8B/dm0LbA6
	1s94ukhIND8RQ3PUXKbrrZC8rISNRVglEfQA/SiGLCevGGpwfq9EG4YxdFBBLeAlp6tCgMs/3IZ
	b9C+MKvMwYi0AX9no=
X-Received: by 2002:a05:620a:44d1:b0:93c:2c0e:7ac with SMTP id
 af79cd13be357-9562b365f95mr1609150685a.53.1798113257732; Thu, 24 Dec 2026
 03:54:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207151400.91251-1-jiangshanlai@gmail.com>
 <20261207151400.91251-3-jiangshanlai@gmail.com> <ayxA88_sfQibLBTy@zhexu-thinkpadt14gen5.rmtcaon.csb>
In-Reply-To: <ayxA88_sfQibLBTy@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: Lai Jiangshan <jiangshanlai@gmail.com>
Date: Thu, 24 Dec 2026 19:54:06 +0800
X-Gm-Features: Aa3M54oEsObwHcqghgyu6jiULKDhrOjsR3nAfyy4iAIh55zc9vPi1VxdfJlamZs
Message-ID: <CAJhGHyD32eU8cAN3cvV7eoTvPQdsfomErU62-DpFrCyJJhoqHw@mail.gmail.com>
Subject: Re: [PATCH 2/2] userfaultfd: keep unread faults on a separate list
To: Peter Xu <peterx@redhat.com>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshan.ljs@antgroup.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, Andrea Arcangeli <aarcange@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A28142000B
X-Stat-Signature: e9hbshwsdru5twpy9cdkquooomsy1q4b
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798113258-655138
X-HE-Meta: U2FsdGVkX1/5u7PnqCgVdqZ3XkHaXM4mJmK+iGZl3BnGJvfZrsmPo2TUpg48/gk4QFHqxY6nNoKvnzk5p1nM+LBRbwAzKvZQhEOQdt+gUU55OXPS10fviQlU2QQdLyhet8U/GpjH1yWyg5UxFl/EF7kCmGJjPXj7S4llVWJ2v49ARm0t7jmOka+wXZrl494CVy7rTsqABHPw+iAz5x6icbfId5CpBstEMIPwh48sTF2JoPaEaOnZmlGFZYh6bFPdWtkU3w8wlkZm/bQu3KzOwNrFUDD9/smClywNRDzYzaFFJn6LUjmJoztxB2ZWt75sLBbM1g09IQoy7vW9Pun5G+Bbsc2iyTX//77MSkI3DgTwojjEaFxw73J7CZbl5fc3G9EnGTDN3UgkYcBoSoFWtNEt4z8g/scuB1+bxv8PU07omJ89C9q2UKqzdF5p7Ktntu9OqgqNo/dy97XExlxLoD3W0Jz1J1FgTLroAgTdDbVeBuo7z/9j1yJcRnDvxL3SnwzgTJCoeY+LL7xjvuHzh+1TWnxTkgGBQK7xtvEjm/uMva2aj7ExbiLmn94vUaiZVA3upfQJWxmNOZqRnu7akw8VGtvaOgakcpvoJUrRQF1/scOVeAvycFrhuO6+6hj9TOQ2xFlMZZBA+no3A+8nd4Hu7sJowqFJuWi818U6slj7wjeTQGeWtXnO8QeIE++xyqyRyI55o6QEXc0CcTnB5vksPzcBVVTgEvHGE8AhPtV8D79umjHl7Ys9ySjyLGH9+KoOPeFil+5oLTshjwN5i7yzLzaJ3HwzRpFhTWdg2ENFBixgpZJojb+haQkcyGgQRFHmmhhDzKTNJjial+U7VClmjKJMQ6t8bzbrii7JZIH1Rmlu/DH+e/vVA67vo2/I+mGo5AiApFEetkPckRG5DcLKZ7a8hNHo4+JZ9ykrOkUZlfUnTDLlrHkCyDwmHFE2fvEbHnDLN8NiHpBSdvN
 P735uxrO
 ZC8Hr+IGNl67NOJYMKTXof+27ocakBTJxkDCIDoGsY23vCOYjPeS9cc2hbgslj3ii+f4PXBvnTFvBGqUd3wHmK/x+/WNw4KcCyH/2fdHYM8fpAlALAXYarjhQxsmvbKLw+IQwnc/Hg+EYBYAvzeuZR56MFGAHhlcu5jzRZZoDVrgmAaIHmGVAao80sZFtvWtp6GzNgGXNsfvd65sTZTUmTQHqUjqKKpaM39R/+xnOxBxW4LBXjTuqFIv1r4Z6p73UaOJO2uXAERqQkgNpsNT8fe4+PptHFzaAXGpy/IihMxNQF+aa0YuouBBXhFcgPXC1C94A/rVlB7QNLB2cSNp2eoM2jawkWMXzaIg1qb1fv0t68CXKlmbU1y/6dgHXoN8IP+e/bSlu6T3k0CSGM6RQUXMk/fFpa2yg2u5CGSNfXumoF8X+wS54XGr+ZitwvsPVCxvZ9ajyfbreqZlNfmYYzbfjFlMqHloI7hliOXeyKflVtP1N6COGsCxazU6xcAR/0E0sD7qaSk+d0mfUmGLisPfnfR22TKM5hOQ3RS8DXDTAjakCburF655PdZTQxgR8+Dnz/crQIqu8gdXO7IwdT5CAts1gJPFRNmyoMsKCfpLKL3OjibU0ZDj+XdX5xnbHyKdJfBbeIeDStCxP6HJV6z8nNXL6mC0ioi6QS7sKZubns1Zf8O4U4Mg1q5n0PrC9KX/jsu9UCjhN+UY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Peter

On Thu, Dec 24, 2026 at 5:45=E2=80=AFAM Peter Xu <peterx@redhat.com> wrote:
>
> On Mon, Dec 07, 2026 at 11:14:00PM +0800, Lai Jiangshan wrote:
> > From: Lai Jiangshan <jiangshan.ljs@antgroup.com>
> >
> > Reading a fault moves its wait entry between two queues. A concurrent
> > waker can see both queues empty during that move, so it needs a
> > sequence counter to retry the lockless check.
> >
> > Keep each fault on one wait queue until it is woken or withdrawn. Give
> > the stack waiter a second list entry for unread faults, protected by
> > the same lock. Insert faults at the head of the unread list and read
> > from its tail to preserve FIFO delivery. A read now removes only the
> > unread entry, so range wakeups can check a single queue and refile_seq
> > can go away.
> >
> > Unlink the unread entry before publishing removal of the wait entry
> > with list_del_init_careful(). The faulting task can then use
> > list_empty_careful() to tell when it can release its stack waiter.
> >
> > Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
>
> I didn't see anything wrong, and it looks like a good cleanup to me, feel
> free to take:
>
> Reviewed-by: Peter Xu <peterx@redhat.com>
>
> I also cced Andrea in case he has things to say.  Only one nitpick below,
>
> > ---

>
> Removal of mb() is implicit and not mentioned, but IMHO worth mention
> commit cacd9ae4bf80 ("poll_wait: add mb() to fix theoretical race between
> waitqueue_active() and .poll()") in commit log to be clear.
>

Thank you for your review, I will update the patch after rc1.

Thanks
Lai

