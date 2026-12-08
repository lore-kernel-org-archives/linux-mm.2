Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12F4F606A33C
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 00:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMmO8Zus
Received: by kanga.kvack.org (Postfix)
	id 1FD546B00EF; Mon,  7 Dec 2026 19:52:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D47A6B05B0; Mon,  7 Dec 2026 19:52:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 111E86B05B1; Mon,  7 Dec 2026 19:52:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5E9A6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:52:15 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 74ADC140A54
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:52:15 +0000 (UTC)
X-FDA: 85518989430.23.79F6BBE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 938C24000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:52:13 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EMmO8Zus;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796691133;
	b=4ZVbYv6xDPmlVdiU3vvLTs2pTj5/gLLi07YeKyGxZIHgX8E4psmm4aPU9ZPWyJ5WDm6VRF
	kHxgd3ROQ0ET3q3SI5TD4/0A0h5waxPCfy/vNulE0B2j01h1yLJh0ps7VTxETTrP6qG1S5
	sWWrgv0NsozUMaAoVHIFb+h8O6GoCsU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796691133;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SUpCSjlzOpNTk7GK0CzCUlhIR8E+XwQ4swDjYvQHY+o=;
	b=wLEyq978tPTadAdx9YM+sIE79R2V8kO6gGYuRG/fdiSdYvE25aGIvTDxNV16hylSXWHwxe
	xDP0d4MOijjLGAuVmOrZ3SJWsocBv3DJ3R0kfIHfENKdrAqATyxiFKfrfCFIm858qYhw6m
	cYhQLKYbEqaWjG8JZu0ZhVGDcA+A8iE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EMmO8Zus;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C48A0450D6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:52:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A923E1F00A12
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691132;
	bh=SUpCSjlzOpNTk7GK0CzCUlhIR8E+XwQ4swDjYvQHY+o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EMmO8ZusF4VNn3sivKO9qjV7PsnKu2Q5HB6dieXyjUpIVxdqjQFGD1ozce1fCZHAC
	 trjViC37wlAtXcfe4B1Cmzs7S3yVqxp5NUb49IqnydSSKPqK8T1929eGEtw34K0rKW
	 8zb60o4xBWU6lb3/8kSYkw8kMBDnYzAZ6hX4Fwtkqx+iR+Odj5lZxvs/tfjOkkhkAT
	 oT3sm189PDvx8cwL3IGvFzYUezNcX0U0aTa2WDhvFCZI6QDdRAkwRXcKIcO2fx06ls
	 QEo60vd+puqop11Say0kZtd9FWl5/CbAihcqp3rSXmH5J0coRSThkgoO49+4ZL2jCs
	 vqOr3t8GHCXtw==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-949dcf80821so361422185a.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 16:52:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEGfv2J5sXy6a3T7RYsgSrdoz5E46qWGkGVudpGcWQcMmB8ha8KCZtFAcuVIfbCX1mnm3PY1QHfYw==@kvack.org
X-Gm-Message-State: APuU4Z8pzCFu5+EYQ4fh5kZTXTUwwkM09hEtGJSSg8VdSClESvJxH+w5
	cI0AFmIM41XeR5D4zGoRWillNFq/w/5iZJVqVEJntXE1rZdXXKfBbKFrIoy1pMFe5iT5G1HabCN
	MvyDqF9Jb1P07ADSLUQo6OxjM1jNYNYY=
X-Received: by 2002:a05:622a:40e:b0:536:9140:e2be with SMTP id
 d75a77b69052e-55e38d9e291mr169385351cf.74.1796691131973; Mon, 07 Dec 2026
 16:52:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-2-hanchuanhua802@gmail.com> <sashiko-outbox-251025@kernel.org>
 <CAD0eUrZWxcW+EipyPdPq_8X_tw2vhd1kf3tAa6OY8Rmgg29OQg@mail.gmail.com>
