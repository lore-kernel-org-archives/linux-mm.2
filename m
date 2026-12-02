Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3B45606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SlAHIzcC
Received: by kanga.kvack.org (Postfix)
	id DA3BD6B05D3; Wed,  2 Dec 2026 10:34:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7B176B05F2; Wed,  2 Dec 2026 10:34:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6A5A6B05F3; Wed,  2 Dec 2026 10:34:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A2AE76B05D3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:34:17 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 27448C03BD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:34:17 +0000 (UTC)
X-FDA: 85499439354.07.E0D66BF
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	by imf04.hostedemail.com (Postfix) with ESMTP id 5551A40004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:34:15 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SlAHIzcC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of wjl.linux@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=wjl.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225655;
	b=paR6IV987+iOL4sqRdWv6eu8rA6xCkA72SgYV0gq1QAuFI8owGCKXkoFZnoirDNPK0yQoZ
	1GTcnDpyYECrVB1qbgfIyYj3e9SNMaI7g7uHBE7fB0ijyi8LVnL1Y6FQ/Bf8LWT2S8aq71
	oV5PbI3yy59QQPDq3YQpSm8E+TPyLpk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225655;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4ITmIEPHs7IF14usQyMj9G50C201bSkcKPKMx38e+VI=;
	b=sujTuEo0KGV2WUyoo3CMqJenGQk2/yUF28F/Z2cZHU6ZPbRWmj5wo+VCh4D70XjZ2bD1V2
	6ZUA5+KA3Vkq52YAncXF/dfrcWYbnJOIz0D+Uo/f12wXNuoxe4F+j0Vcvcy0Yl+yFDo/LE
	NgnqcwkeKokv7vH7fVcYEP9T6IslZtg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SlAHIzcC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of wjl.linux@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=wjl.linux@gmail.com
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so82765355ad.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 07:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225654; x=1796830454; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ITmIEPHs7IF14usQyMj9G50C201bSkcKPKMx38e+VI=;
        b=SlAHIzcCfVtXFXfwFkoXejNi1JtzoHeq9wCrcn+1xdLCMYXQ1ql0vIgUb27QW7qitp
         zBvf2sxRslcA0d3ipRATwg6JDzKjE2o6BffR8l1nw0W5mvOVZAXAMHV67p08BCmPLin+
         I6frG/7XgWGP/3qxnQPzS41rtd1eb8Uq3vXE/Z1amEYqex5NmjcHgizt2BOiDuGd3h4q
         n2xjgn+Zb6DaZbTwSYs4cM5x6ev6gaZfJ8Y4u1c8wXjSKm1sNAwLL/aFwJ/Xycho+2p8
         tP0FRb3nnKFBZoEj8n9GJT1S0nzrWGNbJB4mI0XpZqI2HStOzE9e9FCIu6Auz3lxIfSm
         foJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225654; x=1796830454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ITmIEPHs7IF14usQyMj9G50C201bSkcKPKMx38e+VI=;
        b=zUZQLYzZfjL3kf/6TW0CgVxNGVtZ8DSNCWUeXY4tz6+OJvZJgo2eW6b+8uC0RBPIsX
         taW5tv9Fy1vbBxAPZdQ3wKbvRljqzgVRc7faHFe6lE4aNLdGlTmrM+9U2g9F7FhMs3Jy
         JNAKEmMMF4Mq9edg2mwIaq41INeJCJnISnIQFrXstnMzvaUFwIuMmWraK3oVDc4dJInp
         vYtJLapYTXsdfUEjMddo0gEmSi47s1+Fudai8kZxDK4FB8LORm5eB4AXHneL7UYfpc0c
         jLg/W/F1Hc34txAt1ZLumZ0KVG5D8XpJhoLFcs61C/j5cDQes4Ksskfhb2UGyjlT+XhR
         TIEA==
X-Forwarded-Encrypted: i=1; AL+hErGjsGQRgZwCD1CPNF/P3P6/QTE8aVji0Ave5iM6NGmBT/ih2BE6QenNcAiV7XS3i/fVPV/ZpMfvWQ==@kvack.org
X-Gm-Message-State: APuU4Z/GApR78r4mnMX8S+ttr/oGnlbA6KqwQVibo/gApApi0YPnXiUP
	/jjqEfcmicSCllsqjIThABeh0VAi3+lyK+i1vR7nSQ19FEwarUukH/xC
