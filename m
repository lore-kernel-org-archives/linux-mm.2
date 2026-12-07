Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E6E5606A682
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQTWOTTx
Received: by kanga.kvack.org (Postfix)
	id 65FA16B05C6; Sun,  6 Dec 2026 21:40:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 636866B05C7; Sun,  6 Dec 2026 21:40:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54C656B05C8; Sun,  6 Dec 2026 21:40:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1A87F6B05C6
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:40:36 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9A02F1208A0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:40:35 +0000 (UTC)
X-FDA: 85515633630.21.2BF21EE
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	by imf20.hostedemail.com (Postfix) with ESMTP id AA5D31C0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:40:33 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UQTWOTTx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796611233;
	b=XpN1O6fBR1keixb0WEExy+I25kzx7G7eHmp6eThlqNU7WY2sFuQeTBTatvTc465hCQqP1k
	yXCKPhuLPjOvvEThI+0kNHBnhHXpcTvA+DV22Xo/FmVcYzvsz9DrI1kFXB61kfcs2OaN/S
	2jsofBhiq2AJFgnsKj/t9TiaMReqAls=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611233;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
	b=xC94v3mz34QfFuctCfYzNi2Icq8rMJp+RlKt0hzQ5p2xlvAAXngmplbxr5jRvHz+q+bYMY
	OPLtJQIF1Qar2pc5yGfEs7OLVgwEdzaF3L5wjpdosRxPUxIjXzjgrLbR/ut+XkSYbcx6oA
	DzFS0ueyQMiTrHKIJoCY7gevd8LKfVI=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UQTWOTTx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso2413861fa.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796611232; cv=none;
        d=google.com; s=arc-20260327;
        b=qWOH2ECpAkJUUZ4SMxfcmjWcBZMrGBNiLHdyOv13PsL9vcCTT2oJ/nz4SFQO9Yh2qm
         sgjITrb5TfQupNu7YW5IhZHyWavwTrx581k+wwsxmCr+EQ2JZaYwUstr6iOCKCMSvW7+
         IphD+JsesC6FZwnmtnziIXQvyIlp0keJti18mo5O0d6o5FG17IFWuhNjgtE/K75riLYX
         LeKkWxtwfqdEolk4DENLM9BYWgmtVYmr5Y2/2ClJ7dJrzebuby/qhM8Dy1p0Ko/rHY8F
         6RQaOY7vJOk38jU0KjCCmwogkyjFNYRuJe+aSswQ2fzMBf5AGQgbBpIPmxduFQaNVLUF
         IojQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
        fh=C86w1kc523vdWwBi85NWH+FG8ajx9uU7kwIl9rGvEj0=;
        b=mbcnp7PCbpg4Pb+s9kWj3g5KMy0f8gC+8nNhqPiaK0eyawedUMMzZemkd8dkHg59m+
         c1iMLvQ/oGEHYMdqd2d+Q4pA32It5WFYPuXbSox/j1/q3whsCn4M4hyjy+t5AuJI3BAf
         /8wsVE/wEzcrTQrEyc/rOlUQzKVxPGzQun/+a7NpJ7RvCT/fXUiJNVnbhVYShPoCxlHF
         cFBkdhakhIffLkY0PtAzK4q5s2Af9P/HrpPt0ciKKSU3/NSQegGTVX9uj4ULplOIZC2B
         /ixqRejIUOl7csVpCVbb1pjuPG/2hLKvJVX4IydZQbWdTWbf3ko/0n2fMm3o8Xp3y+5S
         q0kw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611232; x=1797216032; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
        b=UQTWOTTxf2ErUc3ZeSTSgHUSF4CKU2Y1toXHVI4+ZeRbJ2FLtj3Z2NPjNy0/3wJbDv
         9Msv9Z1t+DtlVc0cqDIn2wyL3UlzNWWGXqEn/YzZCVaqs6D+UnyjoKcvvELx6sBqYZRV
         doOg/buLpyA8GinOmtJZKdkieWh1E602MQMQ9GJmkIET4UMBn4FOvjOCVHhF67bZ2PSx
         xLazaVttY0WDuVVjnsrJklNJii08pc4KIZ0FlV6bq5aVr/eoSeDiQ9EeiKdAoYb02L/3
         No1gsyGXbLmjQyMcCZgzpS/tusaYI2dZEOBDUJhEBOGFE+lODvbFLYo1t5IrBN1pzIZV
         5vhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611232; x=1797216032;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
        b=Cv8WLbP5HdDHMMp68nzx31anEFCwJ2W7Xn93r2l0BU/8KZb3wkTYg5QLzUAP2/+zIb
         hxLSFkjyfHRTUWlSY3MIf8zh6kKAJiht4T4SdtD6lsltGailc9dhn4SKV7ICrKNSo1kS
         2qcxxbTRA3JtgO9CUhMV/b+jMtHNp5Ry2Mh6xkznCA06AOgiaFf+QAEQVVSbK0CKdnR6
         8Tu5v4g4YF6uQIh9V3bzPrCR5GYLRsOivwRk+lLhtVGPz/m/rI737YGPPhPXLLoV7w+P
         8qoFFBtDKdQZ92zik0/frAfauqC50IIGKeiiTb00X+UNbOazjWC7TbUIBtMjKlkWdllg
         ebZg==
