Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88362606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 21:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4HiLM/+
Received: by kanga.kvack.org (Postfix)
	id EBB1A6B05C5; Sun,  6 Dec 2026 16:08:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E92AD6B05C7; Sun,  6 Dec 2026 16:08:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D81C66B05C9; Sun,  6 Dec 2026 16:08:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A5CEF6B05C5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:08:56 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1A463A0830
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:08:56 +0000 (UTC)
X-FDA: 85514797872.04.3706B14
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf25.hostedemail.com (Postfix) with ESMTP id 372F9A000B
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:08:54 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="F4HiLM/+";
	spf=pass (imf25.hostedemail.com: domain of thomas.andersson@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=thomas.andersson@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796591334;
	b=0tLf6eIzqtUd8np6ZWgP1kCcT/FGtaLvVYpZbwdYylAy3EdknD3dAp+vwNpeDvXMMokj1w
	BKD8OaHKGa6z07kM42obBC+Zl4rqM0ILG2yYS6BRxfGBCks6dDk22z4SgDiPQ8TNd2REHg
	AQz+s6zEafp/YQtB+bKIt70ODYznCuY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796591334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SW1pp9KGJqppumQ9qeVLNfyFNbcSrycV0nrvqLRhDDI=;
	b=uAI8tVkGKa1/pdyx0zAnOSxobnYdVcXe34K8wZhRDyAzszyMKVOZazllzdiCSPSmXFi2OL
	ydcnTluqOH0nUANaPSUtdYDFyTqagWZCY5m/9Tq/NB9n5Ii47UURedXkWBYEEeUyPnk3PX
	ST6lAslAqRJDnbdGnG/SQ1GapwN1OEM=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="F4HiLM/+";
	spf=pass (imf25.hostedemail.com: domain of thomas.andersson@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=thomas.andersson@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a358881793so1490355f8f.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 13:08:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796591333; cv=none;
        d=google.com; s=arc-20260327;
        b=hfmK4+JHJMDcaTfDSJw0+RWpD0xXih/3embN0OrMeq5DfSXWTn6ezBbdd0YD6jiMHy
         tH88a1d5Y3u8hnxg0vJtNRnKHj46fJ/6u8HbBq01foQyvVh9xdTdl/1tfweR+sjTEZd2
         rryytbasp3Kl9laURQLP2W2XZ6kxkxCAuPhr36FON+C+xVzAwh/Qaj0HjCq1mkaOweYk
         xZLWZJRoN8Fb5oqBJrz+YA1//oe8TX70nxzF4bwWrrgW2OmfJZxUwoPvq5SqMDWrTf/C
         67DlJdR3bO17wzoZlKhfjdBxRaBMvcereqeS647UqathM8d43T/HwupqRVFOmCmKvrXc
         EptA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SW1pp9KGJqppumQ9qeVLNfyFNbcSrycV0nrvqLRhDDI=;
        fh=3OYjAq0QjslLtYeeezzHmfIJn/q4V4B7j/NOMgGTS6I=;
        b=h64zhRDcXUa9U5Du0pDJKQN0Uednlfs9vY4IdTYVMpsX50VhJ5rDrPThYPqADxYQHw
         Wwm3KhqcbGolINusoNPQgA9UQ+GSUlTMNNT4e39TuRZ3ppaKcDMdCJDC7116S6xKmdz7
         rjNgpTzqWOeoicE/jV4rhP7LpAaZg9jJ0ByS6LmqIbqDIhB+xK0js0rNyMh0rh/Gvloo
         7XgCOAeprdCN7J6S+210Ua09erqW6cf+YCafVby54Dv8/YbCMbG4tvVuRvbzD2CEJ6na
         UQ6hdwklp0JbQ5FEZANhsubIq0LDvYei/qAH0uG1jWWHcC2kJZAEtTEvbm5or0DyABbO
         WF8w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796591333; x=1797196133; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SW1pp9KGJqppumQ9qeVLNfyFNbcSrycV0nrvqLRhDDI=;
        b=F4HiLM/+AAOihi8QhNNlsV4iYstwnyVKlCgTe9dwVFvN0rJmo3Q4ftnkCIHZwYLGGN
         GQ3YT4tn/XbNG+CIAIYaxbYyY2yn2DZp/QuS2nYmVEb9ZxCAfS1dwJMi/KjCtksKbB9j
         aPPDu4i6IDGwEjX1f/pHkORR6KDoocAm40Y+5xO0n5fmTvxL1pk1FZeprGqsEhz+NyWm
         7iz5iTG8j/WbP2/BGO/onz4eiwkPzcVYAfe0fyZyZyNs+eQvAl1GZmSpeRY+vBYPXzdK
         7nzOYQhx7Q58Sff2/guInoZnWOs1240SVwL7e4R03RsF8uTHNADLngaNz9NA/cT1TP2C
         vJ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796591333; x=1797196133;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SW1pp9KGJqppumQ9qeVLNfyFNbcSrycV0nrvqLRhDDI=;
        b=077/oAK23Aq1GBC4gTY7Bdags1G9+49pcisrkIA9OrjKauvLWwRMmkNE3SAlOWXo/+
         MTg+CaxZw0qwoKHzPC2LmYxbkM34q4VjfjI5VuxwkBtY4aA5RIe4zksQGQjeaFPCDoVd
         3jKEPtxlTh6xl/sF8XOWOM90H/TOX2AbEh+FKp5Ad1FEL76OlAV1HbkeP5AM1q4xdLqn
         G+6zvJ0+pLXIaL6wnAPMwgQ5ARCwF1ICAdjalzPJBiguwVfBU7UGDN3Ed3Ze4joZYnuT
         tNrAGHFP+mvXSHIuIrIUM2Zv6IHGeRNqsfNTYf2mWDgxCIJKcj2Dbe5IjZ4RyM4mxE9C
         FKUQ==
X-Gm-Message-State: AB4q+uHCh3jSFTWH8+uaWapdCSvaDEhM3XDoPLfeK7aEBtFsQktrNssH
	L/ZJVP5tS6O2+2qKepADAYuk/81tY7bcZah53cx/DT4GqEn8ysprTnX5heuZ4kenSNYsln5lMo3
	wlCYM88BgBmQCDg7SmIJl81BGGhd9swo=
X-Gm-Gg: AZFdTZdAzC+gC+kye+l9y2MxRIO1HBNiiy5c+VrJzSXaplABAEd7DoMF1U5oCw97WeY
	E8YjFz5+19h13zyF+Sw8ABoEM6pdNWEp6b5T/gZs5THJV9rT9z7/+JHBen03ZpJt2J/Q8gwZq8I
	kDrlH+rA6f/bFD+LBSr65aAPZeSEfX84uWZAUZUNHTsH7AcUa7Dq//SRKv2BMTw3J2E9BTod/wB
	PEcVxifJOnTRmShzOnkGGwBJ1rz/GUP4CgdG7w00HcBodbPtjp+aZkWaX4wuJMKgWisjoW4LciL
	wmohG4A6d1G/WzwfUXcIM+fXs2/ufGhidpioBHnn/9QCTvl8xk9lM21+HzY1EY62RfMhl+oQKtO
	xw4XqGRDNs5LjceOox4oD8ZP0jQ3yEach9pFfjgebB9P0pil2C5yamyJzA/u/pp022LI3ptv3VI
	LuTgjn8D4P8NsFRXv65jfY1jANwezofDML+cpbctQ6kZvhWkzTTFqZm2OV/TBAT1u63igdo9FhU
	sCH8vVXUF5C3kEoGBL5e5ON4K0o004u/unS40LkFH9pOVUgWF8w0L5SoqBptYH99iXdPEb2WOhW
	qPDp5lmxGCC7DTBjxqXfjMyeqiIIFInvWk4qO0oqen+oaO4YxpawHQ==
X-Received: by 2002:a05:6000:2907:b0:4aa:8da8:4bbc with SMTP id
 ffacd0b85a97d-4d1eae45516mr17440610f8f.36.1796591332326; Sun, 06 Dec 2026
 13:08:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAD56fSa87xY6E7edYkSMjLh8Z_5Y-PYpjapjNTGyp8cfTecPNg@mail.gmail.com>
 <CAGsJ_4zQ81jsZwAjZWNrv1rCwusK5f+qrUZ1PM8Po_9HDHO9EQ@mail.gmail.com>
In-Reply-To: <CAGsJ_4zQ81jsZwAjZWNrv1rCwusK5f+qrUZ1PM8Po_9HDHO9EQ@mail.gmail.com>
From: Thomas Andersson <thomas.andersson@gmail.com>
Date: Sun, 6 Dec 2026 22:08:36 +0100
X-Gm-Features: Aa3M54pL56J24oycweTAREWSb3Yp6vs2NPsYe_NndgCgBRzKZwvaRDkrPqYuo5A
Message-ID: <CAD56fSYSj6L-hWuDFBP4S7qzUu0W7TBJbZaLYiCpvWRnX+km4g@mail.gmail.com>
Subject: Re: [REPORT] 7.3: kswapd marks the node hopeless within ~1 s under
 MGLRU with ~45 GB of inactive file cache; classic LRU does not
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 372F9A000B
X-Stat-Signature: tpxrs67c3tdikf7zjgoayo9b4fscjktb
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796591334-381286
X-HE-Meta: U2FsdGVkX1/jJx44f3cuJYh0VIEzZVjB3lo6spY3CYkHytpwN0UFx69vY0qHVvUdneAeRt5CY4n7Adordjg2OF7v0o4O3z4xn9aWK7lys61cdMX7ZBKUxEpDLhiYtKK2v7Nmyqlxpni8OqLCJauH9qGPlpTZKqBm+s845yW0e91QTbVB2xzrf+zim5t2kyyqsnMXQAw5fuv338MB90rDVxtkFG33QJJ5Q9Eatayd3t+Y+AYXUKs7xnqKXAMjhMrYAsqMs+csv3yqbe/7WVoZTFAjNPh31hiu9z4KKXErt1LqfCzInNU7LjAwwdJ3vxKVt397OFLlTMsnTzVRqnfSBnDAOD0VoGGmyPLmtHktHtdht09TeqHyrz6IIAWv8gEbXlw6NqbWTm4W+/FI+3pEC1exynyejB9MsajzQSxIXaUevgERurcRoBlgBMkqQ9DR0K8funxGFHMWyBdDU7tzgxd62SNH2FsRkvb2/5SFXi5PYMkAezoxITxtUR5QwcJ6BEzvT4VrsS64ncH0uB0Ft9ZpZr/hsrzQNq700YrYi0QzGWMyk+m9tlXkm0j2GCCiAed0SntLkjHeT7SIu4kVY6mBgdAwoDfUoR5FNayLE8rKJ5dCmsRYWz9lJ4CJlFTimdeAwMh6VmT8ixrpZ+n27gGLD3xvwasDTMadbmFtJWKllXLe1qWXeDk62sNwj+dQdqY3IqA68KDyJfZo3FKkUdmwFfAipUZd2v5lsJyOqsKzHNDF1TMfnNIHa84XJw6eaDTBqlMP6Wld0lvAJpaiglv2RQkQglLLal+XRG1JGcOCV7dnsyryXzPYHmHv7LakQ6a9OkcGNfkeoBUhtJhX9gtOJ9jbWE+Stdd4mLNJZb9sjTJUcIGLcbVtPwJ0bnBdeDLfsDYTxRhWBKSqUWyNzwXKr99sBU5Dl1ArWQe6miYJFWcIxCjucPKjxE7PxdaJ5qwKwQueRE/gmTbOGdz
 rVSzfP2B
 mbCdR22qJJBg19RL+FU85aepDNmjuZgPfuCGdeYQNptIlFf8WxVvNLvj5DM4HRb1ZvsjT+K7Z5i0M9TKjl61X25g040rxteDLzqXrzj8cUeyeCdQ21UTzv5I8OLo2CARbQ2chR182dGKc9vknhDIk/0gFMUsPDzMR1nECOmnKJAZ+3iZ7U3h+bg5uP/u9RMCLloUD8WrRve0KfNeIqoKEtKKz0bqOoyCXSIaB3M9aEnQeMQSWt7g1OrEKJTpUIT7VPcYalkICrG+H7+yFoC6wVEWXUf5CwEnby2qNV5i1Us66Te1G6HtWO4g2ywul4MMLRmGdpq64cKyjtSwHs1y+DvvQ2ZjBI0wAO+MbNm9IgZXydkPJFbYZp3N08zDZKvg7CKqPFshrCE6Eb34LCGu4jLVNkCyIsODTvrEqiLBF6WYIQuIJ1CChS801O1sbEzdb3Zejw9V6CPbWl4ZyoeG9A0p1RsnpnXOXd2mWzejUn+gDPl7Roip9p7u2YwUo514XWq+rC9EHDptQIbJOQ4k1ppqJhvo1VO/2/GEHvdDHuyTQU30n7KmLidHQukWBLyCbn+3ORZ7DnC/5cE7ZCrkOL70MDbuNiDcLhn6jOK4u6NJOrE62hiCOhal9pZNiPsB/P49CbK8LGKDwNosI+jye7OFTDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

Thanks for looking at this so quickly.

Two corrections to my report first:

- 15da1e4978dd is in 7.3.y as 269a9370df2c (since 7.3.4), so our
  7.3.6 already had it when kswapd failed. That rules it out, as you
  said.
- I implied the problem started with 7.3. MGLRU folio reparenting
  (f304652609ea) has been there since 7.1. We ran 7.2.15 for a month
  on the same workload and did not notice stalls, but we never traced
  kswapd on it. The same distribution update that brought 7.3.6 also
  moved vfs_cache_pressure from 50 to 100. So 7.2 against 7.3 is not
  a clean comparison.

We do not carry zhaoyang's patch. 9436a736a148 is not in any 7.3.y
release yet.

On reparenting: memcgs go offline here all the time. In the current
boot (about 10 hours) systemd removed about 1,100 Docker container
scopes, about 1,600 short system services and about 1,100 user units.
That is roughly 380 memcgs an hour. Many are nested two deep. Each CLI
agent's processes run in a scope inside a per-session slice, and that
slice is removed when the session ends: a child goes offline, and soon
after its parent does too. Batch jobs run as transient units under one
long-lived slice. As far as I can tell, that is the
second-offline case 9436a736a148 describes. We have
CONFIG_LIST_HARDENED and CONFIG_BUG_ON_DATA_CORRUPTION enabled and have
seen no list corruption reports. That would not catch the generation
mismatch alone, though.

For the rerun I plan to use kprobes on the stock kernel, so no rebuild
is needed. This bpftrace script loads on our 7.3.6 (dry run):

  kprobe:try_to_shrink_lruvec /comm == "kswapd0"/ {
    $lv = (struct lruvec *)arg0;
    $pn = (struct mem_cgroup_per_node *)((uint64)$lv -
          offsetof(struct mem_cgroup_per_node, lruvec));
    $sc = (struct scan_control *)arg1;
    @lv[tid] = $lv; @sc[tid] = $sc; @id[tid] = $pn->memcg->css.id;
    @r0[tid] = $sc->nr_reclaimed; @s0[tid] = $sc->nr_scanned;
  }
  kretprobe:try_to_shrink_lruvec /@lv[tid]/ {
    $lv = (struct lruvec *)@lv[tid];
    $sc = (struct scan_control *)@sc[tid];
    printf("%llu SHRINK memcg=%d max_seq=%lu min_anon=%lu "
           "min_file=%lu scanned=%lu reclaimed=%lu ret=%d\n",
      nsecs, @id[tid], $lv->lrugen.max_seq, $lv->lrugen.min_seq[0],
      $lv->lrugen.min_seq[1], $sc->nr_scanned - @s0[tid],
      $sc->nr_reclaimed - @r0[tid], retval);
    delete(@lv[tid]); delete(@sc[tid]); delete(@id[tid]);
    delete(@r0[tid]); delete(@s0[tid]);
  }
  kprobe:lru_gen_reparent_memcg {
    printf("%llu REPARENT child=%d parent=%d\n", nsecs,
      ((struct mem_cgroup *)arg0)->css.id,
      ((struct mem_cgroup *)arg1)->css.id);
  }
  tracepoint:vmscan:mm_vmscan_kswapd_reclaim_fail {
    printf("%llu FAIL failures=%d\n", nsecs, args.failures);
  }
  tracepoint:vmscan:mm_vmscan_kswapd_clear_hopeless {
    printf("%llu CLEAR reason=%d\n", nsecs, args.reason);
  }

When kswapd_failures reaches MAX_RECLAIM_RETRIES, I would also save
/sys/kernel/debug/lru_gen and the memcg id-to-path map. That should
show which memcgs kswapd visits in each round and the scanned and
reclaimed pages per memcg. It should also show whether min_seq stops
moving in one memcg, and whether that memcg recently received
reparented folios. If the data point at reparenting, the next step
would be 7.3.y with 9436a736a148 applied, and Ridong's tracing series
if it applies cleanly.

Two questions before we turn MGLRU back on. It brings the desktop
stalls back, so we would like to do it once:

1. Is there anything else you want captured in the same run? For
   example, isolate_folios() and evict_folios() return values, or a
   specific debugfs file.
2. Or would you rather we start with 9436a736a148 applied?

Thanks,
Thomas

