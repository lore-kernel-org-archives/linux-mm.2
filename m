Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB2F7606A334
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBgYSq1C
Received: by kanga.kvack.org (Postfix)
	id F17A76B05B8; Mon, 30 Nov 2026 10:41:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA0F26B05BB; Mon, 30 Nov 2026 10:41:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D90906B05BD; Mon, 30 Nov 2026 10:41:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AB1406B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:41:24 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 03585A0616
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:41:23 +0000 (UTC)
X-FDA: 85492199688.11.40AAF3B
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	by imf22.hostedemail.com (Postfix) with ESMTP id 09FCBC0013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:41:21 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UBgYSq1C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.208.180 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796053282;
	b=2ab9Htp1Witha724CT0W0VhEbqQsgk/BMcpmzqF9PDFxhX2ZpgqmyGcsldFp0IorEQJ+wO
	QyEca+UuY+kbmYHd49s2x5uoF03ZseoAcK6LJqvJYjjqnAtlfF7aXZNwaxzrvijRVhXd/o
	guBpqDhrvt5OzAIvMkIt0E/dj3Ldvo8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796053282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xm4yHp0KtfPW/OVT3Gqor+xgNFUcA4bWbvdg7O++c/4=;
	b=R0q4pSY6uA4WwLl0NOpVBGbTswfW0cdRPqbEzRISnP8HSnXS9IlHVHm7/xbHa+KpQDgLQu
	qEWJ8t9uKCWvIa8HeAS5qHou+n2hPK3Cb5U1Way/9lLD2mUTgoyE5JLHjXJDJUYkhnufEG
	u8fXyoOyzO9uz3bTs7nRid1dmCYOG7k=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UBgYSq1C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.208.180 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ab4354db11so104936981fa.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:41:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053280; cv=none;
        d=google.com; s=arc-20260327;
        b=qaFf09nGWCRydhzmet8rtLkQ3mVMJM3dEJhXEAQwS6YzZgv8b57oId1tXLcAtuT38T
         lhvtgcOOQ3OdIdRV9puCYAcpryO77XAwtBDOcX7t2dYT/Ljp5gAtwb33yNhjpX7XJXbv
         6vcCWiLGF53apv6WpKWJMhTCog+C6lF0rRBd9QuFSuPmE82l0fxjXf/unPYSjWHVwm9U
         c3gv2TMKaZ8DxPj63Oux1fSQN705CJkY+sejGaypRZvC8agvMSh+RSqfcnYyi9cLe5MO
         r6TPqkVzWklKg6/ThdTNMtpGjhLf1/4HYeNf6K16GklQpeLqOUtrQyxLU5L/U9Xa2SjX
         5mBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=Xm4yHp0KtfPW/OVT3Gqor+xgNFUcA4bWbvdg7O++c/4=;
        fh=W01Rl5i/kyEDmjIGI+Krm627sKMoZZFQ90S3IQCJpWg=;
        b=TG4qiuyDbA5iUSsMqod19JgA2ELz6VBeulhGoHLJU1i3AGeNKBZxPdI7L7tu5rBkL4
         6E5DxwoptPdO9Q0dhcuLDjei5vRRGnaLYPP/JCt5iKQaXv25Shrxxgvzxg2W0+pY/s8/
         08MotA/WPWwkkuubpMh6hFaFvAI4VLHQ0+6X5KF8ju/NK0PUI23OrzR0KRlzQvCaQw8x
         9reGWZ3A7FauB5IiRj1H4i4Zhsgg5AP5PkE4pSRLdVSHPq1IqJRPmgLRgrFizmvxYFvq
         f3u1nCLyOR6/T5fYApM2nQ0cMnd/5Ni2daTxaRbHdW3IKo2huPAL9sxDXWsNJ7koWnFF
         lj9Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053280; x=1796658080; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xm4yHp0KtfPW/OVT3Gqor+xgNFUcA4bWbvdg7O++c/4=;
        b=UBgYSq1CTUpA/f9zJmN4BAU1YzkuvdOKBG5g3WXHXOucVz+ThFAcX2X3hzb4W/C0ZN
         w3BRpSxQoo+L11EUbIFUgK+0pMtq1vfC5JPUs0tRZtDFgS62zYcKPhp/sAMCBNy1Cw5I
         UjUMwQMt6JWaMG2yB+xxb9goth3nKn7tKfIkTMLt2Bk19hwxs9OrOPx8BOYJlqO9hDr7
         9hGLKJDM49kChEnDYnG1usMScT4CMuSS4Lnvlwmik3Bu6h4H8KLAeAIRRFhj4PdzHrhr
         OmEPzDUEjk3SoYCcJqUuai+UHr6dv0qoFJZjuh+71UumyMdWPrc3rRLKwTCFFIvKvUPb
         HB8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053280; x=1796658080;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xm4yHp0KtfPW/OVT3Gqor+xgNFUcA4bWbvdg7O++c/4=;
        b=PSaanXValOJFoJ8sNggsJsnU5F8JGjFOcomO4uP2960h/6gXT6iNS3TnIHlu0LRi31
         acW/IzpizrJdl00yXDW6CHci/ERIW3z4Mf1Rcpj5GKPmVXwY+5egtFfY8vd1uPb++BqJ
         srQVehbTFmFb2ZG3+z3YsXcPixSv2Ir2upHkFvQzp3/N2yxVyGJBcAE7kwzChm9HpWjO
         CD66KsPTXv2DPh/p82JY5TfPL9SuoqZqCih6J4KuFAMS3OXcpoWZGFwTSINkXQrpD9v3
         t1aDxiMvEUURo/ErebJwZEjkoSvohXq91oV3iesc8hEge8EBCqgM2y26txV0b4QX8fLJ
         CFgg==
