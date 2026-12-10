Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79F4A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2XYQsKd
Received: by kanga.kvack.org (Postfix)
	id 30B536B0651; Wed,  9 Dec 2026 22:10:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E2C86B0660; Wed,  9 Dec 2026 22:10:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 220086B0661; Wed,  9 Dec 2026 22:10:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B49D86B0651
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:10:15 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4C09FA0604
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:10:15 +0000 (UTC)
X-FDA: 85526594790.09.978650B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id A17562000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:10:13 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i2XYQsKd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of patchwork-bot+netdevbpf@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872213;
	b=n1A5aoEVIphOWNqO5+f76kn1Lg+wdVa7zl3HiU8CPgSsdC6yD/1YqUjwXbMHi4Ow3Las9E
	gSwLAba0RecHG81CBB+GaOm4Cdt15q51WBeFwKww5ytZaoCPrtJVBh6aTMXZoVg3MU/RGe
	DCXzk8+Acwd2/te3e/F1LWWZJjjFKp0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872213;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2yszxzVTRzQdVvTBfSQIb9YQPeMgGI2zkKSxeWUGhrk=;
	b=Hn+QG+4V50aI8llSGK3x2n3hLxcRIK29Z/ffrPC5oQIyaOkMS5RGvAFBbT28M3wwaxXnV4
	17v4KgKZDAa+IoQ/J9namGmI0Dz6XHuFduEhBPLvnGm6pLco7WbK3MlwSQk3q73HKd/kQY
	TIoBYyXnhQLiOc/A5zOcppTGmzIkCC4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i2XYQsKd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of patchwork-bot+netdevbpf@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C97294351E;
	Thu, 10 Dec 2026 03:10:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A34281F0092B;
	Thu, 10 Dec 2026 03:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872212;
	bh=2yszxzVTRzQdVvTBfSQIb9YQPeMgGI2zkKSxeWUGhrk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=i2XYQsKdIy4y5c861YBB6ng27N3TsGklXYjW4DgiRjpmP5W8gJvTqC9v4CnR6WjHP
	 Vt3poOVAWopKm/e9EpCt1IFg91p2NBvDp8fmPNEK+jKH018mXTtEM0MD2WTboa3xgZ
	 o4L0YCUG4lf1jTU9i0d0owB52M1rXh/jIYPcA/nUgwZ5KT0lRxWVtAjW+D3g9r/O9D
	 vlt7omINnt+8nbDsHc/+iTGVMV2iEdfXT+lDT2R2Y5JpxCyWUW31OExqOl1FM21MUb
	 Z8VI7Rz/xIaz1WjIcUCchLbLvmvU4HfUCJbuawL8wFRTtKrz4YD7c5cpNcb7ugxt6T
	 VX0l0HBdENYXA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B34380AADC;
	Thu, 10 Dec 2026 03:10:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH bpf-next v4 0/7] bpf,
 fork: fix use-after-frees on task pointers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179687221114.2793291.6741615734093784385.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 03:10:11 +0000
