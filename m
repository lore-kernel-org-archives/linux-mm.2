Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5CC8606A322
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PnpJpNpZ
Received: by kanga.kvack.org (Postfix)
	id 5D82B6B00EF; Sun,  6 Dec 2026 17:31:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5685C6B05B1; Sun,  6 Dec 2026 17:31:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 428EF6B05B2; Sun,  6 Dec 2026 17:31:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 099F06B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:31:11 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id ED578C0827
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:31:09 +0000 (UTC)
X-FDA: 85515005058.10.558AD35
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	by imf27.hostedemail.com (Postfix) with ESMTP id 131BD40009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:31:07 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PnpJpNpZ;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.133 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796596268;
	b=WrLr0IAg3ATXAuB+DNXm7p8OEo8DOygiM72pI+cE9E3DoFC1h32AEhA+IaeLQML9X69fRB
	vE4w9GOFbD3OgO7COZbF80zbJ9MWGNTvZyHWFvIxqh/mqCn3iKaAFCxGv/l/iVoTOuIQTS
	2E+29r7k5pJLiga97M+1hbBGbkJY2O8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796596268;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c4oHwEKRDcA+vgXrdvl3YrmOLyJ9jpLJ9c+CmThukrg=;
	b=nXzeSM3W5zZTcpRl4vo2pkABwZDq/6mmgNfakYYfHctsswNy1LGwDDNcC8YVvGWZv0fj03
	ly77wb1UzR/upyfhmCDZdw7VMdVIQu9UY+F4GW0UON1q/jYLGbGnOuZpsAdoKx6T8yqbE4
	NqyTekhHgk8xYc7Du0sWiRm6Vgpil7Q=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PnpJpNpZ;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.133 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b50788d48eso6927087b3.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 14:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596267; x=1797201067; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c4oHwEKRDcA+vgXrdvl3YrmOLyJ9jpLJ9c+CmThukrg=;
        b=PnpJpNpZwdcPIFc18C0auBfJMinYvmpP3KMywwVXn7pU7RyAXS5mECXxWNNjXYGJ3o
         a1wmTAlGU359fAi7elg22f15wVq3mEaymO4B7tVu2LsWYEru2dmyYm90Oo0QlGzFUuv2
         30RKfClloDsFHfztPcg825HaomO6orbAHC0Tk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596267; x=1797201067;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4oHwEKRDcA+vgXrdvl3YrmOLyJ9jpLJ9c+CmThukrg=;
        b=naGmm6x7iMz8O1PlVb/hqWalmVoJGqq5dNHHUIIFJSJsUCOAGbxDR+eLuQdMUakqtj
         R2Nr/KR2qfFQAl8qDqIyJYPKP/IPWyDXv1uhhRFNwP3cjeCef1/M2xoK6t2UJNKUkTG3
         Y/MCad9iph0ht9Hfyd+g7Uv6pZ//FpDzCT2dF7j6VU2psQdsFb1c43zgA+CFj8PrKf2O
         jIHZnUVCKaRvAfSa9ji8kyjL3kR+sKq4v4B/HEUOJ81c1UU1FKefTWru3klaS7SMNEki
         /ionlq5sh+oT1qxfNMgaBSGMmBndZhgMxcnslB7YJ0f4OGL7G8ttCAqc7RDc3JA0Filt
         vZug==
X-Forwarded-Encrypted: i=1; AL+hErHQD7KEooPxzHOGBasQjU9s4w6quQU6D9CjxjnFWHeWUF/gCiOd5mV+GkH8Qsrq2wkLtaKzVyJr+A==@kvack.org
X-Gm-Message-State: AB4q+uGxAYdAK5CPmnwFwwWTwoKmgiGhkzqIZiA+IrOyGDuZL0PNApTF
	j2KAYvfC25aUN/SYq87k7F5QGEcj7MS86SjjTWkEgrNvxindXXKppII/QOnRvmRIJPE=
