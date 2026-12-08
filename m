Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43A03606A686
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIJZ98fX
Received: by kanga.kvack.org (Postfix)
	id 678066B05B3; Tue,  8 Dec 2026 04:31:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 628656B05B4; Tue,  8 Dec 2026 04:31:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53ECB6B05B5; Tue,  8 Dec 2026 04:31:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2DE6F6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:31:46 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BBFF01C46DC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:31:45 +0000 (UTC)
X-FDA: 85520298570.04.0D1DCB4
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf04.hostedemail.com (Postfix) with ESMTP id CD7A940006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:31:43 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UIJZ98fX;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796722303;
	b=uxg2LY1kRR9jxWy7c5kfUgf5/3IZEK/VJOyugoxOz8WuZmUUhtTeNoPK88RPEzCacPIiiG
	RUfSpzmyLkPVuL6bEVE00DNyOxOM6124IPupKrReBn1JLCNgL3pNfEImZtZ17I1xYugIV4
	DYcUhCfRdosmW5jgRCuKHs8ht50GqX4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796722303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UnTfltQpzL602rMu64rz8+nSTzStK5abNfj8CYedsKg=;
	b=koKyDqc3oVr0XLcDVSE26eG3ARBZ9wzo7AxjemDEFCQH4XufGNe3oSNRXy6EP0sBAHqRv6
	UqT1G+pD3RzCO5dk1XcavzYNh0c5kZeeS2iyJeouJ2CVl3C8ntxqLDoS+4r+QAV0rN59m0
	9oq9cv20sREVZvo8CYeft311Esq9JEU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UIJZ98fX;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so3360321f8f.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 01:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722302; x=1797327102; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnTfltQpzL602rMu64rz8+nSTzStK5abNfj8CYedsKg=;
        b=UIJZ98fXgTLyGd5xWM3IwZiqYlMokVshOe3DoNKgX/VkjmQeaGHI6l9k35iXgXI22T
         aQw9sZIKOMUv1XvB4/SuMlIcMwWN85FxFMrjgmf0LLXUX87Iwz7ud4WD3s2AYVOimB1a
         F0LVBCQfDhkyaPmh++1+kVVwevPVTV2OK113JvuGbVdeqUORKBEsDt1IKSSJa8eJIZ+F
         g9OO81HLSy5C7QTnAX1D6oqxZFbQSA0pATr7KHnmEaF4MfgimTDKA7C5zNF8QjsolJjT
         RkI8ipj3GDZL/J8miF6VcdMuNgzunjVqt3zuMxUlBK4XIEZPdn9x25F5/TUXZ82Hb1hz
         0LsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722302; x=1797327102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnTfltQpzL602rMu64rz8+nSTzStK5abNfj8CYedsKg=;
        b=MqIzCTsSBt4jbN9er6wI/84CmXnUH/FAN5QdF5xI+Rmr2qPS7MAKL4EFvT7Hgp2np7
         rkhSj1jJU/chUjYQeTcfp5rj8j2ery+AEt45BrAZ3ni8mJRfWTGOf2yLyKhSlkkPg54K
         +uook8OrybHhR7u7RUItCpiZ5XY2Ey6TMkFYFctBgOaFU+m6TPwhvL4PsEjtLNzEnMau
         vcZet73D4WLinVF+jLy4lCK7/aAuskrSLhAyjs7jKX45ukRAGKCHDEactFAkCIiiIaei
         tvuEh8VlZ0T4zDuhpoarOrnbJp5cn6xpLTTkDwuVECqJvVh3FpxINDU2yS2EvRvbbFkK
         WccQ==
X-Forwarded-Encrypted: i=1; AL+hErHn3g9oIKM4anji43apzhXi5qgMeKItUioIDkThdB3Fys/fXQRaR+tLqZPnkAUz9OlfQEPo4Oon4w==@kvack.org
X-Gm-Message-State: AB4q+uGbsjYj25evkKVMRuvz8vfl8lvFg1BOUiBmMpCRT0npVWSjYUbX
	MmMxTxRuWV8tk9qbIGFkYAzXk0OwOhGvZpVAglJaBOcWvYANLmHdp+0N
