Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 421F2606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 18:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0+Etuxs
Received: by kanga.kvack.org (Postfix)
	id 588846B05B0; Tue, 22 Dec 2026 13:07:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5394D6B05B1; Tue, 22 Dec 2026 13:07:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 401DD6B05B4; Tue, 22 Dec 2026 13:07:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B96C36B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:07:51 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3CE9A1218C5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:07:51 +0000 (UTC)
X-FDA: 85572402342.02.1ECAA77
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3DD1780011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:07:49 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p0+Etuxs;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.217.50 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797962869;
	b=3Uo+JUiW2rSs6B5nyZ+wAis8qhl4f/+mk6leqPK9kQ8Pv1O4zQfWvabTmRv/6tFGDXpKOC
	HgiRxL20b7hdwlsQGyT23plmvAAuKV0aRMNJTchOirVk3oXgBRCx6F4jckH6wVF2WLVNLY
	aELW4yqSqODwPKk7wrYY1QYlc/A/hWI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797962869;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=woj+TeEVrF4O3hpntqSgl1YjlYNi4UDwUXzhCaXQCHM=;
	b=LHaXj1OzmVKn2Q2DvfO4Kju7UcPwrPgHaJIIJyCbtj6ug1L7QxBmKy2n8XFgTy7ex0EZtw
	zZq8rwnCsoGktLcqEeqd9PSaQsB8RNDYqWWHUlW9bXSPWwEVfCgVp2s5wdLuGVBmOtPnab
	p8F4ttz7RF6Qh200Wp7df/6NHeXuCXk=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p0+Etuxs;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.217.50 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7dd8fd40c89so312447137.2
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:07:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797962868; cv=none;
        d=google.com; s=arc-20260327;
        b=r1yT7ly0ZUWvuUtnKQLD4JJSCqOoBpaoJaqUr6w0nmUJNJtuBG+c6vjvquIuZuB8Iv
         yuweaHhGsSHprSjSd2AC5nGV8xkJw0CJF8DdLnwZdM4iAqhxL4hOIbXD7+RccBGTgTgd
         /ZMbXFUan/ODeS7PRhZzvjWv3G5YJa8PAlIHxDNpCmfF02lQDBsuaNT9xhZu+u3AhXV0
         FFC1Ri+HdugEyGbZ4KQsfpTlOj6U9jWDU+PLkDoN812tW1cZ2ywwO1fAOMX/nlEJGM0z
         7ODBB4urqaOchjPv1WgvyGArOUrGFmMYOyfLkuQFAS34TYYgl3lJTBLu85o+W4Qo+UOU
         1ujQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=woj+TeEVrF4O3hpntqSgl1YjlYNi4UDwUXzhCaXQCHM=;
        fh=DkxPh7CFLRoesFBYkf2ZA4nJT5kf6qZ9dp30kwsfeN8=;
        b=KsOFBOLo4Rfk93nPMOkocxNVkZ16atov+1gOLCQji5Xy9Lao4zqlWzlWHRbqEOj2Dc
         JA84ma8g/7kwJ13uLl0vpiaiIxOe7wS9HU4aRfqfKZGqomBO5JY+/TMslMDaqEW1XzJW
         LX43S+Ke3KACfuFsegq8+6CWfPsYydtLxHduRqtXZ0ExvmWF+uedLN5mE18mbrsW3eXF
         3BcHXv/K+AAcGIE42y6+h3egljRLZOJ99n3Ns4kWXDi+SSS4Z+D1QPJbjnU7gyKsx/Uf
         HM1g4l+qVF2Ie7WpCUhBYd/SSvci98t7Sp3WmrsgQm3mArIFr2AqzRh+1VwYHIka54sy
         zeXw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962868; x=1798567668; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=woj+TeEVrF4O3hpntqSgl1YjlYNi4UDwUXzhCaXQCHM=;
        b=p0+Etuxs23VcDCEu2SYpKahHsRREnGaueuwm5YNddLO0yPVabKL2pfw4jEFwq0ZGXQ
         Un+qyWaVQU5D/vBERw1SG+keDf1jTDPOeH7Pnu2V7QXHD8+/t7dgraEbBSzMncf0xmgw
         9xPLVkjZfcc3NvOmSLJMWdjWgIq31PMgLdPOTdFrynFGgozjvnHxGVRTA2w9S8VCr0da
         eIi47OnVZJlU6+USDr9ztTKznnxrotE8UYMQpuNnvxjLvCTn6WesBHsUczobyg8k8sLX
         vq9sbr23Ylmu70A9MBHjvtZ5fIbIaWXBKcVlOLEyiYAZY/liDZ/cvkMb+drqEbHE9omX
         QENg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962868; x=1798567668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=woj+TeEVrF4O3hpntqSgl1YjlYNi4UDwUXzhCaXQCHM=;
        b=lLzls86PCrxEp7g4jcPh4BXXy2kBcWI0Z2BdauP21FxEkBJNdHMk8jUvBLNa8u0kJK
         hBXCsDmVotzpUOgWTJPjz11ObQAP5nZq/m3wM1dqicfIWtpV0lgDyHoZpybdsSG2rCoJ
         kf3Rh73LEMpgbE4twDX4vLpkVapslvzq0yK9legDch+DhOrYP06FEQjy+9h7nV0J31lS
         C4h4IJ5CRmbkdjRhAxblWWNMIpT0MGJYZHbwkVCJeuw6OJ96rtFNLWIVzxBQbVUKCzus
         F//oyCdnIqySxFPYiw2Jly1lQJKPUu+X7G6wfhpQexBebDhlQw48OdogZqQAFHjkHSy6
         MrKg==
