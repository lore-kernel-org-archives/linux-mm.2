Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCEC9606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 13:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eHwyoBXD
Received: by kanga.kvack.org (Postfix)
	id B3EFA6B05C8; Wed, 30 Dec 2026 08:13:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEEE96B05C9; Wed, 30 Dec 2026 08:13:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DE206B05CA; Wed, 30 Dec 2026 08:13:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 243E66B05C8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:13:05 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8A2D61A0B5B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:13:04 +0000 (UTC)
X-FDA: 85600689888.22.D3EF2FE
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf17.hostedemail.com (Postfix) with ESMTP id 72A5B4000F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:13:02 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=eHwyoBXD;
	spf=pass (imf17.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798636382;
	b=Yh0wAmRlDIP/QizMvseEhraS7V3xEM2/hWdz6W4K2j1QTa/iN0QPPrSAJon/nJhlDIs++Z
	VYE/UmieTEX9gli0NOGbbHvjO1teuHfqJ++8FJ1u07fxSJCzuV2k3Uj7jRtI/Ny88k85XY
	5C1PJCcQZZfKB2y82rY8OlMlwfn3mic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798636382;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bJLylIIYLGBh4+GGMRGYwqLuA5TOs91I/pHa203UAE0=;
	b=l3FO8Tz83i59Qb4crUg0wI6JvnWpYKss4Vb394UUgnbuzBnAAoaEgsN0CcNkxJOGoF91+j
	/kJktMXOlmwSYz9IhcO+r448wuj0xKan4sdlzpo/kEF++tcTZZtYdF8c/zzYtbWuh9UDUD
	xjsFH7SH7eeGb+yYZ3G6Xa6HkvfU3/g=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=eHwyoBXD;
	spf=pass (imf17.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso62416905e9.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798636381; x=1799241181; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bJLylIIYLGBh4+GGMRGYwqLuA5TOs91I/pHa203UAE0=;
        b=eHwyoBXDbic+LI6d16WTTjrjLH7yNZQwVv33W4xWlXteuP9rY9MXhzuAULk7JDpnhX
         I6jK2okQZ+quYDpo7qdqkO52LBXnX1upybRwE9HheIm1+FA6crQFLxNEAGRdu5OQQf7A
         fB3nR1M9Eby8/RwmuAIyM3CAtnF6zQOD++yZNLR4aiwKF1TDcWpc9HJD51yjODAsGuxX
         HKGo21ZukU6B+7FBsNJ/dCeg8OFOVCKLn9yOtsU2L+cQ4AZ4Fq12x+TEvbmAt9GlViXk
         CW27A1+aymDxKmr316jRiFVDEhpjI3CIAYo07IUzwQ4MeOPvwPVKCm3j6kYartBJ1gyS
         EplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636381; x=1799241181;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJLylIIYLGBh4+GGMRGYwqLuA5TOs91I/pHa203UAE0=;
        b=p64eUjZOzfoTUbQzEE3V7wrS6IQXf3vfpEdf094sPmJ06nh5liHfiODhw46wqJcRh6
         sDzQzduhcTyQgJeO54hLaLahLn1OBBNleSJFVV/bSuiGB1+1wUJnef1zjUzgQ/TlektU
         gKIY/1P1PM0mFMRoBTb852XUPW995bKwsPv5drpW6x6Sms0k6LyD+vo0uU0HbhMS7iiI
         WNZ7+z213PlRi6QuC/iuFkWFfJeigyOqhcCBxSMtNzA+wyP6UfqVD0DSMZMoi8gf6Qt8
         LOXNdwVW5dBOkIqTU9wNR3KnU2frjNW92opyuwp1Tg9GqNYo50jOUHMI1pjhnc69h72k
         Iecg==
X-Gm-Message-State: AB4q+uFzW2Jenco8juCLMZeBJ5mtU12dW8OersuHfwxJ0D8NGSTb/VYA
	k7I/OZVCfHs7DOwv2LJvyeCSIKvuxXfcDT/nr6xkgAUTlturSMfUybc+LvjCC6aXAeQ=
X-Gm-Gg: AZFdTZdRORNa5umCBHKCSOK6J4VsZLFj1RS071sZrg5YoZ9520CxW9RFmq2l0raXllL
	lWNB34Y47BFF90jvj5N2TOqmD67IaZ26PgmRFIy6IGbbNHgyYE0D3Z9V7kB6Lhb1z7yUiSYrWrn
	ZlhwXk8bxDNRKIMz2uOrJ2Tlb/W0u+8CRr+gVwGBxZ94yJ5PAcmtDSHj8WVDP1eQDUDxiawF0/w
	O/3bXFnvxI0KAsiMXTJH/ysEbp04SvQ38vV1KeMG8l+YPwmaG/z/rRVXmS6savq8UZMgeR0K5zn
	T2IJ/B/cZjS74u9dj1VYojRhydE7PXoi+TacZ+5l8ueBX9n1lVVZy2L6J/BCRa7f9kCPA2vqYQO
	5kap2GfAU2bcvkiF1XUSwtPqRX4CeEzGYEQzo4Y/biLxazPsxUAPu3AG+UXOG3gqBEaWvY7Buqy
	W8/fSDh6SziGMAb+eFPxQKyFx21jBqQvPGpv9Tg8vgMqFSurU0SHq+dn7mmEvPFv1CD57flSfVD
	/8z/MoDFxoLl2+7zzn7Dg7k/VCJYv6lCEAdVWri0IkoXTPjJAViGHSbbA+pAUZTyO95sL86NNil
	cW+SNLxmLejSMkGKfITeogbuP0JxvaQ0xrbzEY8m/QxMwwpOsd1Dj2KM4pO5gqU=
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdcf8e35ffmr404519775e9.28.1798636380869;
        Wed, 30 Dec 2026 05:13:00 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm71464148f8f.9.2026.12.30.05.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:13:00 -0800 (PST)
Date: Wed, 30 Dec 2026 14:12:59 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azUDW5FXYgqZIZiS@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>
X-Stat-Signature: k8yfjkayp6eia1dx9ombqcxcyqe9jd7h
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 72A5B4000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1798636382-248981
X-HE-Meta: U2FsdGVkX1/4RnRmKhs3zi4YU7EpNT+TyTsoGvbxvyW9ELUeO1v859STd0mgk2Olo83PevcubJ2i0puHXrgWvF2gvbut8VhK6KqyFbCBGXB576wKnd0+1kEBLvcvIuZdQGM1uNJytr5f6wrYDRx8Pmuf1f1g6ZltTRdKGLelMXwk6CRbK3966b4Lph1C6j0l/UTLtY3j8fUKg/ZbnxtCeJ8EJSRNc/7RQK2A6oEnprb8QdHuBuAQyfojJkCS5TZbCeP5xXLnk2ri7X63FCwSsyMHw3pOqJXp6B9zsTkR7z3wimlOklaXQaQhemJzadOe/3GGretfxvG8TypCVo//vzMbvaRWqkdAySyZtS7b2d87TWm2uqwTlQDXRIG2Jt7fV+xQvaI95C0L3NM0saigwTXEQ2n12+ebkyAL6vI5ZQb2WQz9KAavfy3bGd1l7e/BtCtCkd5ZFuLX6mZb2fFFbVLSmU2+P3iMlql9QUly8fCXuxtn1qwJu15gK+yLOXcHfIHHiG+RrR6tPhG+LJVF4J8CtsW2VHMbg4lr6dy3YlWhX7bYjP7O+7u4f1+zmWmZF2TYDZg2tbXisFXTVgaU0fim2owIp6rRcXry/u1nZ+6U21R1hVQdn0p2P8ic6pWWev5+v8O29jJ2cicbItFHGUj3l0sV0zbH4kAYdUj6BxA1XKiBSebvbfT6FoxY51zRLLRAo5IvV38zaFsKB6euBCNoZQdOZ36xatcNGyWBJFClzdnZ/71fSYQSAGy2bRiT+i0u/7jGKNverTMj3wMMI7bB75EcZlWIwoBtSc6s4WzxkWRMX30KvfDwVXKBtkkDiKl5wXKJb5RHSDfYEw55hdsbiNDpMmpSS1J2tz9lQv2SUozMVhZ7HapRnI2jcplPtB9SgsKaA49IML0ifCOPocX1NOcKeWyDhPEgZM2/ruFNmgS/m06vCr+EcXjGb0sPB/Wi/tRunufrGMj2Kol
 v5q6Opx0
 0azURi9iBuawhRneNKEvZtAyyiVOYziDIBQgizAw7acKmktY+g+bY5CfXsE4FY6MOX1jsDYe9K2+88Jw5oiOp+8aIFanuw+Z1VeS2zDoob/Rv40Y4I3o8Nl8p1Jk5lCGjL6gEAzL2sa12weShZm3Pk1Vp6VhWy3sDAG3RPHKrOraLK9zCngTr185QlhRuOVQoGFVyuJ8goRNCbziqWhzAN7cvvugAsZWJU02tJjPVY0QcIlD9/aNth1nnilJStgshZ5p5z8DIafyeGxHgQTGvn2oe1ZVzekmhNCBvN85X0XAqOTXMqfcuBSmFqjVwyv3JIIEnMC7SdgcWAdNTvoIQI3D7bhhyGHxl8afOIbYON9C9In7IkqnXWOoqA1g3smcmpp0NX2gDnqCCZOiPrh8YiD8Jd0PDy9KrLem7jK+h06YjEu2MH/P6EKfAHRUxTsYRnHdUELA9VAF2cM3vVplxIaNDiPHjvB1MvLLnbZ04fEjZgcJpXh6ixrY/Q5N7mUL5EpNofbwFquZdsV3/0MOJR8lyPxCC1fKM+h5mHH2/zL8EVMufBYXVNQrDlkr/duQUVjSXlCQlhNgITjnFDLhTdkhq0yj/2IGIXRaeYPcfpP+Tg7QyGpZ7RPu8xc0wZjnY+guO4pEKxWRC+YnyrdL4Ph1ENWpVDgH5yMtYtYjFqbDVEjCrYidLMcgsxrYGssXYT7vnboJLM7Hlnb4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 30-12-26 02:30:57, Andrew Morton wrote:
> On Wed, 30 Dec 2026 10:59:25 +0100 Michal Hocko <mhocko@kernel.org> wrote:
> 
> > From: Michal Hocko <mhocko@suse.com>
> > 
> > Robert has noticed that their arm64 systems with many cpus cache
> > excessively and this is especially noticeable with smaller memcgs. This
> > causes a bigger discrepancies between memory.current and memory.stat as
> > well as cause early OOMs.
> > 
> > There is no specific reason to cache 64 pages. This turned out to work
> > quite well on typical 4kB page size systems. With 64kB pages this is 4MB
> > which is a lot even for systems with moderate number of CPUs.
> > 
> > Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
> > current 256kB size so there is no difference on 4kB page size systems.
> > Long term we likely want to make this more dynamic.
> 
> Converging!
> 
> 1/3: I'd still prefer to restrict the 256kB change to charge
>      caching, for the reasons mentioned earlier.  I also see that
>      changing MEMCG_CHARGE_BATCH will alter the behaviour of
>      bpf_proactive_reclaim().

Dunno, it feels we are adding more arbitrary scaling for different
usecases which will be harder to reason about in the future. Especially
when this is not backed by any real life data. My general take is that
whoever uses MEMCG_CHARGE_BATCH is basing their heuristics to scale with
batching. So they should stay in sync.

What do you think Johannes, Shakeel, Roman?

> 2/3: lgtm
> 
> 3/3: lgtm also.  I like that it also handles the limit writers and
>      avoids the unbounded reclaim loop which I was concerned about.
> 
>      We can still exhaust the reclaim retries without ever
>      acquiring percpu_charge_mutex, or before the queued workers have
>      run.
> 
>      There's also the possibility that a charge initially fails at
>      a child's limit and subsequently fails at an ancestor's limit. 
>      We've set drained=true, so we never attempt to drain the
>      ancestor's other descendants' stocks.

Yes, quite possible but also something we should be able to deal with
when pcp caching moves to page_counter so that we avoid this potential
false sharing problem altogether.
-- 
Michal Hocko
SUSE Labs

