Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE5F9606A688
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UleOnrmY
Received: by kanga.kvack.org (Postfix)
	id 952CA6B05B1; Tue,  8 Dec 2026 13:09:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DBCB6B05B2; Tue,  8 Dec 2026 13:09:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A38A6B05B8; Tue,  8 Dec 2026 13:09:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4EBE16B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:09:24 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 801F912018F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:09:21 +0000 (UTC)
X-FDA: 85521602922.10.4733BEA
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf03.hostedemail.com (Postfix) with ESMTP id 82BBC20019
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:09:19 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UleOnrmY;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796753359;
	b=lp6D+ern5o4MTJk1vof5uo4ZsgVA3jNm0k2IznLLO3AeyicH3spK2XQqTv+4+eofJJTWkn
	56YJkNwvE07MIIz4gSxtv6xahBTj+Cm0VStR3pznydU1YKzrI83kaDpR+2u7ipfAPNTF8w
	SQbqdZuFrQhye4gj/1Q5s1HZ+V435Pg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796753359;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TLlpTvYb/nVL26dVmw3HItRA296MejoykbKB20FH36M=;
	b=OoYlHG8EowG0lrDtEvXDSleOiSp++Ifm9h9zzrWJOMfaPc2z4iVYK+MO1vhZc9Nvr2CTzt
	xQOQ9mq0MA1BJMowA9YSU6eeWlAFgBLHolHLoaZigosHsSMIvbY+L8x7LM+eVNal/7mm5T
	G8z0VOSpiLnG5f7L0WD804IKGLw8viE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UleOnrmY;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so65310a91.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 10:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753358; x=1797358158; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TLlpTvYb/nVL26dVmw3HItRA296MejoykbKB20FH36M=;
        b=UleOnrmYgcbPAdSxXkMGOFteeUcl8nCgKU0nagr4O4dD8cbnRZRGLdjL4JbeBKtIEH
         gX7LNPleeMrVuCbLPFATyC62BjtP2yN5qKrPJU8KVvM2smCKiqbfrZTYcGcMw2ZXKL2I
         rB32WFl9mdDas2YorlF3TAHzenI0AImZXOjn6ndUQd7XWFIKLpcX9xOI9ZIGQUlDaNHp
         5R/ZmPOgQgTMBzH7eaa9j4pZJQfj3LVikQi3m3gjCMjT0tETrFYyvFdlNmbjxmcxatcQ
         huIqSqDp6uNmrxqdDWVuic6puhYb+NWI/Cy0LKyo1Xi7uf0V7S6MPmwNb0Q9+nQS5+SJ
         0HVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753358; x=1797358158;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLlpTvYb/nVL26dVmw3HItRA296MejoykbKB20FH36M=;
        b=ueEajVuc0fvVEvtL8wfHnCltxvU4M1sE+l6QxDLNbXIOqqBkRrvWaRPzsMQ8q2zWYn
         toD0W1Z+pIkGlrxwbPZM9xJtSkCAhnySzA/usv78iz8ON2+LQYChYa+Dm8RE4iIoKNTk
         r+kJzMPtQZ4jTVtcXjQQoUyO6l+7ZWdeRbk+4zw0Cz7Omdiphus2cRtW4MJwroA2hUL4
         o1PTG9QKB3kF0XtFM9w0Xho8pRmYvYIEhb7r6yqWHyaRBm8SaAttco1N6AlO2WzRL9SI
         LNYkRspnJQdSv/cD765e1KMn829xqNoaDbmerDHQNHUAMiKmKfySegIjexcM3LsR7UNa
         QIQQ==
X-Forwarded-Encrypted: i=1; AL+hErGXxX0sfaCjEuTWLutkTCSEQBeTCwKhl+fo2jeWPCEdHJYcngezixTSzT6QeD7miwdlCIyVySCyJA==@kvack.org
X-Gm-Message-State: AB4q+uHJCKleFoTL7f3TFbUcoPpYs7LlwvveOH8FFFVOcSkBJJHn0aE9
	pOX/SG71LHgEVj0AP9VF5HU6pcn9vF1TSqfdDq62e1EYwQFpsjaLdd9O