X-Gm-Gg: AZFdTZetrP4TuFu5vZB907X3QJ7vY2SM97dtObGRYjE/PmGTQvf9icdfUMjZ020PhoG
	VDkgBsXNan+d2W2LGkPiiL6jonFC603ZfUHviDm8MW+enrkgoer10dHSO6gjGYL1TQVQ2jeSAVD
	jxsELIVFZ1UExc4IrJveP9XFkB1im4hwY7F79uorwDNsHIhesJ9ZRIVc4C6qguYMJfHOgHBhs1Q
	Ge/VrM0zC/GXB4a3+M1UVKJEBJF0CZYHXjdSIHeE0U0sMmkGtbUuW0MSP2dzsPQpaHs68YyA/td
	yHwLKt96hJfnBj56mA4v85dEkd951J3x1qkY0aqrXoCsYEnQKaABO9KiIaGGG2QMfCir9CNnDEq
	gjFEOmPWw4pfLCvH0Df1/y0mutBHlHX/ER5HHk471KnYoKsimKoJtM2me7hZBrVbRgQxwAqIcC1
	ZgXgSPm5eiLMQO1KXnkM2qJC7JY+vOenY1/aWgzJNpZr+CPWX4taZoCYiNOTePxYqz+qo7a9wnY
	iIAqInkFHnKDPr1KfvVkZTJpIj7IxsSO/P1DCBRJCnvT4Impd2iVelPrHnqktI0xtdkJtSEi1UQ
	WikAFNwjPo8ynZl+TEAn9hQ5XKvQZ45kRsJ00/GAFTMoKQ==
X-Received: by 2002:a17:902:db11:b0:2ef:eb06:387 with SMTP id d9443c01a7336-2f03f246dc5mr442174265ad.47.1796225653703;
        Wed, 02 Dec 2026 07:34:13 -0800 (PST)
Received: from xbp14 ([101.82.143.240])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm147605695ad.49.2026.12.02.07.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:34:13 -0800 (PST)
From: Jialin Wang <wjl.linux@gmail.com>
To: harry@kernel.org
Cc: akpm@linux-foundation.org,
	brendan.jackman@linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	kas@kernel.org,
	khalid@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	surenb@google.com,
	vbabka@kernel.org,
	wjl.linux@gmail.com,
	ziy@nvidia.com
