Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF498606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 20:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CvZlc4j/
Received: by kanga.kvack.org (Postfix)
	id BB8AA6B00EF; Tue, 29 Dec 2026 15:11:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B69956B05B0; Tue, 29 Dec 2026 15:11:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A58F06B05B1; Tue, 29 Dec 2026 15:11:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 663A76B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:11:00 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B9A21140A1C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:10:59 +0000 (UTC)
X-FDA: 85598114238.04.7AC2644
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	by imf28.hostedemail.com (Postfix) with ESMTP id C833CC0004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:10:57 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="CvZlc4j/";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of rkolchmeyer@google.com designates 209.85.208.180 as permitted sender) smtp.mailfrom=rkolchmeyer@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798575057;
	b=kVD8e3lUv0CV1+HntBIFK8NF8utw7bkBebeYqQ2AfvAtl1/sk8gkcYejO7+9Xjq9lwacp/
	Z7l6ZuSItqSGP9kjGJdJKQYJBwv1jLxO9U4f59pL6VjNiDoNODwgu2JQJrZ7RfODEUoKm2
	BBoCzDlGu0+8biRFiHCon/VO7G29fsM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798575057;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
	b=TgD+rf6rQIkNVgqmKkjTcfDqE01c9HcK3WTwZzHLybw3K3C4e5LoGeuUk7Mk+/kbc6GCpv
	6XN+ckSM9iGaqshxONwJZS9fOUdGpchIKL2vUPmMkLe6rEtB4MgluWrqF4A/o2eLLIVVte
	+lWagVwBb18htzdvXef9UbvdCnaia+E=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="CvZlc4j/";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of rkolchmeyer@google.com designates 209.85.208.180 as permitted sender) smtp.mailfrom=rkolchmeyer@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c3a4fd24eeso46150951fa.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:10:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798575055; cv=none;
        d=google.com; s=arc-20260327;
        b=IN6K0EAIsDgmEC72BLrke5tAXxbRZ4QbpAvSe0k5cGA9jkRWzbr/DSAqmKSrXpRF/D
         umcbD9ppt1yEyKpFUy1kHFw4jt7txIaVaU7YMhBSqUvCW6uS3ZcX/C6ETnRNlgDiB628
         1AKlEfHDapLBB6FOl9ZjfBSpsBofyY5L7RoBiG62to1EZggDEXd8siGtlhbvy4ZiiDS0
         napbDTHErj22cQg9bXq1aeKHPXS312QTl9Bk5Oj/nPgU+pqCkFP/bHmGfWtyaedoS3Gr
         R4R14QGIJx1Ywdvy0I5P0TeIwDK9iJMp6PJuLu0w4JmKGsoUQgXbGVZm6Lwt8HKcnLjN
         6AhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
        fh=1mnNY3ZpKHMMIgr3orwuYKMUg9gpkix6CRLCV2Yk/i4=;
        b=qZT1DOEEA9xtNB0hSA8Kh3F78mHEmyYNKBd0dc34H/vvse5MSqvoKLmrgm13yttKnb
         1+WQRwO3QRWaBP0esISTRUPehoScEpMJDgToRjVuLkAebxe36kfoHNGbBvnKE5kmkDri
         QcgP3sNf8JigtBgRAoDMHnwrblr/o7Fta6850ren/fsR7EjM8DmLo2jDOrdoPTuBL4MQ
         18A1O5ZOx1sCvYSX5BqCQPH6yGJZGIOAazCUkijQvgHfzIxl6Gg3Twbx4uvGzYkdi8ZT
         8fDT6zOqyZghsFnGhUTF/cK0dugjixiO/0pzDM/aG+XyAB3t6RkkzE62gWZ5gl7trYM3
         PBXQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798575055; x=1799179855; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
        b=CvZlc4j/spztBvM8yJ60mI+RCenOYzsOyixunu4njRn+5QIZmONi692tBu/Rql+odt
         jEJj8mrIzBXdB6JsVPPht+hRHVTIjyg8cRoKDco/wxVKCBJ1zme16MH14eBkKzwAuYZ2
         mFNh4qxog8caK9ipNaqkYFiKEjSlMgVvEcNNk/x+jdwVfgqqzshpLuxB2byH9k/XWtNz
         f5lSZlxONOP+cBcygzoJp+HTVuapu5ylJd9fY5irIgBatNdQHKyswq4zNmBJHK9CYCsI
         IfvJ8FQ0NYw5EcznBReejwwn3F9ZTF0YYBofM+2kOfDHtOfTbdMxtmLqmaveXWm1GuNu
         uULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575055; x=1799179855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
        b=X1SvLkms0EbK62Cp0zbxqt4zW1WGdZDyJ4NHuXb/3DZYKcEL7ix7VShgaLIbo4QGqN
         IwCcFhD48FuN6Oabh6GHUBBjpFahShg5kHqNCnx3BUxjxkPevyczGha8aPiLjxYZ7YEv
         G3Q+V4gLwKSwY9WsG34FN1iJnH0AtNZq5qGaROWttYp26UOxljRyqtVfnFdDRPB/4She
         O33FhDXJlZ746sx3l1Bapobb4jsDzexYi5CO3STNa8DnvU0oWqpqKANcoJsLwAC9wN/v
         pkMxQgbRAyuS1wkC8kJq0TIuMdGaDmYDuQPOW94smkqRb1RaowGe0Wc55pQqp+UNyVmb
         YmWw==