X-Forwarded-Encrypted: i=1; AL+hErGxs7BWE34WD+VLzLxXKM28HJt1JVChVq4u+gQJxGIt/jjqVs42fS9T2MY3+6JgcejmVvF/64yPAA==@kvack.org
X-Gm-Message-State: AB4q+uGbJnMI0Hca5Hd15MqCLT7pIAPwDtX1xNZwu+oRyWL7RfyF044W
	+cmZixNDQ29/pzD52Mj0aaRbsWfDVJYpC4+RHMW/9Vh7julRb9gHQOsdrkQv/92r7ycvdJxISaA
	NgaCFaByl0PrYtPnwaV/rTqyOEq4j16g=
X-Gm-Gg: AZFdTZeSyUfu3zdBR833PV8+HiOg/3tb6YUJMgVSK+/gQwKvGFYM9Y85xAIXBBGs0Dh
	aPTETCCcMw/w+rog6ZTQilszHsES9k1bu7JMdhfGeLnmr7Ktahlrgnum9pXvIWMiEZpCeUCL21+
	G/swp2+s57z9Niwc8mRR2IN9pLzNd1Ypl9heHZALk5QQfsrCzv/IBrpnjehp6DIZxGQUi795X0y
	PVJuqL2WIFGInJX0nA2yZ3jlncZiGpuO67HBiM87SP+gR9tDfWazpFfWvRwme1R0cqMS7z3JFHi
	OYwzsHIAJh7AZaYSdtZgMH7ECLs9OC6JIzR9EBJ44K07EUqzchWvkrzM5Mg90DaLMXmA7UidHqi
	CafwKIxx2Q0nLcqiuzwc3t9UfECRHgfR5RzWZ7pQfAkxfgL86xKNtuozhJmy1wPilXfMG+hTMSC
	BhNqpvszSrdK24ww==
X-Received: by 2002:a05:6102:41a6:b0:7db:6b:d0e5 with SMTP id
 ada2fe7eead31-7ddc0092c06mr1123197137.31.1797962868060; Tue, 22 Dec 2026
 10:07:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev> <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev>
