Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41737606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 09:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kR9XXcb0
Received: by kanga.kvack.org (Postfix)
	id 69CA56B00EF; Sat, 12 Dec 2026 04:00:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 626606B05B1; Sat, 12 Dec 2026 04:00:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EDDD6B05B2; Sat, 12 Dec 2026 04:00:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 216066B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:00:47 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9A25E80308
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:00:41 +0000 (UTC)
X-FDA: 85534735482.05.6246DD5
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	by imf10.hostedemail.com (Postfix) with ESMTP id ABBEFC0019
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:00:39 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kR9XXcb0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of zhanxusheng1024@gmail.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=zhanxusheng1024@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797066039;
	b=20DofJ7cqvdvDvFhfOeBIRY5am3mobwPjTw+SJHlrtYQc4hynLZldVvHQu2L5F83SroyDh
	7AR/oW3O0xjIOzBUVPEfMzfIjXDg9ycKlU2YMSQLV2x31/zpsO5l5aiTat3HOf6Rn6K0FP
	yQVDD+4oTT9lbF3QpjcPQJqLcSHS4Fw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797066039;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
	b=UQC+f/h5sG2vTSzq+nQIeR2riY0dVVxvz6A06yPL6A4DMZg8OYEex4qNz3kcL7paaLg4Bz
	xo5UZ1v4/HaBa8XCebY7yAj5uI3agqNBFFLvctva9JNIrMosQ9WV28bf2iJ1xavqfld3es
	Ua5K/otbx801Fms/sINExSza9XKk14w=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kR9XXcb0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of zhanxusheng1024@gmail.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=zhanxusheng1024@gmail.com
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so1275948b3a.2
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066038; x=1797670838; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=kR9XXcb0nb7nWNAWo34xT279YkVnIrt4f2V3Dc8I7mMt2U8E7bOgsvyOmzfa5BbUuX
         MLMWyUqias2hFMR3mSKDUrmKfvkg+O/3xlqVZ39bTIrxg+w1avVFGOFenYn9z4EtQrcT
         7DI48oXV1NiNPA1nrkk/A72ZB1uMrnVZKaZKRaDC4vWz1RA+/L+ZygNbmeqqSPl3eOiB
         K/cznxtCPgQTSUG0Yba3RKBBhidMcM+aSpWlBvC/ff6ONtmPc5bhbDWKDBbi50sXXIvo
         x/kDrcsNDuDLNzFERzTBMmvQJyWgpjE2iFAvJyac+w1QEgbuKOrd62tb1YhHr3ToATKL
         MQvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066038; x=1797670838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=UXvTsKEPhUmsDldE1Q93MUEcz4sNULGYqZMKZWTGUMT4LzYBAEDQNL8QVcV1bjexd0
         eMivJHHOcKW9QV8V7E1KJaO02aXwMr8cd8EOvFMIdCUjkUXvG6IbzQvh+JtNbaZQJXc+
         ntl0rxB9zGY6f7sVjx/NBn0V4fFb4k9St+snCY7/GGg9aYXEG78hjdRTDzDlSsgpWJPA
         bxG+D0u3Zc7tXnRmh8rhl9/mNkipqAVAtanScGY4YXcdm15lV1atOFEr2tlS+veG+Jw+
         88aVkxkWbxB0AGs6ppDpQMoWXkhp6fE+mE0IR7VZIGQeyOPzaFlN3fRWzp6Qd+YLzplv
         2smA==
X-Forwarded-Encrypted: i=1; AL+hErHVbbsC0kek6STj7e/3fF7TO2W4pDABGzsgJQzN+uHTVUMknT/DDwLMBPQETVZ//xycCdDb9AYhbA==@kvack.org
X-Gm-Message-State: AB4q+uGK37QM8xv9H/qW9rZ2Nng0W4IQEhEfVjUBLPPT4ZsVbtYJgIBC
	4CiykOZX2ET+1FSqhrRdiwfEu85Klhe0kCGkS0o69cMEwzKztNzdKfYh
