Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B376606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 23:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBMVRfYp
Received: by kanga.kvack.org (Postfix)
	id B67676B09BE; Thu, 10 Dec 2026 18:52:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B18836B09BF; Thu, 10 Dec 2026 18:52:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2E0B6B09C0; Thu, 10 Dec 2026 18:52:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 875F26B09BE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:52:28 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 16E031207D2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:52:28 +0000 (UTC)
X-FDA: 85529725176.09.8F0145A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1DA4240012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:52:25 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fBMVRfYp;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796946746;
	b=c5wE2gbLr4JN2G3AN9Qcrhjua9XSDRv5SaFNmW2y9td8Riin0lSMb6rTQ6t7uZmphqYZLp
	GKq1Urtio+CBqAZjVCnuUtjH1A71CWaGB+vRrO/MZBfueYytcSTAQKkeLm7w9AKeEEhFQI
	TXrjYKI4DaVfUWs8A3y2EeYnP/gRsr0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796946746;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JgJQSbBPzwEH4NFcrChXDTrGrRQzoggZ29dUwpNL7TQ=;
	b=cwE6hIqFS38j1engNActnLt2fq1EUpHFevZRlG4l369ksNR68M98VyHCE+Oyqo9z70thoA
	AHk/oLizYOrbIUt35sKyq857fQnIm193+SOKemq/WbGsCnhip7wL7bG2PcF7hfcWWEIhva
	F9YgNu0QMmqYkofNGkkjGwDu1Xc5AkQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fBMVRfYp;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4216443451
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:52:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F631F00A06
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946745;
	bh=JgJQSbBPzwEH4NFcrChXDTrGrRQzoggZ29dUwpNL7TQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fBMVRfYpuCWz1CqR4D2+u9httHNCHIBQn8oX4FBjnkeuTMdbUHa4x5rQjYb249l5b
	 iyWUb54M0Mhv0iCQwvJ7H62GjRL35FFaI1mJS6omzkGrvk1FEeP26hLUoOWGjOcPfo
	 8bdx1ZNnLp4UMlwjOSqpM6YP/bsotst8aVpZh/kxjPTxYQO3jEKw1IRjrrCQIrDz4E
	 5+r9peisMjYkfjlM9lzsTV+mis/zdZTbG9pqQryi8AOsLrMbMHQk/RE8ciMaK/xdEw
	 pVG7y4ncCmoMmXo9OyRCoarH5U4JaOUp9231hup0A/k4/O4vKywRvTXRd+bahqS9Sx
	 8Ox5ADk3qaI9w==
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5361e313e63so635941cf.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:52:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGtweSXHwOEyl5cj9EBjwxLBy40OgI8oZEBbMt1J3+RPh7sDwF53VsQSfk+49TBsNz/zgdOoEr7DQ==@kvack.org
X-Gm-Message-State: APuU4Z/KtYxXoEq4O+DFXL7tjLTkz1qEYSCNXq0ml1TzESfZtKEhIvQN
	y+bvcmlk0HFMgaF6vix10VRJS31X9BTyj+AVyuU4+RGvEyVvQvy2ITK12pbKbyTAoNQaCNmsD4y
	r+nXxhwRhkrSDI5gROEgI19B+Bd1Mk3s=
X-Received: by 2002:ac8:5a08:0:b0:55b:f867:6f4e with SMTP id
 d75a77b69052e-55e98fa7ecamr22916141cf.5.1796946744533; Thu, 10 Dec 2026
 15:52:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
 <20261209-mthp_orders_below_swapfile_cluster-v1-1-09af9127b2fd@igalia.com>
 <CAGsJ_4xv1aWG9ziafkzq3GonvjCPrydnVJei-L00C7wAL6tuag@mail.gmail.com>
 <axsV3Gb2Hg2V26Gn@quatroqueijos.cascardo.eti.br> <CAGsJ_4wFjvV08oWfDr_7gdjRMafHWCcRHr0R5=4QPOjWmvL22Q@mail.gmail.com>
 <CAKEwX=Orbb=gfgBS0PTNK+3UFg3ZVYMgDFAOd7Cw8SAobPHSBg@mail.gmail.com>
In-Reply-To: <CAKEwX=Orbb=gfgBS0PTNK+3UFg3ZVYMgDFAOd7Cw8SAobPHSBg@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 07:52:13 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w7-W0AHscY-ysJM=yFaCJYdMaCBKCL0xyS+THMKMAobw@mail.gmail.com>
X-Gm-Features: Aa3M54qeLO-jM0joqt-0J-CC5Zvjhq36OfGd64W-lGEsyBUVBXPfP89h_B8HgZo
Message-ID: <CAGsJ_4w7-W0AHscY-ysJM=yFaCJYdMaCBKCL0xyS+THMKMAobw@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: swap: do not try to swapin folios larger than SWAPFILE_CLUSTER
To: Nhat Pham <nphamcs@gmail.com>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Chuanhua Han <hanchuanhua@oppo.com>, linux-mm@kvack.org, 
	kernel-dev@igalia.com, Usama Arif <usama.arif@linux.dev>, 
	Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ztp6u1ppp3wuoou4syrq9sdf5si9jhzw