X-Gm-Message-State: AB4q+uF7WthsTbXRtPBpolCmP+LPSh2nBhmY7UwL6lsBO+YMc3spJvwO
	9sVMX91bzDGTFlCkPb8L41UUy1uwK4YmyrHCH8MSkIyoV4tlGn95y3MGnf2LMTWtK4s5C5id0d3
	Rrg2gm1KrVfApJxiaxt1jFmP0ciJl1ii5CLu5HpQ=
X-Gm-Gg: AZFdTZdw2+3W1KT+c7lFN2QEAzgCFVUlM8p8j09LOtHk8QdR9eQpzNjAFpK1Woraf13
	WBLo6Q5k7CITM2Wy5eL0i4Zv/VCYmdSsBqMygHIxByRCKe/eNUkT+RjRigoUuS2KxmwRds/z0/f
	0ngUf8sqcCNWM9OSSX6yGeEoplCnVexu65m5VbMCf7HP1EqDoOZIOVfA1wWJ4GAiBgEb7d4SWKy
	X0uyCTppf6nlS1KlZzVIKNuE0MaOath+K0z1ES9sxgiU02HHhQeTiXUxAt75DrT5W99dZlK11zt
	2vDkdcvWMGTqn2SqaBwZNijilaCI6USeTVSYXfdfR7zktYtFTalrYn7QcZjdyW7ig1hNlQSoGcU
	CGbHqaHqBs9PaDJBTV+Tu+VCTF6BOL/Qe8Ton5Im1+G45TupnU+E0pB+rWZBr3LjLJ3XmalwaiK
	nu7/wD6SfCqfnG0T06gM8no8/a5N7J/Sc5cw==
X-Received: by 2002:a05:651c:e101:10b0:3b6:491e:8b4b with SMTP id
 38308e7fff4ca-3c2550f35c8mr30777741fa.26.1798575054951; Tue, 29 Dec 2026
 12:10:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228175443.1531068-1-rkolchmeyer@google.com> <azOARAprF9M7BUnp@tiehlicka>
