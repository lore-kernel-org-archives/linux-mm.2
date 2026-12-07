Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E264606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9TF+q59
Received: by kanga.kvack.org (Postfix)
	id 6FE9C6B05B3; Mon,  7 Dec 2026 09:19:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D62D6B05B4; Mon,  7 Dec 2026 09:19:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5ECA06B05B5; Mon,  7 Dec 2026 09:19:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2F42E6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:19:48 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B5CAC1408D7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:47 +0000 (UTC)
X-FDA: 85517395614.15.6D2F97D
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	by imf12.hostedemail.com (Postfix) with ESMTP id EE9314000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:45 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x9TF+q59;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796653186;
	b=O+chOULIrknPNm7n3v1LuyakvFpRib2deVccYpXntdruWBroJQkQGSRqRLDKGdl1V75Pih
	xnHgsY4KSSSUSeD+50SLF8naNSx6WD0TuKB2wmIcIWtpwgUlzMVvNeBgHN/kUgefrDu1MC
	i+DzQDtEeXaKf9cKA4sA8nbqmFyVpxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796653186;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=2nVyG5tcL09C0TGf9TdXgszT8tfG96FwSx7fCyDLrxg=;
	b=HX9J+W4KKrk3iWk3STJTNcyTJg7shv//R9hKjWSclf/BPhswBdSqD3PddlD6TW05oSpHuS
	SvSniZb3Fgs+o0t9AWF5LU4JvREoE/jewFo7Ur1beGtW9JXnPkKP7RWKVeGB/Ed5JKiCFh
	9lRna+fy1uDXQDaph1eBnvH6tVqtz4I=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x9TF+q59;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-43bf9548df4so3318066fac.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653185; x=1797257985; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2nVyG5tcL09C0TGf9TdXgszT8tfG96FwSx7fCyDLrxg=;
        b=x9TF+q59fWGrqwfxSX9Iv1Sx1Fs+qvo5hbNxTs/HFj1MwK4INrAKwS51GNMup19oln
         T4RD2uLsEJyWv09ZT1TEaqHfB/ss+4beU5r/fIZERI6GxdCM3f/q7j5wkPsmPMpVl9wf
         yzCRKTHbJN29hfHjdXeD2gcp3IxpwrhOO0hUR34gfE+v8phHvRi8QKb9HsoVU1fLod/a
         1R0vowAnXR8acdjdqmm5NOo3JuJ+PP5N70Ikw6+zWAvPuOc6wrw/ThbE6/MkIOBskqPm
         eYMbwb321kgItrAVJM94WclHKDDGWGCq/DJ/EYoN9I/chvofLIQ+ug5Q7/FIZYc9Hyr1
         eoPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653185; x=1797257985;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2nVyG5tcL09C0TGf9TdXgszT8tfG96FwSx7fCyDLrxg=;
        b=tg6sIJK4RftitY9dqFsaMqU/ae5Gkf3Bsj1bbQn3ue/mImWjMJjfFMRlcvrDGeoq0t
         u4ItifweBje1DXnh+U5ghp27YCvpyvChAJkIMblW2gzwLyOtkPN/Cr+Ah2vqEadtdyjr
         mZoPwfrTZ4IZoBcbnug0n9bg7rdngclsCli1wt1uynqI5dKRGzqo9o/rAmZDpmcBO4tt
         t9iXWShKiCu0abDOnfgjKleGk2upe6Eyc45H9ysvxvpKggald25wK7MAp4/H450R4a0e
         hS6Ebp88oyksSW3coe9vqKmRzXTwLB9RA/HJzHX90l69zlK66cSbY+TuTkxZx6wXXcsa
         5Tag==
X-Forwarded-Encrypted: i=1; AL+hErEsHY0a3XtCalsegYz7M8UKknGur1zcCsIgWRDRutY6YP6EoB7EUMPEZAneDjCbcEGLJOiyZCOWxA==@kvack.org
X-Gm-Message-State: AB4q+uGTxRyE3Hztts4WFjxq9qk3kgILYjHYMTHQbvRnlC5/1EYQUG1m
	LLCy/hqlbQpO+F9mpuKmGCXEnf63OHL40M4pysvuzNFPJaBHCxgQKwis
X-Gm-Gg: AZFdTZfkt+g06iVuS/XhqHO4YIay6EZY+b/Q+Hw9Ug6+K7fpuRd2pk/Jy09APIfwbHC
	OgoX19P7588fR4EJueFeUZ++rsc4md0ZcbtGWCVg8sHxuuMTKM/pROcqfvZc+d8nX1F1M3fd5DM
	jQU1mkfpSpoWAPJoYD/zDiUk9dS8V8ts/KmW9DLl+tavz6VCKPMYMnI23mKlEAqDAkysKQjjZVd
	CB4rmDn050H41afJn58m99XAqc6yGhcUxbqWQUZEMZLTlvfyv+gqLfItuisA9T0Ds3DZvPn02PN
	5k4Ee0ElSlTVH9kV6R774KD4R7GYfzmR/U61GYqBpLNypXFWt5xvbe6BSrzMT71UzI5juWsql4B
	xH+7GeunjKDkH16Q0fDZo8BJISDDttXQ3d9noQZyGEbJV1JTYn6yoRlVnxIdpAt0p07Z1t47I48
	oz0F65MIblTj+r8aNMxMYESKSQ6nAvcFU2J4tnhXwpbJPwfQOvCP9yt/eBAzxWWCn79qWegQvUH
	nm7fQaNzNrNw5C/civuVPAZ0QuD/aXIT5f3i+sj3AStoAr07gLVn8loaJcIF5GHRYOSL1xmQ4Iq
	YNhxDxPbMZVJ1qoNo72pkV5BN8spDx2sxPykcD6cyTMsiOKVArIsoQE0zKXJ