X-Gm-Gg: AZFdTZe61p6Ar4to/DryurHnuSFDJgL0/1kp2CIu5TAscNZlOrs67cqLOZ7ijd5aggz
	bcrwG3I0xmMEwx9JyJQ2hhOPy+AWMabOkFenmxd2xmYyRMX+g660KXLzqBHiRHwarhVI6d14sWb
	SKBRcPkjzaOJvYnt+8XU9Qeg0fedplbqLFTSgl6vuRA9YxiXmv3z2FXqby7mCJ7xezpfnw6Gk5i
	EUrU8KlTFc73ctxoV3hV7ZD6WLQlnwAIS88Wr9xTyrVDngacZdae8y3YcxiZN2Bekx3wEZtslMF
	dqYjB1Gl7/SydfvWXnahKwnS4rMbxGuhXu3Z73EoXNZ5DT9q4YhLO3iLwuUB66V7ldp3wSbStF5
	uXrwOIinpfj5VGXD3AWkV828KyOBoU7ZRIZeiSUr95rWtqZ4bBPXO+U9PXF5iCSQ5dk8jL2T2TU
	wGgUZj/U9zbOUFsueNZkKoCD7ki0mZyFXoGsWVagonDRkBCPpv5hfiOi0q234uczc6nTf1lm77h
	8NeX5EDk2m+RDNyUW6mz2fYyJk9WV6Rmae6+7tLvxq9wP0NheYXktgNa+jX83IfYXciAae6wpxT
	zT05vknKOwIoCTXxmBP0vfdhbP/aZMIVxU3XDYEnZvgoKICgakhGPrvt4EiQe0ED7SgK4oynbMM
	NL4+p5prqVBxNQAMmJL0reYX9y/okkgwlcTwEqYby0XveouESa0muYdwxNJkm1tW2hdozhiTi0J
	uOow/vCdl2ole6S75AwqUi4T3LcrDyOuyAg0X4IzjVYB5YWOlRCIk97t0rIyphO5adT2raBV0sl
	kDjkCKO4A/KsMu1XQZRAT4=
X-Received: by 2002:a05:690c:dc4:b0:8b0:a8cf:f442 with SMTP id 00721157ae682-8b660de1a2fmr30493817b3.64.1796596266935;
        Sun, 06 Dec 2026 14:31:06 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm37662567b3.1.2026.12.06.14.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:31:06 -0800 (PST)
Date: Sun, 06 Dec 2026 14:31:04 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Samiullah Khawaja <skhawaja@google.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>, David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>, "Heyne, Maximillian" <mheyne@amazon.de>,
	James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Praveen Kumar <kpraveen.lkml@gmail.com>, Sagi Shahar <sagis@google.com>,
	Vipin Sharma <vipinsh@google.com>, Vishal Annapurve <vannapurve@google.com>,
	"Woodhouse, David" <dwmw@amazon.co.uk>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>, Zhu Yanjun <yanjun.zhu@linux.dev>,
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: KHO bootmem without pre-reservation
In-Reply-To: <2vxzmrqmtt86.fsf@kernel.org>
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name> <2vxzmrqmtt86.fsf@kernel.org>
Message-ID: <axXiKILnxEX0Hz5P@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 131BD40009
X-Rspam-User:
X-Stat-Signature: utwfmzsy7xdumw3bc6xnwqj3qj18e5m8
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796596267-608406
X-HE-Meta: U2FsdGVkX1+kkgej2ucoO8jifYsrQdosq20mulggjl6jP9bNMtBgDlWkl7H8oBt/Jxs17gtWeQj5G649kO4HR5sXsWzZJ8wCT1rYxTr3mTMhdq9QTwbMZ0NzU6ZTbbGLfRmdXLywekK2xMsP7NUMhojukUEFKCi0f4k66lL1RgEDDCbOJ0yWobWn69lOhQeIo7umClo7OxgllC1dO7MGbg+71femiNJmh3qWlbukBvGuZ75+L+2nmkpjjVlyq88v5vWdoy2f1vtcgglxlp+RV5SCHtdXj+0is1sAJ+sPd33SRAInyPVHev+8ievyNkwIhz5yekZ3uBTFtTRjH18om6Dx0pQpTVFey8i6H/LBhII6jBtY22Uc0sjfnG8PKfkvM4rKaFWbMXF11StSoYBHhAD9wlB1sgJn+LdNaLYgq61lRXWj7FAQ87RdRB1Y0n6+MUwhI+BojrMnkatojNFTu7iKzgSeUTGq8nmRoomVGT9BKyJ9dXs+MZS29SKIaeaWV2QxQbBhDK7FsUyr3BZrWJ0cskWT+SbbBNS0THhofc8rZ7USV+aK6oBZq9yfN7/rR6KofP3MeGkRlLUtaZb7mNrg/Etp5yASQDB9wmW3AUW5PqpNnAIuIyUHuHLptQ9oNNJf3MsmxB7w2ai82B82iKdQDll7FPoVhtFIqq5eU7oZfXoNDejz1Pi5V0xVlVPBX+2/ZbOruYc3sc5B4EZymmDvvQY51gQD17TV0UWFK2Et8Lp9gHhREovJFP/D5UV05tuxrRRm3rAVYY0f9JY8povBxsgJFaGNiDveoUlW4S3e/4NtjxrZMP94u9Ddq2C5Vu9JzgEtcXjl1keLyZuBi4/LHS5040gClgXjsTdQSaVdKGiBDY9QOUZ64lFWOpIGZHPjai3s3lenzMxsa+rUkINnOQ7GPU4NUdIGOy9ctXnAmqmNzQObmTqV5E2X9IPDu8GK1JGMVe9oIeuEizS
 YZC0n1kt
 hZLnZjC6txumjAx/0uX/krfeXSpupu2QWksRAlStCZrzfbd+OCc8mE9u7D5xs9xsGCN7LGJP8EyLzKq6lzHGKPMgQf2ZtRLNEBw2lYuLFzEnedVuAf1MrwlzLQSJt0Fxg9zZUryCNBCfiZPK4W+NFrDuOVKoSrThsLoLfIy/OgL/jF87ylpjioRC7RRCkYInUltTzH/b2EouADBBOW1YfPGKsiiWGEWlji9yj55FVbafuyxJ5M99AJw6+Ob6stXakgPpTyicqteLsyQPS8qIQjlaYm8ANALiZpU7jfJOaIVAlpsUNrN2Apt3N6c7CtbX0rhni5Q8qnvf1itajc1dGf1uNfB9ozydikC6Qhf8mrIv70xCSmCdwVlIyR3bpbDRGPsxUQ2QKZdNLX2ODiELgyRYHWqtoTMY73A6MuzlSinRFcaA2tVG+NlZcHgn3KgGLHQPtlFhs3VEpcjNp0OEit0NVS3R0Y8h3bwiVKJE1xDJMwkQI7FA2T8ZE8xDTinTVa/5VzguH5SALoEAfOWH3DDsZJ4k9O/wTr1YaaR6iqVOntYNaw3rO0WqRy02IRzz73ViERrR7u3K4Op5YxnjrYn0J/PYkHNRkJULu+FlfuuHZiZn9hyzX/JPS+bwArxA9X4Jf5jclvR4J9bLgY8FoZDB4uTNDHJoFHOaDzLzCXiw/pK9KtHmDoUUxpH6cIIo48iJkZnJbEjLj7mxrCgUxQQs2f378zZuG4FKsOF8m+FqQ4ss=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratyush,