In-Reply-To: <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Wed, 23 Dec 2026 02:07:10 +0800
X-Gm-Features: Aa3M54rfwJ_UWSinSgxGEX1iVjAaKed8qk6ttt9lfm4LJMubKq2wOeuxAFQvQrA
Message-ID: <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: oijzb7bs4fqsir3qdqeffqourc13bhis
X-Rspamd-Queue-Id: 3DD1780011
X-HE-Tag: 1797962869-843593
X-HE-Meta: U2FsdGVkX1+wj+YCJDqeyFAWs+5HLIc4bb4kkatVz/ltWW31gXsiSSi7X4Y/Zs+nf3ETv0UX1iCCJPZdVJ/2YYMW32bbbI0U+vEd3jM3L4wmp8h1m8CTmO8GvKv8ymmDEYpWCIOQYN66eCGiH1tz/tODCiRiNeZ25DQ0ueL6y6fpN3zhRPEFM0eMjKfqoadxFyRvpDXz25hnhpYdsQrwq4ED403/cdYMDy/rhdlDAFfsz6QnbZKBjTDCDa6C9wCmjMSh9GRxDaHwN3lkDEGfk+8LS5boNQbNrj1b493FdKjGa8DAbmhPA2aM3av5YlI9AQkPjlly8RDZgm6bPZ5RjY4pcHQiDGXrF18Bvv8GzbxwNJEse2wazCexZ6OFI1qMv8DgQaX9eBhNDlR869TgiVpy0b+NbESlIeQm2roHIOagPYOOr6ZGfqn+Ax0rwmIUzU0/PffAFGnTRsN0E8HIoPnKqKt1ReopZxJ9065Z+u9wt+C2MMzl7iAmTukNqNbJTSW9ZPBrXdqIbJliittZ7s37an/uat3cBCUNsSjgvJb/+/DLmXSMQf89YUkkN6i43jVrnY9v5DDWLs7tSZhPKaFbOAeW0898jF0iZepij+8h7dYVoCYQI+C68ZpHgL4DXwVKEC5Oku3NA0t7rpYyOBd//AOI2Gyh3uq8p8+5iTH6iwGhwy94F/LVot2lRks3krjI6Qr5WdtGYTyfXxp+ZOMpr7IOWTem3pEnxSE4o8W2mvioSdNMJvaRXhOsl3Z/3DWbM2LFrhIFck01k5FUm7OCwPgP/pTy4x6a0P0ANID5z5kPsZfZ3yXK1YncwmSCMRYAW5PTCbejDQc9G7CjHQXJBjBxdmwSoP33nGax8BPuk2nmprOIF2U4BgmBL/c+ZbdvrdkH3JGIlZnRm6G/QhZbGfi7SVUs4EgPW1LJCP19ybKlHcgWHcAmL8dK1KhGD1uHysDtmPQYt8O9S3l
 9Y0Zk1ws
 dePgaqNJV4mqCDMZen/6NsvYmClceFDmDOF/XXt5HbH0flHNskvC5Ika7nxCDaDkU8JFsChoLw7w/Bga1gQAPAt1aPuU26Hc7yI64MPkw3sQhYPdFRMG0ZBAIHYoaiJ1It5is6efNFuro5WLXgFzmraGmLhkHHJ8ybi5CyFkNkGFIjv3I5+u8QIlMVQq9/Ltu7K01UsTGYyTodwhDFCayD9shyzW4P3wapb+DXCg6iqgrd5ZBSZ9J1fW7mnUPQwuH7c/sGUQhEs4ewydK5EdWWeGcZ0yb1Y4B+d7VorOAh2E+d51h8u2UglQknjX7W0kFnqpCSV1JJdlkp0D7eSspGGscXMXzrQvXsUjOlLECYsY6r/6xSdUmKcThBaSVq67WkCnCXQiQelbMgGSnghH6uU3lI0zT8T1g2T1UIxFAf478siunCxmUueyzP/B9GCSrbLOjg+uPzzqzxwAMn8tUmnZkmdxi2qRHcBcFyGDiXwbbvqa7tX/HeWm5A6B4ozE3zz/wwmynSi3kloTGGih3CfcQVmv0k3D+B31JgFrjyW5jZzhOLtaWsU/dU/KWQz8rEvWGmak63YHj5aEcQ+O9JoMjAJmDxkgL12pf3wtsSGZz2P1AmDdklfK++Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 1:49=E2=80=AFAM Usama Arif <usama.arif@linux.dev> w=