In-Reply-To: <CAD0eUrZWxcW+EipyPdPq_8X_tw2vhd1kf3tAa6OY8Rmgg29OQg@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 08:52:00 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yP88=cy-CxZbpcgfJBKO06krgJ+tCSZiU03WZ64fPjSg@mail.gmail.com>
X-Gm-Features: Aa3M54qgZiCw8-Thyw3QCz6klgv6h7QXj9YAGlknRtzhWOcqu2bCo6TSCkRkccA
Message-ID: <CAGsJ_4yP88=cy-CxZbpcgfJBKO06krgJ+tCSZiU03WZ64fPjSg@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, Suren Baghdasaryan <surenb@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, linux-mm@kvack.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 938C24000F
X-Rspam-User:
X-Stat-Signature: ribf6n1kza1d6n69zbg4gpaw6hbgo7gq
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796691133-256295
X-HE-Meta: U2FsdGVkX1/3lNqJoIr6VpPTNVNnhPcuATEPtpYOMzIRGKj5+aureFP/0047SHmtBHJUNX5IxLht45ErEYOC7ERxIPpru8dHyKNs3Kvtm9rZFXbG+KzAMm3sJvjgrHkROX7eGzkaUFi598VpR0R9KUevyjL/VAiL1xkONF6dCBZsJiEDO/3ClgLta3G10e1qJb8s7tFMybfATMMQvXQZiDW/j+m771fcA12mCV29K4s5a9HIzTyr+knFo2ZAuwoYJtz+NKxFFON9n7BXwtZTcMdWnllgZ9hJx2vLT0B6pVY+sWL8Q7KMKiNAAkfcJhlElw4oVXmhgBJ8LZM+0KEq8a+BtEvo/WpdkOh0nr2GtBZ6s0VB5x549iK7s0rKS4mTaxkHxTF8vjHCCH+kRgB8xIsUBEJrQX83ZL70Gg8BMsPC3T+1nJZ2Kl1H3UYWjwxtcX5o2qFpubPJh6AP1CYVTqLZCi92dGgTlRJXpDcfkcXLQlAuYah2H9DIbugTQNp5KUTgM0/iMp3OFz4HSWUztqdW/XNT/HCCduru/O2mlJ4rjWv3NewXvJJlV7nXSjtCj1DQZpFfHZeR/A6d2X0/+r5bXnUvQsG4dUH/Y/sfHznhk+rfjHdGVj8wOy/CO69X+NBKUlHmj/bb7fWw9ASGnR1c4W47wDh/lEQSXKHRbWSHlQHD2xMgCrZdTvIHp5xtJ1iycR9XbQNCOpPrLvs60ZNYIeDQlA5/1cj7rHdTXXTlaLWQPCdjVcnt/h5+U2Q/mJi46CGPVVhE1WhPrQL35dpKceaW5fjYa1LJP/Sn2nmabMMKq2Q9Y+UJpd/KRCusLx0xr/yatUOOu/UfD64WRdcgb1IMcEY6qnYT6FiDX9BcpEYCAOdrDwQBrZPZh6FZXVCQlfA3kXh4vfrOCQSpH8FpZ95MiXcdp1M8gIMnA2xuKdDwpT2rlfI6sjFm7uZ32qxmHK8zqUFlbTHLEi6
 vKvXLmU3
 wjbU6m6FFG3XvWma3/aQKmUy/vpdXMkNY56jEzxzoAntCIpnC/k3ZPSLhrfdwsRIiVU2lsWnog8yQ0gxGelHZ9qs8aG8irL2kjzOO7knfl34sJZTsO6kNemLXdGXxFdXcmSOosEGI25Za4qzrlRXOsJm5Topt1P6wF5C1TNB60rWAN7PLSlHrAbM/EUx9X47PAxHlpcZrcpJSd5hvGKIejKk9grYBQoLviObTxs2QKFStPo5m28HoK0M6I3JPkXtiM05krIfU9jszOjzQhCq6ypNdYXKfdvRyT6oYWjNUytaXui4iyX78qs1qZcWcNpShz2dPiYvJpdkWyYjwcDgA2fJibaeJeil2fQXcJH8yloFvGtA8cfNZ3V8xI4KoCvnDx+PYDpREt5loBW4wAkA386xFoRwYnj9TvMqOOC0ViRQ+XE5TcupbULftdE1rFgYUDIXe9uITkO+9xWS+SaKP+9Zo/TWpwlBRtM3ysIQGbBlIT4MG0SPfaz86Ou01H6qbPrWkaDScP9/slBdyA/1tWb/iqO90cP7IhTx+y6KRWh7peO1ta0Gjp+gyVaY75OkP0nhBVHCRv7KSaVb41S9Iy0MlW8q4EZlp2vPfFzgM20/xBOelQZsLVQceE+gLqqbIkTEMFyfSg5iJl1Np6hJIXi16xCJPpquSt2YX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 10:40=E2=80=AFAM chuanhua han <hanchuanhua802@gmail.=
com> wrote:
>
> On Sat, Dec 5, 2026 at 11:56=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> > [Severity: High]
> > Can vma_start_read() still run synchronous mmdrop() while the caller's
> > RCU read lock is held?
>
> Only without commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()"), which this series depends on, as the cover letter
> says. That commit is in mm-hotfixes-unstable, but not yet in the tree
> tested here.

The patch is now in Linus' tree as of Linux 7.5-rc6:

https://lwn.net/Articles/1111668/

