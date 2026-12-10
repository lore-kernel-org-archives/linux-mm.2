Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 184ED606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFLbgSgE
Received: by kanga.kvack.org (Postfix)
	id 03BA56B0843; Thu, 10 Dec 2026 08:42:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 012FA6B0845; Thu, 10 Dec 2026 08:42:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E443C6B0846; Thu, 10 Dec 2026 08:42:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B6E926B0843
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:42:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3E908C0753
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:42:25 +0000 (UTC)
X-FDA: 85528187850.14.587CEC4
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5B58E14000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:42:23 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wFLbgSgE;
	spf=pass (imf09.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796910143;
	b=Id/xFF6uQe+FIiXs2S5JRh29N0/Rgf2kbR3ln1PakWNUc2ZjnzKng0KXiNpfI0Jlu93ZJC
	P1cdQw0vN+42sSs8u2BanYuQiF0vxyYl73dz/OPebpE92tysk9INVf0wA15DOxwcVwrxo8
	VnzPUh8jjVQz+2ebLPjcZQQ6lZRLxmA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796910143;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HBZWRWjZU9K0O2JK0IkWmsVnVbDYD+VuWLJcvbTJ5bg=;
	b=lX4BledfbJGiJWlQ/NITvwo/hqpi7XbTCy4EuxlzAl4MTiMx1jhLvvq+fDYhRxZb9wRxO4
	3qFN3WHXa8ZRSGzb6nzdsaWNAHhTh3zkFX6aXgkvAKPioS3zifpmZAGwoeftFXXu+VZZFe
	M+vFL7HkO+kpGjLNcBWgnaShDTkKyAU=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wFLbgSgE;
	spf=pass (imf09.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cded3aee68bso557438a12.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910142; x=1797514942; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HBZWRWjZU9K0O2JK0IkWmsVnVbDYD+VuWLJcvbTJ5bg=;
        b=wFLbgSgEVLw/AwP4auWsVTXpvy6Gec6JqAUif8fRt13QS0ki8m/WOcA1gTcw3cpYWs
         zyVh8dy2S5i9hHQn8CMvq0Xcllode6v9Y5ciUcw+6oIevFFWwO6wQ9+3xZU6PYqQc1kS
         guHPo2DAkPAZb5KqJf68R4FVfXL3oEECvnuvGpc2KUAfLezU8geWN7KpJjJFkop4V+N9
         thEywsBCMlr+GuYvU4v5/2+/LTIc8omyofmZumImbCtwQ+34JSVeThGebSkadNCsHvb0
         tontFROaQVngpk4ED5UI+WjyolmLWjEWkdfJrWa/vuOwXHMvrPM3KDmYFizfsygS0/Iu
         rfCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910142; x=1797514942;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBZWRWjZU9K0O2JK0IkWmsVnVbDYD+VuWLJcvbTJ5bg=;
        b=ULQaCnvGML/frqFpJm7Jfwsgvp/lMXb7bEMz+hYLmXZlfZLJgpz6W1BSI6KMa543rh
         rLy2OTDu0IMSu6OHV8bwl4yUfi6EdwhJCprKM+ipvyFc/5TfmvCb6pYKMahR8sJBzNjr
         2LW24X3eDMFvvA9NmaqjLgXTw3WSTWDoWEjKKiOHyIN/BcQ1+RXxsFiIw+SxQl9Wetep
         FlJ+jeYtLP8YcLLDsDWfGbQtXRiSvLwhkEiT+bXNTj0XoK4neId6DNCYd7No+PQgEvko
         Qt46WHAJQRkyoKxhXtdFxxTk8plptkqgN+Up/qbPR6HgXFSGglRiqfrrGXls4uDhoamT
         HoHQ==
X-Forwarded-Encrypted: i=1; AL+hErG8qdrswRF39+TRerarArNM2r4adFc9vmF0JoL+dTasvYzIm57duGkJqiEuJ113lXeuZvwO5y6akQ==@kvack.org
X-Gm-Message-State: AB4q+uFsHRuJKv8PddKrCKZjY974ycgj9Qh5w3Hl/KHZIagufpcutO7O
	BkXaCvC80MaWc01S/X8byVEL1u1OZQ0Zuz5+iAbvBNSXBY8cEE3ipTsf
X-Gm-Gg: AZFdTZcPzykdBcnM7rG6ecavFIb7uK7YZqJ4dUAPcHJhtJS4TPaMIkWYLpdF9VkR+Nh
	ZcO4G6Jk7bwJ+GnvnggljPH97PB/tl44BiyWduXlY9yezYodusdul/4GGQ+E2CS/OeBXvYKrk99
	94fMlGoGgwVB1PNotmLFfojEhAg+P8XfYWIoD86Bsc4WKq6SGeVeIMKYC6Ah1YmITOBKFZPcghb
	4A5tSjpR2ZZ5Duo/zARyBILIea86LxPOIoJOWKu3/dn0Hn8qiu0YLjrepcwHk1GWnXySUfnArMV
	eGHkRoTpOyJWQaLXpIL66L+H/ASb8IgT+srqoycrMK6fedy4QZhZSwq3MYKA9u9JtJMaoEHU3jy
	yWzxcmLuE1AI/EjEa6PochggGpoaexg52WETiJJlFtox6ZfnfHqpKaVMFhx0AlTyCl5l+tyIEL+
	hQI/ZnbbLaFyNDjAZFRgz7pOkBG6icxtjEPlckP+AU03pq/QpjMvNLRKenClVBFl4qADUVYC+vN
	wWf0JGzUK4REVcB3YIN593EwVgt0oQ7otA413Qc0imF67fmQfJ+g/C6qzUPWzB4SiB6NB3TRAVh
	T+SRTz1dmaCDWVBbJ9pNUzvS1fLtHDSo0XYtIdXDk4rG4XOHGd4h553/LS+IfMBc2ppaRdTeZec
	uODuVYVkyyhBot4GJWO5BUM659coryuEIDKMEAymHxA==
X-Received: by 2002:a17:902:e944:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f45734f355mr21798305ad.23.1796910142030;
        Thu, 10 Dec 2026 05:42:22 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331b65sm41304745ad.8.2026.12.10.05.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:42:21 -0800 (PST)
Date: Thu, 10 Dec 2026 21:42:12 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Mike Rapoport <rppt@kernel.org>, sched-ext@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <20261210212707.G974e@cchengyang.duckdns.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axl4ShrTL0u6GhJg@gpd4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axl4ShrTL0u6GhJg@gpd4>
X-Stat-Signature: y6yq8y758swe4xzz664wpmwqzfeorenw
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5B58E14000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796910143-790016
X-HE-Meta: U2FsdGVkX18qHzkqaVfqbffik+4zaPVElL9+bdHcOeIdY9YielfRhkTcP6inx1Mu6IpvFojspPZ2wWeV+8Bgc8qHllOueqGQCkuvvBieB6L2Uz1g9jclH6S7RJ4K/NC0BRHsXFn9iL4IGtZs5HUGjScHxdWH2hnYk4vZg8ajYD5DlkmLT9mKKf5Bs5EoTcEwGT41cju0GFI543lhRCqECO837frg5V+WvCOkvIoXEtKz+iKoFMgQ5KfMYECBTAJ2aq3yBiNfY/NpD01jGrvQVC7jsDnAgb+7ghXOTz+kePnsqJxUbue0+6MkIByHocqbHZmXbWnj/gdpXf44m6UEvmJFktd7zPDrIGApeveSvnIYIrgOfdWaudWssCvnx/DVASqHhWnZHUVqZGUkHafcaoMdUApEFcyMzVsikwdyo2qf8TudwV++wynvr20E8+d730FpSVY8XlUssTjAH5SwQYj/TmEaJgRCKNUc/6sjnHA+GcHELl4qzfcKYR19hNvea3MrThMR4prZtP2ImpyRPk9euNZdma6+3hU0rvHCGnhk5OCBk1ESY//vPmqqNT7yf4kX6nY0QFtM9ZB3cSM/5d1TSM/qnFZQlmKJYoiiG5ZUmKX6QtklKQk7KPAo9ajEyCCCPXsHDXsvqmptK51CKdTUbat49U3Hec7oxrEZbEZnEJ5dXz3s7yCiUK6cmBY/q9mhh05PiCHKdGh6OyNkmHf1S+6zrSlUkBfRH+70jZyCPIkza8hUGZRwcsumOVBUh4M9nxzj2MC9vUSvxMNzAtWe6NXXaX2BVwm9SoTVv2lQC9g2aPbMv8rLwk+I3SsG06agyKgv/918N5WoXz+X/SXG34gsVjEauLLlaJsNT22hBe9/mIEZWrUAg1eBL+2iyduhdb++bFKG404aTFOLXSaTp0DAEbx+o9eT5PbVZNt5rcn0c8FZO4C86NA61Uu/Wsik0RLvIp2Q+wzEYz8
 nKIhWEMI
 Cb9kCMtxLKZZ1xfwFv0lWucMyXGXJ4PnVMzNOEttxnyjhcA6SSJXQRKyq0lX3kdeZQfQx/xM1rVsr3cmLQMHAmhW6vatIZpdaqxULCSCHH3SdXKMherq2x382umRszR4iumKbtNhfJufj+ZFNEzxQXc0NIQlvqfEpVbgaiBXrowIiA9TotKsMZmDhXZMHFDyBoA19M+omau0ee09tw2aHj8vPw4ygm8qQ0rCYi4Dlp9Z0x3mz5qdcb83ahQEGrIoeqHS7VU1X6RJM45H0ZQqIxWss2NOVmP5QiGe+jkahzzGUXsXCpPeOaQeKtXOU/5xBf6Q5xH5/I3NEpXaFczvu2u1Njw6z2WwGawotZiqO6ZUO5CaRR86SAoaYDidwBI/PaYNY3wZ45sqFlAmg0rdG8Q6m+nTIlwiPA8C3jFPjnVpKc+EuIlWgIrTbrZ6+frwBNj+NWxZOfz/1T1B/TndqbNviOgm0l0PhwtiUP8XMJ7axDYF/I/CKKZqqM5qgJR3ksAUMwp99PEzZ16EHdb2nOx4BV8V0DeSrtjlBhKyeHrRTnddKIZJg+khQ9dlNuRS1OdnJpQXUJUMPYcU1Uv8SWyshumA/wgvWqgAxvN/7Ls7wl/iD9Fnujmid9T5zz8J6NXbwb2AEZRaNpgRWN9cLwYiuYMErwFHtHKypODvE3ptBjskkc4fo9sfx7zIUqliH5df9fyM9gMS/OXSkGG3YE9M4yLnktBbVHAo2PX94PurrQKs+Xz/bZPmGD7Iaf094yYN0bwlbCdXfJsfHv95zg8WWi94Kef1QsuwcE121Y8Oh6zzKPfKudhK9/ltsmiTpfRGC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrea,

On Wed, Dec 09, 2026 at 04:48:26PM +0100, Andrea Righi wrote:
[...]
> > > > Hi Andrea and Mike, any thoughs on this patch?

Oops, I meant "Andrew" here. Sorry for the confusion, and thanks for
the review!

> > > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > > 
> > > fake-numa is a debug feature. Could be that the real problem is actually
> > > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> > >
> > 
> > I found this patch [0], which explains it right at the beginning:
> > 
> >   "Obvious question is why? Short answer - it can bring a significant
> >   performance uplift on Raspberry Pi 5."
> > 
> > So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> > which the firmware passes as well.
> > 
> > [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/
> 
> Honestly, I'd drop this patch. The fake-node CPU masks expose the CPUs
> local to each node's backing memory. With 1/2, node 1's CPU mask would
> be empty on the Pi, so numactl --cpunodebind=1 would fail with EINVAL.
> 

Yes, I also noted this in the v3 changelog [1]: binding tasks with
"numactl --cpunodebind=N" no longer works.

I see your point, but I still don't understand why the emulated nodes
should list those CPUs at all. For example, on the RPi 5 all eight
nodes list CPUs 0-3, but cpu_to_node() returns 0 for every CPU. Doesn't
that look strange?

This was added on purpose in commit c1c3443c9c5e ("x86, numa: Fake
node-to-cpumask for NUMA emulation"), but the changelog only says it
is necessary, not why.

Or, Peter suggested removing fake NUMA on x86 [2], since QEMU can fake
NUMA topologies in a more consistent way. Could we do the same on other
architectures too? The RPi 5 does seem to need it, though. I'm fine with
dropping this patch, I'm just confused.

[1] https://lore.kernel.org/all/20261209153749.15475-1-yphbchou0911@gmail.com/
[2] https://lore.kernel.org/all/20261209154039.GV2883950@noisy.programming.kicks-ass.net/

> Let's also keep in mind that per-node idle masks are opt-in. If the
> extra scan matters for a scheduler on the Pi, I'd handle it in its BPF
> policy or userspace loader. Leaving SCX_OPS_BUILTIN_IDLE_PER_NODE unset
> uses the global idle mask, which already gave 135 ns per selection on
> the unpatched Pi.
> 
> Thanks,
> -Andrea
> 

Got it, that makes sense. Thanks!

-- 
Cheers,
Cheng-Yang