X-Forwarded-Encrypted: i=1; AL+hErHZDcFr3Vupql+5ME5BmwqVPZU6DrVbtUR8VE4pWGPLvHKWEq6x2YklJjJDVWP+nbtcm00UpM/Frw==@kvack.org
X-Gm-Message-State: AB4q+uGu6F2ZdR3p92DpfAx039lFzB5obKVuFhhzFw52TgTzaRoa7z+t
	xwcWv4EWnS0BIFhFX16+Kz5JTxKNZjRQdI/4sTnBj04UwU+V1UEVFzRLcPWAEKE29d3E2z1z0cY
	EwGuR/qGS886Vtem30c9sZtep/bvThjM=
X-Gm-Gg: AZFdTZfgO2xVhA4zADogSdYSFA71FuuDR1CnpJOxqk6nS6bdwqVGzKManVfmjnXfIge
	s7Tjx5iK5zva+qVDetUK4fapo8NwKzjG9lgXmdBQWCnDhfm/HfHOegwBqOBWVZnDNarszdxQ/ym
	jZmlSBCQdWyGYifBZG/KuFd9lVMZIX9XdEEaGKD4USbYvgtp66GeOlNRbTcbBNuT6Z7O8qJjNk+
	vrXH6WMBc3JCcBlR6vVPHyq+zGqyCvOBe1XtmafZvdUzozV67wYOM5GD4otuO+ESH/0yoEIrcYa
	A6XZcgwGpUnnPgMAA3g1wODUnVeKc7Zk1CTPlzWng9z/pq3whrdJyOZL1nHQgzy2mnMVqakNzky
	E5bUgFk+UXia2lMO1z6D5yO+0GZbGaK1tS5X96g==
X-Received: by 2002:a2e:9245:0:b0:3b0:19ed:2bfd with SMTP id
 38308e7fff4ca-3b019ed32a5mr8757821fa.1.1796611231823; Sun, 06 Dec 2026
 18:40:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-2-hanchuanhua802@gmail.com> <sashiko-outbox-251025@kernel.org>
