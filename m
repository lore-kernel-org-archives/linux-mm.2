Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9559606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F79CvYkT
Received: by kanga.kvack.org (Postfix)
	id C93EB6B05B2; Wed,  2 Dec 2026 16:21:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6BBF6B05B3; Wed,  2 Dec 2026 16:21:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5AD96B05B5; Wed,  2 Dec 2026 16:21:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 816886B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:21:28 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D0A351204AB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:21:27 +0000 (UTC)
X-FDA: 85500314214.23.CEAE85F
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	by imf12.hostedemail.com (Postfix) with ESMTP id F29B24000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:21:25 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=F79CvYkT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796246486;
	b=PdSI7e4tSXr2Cgf786b2rBs06KfsJ153mvfWVhCBua+XLs85ABneeCV133g/sctD4GnQop
	Ab0JsvFYw+KKO5EzlZqsRfwuhc0UmfN8XVtIogRxU7jeDlNV4L7J4JXLXW2D1bx+mtBpNQ
	U9/r1WifzVlEMrLQBjDwtDuGQ9l+L2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796246486;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RNHq+sNldPxG6ZAqGHKW0kyjVJir6LI9qOxcTO4p7ug=;
	b=IioSSvmPmm7k9dcu27eKsrhxSzL/Xyv9bv++wuBXMm8uLU8saRAOlvzbHqgQoHNcgAFE2Q
	gwTK6FpUGHDnxEdBC0bWenpf7yCUiXLGQg6CE2vl2Sdq4UcfdQ/yPnlKZffN2m3E17PT2a
	FXhu+kDafiIpN5k5ZwlMtdz4KiPSNzI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=F79CvYkT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-70b875f6f1fso11039459eaf.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246485; x=1796851285; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNHq+sNldPxG6ZAqGHKW0kyjVJir6LI9qOxcTO4p7ug=;
        b=F79CvYkThVW+twCi9CuNPSU5MOs5W3f+UZdJs9Y6YWqRCrwe/71I3KaFWDqySwamxC
         cFOfI0kfMuzmefvpognRl84ycj/b+5zvnHTU0Kwt6DFq8Lrjw5/Ao2sa3gT3LbdzTe2B
         vE/XofiNCWV/2vKwOCx86rpZrPNEwsXooHQkeD+jigUEONbxGH0Z8JU8bQswMYBKHCiE
         H44H4NLLW6WzeO/tKTKH4xasbI18ch/75OxXBPumRwMRf50wDSISaYK32G0fat+/79xA
         f8Ehe80vzUwuW51NkWhQ0nTKmuzh3tSXPVmgbcCRr6o3NmrRlpuk+ZDJWGH5lkZsypck
         M70w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246485; x=1796851285;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNHq+sNldPxG6ZAqGHKW0kyjVJir6LI9qOxcTO4p7ug=;
        b=GObYnpoSTtcsVHbF3y1uMyQetWAWWtK7Rgpt0OglPjEXnuzj2/T6Ir9FgrlOOXCcIK
         j6WBecMqk3gRhu2WyH3QJyNuJMdGuKmJDqzOTJPRWzDIoOg4I258k1yHaav4LI8vKVDP
         5r/f6Ff8UeJqJ+k9Ijs/SPJnGKdYics568k91lkcMMGzzD6TLJAJR+UxoExvL66GqbWN
         C2lALQZKeFYOisPMlK4hn0u6YMs6SUCOesZZCKeEvuw7Bcy0a8Hk+SGNFXQJGSRedrV0
         1pCfCudjrEON5RpkrB5dHwYLAMSF4rjJnAIK5Lyu1SgczJnttDleflmFv+wy6hTR0YBY
         Zz4g==
X-Forwarded-Encrypted: i=1; AL+hErG7I3GRtMK3YFLTFmnpocMN7ckw8bbbPQZhRoPj/bch/ri4rQfU0Ywp0fsxa7uXa1arOJQBcAOqkg==@kvack.org
X-Gm-Message-State: APuU4Z/1s42PtRGKgjWLXGAqo3inELD7w8/xEY2p1fTmTdoGoqGfBTH8
	o/r35da860e/sRv38enXmdLtWRhmwbsleuWl3ZjFAMrMfCt2XLzl9pWK