Subject: Re: [PATCH] mm: compaction: skip DMA-pinned folios during isolation
Date: Wed,  2 Dec 2026 23:34:00 +0800
Message-ID: <20261202153400.274475-1-wjl.linux@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <aw91lU_1m__NsxVN@thinkstation>
References: <aw91lU_1m__NsxVN@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 5551A40004
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: nwncy6m9jphphcuxb8teae16xyugsryy
X-HE-Tag: 1796225655-127905
X-HE-Meta: U2FsdGVkX19voSNYHmD2oMNkh9daANybNo8vJJB035xGM7mvafsktQfvOuxFRQ0zy8uWMD4f88L6lKnpwakxnGTcb3M/Qb2SurSrHvABrQeOhJ4weyT22Yb1xTIqpX7TsmHHNqSRnRdH2AGhyUcL8qG9Jq4xyFteoYNJES2X0kwPD7ox2B6+Cz0kfD0LKPL3UXJBbW2/+zaIu+chD+a9AXkpl2+IDmLKw0U9X07+yOdYOWDuOB3QkYSl4c+g5VGyBPpyCvDuBDP6Q4/gia7oYdTUiDMDuW8t0ne8qDOX65i+rF6ULsSVJBwSxYqs86zvdF9ysJk2eJPwcpwzYdpoA/0/tdUsDkWEkBsNHabPkj8w64pTw11Mltt4qGwxV5YNhaw0NtfgV+l5BzGIdMvPZkd6NGW7CymANcjTqvBiGOVJxPGiBkuqit/sGVqDHvl/J4R1ZbOcVQbb/A6sDn4PM/gkt4C+hvoDTxpoaFE8vwz02iBw5SNel918pdtKJxx7fm+v+UlAulT2tYyZMHxo0D+8JtZMPmfHSuFUPwSnH21HpQ/qsgYO/9eb2Y9i/n+LPOd937JvRUHAUq1mxFrQ6KcTxA463/hEI+62f+9itpOyRJBDhUeQUD3Z7Ym2kXrXL/vWhXRt3D5c1ujCTuOhj0mz/Fctix5dEd/wUPjPiMsQX4lZBDTT8BxKv3rRb53pOsmFi+EsOnZsqmCOd0Dn3RNq5PdsohX3NRHmqwujbOxDj3aQMlNgLRjpDhBJLynA+TbtrvAMFu6VN0ZOGMm0jRJX7/X5yoawPewSWLOmWY9l5+5bO+UUKbQP9jZ1Ml/XCRW8PHF7nvRC6r96/UmQYAMkW+iD+43vKsR4M6i0K3KlabalyIz6+aFiDCjpqudY/B0JLdxxBneFyOVMVPFDLC/xagawMsNPkrjb15Gw+YSwgC2dq49Mckq1bRGNLpCUENQz0teFEkj7z4ayJKn
 WatvPX45
 fmVq9Cs9oAdoJDJFkOeko9JAYL70ZHlRInxLPrXj9w3Umm6B+KIvhFNjzZep9cHsRD2AGLQoVnPnzTgUsJeYUCzLonSblxlB7n+JFEYKwGOyLtOiHKkVFQ2X6GtUDeclOR3fX23ZbZMuiWIssWCnhTcOBtRzhh/pW05W0JQwmoz9cjL8Upn3vaCRvIJKN9u9n4zE2UJg+wK7cdNrugPfr2iliE+RbkpAAgRUvF8Fsk0G/04XnJvcq9+S/i6p6Dyfg+3x6z0KETv6y4FgNOs8dp9Fm8Sur+NqwZlxGrHBKZ3pUPrtNHO+5Tet8dnMH6udInnr/22/63JYQ/cBzRZkEjfkm+Gcp6JWVWW9SCs5MZeezK58O9Y3g3cx0AZ+Pu/qyOs9rvuQZ4qQOG2z7cEwdI5w22Hq1D3Oyp3KwMCjpNGpY4GMvrLJu8NZpznUEbsxMf4wyfn/j+pmDkB9+yEako/GXywFbzvGtR8Yu3uHokDHafSZrja8BwlO8Qck2XSLdf94gsgwLUsqO89iYzuBUGCuBOCxi/oI3WvTDEV/x0JZmhYz1Fq2SiM7lLiMzERsmydinwYxe0AoyWBelUoPLnKPQVkIfVeX4Tc+7M/aSxCxle8tavMZORrdHQNXe4l00GjDgQXzja3Y6roh5mjRMt2hODKqR4Z29DZDPz6swncTDSYaNBmz7XhP/zpESbaJR15Gdx33DmlaoJ9yo6vPYdQ8/5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 02:19 +0000, Harry Yoo wrote:
> On Tue, Dec 01, 2026 at 06:48:01PM +0100, David Hildenbrand (Arm) wrote:
> > On 12/1/26 16:46, Jialin Wang wrote:
> > > Migration fails while a folio is pinned, so isolating it during compaction
> > > wastes CPU. Currently, isolate_migratepages_block() only checks for extra
> > > references when folio_mapping() is NULL (anonymous folios not in the
> > > swapcache). Folios with a mapping are not checked, including:
> > >
> > > - shmem folios allocated by cudaHostAlloc() via
> > >   mmap(MAP_SHARED | MAP_ANONYMOUS) and pinned by the NVIDIA driver
> > >   with FOLL_PIN | FOLL_LONGTERM;
> > > - shmem/memfd folios pinned by VFIO with FOLL_PIN | FOLL_LONGTERM [1];
> > > - other folios that can be long-term DMA-pinned, such as swapcache
> > >   folios, ramfs folios, and file-backed folios pinned read-only
> > >   (without FOLL_WRITE).
> > >
> > > During direct compaction and kcompactd runs, compaction repeatedly
> > > isolates these pinned folios, unmaps them via rmap, flushes TLBs, fails
> > > migration, and restores the mappings. On GPU hosts with lots of pinned
> > > memory and heavy high-order allocations, this makes direct compaction
> > > very slow and keeps kcompactd at 100% CPU for long periods.
> > >
> > > Skip these folios early in isolate_migratepages_block(). To avoid
> > > hurting other workloads:
> > >
> > > - Do not change cc->alloc_contig (such as CMA and virtio-mem).
> > > - Only target FOLL_PIN, not every extra reference (such as FOLL_GET or
> > >   short-lived pagecache references). Checking for any extra refcount
> > >   could skip normal pagecache folios during read(), or folios with extra
> > >   references that can still migrate (such as AIO ring folios).
> > > - Add a helper folio_likely_dma_pinned() instead of calling
> > >   folio_maybe_dma_pinned() directly. For folios without _pincount, it
> > >   uses folio_expected_ref_count() so a folio mapped many times (around
> > >   GUP_PIN_COUNTING_BIAS, i.e., 1024) is not always treated as pinned.
> > > - Check folio_is_longterm_pinnable() so we do not skip folios in areas
> > >   where long-term pinning is not allowed (such as ZONE_MOVABLE and
> > >   MIGRATE_CMA). Any pin there must be short-term.
> > >
> > > Also move the !folio_test_lru() check right after
> > > folio_get_nontail_page(). It makes sure folio_mapping(),
> > > folio_likely_dma_pinned() (which may call folio_expected_ref_count()),
> > > and the anonymous refcount check only run on LRU folios. If a page is
> > > freed and reused as a non-LRU or typed page, we will not inspect its
> > > non-LRU fields or risk hitting folio_expected_ref_count()'s
> > > WARN_ON_ONCE().
> > >
> > > Benchmark results (8GB VM, 4 vCPUs, 5120MB of 4KB shmem pages pinned with
> > > FOLL_PIN | FOLL_LONGTERM, 50 x 2MB GFP_TRANSHUGE allocations per trial,
> > > with fragments memory, mean over 3 trials) [2]:
> >
> > But what about short-term pins that are long gone until you actually try migrating?
>
> Forcing all long-term pins to migrate pages to an unmovable
> pageblock would probably help here?
>
> Movable allocations won't try to isolate nonmovable pageblocks until
> we're really desperate.
>
> Separately from this issue, long-term pins shouldn't really cause
> trouble for compaction even outside ZONE_MOVABLE :)
>
> (The idea is originally from an independent off-list discussion with
>  Kiryl a while ago)