In-Reply-To: <azOARAprF9M7BUnp@tiehlicka>
From: Robert Kolchmeyer <rkolchmeyer@google.com>
Date: Tue, 29 Dec 2026 15:10:42 -0500
X-Gm-Features: Aa3M54o0EWC-IWaXhho5LetYQYxeQALLVS6o1hGpi_tuKl5jvPjDokb8WEV0KGA
Message-ID: <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8otjouj8q74abu3ywn6gwcuo3exae49d
X-Rspamd-Queue-Id: C833CC0004
X-HE-Tag: 1798575057-735878
X-HE-Meta: U2FsdGVkX19gMIa8dfWhr2pAa6q/pkGUoYLPiO0oeJ7NlzE0DG72ojtBeoObpOW7SQiQTRafT+iTWBqF/ug9/vR7jJmPFIH2zJhBTA1G8QqAK1CizKqAthEos+LFuFTPceyFx9jnUjrMTwMvg5LESYyoJxTYDUfdwaowke8eahlHedRB2HBeQS3xrgpkRd+CrfcHLLalpSQR2gDt0RfIcwwQsQksSrrLULN4+ZkK3gRlLfXO9w5KpRUzgK7Eb2rTBdlv09QnvgMlYOvlsnOpx2vIicafGZcv34/e+/f7xjSBb908RHXwNXPT2y+TQdrGoRk2lWtJqf+GMSiAqexao5hl/wsWTVVLvW+oEQCybao+ly5lRR/9X7KGqNGt5fwh4fmSiDxOEGF1Uev60cz4DY96OMsODA8r5cqsBE1GlkbeGdDoG6Ucz+Lp9X9zOvyBUUYCijx58vajIK4FlLBKYebaFKlIBjiRtg+fSRbA16Yb2at1ReQvowT5TSR+kYV2JkddvUYclORjSV51c8JTeLpFyhM4rVpsDJF6DPB6jogqGv2wrUB8hsUMTNyoXSmi3/wwZQE0vFxvahOnnYokqNR1YwI8NAGUVMrzpb5+ZHD0Bo67+h+7U/NaSofWcLyNNwH0R076b+v1gFu9neyuVx7sctVKpq5h41gQd7fyLWMhUiwXEmGKuslW03yy8HZ4Y9ZF2SkMlcFK9EXA+BobF0uEv1zvLBU/2EP3F+qqiX9eAhy1zIigebXmj6te3IIJ+B3ESyixfNOBuwvUsEYot6JHY84uEBRxY7Mip2Yj2zet6ZByFsXoV1dvvhrg9mU8v3uW1Ujxtetmi/QrU5hhlCzY7iLF4TqPk25UApTQ/B+0mvJdIBqsNfOKUjTIbvWxD7Pa3L0Ba/oczcPaLiNl7xpF44uD0MWXpZhUjPWPAgHn6Mo48SrlzuqCuGEN7yBhuVu0Uq78exeqlNzgiqG
 Woqbf0eP
 o63SlLeZksnuKCK8S9DIWZ+lR1HbpQW7sm4/p50Mqy3cBCds/hUdvaYt3djDSCNDuxlJSTeltTTfeCe267j28Bex4daU0wkO50NzuXgvXMnJxHY7OuGDN9+8NoeRvMwAbuiLv9tn7owYb8JaAop600EaiA3gI+g3KMrafdHsGBEMkiI0NQCJh51oNLvYfn0IuKdWwZVeUapGhCyYJPtW4JRzUVN84WG6/B9HMm4KNRPUFu52ObW9iidRduuH0W3r4p7GbT2Zznc1Uvunn0VPv0XJC3dQDYRajfrzk2dxhaNDv5wNB6tIBUCu47sbn9ANJDK5OcuRLMPFPiA7FjgerN6QqS1VdWTi50m5+XjDTR/4i125KDqFQA+b0HC0CeX/4T7SW82hCJN3kTWvaUbqQDqgXSttsILszHWAvU6IOwCXbDKEjIPpv2jNtbFDA0rp6XazLXlYQbXKTlzStxMhk5rBCHL2IxI5dhHA3zvCxr1yMMi/VAmzDnPA2tZj+t7pW7mVUfheHoJSY6irn6V/PulowSxYRNGxt+OJN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 4:41=E2=80=AFAM Michal Hocko <mhocko@suse.com> wrot=
e:
>
> On Mon 28-12-26 09:54:40, Robert Kolchmeyer wrote:
> > Hi all,
> >
> > We hit a regression after upgrading high-CPU 64K page systems from 6.12=
 to
> > 6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
> > multi-memcg percpu charge cache").
> >
> > Environment & workload
> > ----------------------
> > - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> > - Standard Kubernetes containers under cgroup v2 with small memory limi=
ts
> >
> > Before / after observations (6.12 vs. 6.18)
> > -------------------------------------------
> > 1. Higher memory.current without a matching change in memory.stat:
> >    On identical hardware and workloads, system containers reported a me=
an
> >    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
> >    memory.stat remained unchanged.
> >
> > 2. OOM kills on small-limit containers:
> >    - In production, a container with memory.max=3D50M was OOM-killed on=
 ~96% of
> >      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
> >    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, =
a
> >      container with memory.max=3D50M was OOM-killed while actual memory=
 usage
> >      was ~29 MiB.
> >
> > Reproducer
> > ----------
> > On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wit=
h
> > memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPUs=
 on a
> > lightly loaded system. memory.current climbs to 50 MiB and triggers OOM=
 while