X-Gm-Gg: AZFdTZfT4nPMybcm4WNS0TinC4m2yssm9yBKx5Hr7AqmMdGBMr7LmaW4zlRfaS2xWKd
	+frHH5HJ3ftkMNgI56gLUWhpR0CBgc/YD5pMS4rPl5DD3NtGd5Wephv3DOQOIsg3UnXfMZQtS5+
	uqTsJxYMQ4W2TF2kh0ddWnzvFAnvDSEJcdKSeFrZicY384IJyOVRBv08SXQOtwckHlx62lFXESs
	BmOFA46SXqtqM3A3FLb4/aPymhx9fv2avhNTlJ8BKLvI/IbjllRwp56T5ucZv9lwnNSx5nf0QFB
	F4gjZ3y4HfvE9zFgnC+rN7lHKveoqEfA1Ejwosf8q7Av0v0jeEvI7anVF7CelM/9tpSGV5N1DwJ
	D8vMjVFPMORwv1qosItmz/oOAf95K11sBRs7szZmG8x55/GoQRcERHxTiKxfZ8qq27c9digN1sK
	aYitnP97QnWfgRWd9nS660LEEAb7ISfk9Qz9/ibM8sfLhLIE0tmcHVM5tT3fhuoSlYCdfn+oxJc
	jxkq0IRG0bRiF12amnkXkdMzmYmGnOrTD5gPNH24MXT9a5oix2GxeY/DOdgUg5xfRvJltcLXX8z
	J9OMtWBSMgoiYQrHzYaOHYYz90d8sK/+T+weilVO73QJFerle217StQeWo4=
X-Received: by 2002:a05:6820:3394:20b0:71b:d0a8:7ab6 with SMTP id 006d021491bc7-71bd0a87df3mr2950878eaf.85.1796246484877;
        Wed, 02 Dec 2026 13:21:24 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:55::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f6d9asm31789602a34.17.2026.12.02.13.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:21:24 -0800 (PST)
Date: Wed, 2 Dec 2026 13:21:23 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH 0/3] mm/page_alloc: drop the pcp lock before re-enabling
 IRQs
Message-ID: <20261202204615.565275-2-joshua.hahnjy@gmail.com>
References: <20261125212730.1128631-1-joshua.hahnjy@gmail.com>
 <aw4XIYgoOCDA0ND8@minisforum>
 <20261201161138.294531-2-joshua.hahnjy@gmail.com>
 <20261201213125.294531-5-joshua.hahnjy@gmail.com>
 <aw9aooZ8D0per2QJ@thinkstation>
 <aw-IL00YfpKzAKo_@thinkstation>
 <20261202182114.2250433-1-joshua.hahnjy@gmail.com>
 <e0ebb1a8-459e-420b-b831-e1ad9cc3a16a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e0ebb1a8-459e-420b-b831-e1ad9cc3a16a@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: F29B24000C
X-Rspamd-Server: rspam12
X-Stat-Signature: nfyz9itahfo87ra8ex9giia9fgamxoxk
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796246485-272110
X-HE-Meta: U2FsdGVkX1/5u3lZoPGrYT5CbBrA6L8ailFm3iMVvl75DwSUbcjgxxYeBFZRNpwBOqASxNvwKOA102+H2RFDPw3hYN6Jtka1zKXAJLUUBm5bw49of8kFfNUy1HsIWksJK8RuHjW/BZcZuFm7g03E3qTz5aDsw11F/f0+Fz28pp2oDyLTzm/11uAeq85O7x8tqyq+6r000qH152kZnYiH2OhE9hmEJOXZvc6XaDNPtJyaaXOkRRY2mSoOT1YaN+DTXC6DRL2gWyqZvGB1FM3U1FUKFas6TCeVfGWepf9ejwSa2KU7kRZm4412Of4iVWuMh2mmEko19d/MF9jClWcYXjs7bJchta71Tai9NlIK+0DjdZnTYE0cUqIAKnRzR0bI4ckkWvggb6PG0xv7N8YqSnv4wsPAX2cEOzuMANYO6AFvCgWA5qO056M9iSU5Op0ekDSlA5femNnyknDbVBWu6l/ER0mY9Ryfwyt/Sl6xobsPYauCsF7LgaLxKyPxd8OaNeDZVNqLwq/Rp35ff+EILEaXgOhOrqTPI9fhe0Y8UvOC083ujDtTFJd1Sz42LKawmZ6fr683iCZ4QFqk4hXIn7WWcVzvunDd+MW5XuUEjj2U325fcqACHp/qCEJmXnUBEwR/neS11GcW6CnjygqBDWm9qJdmlPBVmicH28wgUevfz2ItxPWpMikw02etcybZKPlgyPaQkXoXQCAp9AQh7p4FJwI+fIGO3Gc1dHkiUpdCMdVq2pz0oxTxwXssDEHdnu5sapk/wSil3nJ0l6txfpnvZ4PlQ3+FjGOBSgqQ3ntf11VfTbWyXJWrL8w91RNx9DxPdqKJW6l27h9Y4kUgEiukM6jm3w40GxErdkOcyVmAgKkzoH/sojsA2MqndVTwEHjPcY0GncrD4NaX88ZtAG/AONE/CmEfG+Fx2xMFohOYdmkN/IbKqemaHNbSgdJGMGk++9g1HzYhz5/mTqz
 Xedpawm7
 wT76t//2N2kl6TqAjTPNQYlUvq9atzFLvFaOGbRxF2oRN3RowtnvIOKh/9/QzWEF1B/KyDu9w+paV+q0Pb6Jco4l/2VWA4Jqpf8zzfDROZkffrXDYqLmAcDMFRCPZaATMurkfSV+zKWjtPB9XPAAcRbk+1Bv8NNfryGYf0rAdaJj61lv3X7P9DT2ReTNQkvILnfQ0+oXOArxQfp+JtUVzza/U3KRRJzAF26vew7Aavt/Sx0U34yyvHU7QLKOOHcsiKBT/CS0AiadO9Tf0nJi6ixDvnkR1pOVfMF8dCKIXDomRhy0bwOPzPoOWKWh0L8UoG1pU5BVtXOaJFdrRaOKxxE5XnpsR1Pcn97juMoSuVdV0GupA+KEr5WLR/uZXhFwYM25tXTWunWzzmYRNVjBSMuYM1cB/DgNzqiMn03iaTrrGYP9zAH1w62h9Mv1C18J57O8ktol7xobIOAQ0kLvZwBBmLysqcVSRLSR5AxMjpkVEvtaRfnbQs4KkNHltFtXHtxSOV99J6pNtthqAm/2At9Svl9Lj9wfTATGFDQEBkvO+ZMkZrSkxfERijBY6g8LjL9Cho8KC5NccoBsTs+2JQJ4PwG7e0iqUMLcBCskHbo+MRdHMdNtrbfUPbVNwbiGb0pQN2mNw41j8GYa0+gdOFKLJINZypoiMXmaVCorRsYSH2ARxI/vS0KlGKa/JEYbQYjPJ/96ElTJJ+SHCngjiG65+ket4XaUqCKHhtmbtGAXvZaaHTPfJdZyXIEZkbuvndIb/yLFnQMajPxDmtsoqJoQ0UnC2fNjso6pr0JxKcNxjYl6p8K90gWHvO3pm8lPICvfRJDxhJoo57lU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[... snip ...]