X-Gm-Gg: AZFdTZe8L3S5Oz2P9ggRVYBVps963FiV/QLcYWA8pllAnXEBfAF2Y6gUFLNnBp2atF0
	jMblMyxEgCiMCYPcuFh//Yvwcu4wWNGug9Z2UmgdAGdPRM1JU4icj/vTnATgaw5k6E+G9cxw5Ea
	HRsNY3/E0ltNXR/qWAM36g8PLO/WUj/ZxsELhJ9MtLe6QpXU/TM1wtViLB5uoWanE0FSHrSS4Ea
	2jxGeeJBJcUcbGzZEwAwB4XGBzJg5xqFlzzoga3poGbl17ar02BoDgbj9x1eJ15hKAzYz9tHWmo
	jUExwZJZgaiYzV6BXtKXiXgk8nj6FwSTIrPkqFldS9XJHGXLMBVaq7kukzVl7bqxpFWgtsCw7Du
	kC0p/6gjNs3tXJmv0SUBQ3AYmd74s1LykW4GfFXD0Aq4+GFwYgTD6//wyvIjUe+se6VFuHekGG0
	ZrAyto2NOlbkuuha/WBMdbC7ktHU0qXZOWzeZr9UHRo4IPZmdzSdJWOJu/jQyYYRT22b+lkvIBx
	F16J7bx5qs4ApszKAcSW71HC0ocpes7KHnyicfdvKUNgo3fJVDKbHtCbsSI0j8cbpHMRFGwSaB1
	lp42UZ2fahkOiUYZNUPfySVBZ+W9sAkDvoQN1ZclfvIzbPhbm7jM5RhAEH9bNqwl24w=
X-Received: by 2002:a17:90b:5247:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b8ea001e14mr206847a91.24.1797066038335;
        Sat, 12 Dec 2026 01:00:38 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm4495919a91.0.2026.12.12.01.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:00:37 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: tj@kernel.org
Cc: hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	oleg@redhat.com,
	zhanxusheng@xiaomi.com