References: <20261208195337.14861-1-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 Felix.Kuehling@amd.com, riel@surriel.com, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A17562000A
X-Stat-Signature: qpx9kdfuqanjmbfq8b8u1n97wzpjf4p3
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796872213-327831
X-HE-Meta: U2FsdGVkX18e0CIV2w3+XDnwFmhp0OQnNc49jDGXgQWc3KRNdCeE4Uf8ofONDMIrRkqU9fmAll+lezdcMEEt+cohmkUbKzIEpLVGEydyZzLcRarnZkXEnfz826TW5d7TdFlsg3u/tbHt6OMtOiGzfY/fw28lGxQVt1PGuOg4of5om4hV2zf7XmpemhoM0Tn2ZSx/lOwTtI4k7Iua5DWVF0JWxbpBKZccJoGrY7fkNPSMFpptHBLLhykYOwRyFGu7rmAxxv7XDfkd2Oc4LQMdFJQViA9wIehC2qGqNuYYjESVxJ0TF1IX3PLYOJZz1HvlbO9FKdKC/TAHwDEJSmYnL641Lb+bIdX2H531Ua0H11t3TKyIVhKZSTrHk4fhAfLyGbrLsoIgHRfBeoU7+0JHKoL+cQz457FiuVoWd1Fw4a1r+UWjYhqmpl4WbMwcV+GauI/IAAy0unumBfv1NTEoh/r0somDwwZGsxcTtVv01y1SOIWUyZKWeY3fwrK6NJQPkvabxi/cQ53GiUZv7yYnLy7D3iGi0FtQMWOYzH+j93lc9t2SL+JpruqJ60CK2eaHjAzrV1ppvSQWL1OYl8oKVkovymbcQy/GU+pVcNdEHDGpbL4DgfeKgpiQQLFOXmMzAE+cfiwJYlUECRvDjq0Gc3Mtax3JSG+D/fyhES++x5lcxfIy/I9Cw2otPtHHmFqFXM20aTNoSfhPSloBxhWImhxoNXXgFhTLa+Ze5e/G12WHtutUYpsVCJVXyot+kiJceMfel3MdRT8PqHWalSY/rGOXwlxR0pJfsPXvtWytoKmaRY2/i/R6YGqkM6NoNvAaSX4AT3vwUc5adtNjOhfK3P3NXBeNi2Njna0P5jULf9Q+xXCamvNgIerB1WsbL9UaXywuLnjAefcKQ3uv682SfdKsBARAuqHOZS+NB8d/QPoG9ovXSxNQKJBYE+8kB5eB1SmS4tJ8G4XYkVE/6er
 74vV5s2N
 Ho1q1UCXXnWmB3Zz0T0xW8XhJJoR1qgQhfSokWeYgc/gXRLptTCQlj/QxuM2umJf2G3DQ+hnVTX3rNNI971mby5pLBmEs5l+xCtTEctrWC/VGF+gBQ9VsOjV4sdPtOKO73q0wtr6Hd5PNydKB6eV391UqQ0KCF+sTCifgdaaPaDVjbwnldKEZShHBXlvnhuv5mcI4Z/rLCXS83Ec5XMPnaf2vOd2kDtOAPZxJrFaadr/lA0Vtvs79fA4u1l823y5EVrM5I8/zEAzxHrSUK0s2wL6TsD5Im1V9x5lXFW3TeMnarpWDWf+bBr7SXvV+U/KiviDxJobChvStFsAyDSJpso+CNHVDQnZkih/IEe+eXpy2Z4+YlrbH99AtJcMMLv3do32Tl7fx+mL/ZR4ntJswf/z0E8B7bC+pHfoYXHrkwbUvE/eqbgpoz5UU4m6hjpfxLzxahvv9Ixz4k1kc0Sfuv6bbEUv/fqwexxUXP0r5TijWRfIx0xcz0th3LwWJdy3bWmnGvYmEWn2bFv84m3UWk8zZbFEeRsGT9crBlpHO8YIm3GIgr29BKm0sBg2lrKW8Mxa3kj/41KtZJacXmKlAVdI95D2G/03KxHg4u9OaZ17nwg85jC8wpBqqkFwfgaY3/ZXP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue, 08 Dec 2026 16:27:49 -0500 you wrote:
> Hi everyone,
> 
> This is v4 of the AI generated fixes for stale pointers in task_struct.
> 
> Once a task has been released, its pointers to other tasks can be stale, and so
> can some of them while it's still being forked.  Patches 1-5 fix the kernel code
> that trips over that, and patch 6 gives BPF programs a safe way to get a task's
> parent.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v4,1/7] bpf: don't let the task iterator reach freed tasks
    https://git.kernel.org/bpf/bpf-next/c/7a5b6f89ebd9
  - [bpf-next,v4,2/7] fork: make init_task the parent of idle tasks
    (no matching commit)
  - [bpf-next,v4,3/7] tsacct: don't read the leader of a reaped thread
    (no matching commit)
  - [bpf-next,v4,4/7] drm/amdkfd: fix exit races in kfd_create_process()
    (no matching commit)
  - [bpf-next,v4,5/7] kdb: don't read the parent of a reaped task
    (no matching commit)
  - [bpf-next,v4,6/7] bpf: add bpf_task_real_parent()
    https://git.kernel.org/bpf/bpf-next/c/fc489ba89a32
  - [bpf-next,v4,7/7] selftests/bpf: test bpf_task_real_parent()
    https://git.kernel.org/bpf/bpf-next/c/f3e0605bdef6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