> >> pcp_spin_trylock() on !RT should disable IRQs first and then call
> >> spin_trylock().
> >> 
> >> on RT it should disable migration and then call spin_trylock().
> >> 
> >> This avoids allocating pages from a different CPU's PCP by mistake
> >> due to task migration.
> > 
> > Hi Harry,
> > 
> > That makes a lot of sense, I tried the change the way you described, so
> > on !RT pcp_spin_trylock() is just local_irq_save() and spin_trylock(),
> > and on RT it's migrate_disable() and then spin_trylock().
> > 
> > I ran the benchmarks again with the changes, this one is David's
> > benchmark (alloc_pages() + __free_pages() on one CPU). The value is
> > mean time it took in ns +- the standard deviation, across 50 runs:
> > 
> > +---------+-------------+-------------+-------------+
> > |         |   mm-new    |   revert    |   no-pin    |
> > +---------+-------------+-------------+-------------+
> > | order-0 | 80.0 +- 0.9 | 85.2 +- 0.3 | 85.5 +- 0.5 |
> > | order-1 | 79.7 +- 0.4 | 88.1 +- 0.4 | 87.0 +- 0.0 |
> > | order-3 | 85.9 +- 0.9 | 95.5 +- 1.1 | 94.6 +- 0.7 |
> > +---------+-------------+-------------+-------------+
> > 
> > Unfortunately it seems like the majority of the cost comes from the IRQ,
> > the pin is only about 1 ns compared to the revert only.
> 
> Wonder if we can have our cake and eat it too?
> No irq disabling for the fast path, when we take or return a pcplist page
> and don't need to refill or flush.
> Relock with irq disabled for the refill/flush.
> Always a risk something changes while we relock, but we already handle that
> e.g. in the flushing with the periodic unlock you added a while ago.
> 
> Woud it be feasible?

Hi Vlastimil, thanks for taking a look!!

I do think it's feasible, and I think that's actually pretty close to
what the original series was meant to do, it would keep the fast path,
and only disable IRQs around the refill and the flush.

The problem that Harry noted (and I agree) is that it would disable IRQs
with the pcp lock held and restored it after dropping it, which added
complexity to the pcp code. If we were to just re-lock like you suggest,
maybe that would look nice.

In terms of the numbers then I think the numbers from the original
series should be a good estimate of what we would get. It would
eliminate most pcp fallbacks without any measurable cost to the fast
path. Maybe a little worse because something like remote draining could
prevent the relocking.

Let me send this as an RFC, I think it could work!
Thanks for the idea, have a great day : -)
Joshua