X-Gm-Gg: AZFdTZfduEeAaai+YbwY9pOFTVEsOIfYH0KLH8Pvf2fefw6VjnKQnOkOGb5l2C1DfLs
	Yo6pHdJqGWQWEKIKooi7xOfsEdfEo/ry7xRerOFWxTQdcK4JF9SJG7xDq69pFpLH3boNkY/PXaY
	3ho3EswpZdAQNTKMdYaUw3BunQriZmhb6/IcvekfgaJp3Nnp/XKH8pKO7zQl0a95VJtB4goNLWv
	wsIsx9EKPQ8Od+2oVvUye7sMU4HLvpdqUWLTk6vrVgRhCH9pFETang6ROO+wcyF4gHqrZPTL/fq
	xcXxrUcyv74OLop5YzE6o0fLCVQXoPHQRdj+fYixWgTUqwuNuj7yhAV9Rcn7WoFHsdZ2tyZnPU9
	hnMDl0S5LXzrouhACBxB5d/Gn/SEyX96j8/u6Hjl7EsrQ7Mdz/E3aGfrotHU9q8q+ggF11RoBEm
	EuSa31wgJxQJzHO3OwjXTu86jAFnprQIqN2YdLU0roZh5kljWJYpjuCE9D4ZtQL4RrM+cNHp2IJ
	8NGIbZmT111pTcqNlVow2ol/dXvV4Ueyu4UCZcX//UygwYBpMxzcsO2d8gWuPDp6MmDBP0V0QzI
	rnpu/g05YgyYlldyVbVphte2lxwBrhh4n6lcTnjUFbI63w/NvHU79DbojjVSjY0EwqbRrgjDYdj
	S
X-Received: by 2002:adf:e189:0:b0:4aa:323a:d7b7 with SMTP id ffacd0b85a97d-4d1e974d9camr24039538f8f.23.1796722302290;
        Tue, 08 Dec 2026 01:31:42 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm27564092f8f.14.2026.12.08.01.31.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:31:41 -0800 (PST)
Message-ID: <cd913308-9971-4e20-b50f-e1b909c1180c@gmail.com>
Date: Tue, 8 Dec 2026 10:31:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] mm: shmem: retry swapin when the swap slot disappears
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 david@kernel.org, hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
 <6f0900082f2c2a65b3045d565141cfde1e527c66.1796703590.git.baolin.wang@linux.alibaba.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <6f0900082f2c2a65b3045d565141cfde1e527c66.1796703590.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: pasyw6un7tszqz9jpwfwr3nwtjwp9317