X-Forwarded-Encrypted: i=1; AL+hErHOEE23HpfZ+V3QxvwQAkVD3SNuli7K3G7UG1IY0r0K4yZaFDYgxRPzPSdh/7D6NH0/N7j/yKQnBA==@kvack.org
X-Gm-Message-State: APuU4Z9yFPl22kKQ0jNVFbuRPhZCq+ZYNM7En21WfAZ0cbmf+woi+2RL
	P8BTUG4fQXooSfW32qt+x4Q3Z2XOy+cp8B3W6nEB6b7n0kLPiuKkPMglUKG0VDBcqQCED+6cMhH
	85Vv70X4Xuup6dajpQFOPNuEmLNMcvd0=
X-Gm-Gg: AZFdTZctvXVCyR8ocO0EHZXp0lseMdJTjSnLvwcDE930ry88OslEF1sU8gLzeXMlQFC
	NC0LLcxB6tl0g2PyFO89RJ+eL2R1sTPtKibO5iTh4d61awW6Usy2rF2XsRiEEyv9tkQYnjf9bhU
	1bJbsiSMuHADpHEPfvoU7QHJeibY4rEkycfa/216LirMDUgC/Ix4TSZKj81VQAZXAVaUvjElol1
	IFJgqoRovCWUl/YS6ZhZ3dXjW01s414832wGr20seEng/FGf9FCHhstJJbheD37OEnllxnPGbfi
	muCM0yjrS++NLW0SFy+ZvRGbT6+ebK0HPVHW/QGooID08XKNFnW4gIIHHXSD+9jf7eyO+nQpOTR
	c9+kovPEExk7vlR2FAarR91/lbePSPAiBCvUwZAM8h70TPLcO9vKCsCXcM0upS3aVaA==
X-Received: by 2002:a05:6512:39c3:b0:5c1:a8c0:6221 with SMTP id
 2adb3069b0e04-5c1bc7b438bmr10335439e87.22.1796053280166; Mon, 30 Nov 2026
 07:41:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 10:41:19 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: lin2530632123@gmail.com