Hi Harry,

Thanks for the idea! Moving long-term pinned pages into
MIGRATE_UNMOVABLE pageblocks makes sense for reducing fragmentation.

I tested a quick prototype of this idea. Here is what I saw in testing:

1. It does not fix the compaction problem.

After pinning 5120MB, folios were moved to MIGRATE_UNMOVABLE.
However, compaction still scans MIGRATE_UNMOVABLE
pageblocks in common paths because suitable_migration_source()
returns true when:
  - cc->mode != MIGRATE_ASYNC (direct compaction switches to
    MIGRATE_SYNC_LIGHT right after async fails), or
  - !cc->direct_compaction (kcompactd, proactive compaction, and
    /proc/sys/vm/compact_memory).

Because pinned shmem folios are still on the LRU, they still get
isolated and fail migration over and over:

  - Direct compaction benchmark (50 x 2MB GFP_TRANSHUGE, 3-trial mean):
      alloc_ms:         34,846 ms   (vs 962 ms with my patch)
      compact_isolated: 57,447,043  (vs 32,272 with my patch)
      pgmigrate_fail:   57,343,328  (vs 72 with my patch)
  - Proactive kcompactd (proactiveness=50 for 3s):
      compact_isolated: 1,318,427
      pgmigrate_fail:   1,309,575
  - /proc/sys/vm/compact_memory (MIGRATE_SYNC):
      time:             842 ms
      pgmigrate_fail:   1,309,575

2. It adds large pin latency for already-faulted memory.

When pages are faulted in before pinning (common for apps that fill
a buffer and then register it with GPU/VFIO), they start in
MIGRATE_MOVABLE. Forcing migration skips gup_fast and copies every
page:

  - 2048MB pre-faulted shmem (all in MIGRATE_MOVABLE, no CMA hit):
      baseline:  pin_ms = 13.4 ms,  pgmigrate_success = 0
      unmovable: pin_ms = 698.8 ms (52x slower),
                 pgmigrate_success = 524,288
  - 5120MB pre-faulted shmem (fragmented, 844MB CMA enabled):
      baseline:  pin_ms = 598.3 ms, pgmigrate_success = 342,896
      unmovable: pin_ms = 2,550.1 ms (4.3x slower),
                 pgmigrate_success = 2,181,701 (1.66x per page)

So I think the two ideas work together rather than replace each
other. Even if we move long-term pins to MIGRATE_UNMOVABLE
pageblocks, skipping DMA-pinned LRU folios in
isolate_migratepages_block() is still needed whenever kcompactd or
sync compaction scans those blocks.

--
Best regards,
Jialin