X-Rspamd-Queue-Id: CD7A940006
X-HE-Tag: 1796722303-872499
X-HE-Meta: U2FsdGVkX1+8REA9XV3u4NlqyisfcxSqmAS4XLH+mjcXgwnPjtfgCVWJH7MCowcXc+BBa8eEaMixWrFshh9CSy3RwsXaGyTnVaiL/5TF9jYnsmo5akhbUO996hxvHsROBxwQL7vY4rUQ4n1x6ie/pVOQII/UphCgsUixBdpusk4YF6JuPqgowj8ZLnhIlNMw7G3hkNRzvQEadPcBi2eTSF2QZgLl+S0VTbrnB/WwTGDvXMfC4JFHd5lPkBTRovYgpOvfMp4PT6Es6H9AT9S26/LHIzseKO1ykGWVKfHyfE5pq8LWZjFOmtqkDZ8PWLIG8zkHaOgafbXBqu15yB2NF55rCDy836Rj6nlL0cnORQnSq84zm+CC3puB6+gj7Nx4zHw0wwcymwinNXuXdSn8tOJCdtVcM6bGtMWlKrMQ0LTKxK3Z8OWjo5qH3m9SpxSUWyDbWVA5QR6XuNf+sru1hp7AeZnGO1LO+QIyLP3a0yGNuN7URZybRXs7adr1D9B0C4CMuq5FD7pXtqlWazLZIq/qx4JPA7+1z/6kdjpe+J5HR0Co8UubnZnb9R208hV3S6dPa+N83+R/7XQRGH1DpjbSJkw/Ix2kA4HKY0+Ttw/fF5u+FfVL4Wun1vimtwX/1s1trKZIyY++i/pxZNqp+xbAzkbWKPEu96OxTPhDUxKb7qdMtHxeChZgUgeEVGLR38tQNPRxDY5YfzyWY10UuBTRD3VGPlUNkJidTlfL45jNn7QedD/kowjnYN66Ovb86w7ZqZhCXbNBCQOSOhXdQtdqVDArzYQG8GM8Mz8fRK6TX01EP59KpFfD0F1gNWocAC34PrGUzhinqRNWfJ1eJ9zg48+IwXpj+xtd0WndEoIfQ6KGphsggseFfzE0No6I0GOzAykyzCoN3ATFZo5DW2wM1yt2QZREIjgs/n7OUCL8jhijyZBL1ikvqlLq4oDoEXu08N101vAITL/cUjX
 TakFQ8z+
 mKmYOJERYQ2lQRcr4hxcZP2no+x2uXXRmSSkPgZ2g1v5/1nmRdHDyMHQNOiJhOYeVXqMf+y8+ZRCKE9g/JZ7F8I5OPuW3/KoCUGVRe3CBhTWz71iv3EwcpTjJubgWxxDVyiPVWcWR2Y/JBrDprmHL0MJzPjoctlbt8DLMzMfwPq1rjZIFMR6AQGJJB97VS5g2r8aqKfLpvFnwjDmidY3GqdvSKJrqQOAbMGSn1Sn63EVSp6RKXvRjrPhWoXHwxMtBEAC3JVl7AnPAKHUpzPNCTG2pGLH03COkq9lls59ZDAbEnB8kva6B/33qtEL6MY7CLz5+qKxUVJ6E5IuurB52zurB/JxUbL/VYMpawH8CIC0W1CpAODONygk087lY2rk2ukQQXi7tWS8gYiGWRaEwXI0fm60MPWwrFyR0zAcYd83Bb2/C/YhhjSOvKh2pvor3gzIVdQUXJo4nXVcxDiHVUuWfOj6pKIXrwwSN9E0k9oyhdnVrnW+6xbsKPpGv3Shm3bYGRzlz4GHPLJt/LwQfEZ248ZEYyLDhbXaQGy9MoAXOpThbG4gXMyiy2+LssfQ00RZAW+wy1KWJJTsGKqJ3VRs4eXduRNlWQqZbrhtc9wHP49POTABAqntbnkw28MmneWkQjH+1tk4gorW9LdShl1EquuL4Dli5xmamtYqyJm0kI6fiUdfNh7JU6bEysC7etKLinaN70AM60Ys756VaTmZES7W+I7J2okaqolcXO/ta3OhTp0ikTZ08ViGSy/WPNWEsO1j173gEapN6137Fhlrda8hI+cMfjhbu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 6:29 AM, Baolin Wang wrote:
> On SWP_SYNCHRONOUS_IO devices, concurrent swapin can free a slot before
> swap-cache allocation checks it, returning -ENOENT. Reclaim can reuse the
> slot at the same shmem index before the final mapping check:
> 
>   CPU0                    CPU1                    CPU2
>   shmem_swapin_folio()
>     shmem_confirm_swap(..., S)
>     shmem_swap_alloc_folio()
>                           shmem_swapin_folio()
>                             ...
>                             folio_put_swap()
>                             swap_cache_del_folio()
>       ...
>       __swap_cache_add_check()
>         -> -ENOENT
>                                                   shmem_writeout()
>                                                     folio_alloc_swap()
>                                                     ... (publish S)
>     failed:
>     shmem_confirm_swap(..., S)  <-- matches; error remains -ENOENT
>     return -ENOENT
> 
> Callers retry only -EEXIST, so this causes spurious SIGBUS or skips
> partial truncate/hole-punch zeroing. Convert -ENOENT to -EEXIST even when
> the swap value matches again, forcing callers to reload the mapping.
> 
> Again, the race is hard to hit in practice, so it's not urgent.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-e239709d-95e2-4d9b-bd59-263488f32879
> Fixes: 02d733a7ec1d ("mm, swap: unify large folio allocation")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