In-Reply-To: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
Date: Mon, 30 Nov 2026 10:41:19 -0500
X-Gm-Features: Aa3M54pt7dHUGBaRCB3Yn_KEfyew0QRQ9g0KHbHMcVTZ2VdW8FC-3Ctesvb0VjA
Message-ID: <CANGjgdnsgCuKB0fytvmCxqjpqKZZknzzKmvG96qxrvJ7DJmbTw@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Dev Jain <dev.jain@arm.com>
Cc: Pedro Falcato <pfalcato@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 09FCBC0013
X-Rspam-User:
X-Stat-Signature: n4b9f5hrkindjkq6w9oidik6thmrdxmz
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796053281-636745
X-HE-Meta: U2FsdGVkX1/obomYanrWSV1GjxSMGtMhrqKz+eDJzuYgAflJRHPxXioL8hU09uGcVeGkNq+otwFxlVteyPo1t7HF0XuSRWY4MV11+vGaLQQOqDdLG5kFbx0fS+QiUB6brQEzhFl9sVz9tZIg8v77Eyg8ZS92aaPtG84l7rq7TB2SAG3HTDWHjgNrBmUCPWqy6+fZ6qNfPMvXJUmxYCZgZ0Z7YybVr5POr1RUmSp1+RMf/BcQPsq86PUBjZdiB4g3xk6ivS50DvVNDppI1s7TG3D+tw1PGibBh/GgyMT4Qd7fCGPQWR4jeFkVUnGiVuO8Ph7UC5EjIfJd7jOTr87oVigpFFmPfXUP+umqurADTE4DTVpJrlcmvB1ESxRzMI3Efb1JKBSylbk11Xk4hYyN1vyGafDL4sDkbQDKsS+3CF5+6tf4Wb4dRT7KR6e7qpctEeRtWr/HByrkLGqasceFDWaVNMJFT8FBCaSw2eexn/ibwd40pyuLH+WPK2quhr0+iQyjMlsOdOt9I8h3Yn2Hboqal+pfUX2LEatMtXs0KqRr7xvSY482mqW2MxxbfSQOyMCatTGK+q4lnvVjv10kciG/RXZKDHV7KNIFzDL1zlFKsogSshWqSXNwAWbuMuj0/ODz0/Vt/+1jonyexxrDEQgd+SAs07g1kEURtLEU6Qt0eLzwefWic3kAI9oL+DCV9jeJ2NMMOq1NRZd82Lra+VP3IndCqzJk0GT2OTlwgzcKSnJFyi+BcwquWLZ63haYpAHLZTmO0mpmFt/O/Laa5XMCFXSxWFbsCd21hIeWdcBCkhwWx40/SY3Pnyv8g2zbrljb4fWJZg4j4Ds/vylOPOclf4bhjUPo+AchzfOpaB12haR1KX8ikeBQgkEJPxB7H4b4+JSpu/KyQJHH3OTv+taI8QDkLNcsOCfEixo10G5Mxf0hz2UKXvO18I4Jrxf4D+W6SAg/wi7rVyEbho9
 YBXho6UN
 T/gaSZCmZt8mhHH1164PrEvI6P6bk3ii/cYvtChtDDhPJ+WSKIcLMil7wxACZNeYKz6xNo2JdwjWRUYsJwctS8AJkEa+yw30f+PXG4+VZtrlnL7vxFnq9uqrKXLNEunlhw3zpk12jXw+Z/q9n2JrrgOlbOrwoWZYizPZYXKhOz685NL8BRuElusUbohimAGrQAAMlWg9WPOR8PduH3psPwtpmiN/wR2VcVByX035GoP6RivncOCuc+/c5HEapzEb5f4mOLZbOtLymHoKUqP/wYfUCml6bgT75LlqCCWPr7Zo/T0p263AW3c25frkWyPfc4Nklt7qD3f04HUEwnVdY7lrS3KbfUddJpKEORv2Hr4w500IVEKbrFqrlAhEyxTlDacWzw0OxRrIj+9B9IgoTml37ToBYEo3j/pWaf9/6LO4/9gOVwlr9PvyvaUEA5/ji4k6BdL6beyYzZPhWUfsMAIMcvHHUMO75HY55D3oRGjiw8PfMFtlRVG4JRYJRdXcIvyYvJJraIz6DaWkQYOQlfYvibhQ2HOLhz3W9b+JzVYOKV+vZY2BDy6wsTDNO9owpdNnn6qkfz6cSzypgNvMEHm0hAsRk2OesAbbJzfSeFf9hzSNIVISDH0CZmZB9VHG+jpdGZFlaacyVW6AxaDiJiQ3eapeuC8Auutmq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dev, Pedro and all,