X-Received: by 2002:a05:6870:610f:b0:4a7:424b:934 with SMTP id 586e51a60fabf-4e3d5a436c6mr8534472fac.12.1796653184684;
        Mon, 07 Dec 2026 06:19:44 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm7343016fac.12.2026.12.07.06.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:44 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v9 RESEND 0/7] mm/page_counter: move stock from mem_cgroup to page_counter
Date: Mon,  7 Dec 2026 06:19:33 -0800
Message-ID: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4p65gs6yrckrqrhn5zkpjm7ffounif48
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EE9314000F
X-HE-Tag: 1796653185-843632
X-HE-Meta: U2FsdGVkX1+4AVs5tSQ32cr9V+A+Qq/oe2xqa5dtozVvCcFwuZJIAuk4VnhayQbX0kMurH+2M8hawU8QR71if3zXG287NN+2udMRzn7lLWo1StIKrRB3VfrvLq0Kx9YwXz03W2MJxdbFNd0fm+SpFdUqgXupmUp1suSXxDeSNxXi5pEyt7Xt1DDNMg7jgyLqY4H+zWS8N86YeX/O6VsR69W3AObEskYBYkB34yhkQrCLiQXXUY1YkvXG0hkPjBKyVHrwFaqG8xAPgZgjAEl71+0jxCnO1mqYNE2VpF3m6yb3/J1ibNhfi4XnjZA4tHm73YxYkWlrrhoEfisuY1Jd/4WYlWoA1PgpMdXoKez0JVGzDyvDH3rzOoBqxbbTsxk5WP2y6b8p0kh50/pcw+x0rXN4If/hGmteWeqwCBZs5lYxMOEMM7U2Vux7eqHjyq5x75BhrxHmBGW9mUysNDQ1AmslT8V32IluL88by04WR9xHOoErNJVKd7ZXFp4XYbL0EvqUHuwZw429PMkyO26VTeIf+IofRrBwTKmivjB5mFOTEB4u47zqSM8heeP7WuCkMPc51GuXBVqd6uODeW61t18VDZBYS2FjccmSVBUhquBefcVitOO79020zYmB15Mg+CCkNzwH7q1t54v/rXKqaNIsrN7ruTAbcyC97rkgIwigEGe/jmT9friToh10dznigJBX6jTbsYXQNMtzmjgNj1B7sAhsPQKIz7P7qZ5VOocWxdbUUrklsnahiECNWijO5LBbv8qI/Lx5xvdWBRcwN0aExRH46EJSXGZhOVWS3TNSGJFDEKcjJ3DqkBZ10BNS418jKVY0wdlh46rX8iBh4zZMEzfcVQmrYLaAAaF/Pdv5bYCincOexs9boDYDJ3gvCYa88dRe6uVsRB5M5YkPaS+cSWCckrjvXHk+JgZONzNs2FIhBrxhpezGXScAStVR5f6layhfHPQzW03zEbk
 m9MfsYqz
 /ZPCAdCXhLFCkTUDrZDEVz/RiPrGflu03KTNm/OFCQ92Pl+DuWPUwZiQjC/M4Oc6p7WWYG1ho0ITAEIBjAI5+1omVdOzRE0+RUn9voYh1ipOf5IFsqa12C82TWM8fOxn+rO5op6lZcpeAQIssCi8hI1hY+uW78WySHUoJYegFYWI/lCilF5LWcLBn0zxr11q8uUcPJVYbO2zZtgbaYEjWqFr302HcfDQEjE5jhWzlMxPmMlDS8ggwVVbc76A+PCDc4OnEgFUqj3vs5NtVzL8nsgd7Vcwz3VRA9wTZ2/szjzCln1xPEhyBoykpZ+WCS9h+KbMsmKEDHIW/VLVyOjGXgUe7tl22n91FBI8FCdgs9Qiklu7X/85fx0FfUyz0vgI85n5J78WChgiwsVeKp1ErDAPBdn6ZFqZk5KNKvgQRjEm5Uv5jwozLxfelHoEvfg6LEYhbqzNFzc4+13COL7zBHQfiNoBHK4sNf2SnPK5XiXIGQsbp0NxLo9UvmuyqRMNxhBTO2yYpPw6N3aT+M/6pk2jiR09N/hRYpO73Pk0bbSrqV6ohRmPHnqrY0PpgrSy/Fc40kUrbLih/COYnxVHXbnLTwqRyvO8sfSiPTnX0p/KzaH0KFNUhhmHhdOtW2yh9VEq0grcomCIgLJxwtFwA/ELQhTq0Rsm7mFO6T5YWU9YnDty1mtLNKASJUx4XxoqKkJsFVK+UTGSeX9Z8C9AP+0IhofeU34Ko1n7XmGQw2eHsFwSjebp6ABPCuWBGYYS0By1RelWHzOZvoJ0zy50L86ozC11ea4BIDHc5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v8 --> v9