rote:
> On 18/12/2026 07:56, Yosry Ahmed wrote:
> >>>>> zswap_pool_reached_full is transient, unlike the rest of the items =
we
> >>>>> check here. It could be a sign that zswap is heavily used, and even=
 if
> >>>>> it goes below the limit it may hit it again soon, but it's all very
> >>>>> hand wavy tbh.
> >>>>>
> >>>>
> >>>> It's transient, but while it's set zswap_store() rejects every folio
> >>>> until usage drops to the accept threshold, so those folios go to the
> >>>> device at swapout, and shrink_worker writes back stored entries at t=
he
> >>>> same time. The flag can stay set after usage drops, but only until t=
he
> >>>> next store rechecks it. In a VM with the pool always full, a cgroup
> >>>> writing 192M to swap needed 244 write requests with free-first and
> >>>> 19,623 without this check. With a small pool that fills and drains,
> >>>> the check removed a third to a half of the extra requests.
> >>>
> >>> But do we often hit the pool limit in practice? I wonder if we should
> >>> just only check the shrinker.
> >>>
> >>
> >> Not often: on a given day about 0.4% of our zswap hosts hit it. But
> >> the ones that do usually hit it thousands of times a day, across a mix
> >> of workloads, and about half of their device swap writes happen while
> >> the pool is full. They run with the shrinker off, so a shrinker-only
> >> check would put those writes in nonfull clusters, which is what
> >> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
> >> my last mail, so I'd rather keep it, but I can drop it if you feel
> >> strongly.
> >
> > Yeah let's keep it if we have data to back it up. I thought you just
> > included that check for completeness.
> >
> >>>>> I am generally not a big fan of this heuristic, but IIUC this is ju=
st
> >>>>> temporary until vswap lands, so it's probably fine, as long as we c=
ome
> >>>>> up with something reasonable and not too tailed for a specific
> >>>>> situation.
> >>>>
> >>>> Yes, it's meant to hold until vswap. Once that lands, we won't need
> >>>> this.
> >>>>
> >>>> Until then, hosts that only use zswap regress memory usage as soon a=
s
> >>>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
> >>>> increased memory usage of ~180M without this patch within 2 hours
> >>>> of running one of Meta's big workloads.
> >>>
> >>> I was gonna say let's revert 2ec6ad932675 instead, but apparently tha=
t
> >>> fixes a regression from 9a42aed48421, so we'd need to revert both. No=
t
> >>> sure how people would feel about that.
> >>
> >> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed4=
8421
> >> every device was free-first, which is what 2ec6ad932675 gives non-sync=
hronous
> >> devices now, and it would bring back the zram mTHP swapout fallbacks
> >> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
> >> Alexandre's regression for disk swap. zswap needs nonfull-first for
> >> the folios it keeps, on a device that stays free-first for the ones it
> >> writes.
> >
> > Yeah, it seems like we are stuck between a rock and a hard place, and
> > the heuristic is probably the easiest way out of it. So I am not
> > objecting to that.
> >
> > I am curious though, when did all of this start? The swap table
> > rework? Or were we always doing something similar and it's just that
> > new workloads started hitting that problem?
>
> The swap table rework. Before 6.18, swap_map and the swap cgroup array
> were allocated for the whole device at swapon, so slot placement
> didn't matter. Now the tables are per cluster and freed only when the
> cluster is empty, so spreading slots costs memory: a fully populated
> 256G swapfile needs 640M of tables, against 192M for the old arrays.
>
> 9a42aed48421 made allocation nonfull-first in the same release, so
> free-first and per-cluster tables didn't meet until 2ec6ad932675.

Hmm so if we shrink the metadata down to ~1 byte per slot then we are
also good? I have a series for that (discussed about that many
times... plus the recent objcg_map) but considering the load of
ongoing works in swap I deferred that swap table shrinking series on
propose to avoid more conflict, and pushed on other parts first.

But anyway, having a smarter swap_prefer_free_cluster looks good to me
at the moment, we can always simplify it later.

