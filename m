Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A7B2606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1CK6x+v
Received: by kanga.kvack.org (Postfix)
	id 70BE56B00EF; Thu,  3 Dec 2026 00:21:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BD066B05B1; Thu,  3 Dec 2026 00:21:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5ABE86B05B4; Thu,  3 Dec 2026 00:21:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 362536B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:21:03 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C9A75140553
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:21:01 +0000 (UTC)
X-FDA: 85501522722.27.20A2EF6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 05AC01C0004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:20:59 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J1CK6x+v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796275260;
	b=8f6ztLPvY3ZDB/VTOabPcXA212GrtFe4wWHI/QaZvJpQQPq5vkgyFqAKKF2YVIdxmJ8r9T
	T76+TwlnLq4a5k51IPm9GB8Z/Fs2UbSTTiFfPTnbsoKlRlfqyWhh6SAM0AUdn/ZGwNe4Nv
	QUEzc9ZT0aRq+EjaD5GM9qgWpshH1YE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796275260;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mPQhbVG30LkDrQHdmFVp1r9/utidflVf9a9nO0lUmeo=;
	b=aQD5QO1s1a7DY6QljYJkOjPyrncoMQKpUKVjO0Ikq6hVAgrz+03xyt0Rc2rZ0mmwQyzN1T
	NjGY9qVXYKKmXJ/0gyGCfekrv6WT+0UW4J5rT2qzm7sT3V5msNBjCxvxRFMH6LZAWCz135
	uI8VC6bviV7whbsl8JZyr84ErZyUA24=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J1CK6x+v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 339C66125D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:20:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0B6C1F00896
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275258;
	bh=mPQhbVG30LkDrQHdmFVp1r9/utidflVf9a9nO0lUmeo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=J1CK6x+vhpNTRblaSORRblFD3bfqarE90mot6puo88yDN6a11nSqSZDMU+W/U+cyb
	 TcyIPlPpn9pUxDJG1/Q9PIT+i5H0XAte7Kud1mU9pfrWU2WQ3aKViNtURTDK5Rjm2T
	 2hsfjphijeIhqygDA7Ga2S43y+1sCmC7/y4cqdiB4tlhQFqMtMbY0my2Ak5tRqOiW2
	 N1GcwsZ2ADBygImpGDpH0gY7oCAaqGCiteA7hxJ5ApGKuN8uAexeKcv83KJLqRhgMW
	 Z+O4/DGe/JZsVL9rAOG4wheUvCLtvjcoQgEtpSSJd8/klYchXMIeK5h/GNAc3PZaQn
	 yIIRKXW/Gl/Dg==
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921365696d9so96953816d6.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 21:20:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjO3afIgBJHw3G0zFd+NtoHX0YrfmRA8ELQHnRpf2GYxNJbuiFUh/gJxtOoyCaIr+b9Lm/lclRbA==@kvack.org
X-Gm-Message-State: APuU4Z9XlHFrhY4fDGdoeHhLKrfurm1Dw0aSwTvRPS1NA1azK5hcOxjX
	07dGm/v7R0dMhL59FO2KDz7ZkwoJyp0lFdtKRsaSctKLf6g0cjCTmwwiNMXWXf4aXzM4A44mYXd
	YMMiyfgXrq5n2yKniG+VoMgjHA11c+Aw=
X-Received: by 2002:a05:6214:230e:b0:921:d630:9b7f with SMTP id
 6a1803df08f44-921d6309e39mr12439916d6.2.1796275258351; Wed, 02 Dec 2026
 21:20:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203040003.16978-1-hanchuanhua802@gmail.com>