In-Reply-To: <sashiko-outbox-251025@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 7 Dec 2026 10:40:19 +0800
X-Gm-Features: Aa3M54oiEhkW6bC-XrXn8NvfkrNR265p40r6F1bZMTcY4odsmUb5_PVQDBugzVM
Message-ID: <CAD0eUrZWxcW+EipyPdPq_8X_tw2vhd1kf3tAa6OY8Rmgg29OQg@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
To: sashiko-reviews@lists.linux.dev
Cc: Suren Baghdasaryan <surenb@google.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 4xi47ugpgrm3z63tm9gcsjzj5j6nmy5o
X-Rspamd-Queue-Id: AA5D31C0002
X-HE-Tag: 1796611233-772575
X-HE-Meta: U2FsdGVkX1/yk9o63Qp8rsd2r3eiz1SfWjdbOwtbF+vp8iTaDkzGWikTthrVbkNY3nbhEdKDAsSDBAQnb/KtHg6fkdl7Y6v85GroYqH8mX30p0krFySfNegp9GZv7cYZcQEm9406bDx7+FDvIZcGQCk3oiZX4YBLdlLBnyLv61RJN4H17xZndhWPz0D3KDQ3ci3X8Ia0AF7iGMc+Gys02xLaOMc5yeIWLqrbsiN9jFEktIsmU+5obcp0xd7W/0+MBkswKtxjdPTTUFlRkhnNa/gSlbDpROhXpoy2PZ3JflQ+m+WRvqn35qOhaFV0BI7eF0Gfz3dnO6hLn3pdXsKVtR5VvwdbHW+8ZMza79GyEUMGDctcU7lPSzMQmpc3qRiVS6suXkObaDzRd/wKfiFHxqN5JII/NdcFSDpX3WkcxZvPws63ddI0dPwXdQYbN+OLn44d5Zb3Ub6575vr5zIg59INEh/dYXUA6tiMnvppf2AQm/JkmBPlTqsialIIXT4H6X+bNgk35j42sjFACdzeG0/oYnHp/j9Xd+/jUJnUD/otbSfTvXgE8+OEfwPL8ORvezAUOnFZdB+OQBVR5PEbGRaMk+rUplz1L/Ne86mZ9ArmTOmrbweYdy4yeUa+wp5tnVWExSpcqzYWly69qwZTyF2PqB2Xu/Z4nxpFgwYDKnuCPiBIKvLXrNaQrVxQGWtypye4JtYcz7xpP5uX7xYWkTdgIGnIb878taDC9gaJivkJVO6FrUgLKvVWQpRDWAubx2GoHNW4aNlBGcCyO3UP0NGUAHb2hzxrGTys9qTG8oOJsTpZHAwSW4CdAuIJk3ki892z0jGSlgrlx7Z8XBcE+kpHxsnyM7FExhNuFR8xfCPCUryjQXCKcIxXMOPobJ8HMsyeOizO/e5UkinFFiH8YF+J3oTmLoOjkEhQn2M5XyZsHt5KYuLqmqQdTuL0Z4dR0S7iKgCZ6IHMSAv/vra
 gUNUTx2W
 MZqZDt+fCWawH/yl4jD1GYbMstBo6PXEFLx07xUSS98Pz++zuFbLA0THL/fue7cwRHddRp663XytEUgyeszIWaY25CBEDUwLdhXe8kzM+v8K9a5N7yoDOguPHlmYs5M60VecUhpEVAViz1byu3SeVtZeugduNK0YxZw2waY+oYl9RdC0G+4LxKdRsHFUIkMPO3njsdLHEd3Wryf5+1YmfOpV1DkCa4udgMtOtQmeqMHK8oUaVZ6jsbmqKwjLpPO/c3VO9XkC5l2MpLjJPkR1lUCNYQXpRrpIwhMNrJU/DYGcjWLBHPWmsTFYF+VtVEfyPQsPrNF8s/FXAKs3Mdp+zLDLS7z8uUyTy3hILCuRgG/wnoxxRh2KL+o7RwTFgJnxduVNW7E+pRQVG3WVXf8PYWOBeyWdZt89cedeVlWU4sSGuy7iHFwCS/QxtbvQZfB66CorSl31el6LANryhqx+KZ7e39UqhoB00NtWaLBqilguS6iPcHHoxctIWYaoLa78OCD/4DDGaLkiVNQnvzswHUmEpWAOQsGk+5RwOVMyB4fjRsjk6pSifOhi8Xg+O4pT/9uLb/tXyseY/a5Zde/Qa8dGkrnboJQCdgeOEaH0hDMTHBigvtq3OW6LMnPC4m3WWSVP2Lk2gJP9mLHiwLEHSR6AdaNGK99JGG5arGZYsTQXxT4oX2ZZDnex3FUckMmLpG5OoXZSpWd1Yizz5i4bj6GcRXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 11:56=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> [Severity: High]
> Can vma_start_read() still run synchronous mmdrop() while the caller's
> RCU read lock is held?

Only without commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()"), which this series depends on, as the cover letter
says. That commit is in mm-hotfixes-unstable, but not yet in the tree
tested here.

--=20
Thanks,
Chuanhua