> > memory.stat stays near actual usage.
> >
> > Workaround
> > ----------
> > Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.1=
6
> > behavior) eliminated the production OOM kills and brought memory.curren=
t
> > reporting back in line with 6.12. We're currently carrying this change =
in our
> > kernels to avoid this regression.
>
> This is an interesting side effect of the change. Pcp charges live
> longer because multiple cgroups can cache at the same time which is
> obviously good for performance but more caching also means more
> consumption. As Roman said in his reply we do call async drain_all_stock
> when we see a memcg over the limit. I believe the right thing to do here
> is to wait for those flushes to finish before we are getting too close
> to OOM.
>
> Something like the following should help. We need to think deeper when
> exactly to wait for those syncs. I have chosen to do that before retry
> logic. But we can certainly conclude making it sooner. Or maybe even do
> that synchronously for the try_charge path. Waiting for all cpus might
> take quite some time so I would prefer to do this in a real slow path.
> ---
>
> From 1dcdd000ae8867c59ce90f80117f3baccf9caca7 Mon Sep 17 00:00:00 2001
> From: Michal Hocko <mhocko@suse.com>
> Date: Tue, 29 Dec 2026 10:16:53 +0100
> Subject: [PATCH] memcg: wait for stock draining before retrying the recla=
im
>  loop
>
> Robert has noticed that their workload with many small memcgs (~50MB
> limit) on a large CPU machines and 64kB pages has regressed after
> f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
> way more memcg OOMs.
> : Environment & workload
> : ----------------------
> : - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> : - Standard Kubernetes containers under cgroup v2 with small memory limi=
ts
> :
> : Before / after observations (6.12 vs. 6.18)
> : -------------------------------------------
> : 1. Higher memory.current without a matching change in memory.stat:
> :    On identical hardware and workloads, system containers reported a me=
an
> :    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
> :    memory.stat remained unchanged.
> :
> : 2. OOM kills on small-limit containers:
> :    - In production, a container with memory.max=3D50M was OOM-killed on=
 ~96% of
> :      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
> :    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, =
a
> :      container with memory.max=3D50M was OOM-killed while actual memory=
 usage
> :      was ~29 MiB.
> :
> : Reproducer
> : ----------
> : On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wit=
h
> : memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPUs=
 on a
> : lightly loaded system. memory.current climbs to 50 MiB and triggers OOM=
 while
> : memory.stat stays near actual usage.
>
> Setting NR_MEMCG_STOCK back to 1 eliminates the problem. The underlying
> reason is that we cache more as more independent memcgs are allowed to
> cache at the same time. Even though we drain pcp charges, this is an
> async operation and it might take some time and the oom might hit much
> faster. Together with the page size and the cpu count this is clearly
> visible with the above setup.
>
> Fix this by waiting for draining if the reclaim path hasn't made a
> sufficient progress.
>
> Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
> Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  mm/memcontrol.c | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
>
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 7e6406805f3b..2ae0c2508d5e 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2454,6 +2454,24 @@ void drain_all_stock(struct mem_cgroup *root_memcg=
)
>         mutex_unlock(&percpu_charge_mutex);
>  }
>
> +static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
> +{
> +       bool ret =3D false;
> +       int cpu;
> +
> +       for_each_online_cpu(cpu) {
> +               struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stock=
, cpu);
> +               struct obj_stock_pcp *obj_st =3D &per_cpu(obj_stock, cpu)=
;
> +
> +               if (is_memcg_drain_needed(memcg_st, root_memcg) && flush_=
work(&memcg_st->work))
> +                       ret =3D true;
> +               if (obj_stock_flush_required(obj_st, root_memcg) && flush=
_work(&obj_st->work))
> +                       ret =3D true;
> +       }
> +
> +       return ret;
> +}
> +
>  static int memcg_hotplug_cpu_dead(unsigned int cpu)
>  {
>         struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stock, cpu);
> @@ -2926,6 +2944,14 @@ static int try_charge_memcg(struct mem_cgroup *mem=
cg, gfp_t gfp_mask,
>         if (nr_reclaimed && nr_pages <=3D (1 << PAGE_ALLOC_COSTLY_ORDER))
>                 goto retry;
>
> +       /*
> +        * pcp stock draining is async. We are failing to make a sufficie=
nt
> +        * progress through memory reclaim so wait for those workers to
> +        * flush their cached charges and retry.
> +        */
> +       if (wait_for_stock_drain(mem_over_limit))
> +               goto retry;
> +
>         if (nr_retries--)
>                 goto retry;
>
> --
> 2.98.0
>
> --
> Michal Hocko
> SUSE Labs

Thank you for looking into it! This patch helps a lot (reduced
OOM-kills by ~80% in my local testing), but the significant disparity
between memory.current and memory.stat remains (this can have impact
on Kubernetes pod eviction).

Setting MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT) fully
resolved the OOM-kills in my local testing and also pretty much
resolved the disparity between memory.current and memory.stat.

Thanks,
-Robert