In-Reply-To: <20261203040003.16978-1-hanchuanhua802@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 13:20:47 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w3rk_xvyESGHcuzLHF0LCZk3A-YDWF_1jGdeYL4hdgLQ@mail.gmail.com>
X-Gm-Features: Aa3M54opBB6dCDqRB9_HG9de3tI8BsoUANOCV6_jmxmsiZVCsOLVnSaoxILPaQo
Message-ID: <CAGsJ_4w3rk_xvyESGHcuzLHF0LCZk3A-YDWF_1jGdeYL4hdgLQ@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: fix the outdated can_swap field of the aging command
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, linux-doc@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Randy Dunlap <rdunlap@infradead.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Shuah Khan <skhan@linuxfoundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 05AC01C0004
X-Rspam-User:
X-Stat-Signature: q31rpqki39117t7iksjcqxkm1uebizzt
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796275259-419614
X-HE-Meta: U2FsdGVkX18F6x3u8hPByKDrCaAva06AZUtkZFBsyUGn83cSKEHuqOOtUTnR4fCn9RgFnjsoCMXonYV4QzLwoQNuCFKA9KzEror7mImZg6LSKc7k/eP8pXWYfO9psCrGaiu6owfl1bgMeTX5Wijpy6RH+93ClMl8UOdkSj599xzIFgyeODVeG0iTIZCXDV7Ppf9/uwLesYx2j8YrYKTzrYkHZJb3eaesVKpHpQWekLCNK2RmRHTMgM9N5b5O+C8NROb9bAHWVjT8YcRlxHAIbxcftiANw9WQKo0D8g/AcM6Dia2DUaKMnq4C4OU5ep04BGxq8nqRmfboDChz+tuA0VDRzVjrxYo4r+m7BPZEWJbE7WlCxtzLEStLOVA9YqEtgbB4mOCTgYV9xBKJLiF01nGpq3Xe5k1Of/FJlsp5QdgmGyHQLAz9TMnAy4bpIOWHcHr3p5coNgPb6EMABJfwdStVg3IT+gTCKU5+rKnJSQ07/8Q6HWnLTLxiGGkvPUXQfDPP3WXoK+AzsP9STETBmW1Sx6/RbEG0oJYMm01Fg1aTBCnrR+3SzWRvMQZYlkWDq7QKapmoBB4K6UNTi3LMLcQtULDB+lPoB8bjUtvE2sA1jQ8bPJHCniz9ThnlmJYIsGAiZ0aHDBRBlC2jJ0QIVMLijh9lDE7cDrl5Qgl22ffRg06ku+cjknZ84QNvHR+IttdM+1O1tJPNLvbxNN2l0bsmdU6MCk+56qiiXz9wobMUaZcyAvn+1CoWqO2pJbQfSqdiTXgPOJawVMtfGa6dwEEsF4Xy72pk9UeFZqFCgL8Aoli/Srg+vdDoVibZZmUmt7HA8G9ZspTrIoREn7YTZuGXkgmI23zkbDDBHsgXGiwbPLCJnKYmLHKiSd6GrQXKSpdGy/6y+ABaFeGFJIrCRzfYS9L1Nlj3OCj0F6++ovtxJie+bUHs01OqZJnk5J/70rRe4i+g4kle49YUDdm
 Megzaq2Q
 BYdoT6rtiLcsyiEG7VJgK55/1v6Jdp3P+UVeq1SFWjb9M8PvHhf78g60hYXl7qMDllTKzC8fdqNOlAdkCOHlIhGjrl4f0nuedKi/DD4GGI1AVnnJfLfHbKssi77wnerWIlDxBLcTMZEcVtQ5A0k/PdOYOGUV4XQK4y2424bWW6uSFUACdJvoczlGWoGawqWllvtpWzLBMWjGfeyJ0eCxvbdqyBFphXM/GL+Wz12/NTPSopQL9AzEE6L0y+9qrXp3EfBYRpNSvTywyFQ/H+/dK8vRmHCy2+wpn2TXK+nSQtd+si1UMnAjsAZIB5G6mq1Oz5VIO3B0HQFYzB5qa2+uNVui9LCT09bgRV9XxJm9cBa1W1IVzd/S+sWXGYC6BCMNp0eJx4bmEZTVpNWIwALNgrbzN8ZqM7zWrEpQ5EgXxmUs8bAJ+ZrjZfn37qDSspAmB0nnfHNZRTYeAaYSXjMo38KbO8i91t1HoLQLzeb+MSY6avI0pCrODNdALBmm4Ya0dD1U+Lh6EvknQYYQ9Q7dm3l3lmV5ho+oGfT13CvkBrlRIO3R3XKB4+tNXQV/omyFe7Mc1uZsuLMJ2IEyJ9YXIpkWlNxWwvkiiBXDxNeq2S5xWaGSizqWDUcLNSd1jw08581JPljqH1LMlefn27Txyiiv5Hg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 12:00=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.=
com> wrote:
>
> From: Chuanhua Han <hanchuanhua@xiaomi.com>
>
> The fourth field of the aging command in /sys/kernel/debug/lru_gen is
> documented as can_swap, but lru_gen_seq_write() parses it as a
> swappiness value, the same as for the eviction command.
> Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
> anonymous memory only") added "max" to this field, but documented it
> only for eviction.
>
> For aging, the value decides which VMAs the page table walk scans: 0
> skips anon and shmem VMAs, "max" skips file VMAs other than shmem, and
> any value in [1, 200] scans both. Document the field as swappiness.
>
> Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> ---
> v1 -> v2:
>  - Reword the subject to make it clear this is a doc fix (Barry)
>  - Say "VMAs" instead of "pages" and mention shmem VMAs (Barry)
>  - Fix the From/Signed-off-by mismatch (Barry)
>  - Drop the test notes (Barry)
> v1: https://lore.kernel.org/linux-mm/20261202121419.4026587-1-hanchuanhua=
@xiaomi.com/

Thanks,

Reviewed-by: Barry Song <baohua@kernel.org>

