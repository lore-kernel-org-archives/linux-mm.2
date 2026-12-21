Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16F35606A69F
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fXjvkp34
Received: by kanga.kvack.org (Postfix)
	id CB3FA6B05B0; Mon, 21 Dec 2026 01:12:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C65196B05B1; Mon, 21 Dec 2026 01:12:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B53B56B05B4; Mon, 21 Dec 2026 01:12:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4DF4C6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:12:39 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A3DF812135C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:12:38 +0000 (UTC)
X-FDA: 85566971196.18.7B51DB5
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	by imf01.hostedemail.com (Postfix) with ESMTP id 7146740009
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:12:34 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=fXjvkp34;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf01.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797833556;
	b=KSlhbANR8v6GNthewhsST1Qsa7YAZoaWAmUeqBuU997F8vut5AgINNGwXL7EsJr1tWHwyO
	YUVjAivggVoXSemH2T5yMSPw1ZQEUk6/UoW6HejX36P63uX/vhJeupFyt6lx15VWHwDPuc
	CZSgFVgHV3PNGleDse2YfdAmTAcCy3k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797833556;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FpfQ/DuIpU1G5thBJn69FfFVgijawuXzZth9TRaOQ3M=;
	b=YLQ5Om/bNuSZm8skKOM2t7igIx3OoiE9ttervA1TzOo91226tdpt8yFEWaDtfmpu6ejqOu
	mmLrvFc+iRs/9CnLnnUWu+aBWzYjuf3o2awRxAL8OA3s1exycLzn5kNBx7q3ZEdHhTvW1L
	WpbTKPW+hQaxXqs1cu70XH/OZyejv6I=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=fXjvkp34;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf01.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2417f38baso1392514b3a.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797833553; x=1798438353; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FpfQ/DuIpU1G5thBJn69FfFVgijawuXzZth9TRaOQ3M=;
        b=fXjvkp34anDPh1DWmjVjeEHuZhcIxwZDMnHX+Z1XQQOyNCYZLMLSkOTVi0iRvyWTCE
         S02cZBttzkSXh5+t9gHexCtJy7HGKtR4VjxB9hsG9n4Nncbpc99tnZXWxHVkjBJja4Mf
         ge4nFgarxKKASTfinRn693s/2YCSg3LQRWVOOYXzGnbH/TZ1v12o9cC7YdCo2YlpQ5tE
         /qzwKYxa8RyNgxwLAtV+/CTfsfm80vtFKs8b+9hKf68lzja28aJT1DOkYJvJ3u7Z7mv5
         Z6fLwzg08P2aat0KnM/u7JxUqAabmKPnrwa1kRRJl0qixmoXLwGhoIjlLHJA31Za86F9
         E8Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833553; x=1798438353;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FpfQ/DuIpU1G5thBJn69FfFVgijawuXzZth9TRaOQ3M=;
        b=Bloy9NvlncKAPr190T7/OAtJayyjuDje6gVBZjXB88GrNpggseMw8e1RD1Xhsgce+F
         qPe9zvK/VUwqSpIXqumxXfxDiIm4NQxdaBhvTFza6RUy2CNhRA3mukQGIIdGIcJa51tS
         Uh29tKTsHZzIYskxtobjO3oRbxu9ixoU1Oho+HCqk3rshEZO5l9E4oZWUnh+ISCQ4siB
         QuzJIziweOzJta/pWe/W2kV/lgZbCo8kus+MYA1sZjA/TEalooCoQUtItlu2J7TtB2qD
         dotTlYlxySx0wepRiWFsC3g7Da3Rq9ey9BR+/habu/NiLKunafVEGN+DTBxJTNpYJGxm
         iewg==
X-Forwarded-Encrypted: i=1; AL+hErGvFlTq0BHPR+JgnhIN5H87R/MTOZAFeYxIKX9ySTbItPw+ldip5CDTvmDIBsJdL0KFq18GiKy4Xg==@kvack.org
X-Gm-Message-State: AB4q+uFrcmBSQ34/1nNy0AEaP98MxUuw2WHT9FO2kfQHGKeW96VFNBPG
	GpkUPhOSli68OGLMiL9QDvA8fA6kOSTzxM8Rtjpiwiuxv08EPZP9TSZHxWZ0o64c9CY=