X-Gm-Gg: AZFdTZfkzJygzcavx67agolbxiUVq/dPjcWgTUL/jiGj+OtVeYXJb9gm0itVG7j8R88
	0TlDx6KmBtzNvTt0G+IfMs0jodxyzeDecQTH5vHqhYA+yZhmm0ex3wM3mUrvKsRvdZHbD0pj2PR
	4nV2euwRjKjZXenC/aPk1vSzemT2LC6x/T8RpBPyPtOh70M3FR27v9MRtckxcaONbme0M26FSJy
	rP3aynP2xPPJBY9q2pwAXhK/LWLTQijuRPs+X33nMlHKI0D2TcZ3A29OJ7B7qwRLoCTtnpgERHN
	eZG/kdlmN0VfI+kFhzAm+OziUU7uUNdWNWp9Cut5X7jEXBPgrn5/q8nj8ecU4YM3dbRFx/gSG4o
	zRzlhdnvNEsBwCTnIZVYmCRaIfJ4bft1GJCW/ngIEWweGn4iGv618h3XIiRUA3VIyy08gaGpcXI
	Pg6ypauG6inWEp6EQxNSvZ64DyZWftdZUDDrYGrMuq82+dn4dnQoAn2yVL9bDOju3qH9pkRUON4
	U7mDInltKVrip8xmelwBijzAWVRoSUKWwuxnJQKFa18ugUNxQQxvBUxyEpnLTK6KVtK+x3Zegtt
	/ym9zWWbhMLtuvqIo0dvd8ufu+Xt8d2x5x52FsyR6MGVKzNdtQ/t5nBoiaBiQPMXeHeLYw==
X-Received: by 2002:a17:90b:58c8:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b86f39c556mr248561a91.34.1796753358175;
        Tue, 08 Dec 2026 10:09:18 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b871789f04sm38786a91.3.2026.12.08.10.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:09:17 -0800 (PST)
Date: Wed, 9 Dec 2026 02:09:08 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Barry Song <baohua@kernel.org>, "Harry Yoo (Meta)" <harry@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Meta kernel team <kernel-team@meta.com>, 
	Linux-MM <linux-mm@kvack.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axezbfycwzxsFa87@KASONG-MC4>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
 <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 82BBC20019
X-Rspamd-Server: rspam03
X-Stat-Signature: cupa9y6enobwd9ccymrmmrrr3m774o8x
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796753359-731354
X-HE-Meta: U2FsdGVkX18Nf4LtLfvK5uCHbfwAlXQU1hI+IQ+XzXvk1F3UHiveO5gFY910Rot6zV+T0Ggrnt4/jtpYReaYV9Cztis284HXfjSxHs385/M1BeyS3QYNXPb/K9zFihXyiW13k54Iv6Z106v0kMVYr2R4kD0KFA+aekSCMo/AcJDm1yNPoTFxBsG5GyONutTMAz8gP8bt/hLgqgU8m2HEBzFg4DIEulVSflmdZJ9QTUVKdNpKKC4ktAaRad/x4Rfo58Jnz4LA6hR6c1CF8vqvyPND7RBzc2pLHSqMauIxiT/bvDOAn0CymHDOTW1md0OuV/QlrMOxAEhvdNp90uZ2RdJrfYBliB8zo+FpM8rCUqUtpqhRXcCWxyOU89tviqIRN5y4jAneQKp3EuKny4KevuKucTZ/ZKem6ACDAWG7pBsRq4G6ryaFAiGAJWi94zJiuBah1T58o+PFa4QPp5MMMnc/O7qY/cvd3YiKlphKsLFikChbuGeWrQyKkFzMXSGtfVjp3izt2kDzJextACsjdV0+mzLQQKQbQE11UwvT9JnsFIx+CWXUN/JI5RcLnl4yXetXhqMVLzCfHM0OPz/2g6y97Ai/LU2s09/CUmzgWMPVY84brY8nMT0z4eCYp6joK1JRsW+HAmOg0DvICLsdYMG+zkE3E8FPHPz/Pb71wjtNBH/MfsIKPPKyArAHN8nHYULe5Ow0Nh4GX4cpDmDiTBJs033HDvmWV6I6mp24OwjEeY1vqfg2EBuelg5oTSsh8acyJWuvfh2CS3LEVDp6ftDtIJFNJV8J+jvWByXmGf4gY0pEYYsyPs3C9O17qiNURmjrUwIKOq4lcINci7tqHf2U3IybUniPLa/HBpB4GAUFDNSdAtFl0MHvwY7QQGYoLWSQ4kJHPo3iwDZGF22n6eS3UfFL8B8OJdW6p2Gcjbk9BKgx0w8Zm98m4xafesXvWSqmwgOj8DDuNXJSnzb
 tPxn7aEA
 TkDoxRWUP+ucr/AoUTBaeizGaKXdeKww1F+1KdV7Cn7MgWP1Pxfh1px2oyKujK5QM8z+UV8apoFV3/JWkrJTprdI41mknGDY5iH0DFFZj5t2Dv+BGpXb8moC7meIvzp0JsT5KapgEZGAkk7uZ0VAyKF7GFyjJ8Mv2MVLrM7r3Zx9veyUYU/3XlVF641eHGQMQ4g8sHdnrXpnG+CjBvOdF6FQ9wFycSi6Zmp0JGyVgTjDUsXIQMxLh6w4y6QX01CSCnIlq+gPdb6req3rR3fNfr7MPniCjzaRn4NWkQQbeknfONnyFuKVZPbO691u97e6dPDjWytOZg1CmZQRCnKe77BSYF1cmE1/iZQ5Uk+E16UqsxleplmJJ+IF1Ai9eClGUFJi8aDpU02nompE59ms/9NT4uIip2IJkvO/EK2iQTavX3QuU8iQY6Dii/EQTHUtXLQwuE1l04MclYE6LkQLfpBKFR9Y8jHrnm/M3auIfZV03D2g55NAlFHrTbpFhJHHDRkPh90LjfeWh0AaNnDQ3ZYY7haw90IEzNHE/Zfwp0/BGlVyoyk/QssNazcZVdFmZSmaFkfI625KTaCTDvCY1VZqATa2zbdgSRv/Zff/WhpqmtvLl+TyNMojCxld1QPZYTNllIW5/4j5viHZRPTSlEJ6c6Il8rJWi2lWkDB/vk0VEhRUmzIKIiSxGTlMnD2r4jhbMuezWZ6YOxzcnsq4iLn5s1ltMuBVFZIEn7pZOH0n70PoKFKepHxFL5A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:07:21PM +0800, Andrew Morton wrote:
> On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:
> 
> > > ---
> > >
> > >
> > 
> > Hi Harry,
> > Out of curiosity, in what scenarios do we actually need to switch between
> > MGLRU and CLRU dynamically at runtime?
> > This has turned into quite a monster, with tons of corner cases.
> 
> Very good question.  Claude:
> 
> : You asked this in March [1] and so did Michal [2], in the thread for
> : a6a8c087dce0 ("mm/mglru: fix cgroup OOM during MGLRU state switching").
> : What I can find:
> : 
> : - Server fleets which can't reboot to change it.  Yafang said they are
> :   enabling MGLRU on Kubernetes production servers that way, and want to
> :   turn it off again where a workload gets worse [3][4].  Kairui said
> :   they keep a fix for the switch downstream, as a fallback in case
> :   MGLRU doesn't work well.

Honest, at least for Kubernetes, using MGLRU is just a terrible idea
until the FG series lands. We have disabled all MGLRU deployment for
public k8s services last year due to the workingset issue:

See some report from other third parts:
https://github.com/GoogleCloudPlatform/cluster-toolkit/pull/4255
https://github.com/kubernetes/kubernetes/issues/127844

Which I also described how FG fixes these issue in the cover letter.

Switching the LRU at runtime is usually a even worse idea... Basically
it shuffles the metrics and leave almost *every* folio and shadow in
a wrong hotness status or with malformed info.

So I hope we can patch it to a actually usable status and make it
usable by default before others :/

> : 
> : - Android.  init.rc writes /sys/kernel/mm/lru_gen/enabled whenever the
> :   persist.device_config.mglru_native.lru_gen_config property changes
> :   [5].  That is an experiment flag, so it happens on a running device.

And android don't switch it at runtime, right? I think Barry know more
about this.

> : - Distros which build MGLRU but leave it off.  openSUSE has
> :   CONFIG_LRU_GEN=y and CONFIG_LRU_GEN_ENABLED unset, so its users opt
> :   in through sysfs.  There is no boot parameter, so even "turn it on at
> :   boot" is a write to that file after the LRUs have pages on them.

Distros may tolerate it a bit more for desktop, but AFAIK users either
have it on or off, on boot.

> But this patch isn't only about the switch - it's also about a zone
> losing all its memory before the child is reparented.
> 
> That being said, the patch is quite a pain for my merging and
> scheduling plans and it seems to be churning around a bit so I'd like
> to pull it out of 7.4-rcX hotfixes and into the upcoming 7.5-rc1 merge
> window.

I'll send a FG v9 very shortly, based on Harry's v3 I think, (I've just
done the re-testing after rebase to v2 and just saw v3..). The
conflict is purely because of code shuffle. So Harry's fix comes
first I think? The conflict is still trivial.