Subject: Re: [PATCHSET cgroup/for-7.5] cgroup: Give processes their own cgroup membership
Date: Sat, 12 Dec 2026 17:00:33 +0800
Message-ID: <20261212090033.2034608-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: ABBEFC0019
X-Stat-Signature: ueuu18mcrpsqerbroorieouxekcsxyy8
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797066039-380587
X-HE-Meta: U2FsdGVkX1+5EWAAKLlAEOJm9RUclhrLGRAARRLpyDj4B5VunnF0vGDbhrWI8ft779NoEezDPENwq8COzRZOYA3DQCafiazdgRiDdceRS8556Jyvc7t9XLtrrBqBrbMGvmUJkII5+nyCToRX+RIAW4M0PQKW41zxN5jvLPVNWnlHKa3IwR9MIsMyh4Qex+hALlBKCPrt1gG1Ov9IKwWokLSiJM21F4MAJB2c/ZYWXMTLx2gLw1lNoKvz3pfGC54Wgv6kIXtW4A8j/vfaSEZfOgK8I6E2N64BZMOYkho3MEH/lYCw8mD6cwTp+Vo9KNSLzKFI0KOXXnjuZAyh8Bsh4yDMlad3Lui1Vyk0EldSHEXAMhSzdsa1ajWAqRRPt/YsfKwsakHXt9awNsDx+ifiGWZxgQoVNIN4gPzFuoVMQn24fv5x/oyWGPAx3SiwBUXUoYIiOls5kG42lj2x+iWgoV0qpdL8+DaGpz0O6ilvKDhbfa6M8tBXbSBjjsL6LfKuOkiFrw9emQfWqZNcHlfdONDmLRC/3Mmbr15rKNEdPCJFk/9ML2gd1mb44JUssUO1yd3k601gMTTKlDMD9gEjDLxP8yYE1YYOwijaGukZwXigt4x3cq07jfTYkRlF5n6KhsZyJbs8IsSFCU9r56b3IcuVPEK9/TSqVgcs+Ygf7Jq9bTmAy42jrAXrdK5Asi9+gJCjyxEbG06ewD3gJ0culh3VIPtZasbITQ0rqa6tvpHw58GfxfryUfLT+CiJaZ32P4Xjxqw3bllrwn5ZTHgBataHGzUfzwm8HDEMtY/TEBRFN8fr+hU2105LqKiaa8BD3osAKkUVwLgg9gpAeeCYTiNu15ArgES1icATjNJcmgGAow4Quc322lW+gC2Ppu+87v+4nGxBNSWyCAsF+E0SwuOWQOkw2Eoon99kXFzJ4LXTewrAM43s/CVTiJZYm4Q60+89lFKEVM1gy5i+nOL
 yUE0RRpq
 jlpSUS33HPBC/QH+djJxmjohvuCSUlPdmS4HNtEBTBYI3QIarpDcVftlddcbjIDr2MM5PC8pAasLdJEmh62RUG7Zmmc3X/MvcPPygRP+3mpe4PvB1n4JhuPD9qKDk3EosXierfvEiO/28l4L0htVP6yXSQ2Z3V1MtOglEZKJvpKR7U5Vaob+cH0BTifBafEFBbfHqUGIrfsVczoI002+V/uN3NFNXe2l7JkiXhU8hraVHXzh3XhVkHXiavOb56IDCqxb02LMFBXw90Vn6K5QNHS9x1wCQ5h9eOXmvx6RyzgELOw5OfussNt/BFAux0LogQRKwE8Hjtd757ww90jXEVfi0fhQWyNUV+o/XM+IjlP+dMcZ/hG/vDzIJ54IallphNzg7OF+0MqIJhhhEbyh4Fk5dIRbZ8G+qQHLau8a1s5irMbUn005loO35zzEmIjjxYUHhih6QSilDc06Oa85ZeqLvFhiZDDqsmiH9TqRpNq2YpQxTm7tUYceFRmGs8cYnNDlCA0wwCh2bJgGM85tXkL6i6PMlOgqmI0ZozpZh55PuEHILntUgVLn5yVmI418lpxzE/IPDQPn1kn9wa6lWgY7JBmNoPvCkQC0gpXoEat8dq2Xz56ZdF6EyJPc7FxNVK61ZVxAAFdKsnQN4/v70tFrGGTSPo+uUGwNMUIjxtjGpqj0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tejun,

I ran my tests from [1] and a few new ones on f7169534fa0c and on its
base 18bafb4ca447, in a 2-CPU guest with KASAN and lockdep.  The
process has an exited leader and two live threads, and one thread ID
is written to dst/cgroup.procs:

                                      base           series
  dst/cgroup.procs                    empty          lists it
  /proc/PID/cgroup                    src            dst
  OOM in dst                          no victim      killed
  OOM in dst, oom.group, another      only the       both
  process in dst                      other killed   killed
  OOM in src                          picks it       leaves it
  test_cgkill_exited_leader_migrated  fails 5/5      passes 5/5

Also with the series:

- When a non-leader thread execs after the move, the process is in
  dst before and after the exec.  Base has it there only after.
- In a threaded subtree, /proc/PID/cgroup shows the thread root and
  /proc/PID/task/TID/cgroup each thread's cgroup, as documented.
- With del/ delegated to uid 1000, uid 1000 can move such a process
  from del/x to del/y.  Base fails with EACCES.

test_core, test_freezer, test_pids and test_memcontrol match base.  A
150 second stress run of migrations, controller toggles, exec from
non-leader threads, cgroup.kill and reads of cgroup.procs and
/proc/*/cgroup gave no reports.

Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

[1] https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/

Thanks,
Zhan Xusheng