X-Gm-Gg: AZFdTZdqEyNuhBqn4EMEZME4ZGYCOI5DpQYbSfrG3mEP+A6YcQSgOWd+3QjexrUfZhu
	7MZgTDEVbSpY1nypVbHdv7emvWG2x4D4NfX93YXtebKA1lY+x/28KrYkWShjzOBBGiv9IpPlGSf
	bpXuCjbORVQn/zF0Cq0GhZdkU6wepx5ArNZWX924EzPHKhkE64YCHELFMUnUcJjTPV1TydV5LsE
	2AJuL6sQlVTUf5B8gF2t62E8xgkrHjCyHDZsmE+NFQoDYppddjUglpg5gvMDsPCcBx5jcunnz2b
	UH5roWNvC2Xa8ZXpE1uC3+LEO2uGBkc+ouT8iZA8VkTz3y4y0BdYAMKqiIIgNyoJ5V3IEB3Oe7j
	6ZKj4jVWBwVJ50sVUXgAnUjYkOS+pUumVzuCK8i/zeCHODVEvNLmqFW1qha9bGE+WqrwIG4loyB
	INM02MHlO9jp8VXKosgBTLwNJuz6y6SpA6O+WV/gOE8FvH2xR/Q00Hpch7D4yMJP8C95kXoqDve
	pRkhPHMDirasIpLnZwLIf1DB40Zdeg30KcF46fWdTHj/1NKzCAdKOJ9fjVWPvAzk1tGBeezZm+n
	Z/BrwbNbUQKv75UDTFcTR+UF7n7HrCAXz++DokZDpavYASemFkmQGJnC0l6DP+7eM5avNg6I05m
	3cYUtjxe5SP04jbwyAQ==
X-Received: by 2002:a05:6a00:928d:b0:8f2:2633:5b58 with SMTP id d2e1a72fcca58-8f24608ead6mr4563150b3a.28.1797833552732;
        Sun, 20 Dec 2026 22:12:32 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm4485305b3a.16.2026.12.20.22.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:12:32 -0800 (PST)
Message-ID: <e413d2fe-61e9-4a97-a215-03104b05f3c9@bytedance.com>
Date: Mon, 21 Dec 2026 14:12:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>,
 Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
 <20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7146740009
X-Stat-Signature: e1547byc9xgorszw9573wxtta3ek7rqu
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797833554-136185
X-HE-Meta: U2FsdGVkX1+Bt7T0ytqlpgwDN9/h7tcIpigBx5tB3tg7k/B5rZuT8+WT0UOtXq8pYUho5wooofP42gevPPSEHTj5XEqtnhKQF+AFthJWVmgioVILRHln2q9oLW/pYmpd+CRZ3wnfUSozgsv8z6lq0wHkhZ2ZFwNGIsqlQgkqx+VTnNTmdA9JU4d5pRJPEtIXtqt/1shKcBINe58oO+SvRWVIiUr1hcG/9D+RCuaqdfcoAk3KWDIVDG2XHQzLBDuRvp3wCWyLG9L3Cb1/MJ9JzDbT7ou4W9oVaRn4f/Z2omJA7lcYiAbXt2uJIzUjC62912D3c02WAncqqxMduYDvEdFpHg3lSfICY8bBUFJpMggtx5t4QYY/uJCa65xIxVmkKIdAWokWL6a6RTWgoaf4/qlWcjY5LTnFC1dpktbstWuWTFdhdoHwSxJa64etmhO8B/jPz3+cNbVgV7qrYl+L+RrWkISyvxRWG8qrDmseSj/zuslmsv9czxQi/K7mdL/z81JTvvi2t9DWuelLVZbv6OdXCdm1rv5dIr+8biIa9ygzF9W+bhSqW9c3U+ZCzgkGmjrDKO6v2dlsaC3METxrCzw6/qkT7dINjVUNu8+IIlCYmghQhZQy3eJdS5zd6O5SjN34lsHPcFkZtQC6IWad2v5yHofPW/uBqNuL5NdS954ndEeSxpC9PXNruUBVbnbAaDdM3rBaLTv0090+ITuc+Mdae4eSLfy0YolAmOmTtRpRVJI+isWfG+HEo/DRDxV/WwHPEc9yCvkBIb69lhoOVt2f3+4QoUUS3i+MU47aj41ps/YPaksD5Vp0mCzia1P5Uwi2iX9ENzvEi8P/JD2uKUTZxkcOvYMJyv/Wy7hMJE9uMU7+BKJL3D/20N9R9DjUvh7XBNhEStbDJ+PxtisFxeWB4iepbe9ncvQbi2EOoXPCt2ebcb+0YzfveQAkFY8MFDC6l92BsPgnKtwjUsK
 DRmJzA25
 HfpUr199S9DWAlGfBXLCqoA4XiIGvbPBTzDiwqyd144+wOA6DyqjxErIOZg21GD2VaVOoybQsYRGdkF9yJHk23K6fJ+B6aleGDdAgYnMu8A1/g07sqnL0MwNldLLICVu78Xm2Lko0Jr4KkS4orT/1uG9xS94pZq/6nf6cQjj3yHC0Bh+dMFnHyxrG3O3AO84xq4CHlVvnHkcEKZnqtIMt6V2Dkp0WK+x+CFFRgI+M4TsR1ItjaNnOWYpdVY+vrSibYpaFgWVVmtI1T3TreFEadc/94z+kHyKwkcnCOm8GLc9JLUl7ER5kJpkFGtsY3XkgiwJW7Ve9tC5Kdj4ufpwy8ryk9kVij4sfl1NikMfKBHDpKAGbiQW0fEvT3A0TB2vObcw4o3l4hjcfVwW3nJtIhtKWGXk2OEOcUfJ0gMKuHBrXUZqqM8WbkPsUl3QORarGIiVCV0r/Rx8gb0g0dEazyu5xKQ6p0Ab4ogbdSe07FbY1ll6Jk/V8y5KQTVtK1nNRMHWV7U4WgvG/qfr6zOWezeDwCSEuphLFs+pNxKToGmptudbFPuAI824aBHviMbWgwcbPV62TSTJsws7so1RpaYfcZxi6vCk2iXiABT8ZNOM/EF6+TOq+Eo3tv6lQcwMY3m6JtDRN4EuAmOpwhWQbwvrM4w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 1:44 PM, Andrew Morton wrote:
> On Sun, 20 Dec 2026 19:48:42 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
> 
>> Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
>> bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
>> concurrent cgwb_release_workfn() executions.
>>
>> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
>> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
>> writeback structures on the same bdi can execute concurrently across
>> CPUs.  Using a mutex serializes all of them: if one worker stalls in
>> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
>> cgwb_release_workfn() workers on that bdi block behind it, delaying
>> memcg/blkcg teardown across the host.  We have observed this in
>> production, with multiple cgwb_release_workfn() workers blocked in
>> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().
>>
>> All operations performed by cgwb_release_workfn() under the lock act on
>> per-wb state or are already synchronized internally (wb->work_lock is
>> per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
>> and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
>> exclusive synchronization against in-flight cgwb_release_workfn()
>> workers.
> 
> Looks like a decent change just for more-concurrency reasons, but what
> is causing workers to get stuck like this?

Inside cgwb_release_workfn(), wb_shutdown(wb) calls 
flush_delayed_work(&wb->dwork), waiting for any in-flight wb_workfn()
on that dying cgroup to finish.  On multi-tenant hosts, a single dying
cgroup can stall in wb_workfn() for minutes (e.g. draining a large dirty
backlog under tight blk-throttle/iocost limits or slow/degraded storage).

Meanwhile, other unrelated dying cgroups on the same bdi—often with no
dirty pages left to flush—also queue cgwb_release_workfn() on other CPUs.
With a mutex, all of them serialize behind that one slow cgroup's
wb_shutdown(), stalling memcg/blkcg teardown across the host.
 
>> Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
>> the read lock in cgwb_release_workfn() and the write lock in
>> cgwb_bdi_unregister().
> 
> Oh.  If a worker is stuck while holding the read_lock, doesn't everyone else
> continue to get stuck in cgwb_bdi_unregister()'s write_lock?

cgwb_bdi_unregister() is only called on whole-bdi teardown (disk removal
or filesystem unmount), not on individual cgroup teardown.

During normal operation on a running host, cgwb_bdi_unregister() is not
invoked at all—only cgwb_release_workfn() runs as containers/cgroups are
destroyed.  Taking down_read() lets all other dying cgroups complete
their cgwb_release_workfn() concurrently without waiting on the one slow
wb.

If cgwb_bdi_unregister() is actually called (disk removal/unmount),
waiting for in-flight cgwb_release_workfn() workers to finish is still
required to avoid the UAF fixed by 3ee7e8697d58, just as with the
mutex.


Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>