Thanks a lot for your thoughts on this, I appreciate it very much.

Pratyush Yadav writes:
>Why? What exactly breaks due to bootmem size? Did you try with Mike's
>sizing fixes?

I just sent an email going over this a little in my reply to Yanjun [0].

>If you only do large preservations primarily, like 1G, this idea isn't
>too bad. With a large number of 4k allocations though, the performance
>really starts to drop.
>
>For the VM use case we have today, I think that is fine because most of
>the memory is in 1G pages anyway. But other use cases that need 4k pages
>might suffer.

Our key users are VM hosts too, but guest memory there in some cases is a
shared memfd faulted in on demand, not hugetlb, and shmem THP is generally
off, so it can definitely consist of 4K folios. So we certainly need to be
mindful of fragmentation.

>Yes, if the changes are simple enough.

Thanks, I've just posted an RFC [1]. With it and Mike's fixes our 64GiB
hosts reserve about 2.8GiB (twice the 1.4GiB in [0]), about 2GiB of it for
the memmap, which makes using KHO quite a bit more realistic on our fleet.

As an aside, the next kernel only needs bootmem for the memmap if no block
is free of preservations. I did a brief test with a 4GiB guest with the
node's area set to 4MiB and the next kernel booted and took 46MiB of its
64MiB memmap from a block outside bootmem.

So as a first step towards discovery as the primary source, would you take
leaving the memmap out of the sizing, with the old kernel checking before
kexec that enough blocks are free of preservations to hold it? Its size is
known to the old kernel, unlike the rest of early boot, so it looks like
that might help here and not be too finicky.

>Here's one thing to try. Currently there is a single global bootmem
>allocation. This means on NUMA systems, one unlucky node gets the
>allocation. This node has more CMA memory than others, and is more
>likely to run into memory pressure. We could spread the global bootmem
>evenly across nodes to reduce this a bit.

With Mike's fixes there isn't much left to spread :-) A 4GiB guest with two
nodes reserves 364MiB, and the global area constitutes 4MiB of that.

I _think_ I should be around for the 14 Dec call, but if not, I'd love to
discuss it on a call in the coming weeks, holidays notwithstanding.

Thanks again for all of your thoughts!

Chris

[0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
[1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