I tested the same zero-offset guard with a workload dominated by
nonzero offsets. On the same i7-12700KF and v7.3 kernels, restoring
write permission took 2.20-2.45% longer with the guard.

The test uses a 64 KiB private anonymous folio with alternate 4 KiB
pages still shared with a child after fork. I timed only the call that
restores write permission. Returning the mapping to read-only prepares
the next iteration and is outside that timing. Separate probes showed
that both builds performed the same conversions at offsets 1 through
15, while the guard skipped the two zero-offset conversions per call.

Mean ns per mprotect(PROT_READ | PROT_WRITE), nine uninstrumented runs
per arm:

  v7.3 stock before       1297.47
  v7.3 with guard        1329.25
  v7.3 stock return       1300.63

That is about 29-32 ns extra per call. The two stock means differed by
3.16 ns (0.24%). This measures the effect of the whole source change,
not the cost of the branch in isolation.

The earlier zero-offset measurements still stand for those workloads,
but this result shows the other side of the trade-off. I don't think
the available measurements justify pursuing the guard as-is.

Thanks,
Chengfeng


On Mon, 30 Nov 2026 17:21:47 +0800, Chengfeng Lin
<lin2530632123@gmail.com> wrote:
> Hi Dev, Pedro and all,
>
> On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> benchmark used by MMTests. Before timing, it writes to a private
> /dev/zero mapping to populate its pages. It then changes permissions
> between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> took 8.1-8.3% longer on the commit than on either parent run. I saw this
> both with and without reading each page before removing access.
>
> To isolate one cost, I kept batching enabled on v7.3 and skipped just the
> two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
> At offset zero the subrange starts at the first PTE, so neither the old
> nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> protection commits and TLB flush decisions are unchanged.
>
> Means of nine uninstrumented runs per arm:
>
>                                    stock before   guard only   stock return
>   libMicro with read-touch,
>     us per 128 KiB request            2.462113     2.377241     2.456938
>   Separate 16-PTE fixture,
>     ns per NONE + RW round trip      2669.41      2591.66      2676.70
>
> The first row averages libMicro's default usecs/call medians from all
> nine runs per arm. libMicro filters batches within each run. With -w,
> the pages are written before timing. With -t, reading each page before
> removing access is part of the timed work. The result is time per
> 128 KiB benchmark request, not syscall-only latency.
>
> Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
> baselines. In separate observations, all 8,192 batch queries returned one
> page and all 16,384 PTE advances had offset zero.
>
> The second row uses another private 128 KiB anonymous mapping, with
> 64 KiB multi-size THPs, pinned to CPU 4 and with no page access between
> the two calls. I separately verified 16-PTE batches in both directions.
> Time per complete round trip fell by 2.91% / 3.18%. These reductions are
> for the two tested workloads on v7.3.
>
> For the native workload I used gormanm/libMicro at
> 976d502afaa2d9b919564d7fa8a08fec286dfc89. The single worker was allowed
> to run on CPUs 0-19:
>
>   taskset -c 0-19 ./mprotect -E -C 0 -D 30000 -B 10000 -L -S -W \
>       -N mprot_tw128k -l 128k -w -t -f /dev/zero
>
> The v7.3 comparison used this diff:
>
> --- a/mm/mprotect.c
> +++ b/mm/mprotect.c
> @@ -127,8 +127,10 @@ static __always_inline void
> prot_commit_flush_ptes(struct vm_area_struct *vma,
>          */
>         addr += idx * PAGE_SIZE;
>         ptep += idx;
> -       oldpte = pte_advance_pfn(oldpte, idx);
> -       ptent = pte_advance_pfn(ptent, idx);
> +       if (idx) {
> +               oldpte = pte_advance_pfn(oldpte, idx);
> +               ptent = pte_advance_pfn(ptent, idx);
> +       }
>
>         if (set_write)
>                 ptent = pte_mkwrite(ptent, vma);
>
> I checked mainline v7.4-rc5 (fe6ff8d5d675): both advances are still
> unconditional. I haven't measured that revision. I'd appreciate your
> thoughts on whether this small change looks useful.
>
> Thanks,
> Chengfeng