=========
- Rebase onto mm-new as of 12/7/2026
- Fix draining issues raised by Sashiko for 7/7. Drop the lazy drain of
  disabled stock, instead relying on slot reuse, drain_all_stock, or
  CPU hotplug, just like any other stale stock.

INTRODUCTION
============
Memcg keeps a per-CPU stock of precharged pages so that small and
frequent allocations do not walk the page_counter hierarchy every time.
Today, the stock implementation lives in memcontrol code, even though
the operation it caches is a page_counter charge. This makes it
difficult to add new page_counters to a memcg and preserve the fast path
behavior.

This series moves the stock into the page_counter layer.
page_counter_try_charge() consumes the stock, charges a batch to the
hierarchy on a miss, and refills the stock with the surplus. Memcg no
longer manages the stock in try_charge_memcg.

So the stock keeps the existing layout, which is still a per-CPU bank
of 7 slots, each holding a count of precharged pages that it hands out.
It maintains exclusion using local locks on each CPU, and for remote
drains we schedule on the memcg workqueue.

This change gives us the following benefits:
- Separate charge caching (page_counter) from charge policy (memcg).
- Makes it simple to keep stock out of interior cgroups on cgroup v2.
- Prepares for future work for stock improvement, which can now be
  isolated from memcg changes.

With this change, make sure to preserve:
- All locking behavior is unchanged from before.
- Non-leaf cgroups do not hold stock. Specifically, their stock is
  drained when they become a parent, and remaining stock (isolated CPUs,
  concurrent refills, etc.) gets drained just like any stale stock.
- Exact charging for non-spinning callers.
- Stocks only exist for the memory and memsw page_counters as before.
  Other page_counters (swap, v1 kmem, v1 tcpmem, hugetlb_cgroup, dmem)
  don't stock as before.

EFFECT ON CGROUP V2 USERS
=========================
Currently when a cgroup becomes a parent, it doesn't drain the stock.
Rather, it just prevents new charges from accumulating by nature of
parent cgroups not usually having processes. We can do a little better.
When a cgroup becomes a parent, schedule drains right away, in addition
to making sure parents don't accumulate new charges.

Note that it was possible for interior cgroups to use stock before
(reparented objcgs, swapins, etc). We remove those to not strand stock
charge in interior cgroups.

Everything else is preserved. We preserve all draining, refilling,
and (un)charging behavior, including the uncharge path's refills
and direct uncharges.

EFFECT ON CGROUP V1 USERS
=========================
The memory and memsw counters now have separate stocks, which can hit,
evict, and drain independently. Their raw values can therefore drift
apart by the stocked amounts, even though every charge is applied to
both.

To preserve the user-visible property that
memory.usage_in_bytes <= memory.memsw.usage_in_bytes, the memory
value reports the smaller of the two values. Both raw values are already
upper bounds on real usage, so this stays within the fuzz that
usage_in_bytes always had (and this is also already documented, see
section 5.5 usage_in_bytes in Documentation/admin-guide/cgroup-v1/
memory.rst).

TESTING
=======
This series should not have big changes to performance, so I ran some
benchmarks to verify that. I did testing on a 16-CPU, 32G machine VM.
I ran repeated anonymous memory faults and MADV_DONTNEED to measure the
CPU time spent per page. So + number is worse. I ran each experiment
5 times, with 4 workers.

+-----------+-----------+--------------+-------+
|           | base (ns) | patched (ns) | delta |
+-----------+-----------+--------------+-------+
| cgroup v1 |     890.6 |        901.8 | +1.2% |
| cgroup v2 |     893.5 |        902.2 | +1.0% |
+-----------+-----------+--------------+-------+

Joshua Hahn (7):
  mm/memcontrol: flatten try_charge_memcg control flow
  mm/page_counter: introduce per-CPU stock
  mm/page_counter: make page_counter_try_charge() stock-aware
  mm/memcontrol: check PF_MEMALLOC after trying the limits
  mm/memcontrol: move memory stock to page counters
  mm/memcontrol: add stock to the memsw page counter
  mm/memcontrol: restrict memory stock to leaf cgroups on v2

 include/linux/page_counter.h |  35 ++-
 kernel/cgroup/dmem.c         |   2 +-
 mm/hugetlb_cgroup.c          |   2 +-
 mm/memcontrol-v1.c           |  17 +-
 mm/memcontrol.c              | 435 +++++++++++++----------------------
 mm/page_counter.c            | 227 +++++++++++++++++-
 6 files changed, 429 insertions(+), 289 deletions(-)

base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.53.1-Meta