X-Rspam-User:
X-Rspamd-Queue-Id: 1DA4240012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796946745-935857
X-HE-Meta: U2FsdGVkX18TfTyysGec4GxVeKoMT4aY5stNY/WHCZnXrkkGIWk8lzJun4AabUKRshtDdcRMsb0G37RHCT9nmjw4T+4Ssv9ighk6gR75g/I78FOuRlGNrt6BkS7/W0iPgXjx3In+G6DGob2Y+mcbiYZPhDNgk2+ul4Y3w5E5zXy/M++iGSMKFciCl/iamkSgs6hXq1JKNBbdgtcDGgs4irr8dsNzM6LaR8ivhl2KoRqL9eec+UjgU37lBa5E+8HrMoB4VwuhBpT/Xn65Fo5GKheiGTuOjZUg/tsz2XUp+bzlCgJ58Q7agipjs9o922nvtAEGWK/biew5sWmsaw3ko0ngJFBHZfMvcaLKbeupmQjKiHbCK6Dof73ED+OvRSTEWQc3VI8xCNHfSSs+HRhPlGvXRiWx+jV9pQPnOdbahRr6djZG+K90JY/wiz+LDoCJ/+G7StHw/ZJCthf9hXuxcc8TJrTFtPZZZsZ54wq+p60pJgthLemYYqAiQPSCv0QPDigQRBYh7DCwvKqL/y/ZTLQ/0OFHWbJ5LnvbVSw+7L+3DHNpGeb7Hc4nDBo5sjos1nYKr3NXlQ4uF3oLIWw/zTG3HSMxITUmugH3HOqkpnfETjnM2mHBt/1HDbMWm7L0Cp4Y85hwcvFnUtDWQCQu2TFvBatm1j5eo/WDBBS8Xzrjfy/z2FXCFlqUIYXnclL3W/T324DlzjHL4UtQo/SM1bfycw+1aU59wVU2quatxNc9Dky5ZRo2gcNF9wLr2hVPY9GGIbkbXvFUji7ZwGbdlZX+V3YaWuoQT41/icZFPmmi5CbolCvEI/uMYD0LNgItAS4UoVw8hsVZU/SnXpyPRJfLKgXB3N0nskX7qVTq1JpL6saYDRNazCbeKZbVx3K8AD4wilYTaVToZ6jrJn+yeltJCcn10Ko/uRYwtcRahOrFRSVbuh8KezLaj4Kl3/+toDgyMgNj0UtcSlhp+WS
 rkYKQQne
 EBYDevRes5HKPNSB268YF0k00yVOa/jRg8pi7N435xzSh6UoliW2q9Kj4dqWCKLOwzO1VCKV5SBHLkv3HAvZyeo4BKMoqGWfwi9Bh0zs5LEoD7z1Dg156dW7g05yxEvNH4Z6D+03DAS909LHDUZ8ioWfxs9TD3pOQye9K1byNaOMbjS93Bmg859ZE+KcNchhPVvCSQiAhEzzVWNHtAYvZUPZRwrvOtJgzPiswKXv5J4oFS/RHRSN3L92fbqNB6TDC/qKWe+0XdJ6v/ood4IDgbtc1DLgV0zhEnapSubSHyg02zOzzGn1gMd3sqrB3RNz+hzpM0JOeVdKx/Pif4qiPnH097riSQc/RYveACUit/kAnfxmOJDueUAlV+Fc5QG3lFSjqVCeOMJcQEkZ0fmpZjS1vNqDgQrWdrOdlc0J4aETCZVE1Vi4UmUrcmrlP+kj0M3f3ewo4eNXjyu48lfVtbMiFZmm5ZaK1bTE9zlnDkLFyLAZTXGxpg1BouDZT9KcHoHVtTfnhKtdDZ0kD1V3CeT1SKqZ2iSfS64uOvLgIH56TQwYNtsGv88eMcZAopMC5NVNaZbkP4Zdik8nTJ5xetiMs3w2weQFe13xc2qCIJt8y5Bm24X8o3XjIpdYirLEQ3xuW2Er+nMp2ecPhyBAvarUl3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 6:43=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Fri, Dec 11, 2026 at 5:18=E2=80=AFAM Barry Song <baohua@kernel.org> wr=
ote:
>
> +Usama and Alex, who are playing with THP x swap.
>

Nice! Speaking of THP x swap, Usama and Alex, I wonder if
you'd be interested in large folio compression and decompression [1].
I think this could benefit both zram and zswap by improving the
compression ratio and reducing CPU usage.

However, there are some rather nasty issues to resolve. For
example, we don't want an order-2 swap-in to fall back to order-0
and end up having to decompress an entire 16KB block just to
read a single 4KB page.

Please let me know what you think. It would be great to
collaborate with you on this effort :-)

[1] https://lore.kernel.org/all/20261205023024.3718932-1-zhaonanzhe@xiaomi.=
com/

Thanks,
Barry

