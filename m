Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4C31606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 07:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DMf7/2jh
Received: by kanga.kvack.org (Postfix)
	id DC43D6B05B2; Mon, 21 Dec 2026 02:38:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D74FB6B05B3; Mon, 21 Dec 2026 02:38:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8A606B05B4; Mon, 21 Dec 2026 02:38:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 619D66B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:38:31 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D8C164143F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:38:30 +0000 (UTC)
X-FDA: 85567187580.24.D1D7C2B
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	by imf08.hostedemail.com (Postfix) with ESMTP id 19563160009
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:38:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="DMf7/2jh";
	spf=pass (imf08.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797838709;
	b=HfyyH93XBga/uLCxCYTx6P+zEiv0ji1fIvbr6pExqha6JzC33tbfD6CmVoKvhm9J1Xnn6R
	ZANB9KCaw8h07ru5HR1kBwMwcDN0JcfFRle6Bva7UbPm7yG1fyB/tEAsZv3Zi2P1tInnOQ
	87Tu5xgQSv+4lOO+uD0Wi2FhQ/H0abE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797838709;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jRLRKVe+6LlIjzUo/LhZlo9wQtPpLpWOolHerrfbXww=;
	b=Tu+pIRjUxVN3Nv1XvbpMOfcEGigLy/n3Mes4O/JgO+4j+lBCLOF9BGmO3mjGWBdXDrbFOl
	a3Tbdc8L+nkHIDGHFpYE3znhGyXfRwRrIeS6dEeUW3HwP/gW8k9jI74qCkFQFJ1F88MaVW
	WDp8mMHhYiVYe+zJqgf7uE4jiQye7S8=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="DMf7/2jh";
	spf=pass (imf08.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1767000a91.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 23:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797838707; x=1798443507; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jRLRKVe+6LlIjzUo/LhZlo9wQtPpLpWOolHerrfbXww=;
        b=DMf7/2jhZeaBAOaXV3c4k6D8aRInzGCKaKT+VRKk78SptMAUgcSwhMJapdYY9NaiCc
         g4Wi6ii22/Q7IpITvlSiflnog68YYd8recZ5IjmyQDW+Igrq9PH/S1TQKlZOi001phDv
         zbrVPIDcfxA1c0gCObheyfA9cBcBMocrKD0jLv8yWBz734zEqc8AjIGDuGbnu3z3eODd
         Jh832PhZ0D1P/eIoQKQx3pJus7F5IskPSDoQk4SVAzqLMwtTqEFYSTu1HKc1Y+aE9Kjf
         cLmbszPfwFXDFLY8KDZvimuUnc+AigbQsgHxbMN9YOo7nMbXMsONUS/TiOQolVuh3s2h
         SQ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797838707; x=1798443507;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jRLRKVe+6LlIjzUo/LhZlo9wQtPpLpWOolHerrfbXww=;
        b=qxCtaOlxrABC2T41sPEKkl/8akUMtG5+mDO133G9yFqp163PbzXXB5tIwdl0S5mrGd
         48xXtdjQC+ioevwqdVfZ4d9E6z7ZyfcMlAwkeuFSFOZNAVm3Rp3bAFFDwE25fRms/xaw
         pT1BmDz1b9wCemX0NJ4mTcSOVNeUGEWz0fwRi5uQmNcfiI+y8gKBxTUHYXUWY13CKfnt
         aLsWXtfbVAsAHPcZ6y8t9rl3VMVdGVvkIlTn40WmTzntzC+jGVnbtLrcseCpVJV8ML8Y
         7TU+mXciPjcW2xq9SBUhA23ND2yR3LdB3M58CtagTMikkXsSVjrqaNzfVOHEQYB179EL
         Bk9w==
X-Forwarded-Encrypted: i=1; AL+hErFvo5lR7Jro8J5MnkpADoI1zZLEwJNzl0IVihF3awgppN1R/4Bel4AXbnQNqRKbd9AdMDLjIaQ9GA==@kvack.org
X-Gm-Message-State: AB4q+uG5RNAvzDLFc60LXgYA026cJLJ73/JQ67HTrtQHnPNAxA3pSF2v
	FPQX21CeP5pQIM47Q3JxNXrzf1K6abbISHeudFWf/g7aFV1nPAxKCwAMOjnjZnGmWlQ=
X-Gm-Gg: AZFdTZcFa978jay18TJibAEeIoIDFa7t33q2eksOaigS8YgaiQV1TOoMujUb85oPCRO
	Si3pkeyiUkYSkQdF1QUAaazLy5FKEQdauVkYmr8bVh9DXQKLo78RyVRkErO/mT4KcN3VHuo/RQw
	B6xhYMyre5ROijbTHfgrcpiz4YEkbVdztuRZ8zO12dh6osM9kV3yjYvOXYcMp9VUEnjNOmBOFOJ
	ffH57iZA0B34W27NG59W0WoHWiqeJAg3mEqNkDG3cIVQz0Fi4eqZrhL9riHgtPA/zlCbVdcmCOF
	aVjbdasCYx7MEUcEIcC+7g8B8/NmkwKw1RWONqatgyTNueVhFMNdpBA5QE8Yl3nvPDCf9J9PhOd
	Iqb/M10BBlVFG7zzzoE+PXlpQqag5UIvAuJQcnpgjvPzyO6tCQVrwmDuKmOC3MOF3N30WsPfI8X
	/2r4+jzA0z12M0vaoZdlvVpdblhIYstU6tajyeMC2IvezNt+KNJTKORreA6PrS7mOZ7yLsavVLi
	tSoCC0HOr7j+evIHqoYqnXJ/UYcJbpVKWDn5D+hACLRmqQxzdAXZi1qNxtfxZw0N6l0vIaWwBWC
	6yESdE+wPLO1W7w3YyDJIyub1/uRzMeRbR31pjM2De05TpTKTbvncYO4xDaY0ifM3AnwJA1A6/5
	nnNxqs4/0LU9UyVKsiQ==
X-Received: by 2002:a17:90b:4fcd:b0:3b3:af45:6a6b with SMTP id 98e67ed59e1d1-3b9b388f54dmr4841062a91.3.1797838706548;
        Sun, 20 Dec 2026 23:38:26 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm10305221a91.0.2026.12.20.23.38.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 23:38:26 -0800 (PST)
Message-ID: <0b9b1747-2bb7-431f-bd88-801de933eebc@bytedance.com>
Date: Mon, 21 Dec 2026 15:38:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: migrate: avoid blocking in
 buffer_migrate_lock_buffers() for MIGRATE_SYNC_LIGHT
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Wilcox <willy@infradead.org>,
 Douglas Anderson <dianders@chromium.org>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Matthew Brost <matthew.brost@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261220133856.3478257-1-sunjunchao@bytedance.com>
 <20261220213229.7d546adeaa064fd2d916d3ca@linux-foundation.org>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <20261220213229.7d546adeaa064fd2d916d3ca@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3r4foo11z1zuk3qmypxyu14fgaz4djkc
X-Rspam-User:
X-Rspamd-Queue-Id: 19563160009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797838707-775612
X-HE-Meta: U2FsdGVkX19jS4OAy+vjxcPbJkpslhuMnK8rd9PGwpIp0eJtcdjsHKx1KcUU+KYwaF24EdoPUb2/4fSwPeOR5zDtp0YuSVjhyDi3QrfR0xBjHkorBVZencQCtLazf0h30k7t7SW2QPh+I+NTKqfGQgKax4WP0tLg9jm+VIFRYyEFiPb1o+jCixIG/+GpJ/iHnqu22Kf/oB/nbMzlQeLPT7jWEBcrCoMpcOFayTuJyhFIjPmzLvOQ3tpimvL/R5P9+1EUQeIVbgbsIxiBAnRydaNLfERAscdBtzOQNUxiI0ipsgLsapIHHyVTozF6fkNUYfXJv+zjh4tebxAfiA2SHO8+kPVv+ahsQmso8vpcHEF253L42DQvKF6olBpVUsuTC05uczEUhzfo0jZMD+Db9PuioOAxc7T4U3IFGasTJQptH5MWcw7+rH/HvJKm2DbbDnOeEocERjQ8Fn90fLUyVfx1WwW0884nlUaeD05i9v2j2N3sTcIVCUlaybV6F3/ApyXjnab2bABm6Km0Xic5avfZDN44Yp/4ONuxFRPjh7Q3f8WCr6hpUHHr1HaenT911ELhUNkGl+TCwOVpnrmMHD6V3DlL1hgpNChVvD6oEkpaweI4zIn5GsEalc89t+82KkgWdqdiomF2smxAz3m3izgtZ9DBKIjbA1BXv7uMBkNRecWNeTIKrD/bj3/Cvx6CxIY4E4NkpLc+lmK6Y7g+0clgEJh49Y2iUGvrJkxOVEK+rVkRqUF8rXMHNIITvqKM+16sZHhQrU7lA7lk76lvyeEq/nKOAg7GYeGPNH4g6t+vpFlrwNyJfEmqI2YZ8q+1yuiyLez4a2G+8IVWykN2vTuq+rZaklKg33MFtNXaLsAvHjRhWnIA31BiW1nQh7WQP4Bh95Dwhkd1m67qeKD1jWhCuMkhjWctR6OKYc4Z25fIccrAhWxPdGtvng3KbO6q5IgyaRSwfG4ehiSCgWb
 vYHxv+0G
 52JBFD6X9a/S7cPQYiOhh1ffrqlU69eFq+g1jZdrx9Op056i0CXlMhaMyFXPZ7f2QokUYyzzFjulv4sD7dffh5s5i163/C22tc4J8q/vhIpbC/tPWz9jTK2l0V8DingWT7qqpumk4IQkPSD8ZnjZncoRPSK/3cfQ/QfriFHnmXDLGLcxt0orxdYW8bnX8B6a3BSaMlEynMA9iR6RZ/5BeuQ52IvpXwmBkyotEzu/F6gchSwZvYBWv3fRJVOsRiREMEzVYWyrFWfX39/8aY4vmR0STxpXWbDZ4dzSCNShMObEJvuPu8zckW3Dd9SQqqvkNNuQjAovWuVxi6MVwzh/PAwRhYtyXmrE+TnYMjHKV0H0OJX/mpULJhWPjbdUb+DvmLJvv9jFdX91OTOk5Gmr41O0qHp1dyGl/dZOY74OWtCbRJcemVa5jOIJvezoXgd1sxn4mtv44fROPG16CV9lqxFv+MuoZ0b5ygJEjnxY8MO4SfUw0MH6vCwBNKtoHvOMxGcImsfxKWcAj24MhDTJICM4IALWPtsW+vevxI2oQaWXW6ikD0QFeQx/nBHgPWkTmLlz5CgYp9Lecwdbl3pOVNmsGAR7ZYj1SzIpvEG2x9jfHhEIm6okHnETLBE1GytZRoPYu8/Pc0yOpdkbOp4O1iWFkTNdfBA0HoEP2RsSRfR8EaRcmHujWgzPjIblBPyEBtXjr/2g3XmdeXNo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 1:32 PM, Andrew Morton wrote:
> On Sun, 20 Dec 2026 21:38:56 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
> 
>> Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
>> MIGRATE_SYNC_LIGHT") made buffer_migrate_lock_buffers() skip blocking
>> on !buffer_uptodate(bh) buffers in MIGRATE_SYNC_LIGHT mode to avoid
>> stalling on read I/O.
>>
>> However, dirty buffers undergoing writeback or journal commit still
>> have BH_Uptodate set, and buffer_head has no separate writeback flag
>> (BH_Lock itself is held across write I/O).  As a result,
>> MIGRATE_SYNC_LIGHT callers such as kcompactd can still block
>> indefinitely in lock_buffer(bh) when writeback or jbd2 commit stalls on
>> slow storage.
>>
>> In production, we have observed over 100 hosts where kcompactd
>> (proactive compaction and kcompactd_do_work) triggered hung task
>> warnings waiting in buffer_migrate_lock_buffers() -> lock_buffer(bh)
>> (median >600s, with stalls exceeding 24 hours), overwhelmingly
>> co-occurring with slow writeback or jbd2 commit stalls.
> 
> 24 hours in a call to lock_buffer()?  Observed behavior in production? 
> Yikes, migration is an innocent victim here.

Thank you for the list, and you are right -- migration is an innocent
victim here.

On the 5.15 production kernel where these >24h stalls were observed,
none of those fixes have been backported yet (some of them are already
backported to our newer kernel branches).

To confirm this is not just a 5.15 artifact, I reproduced it on
unmodified v7.4-rc7 using ext4 on a RAM-backed null_blk with a 2s
synthetic I/O delay (completion_nsec=2000000000), continuous metadata
updates + sync, and vm.compaction_proactiveness=100:

- Unpatched v7.4-rc7: even with only a 2s I/O delay, kcompactd0 blocked
  continuously in buffer_migrate_lock_buffers() -> lock_buffer(bh) for
  4-10+ seconds across slow buffer writes:

    __buffer_migrate_folio+0x263/0x2d0
    migrate_folio_move+0x155/0x480
    migrate_pages_batch+0x808/0xbe0
    migrate_pages_sync+0x190/0x240
    migrate_pages+0x2c6/0x4a0
    compact_zone+0x302/0x6a0
    compact_node+0xb6/0x130
    kcompactd+0x25c/0x3f0

- Patched v7.4-rc7: no stalls observed.

Because lock_buffer(bh) waits unconditionally for I/O completion, the
stall duration is unbounded and scales directly with the underlying
storage latency (well beyond the tens-of-milliseconds limit that commit
4bb6dc79d987 aimed to enforce for MIGRATE_SYNC_LIGHT).

Right now mainline has an asymmetry in MIGRATE_SYNC_LIGHT:
- Read I/O on a buffer_head (!buffer_uptodate(bh)): skipped.
- Folio writeback (PG_writeback): skipped.
- Buffer writeback / jbd2 checkpoint (BH_Lock held while BH_Uptodate
  is already set and PG_writeback is not set): still blocks
  unconditionally in lock_buffer(bh).

If this looks reasonable, I am happy to send a v2 clarifying the 5.15
context and including the v7.4-rc7 reproduction results.
> 
> There are a spectacular number of possible fixes for jbd2 stalls in
> flight (below).  Do your servers have the appropriate ones in place? 
> If so, do you have any theories about why this is happening?
> 
> No opinions on your migration workaround but please let's get a handle
> on the cause of these stalls before deciding whether we should
> implement mitigations.
> 
> 
> I/O priority of journal and metadata writes, and blk-throttle:
> 
>   6a3afb6ac6df ("jbd2: increase the journal IO's priority"), v6.7.
>   ac1e21bd8c88 ("jbd2: increase IO priority for writing revoke
>       records"), v6.13.
>   0f3b05c1215 ("jbd2: increase IO priority of checkpoint"), v6.18.
>       Yours.  Checkpoint is the write which holds the buffer lock
>       kcompactd waits on.
>   46e75c56dfe ("ext4: increase IO priority of fastcommit"), v6.18.
>       Yours.
>   86e07d4b9b0 ("ext4: temporarily elevate commit thread priority"),
>       v6.16.
>   29390bb5661d ("blk-throttle: support prioritized processing of
>       metadata"), v6.12.
>   a9fc8868b35 ("blk-throttle: don't take carryover for prioritized
>       processing of metadata"), v6.15.
>   6235ea3f8b8 ("blk-throttle: schedule parent dispatch in
>       tg_flush_bios()"), v7.2.
>   919b5139bd1 ("block: flush all throttled bios when deleting the
>       cgroup"), v6.13.
> 
> Lock inversions against the block device folio lock:
> 
>   981fcc5674e6 ("jbd2: fix deadlock in jbd2_journal_cancel_revoke()"),
>       v7.1; also 6.12.86, 6.18.27 and 7.0.4.  Needed by every kernel
>       which has f76d4c28a46a ("fs/jbd2: use sleeping version of
>       __find_get_block()"), that is v6.15 and later and 6.12.31 and
>       later.
>   bb94c7a5d31b ("ext4: avoid buffer/folio lock inversion in
>       __ext4_get_inode_loc()"), after v7.3.
>   2e6506e1c4e ("mm/migrate: fix deadlock in migrate_pages_batch() on
>       large folios"), v6.11.  Large folios only.
> 
> Other jbd2 hangs and loops, less likely to be the cause:
> 
>   9d98cf46322 ("jbd2: prevent softlockup in jbd2_log_do_checkpoint()"),
>       v6.17.
>   27ba5b67312 ("jbd2: avoid infinite transaction commit loop"),
>       v6.11.

Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>

