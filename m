Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF0E5606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 17:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JULUa6kU
Received: by kanga.kvack.org (Postfix)
	id 8C9856B05B4; Tue, 22 Dec 2026 12:04:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87B276B05B5; Tue, 22 Dec 2026 12:04:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 790966B05B6; Tue, 22 Dec 2026 12:04:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5C01E6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:04:19 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D84D940F60
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:04:18 +0000 (UTC)
X-FDA: 85572242196.18.E2EDE0B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 2ABD514001A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:04:16 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JULUa6kU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797959057;
	b=fuTGlPxTxRUuP5blWS9VJZLzL3LLzs4rDWswU83ZRhSkVGefdpuLR6YdN5VTmLkSuLOf3z
	IMPdpnD+mw8vVLKqJVDiMFRB2MAKbNwi18JnBIB347QET88rBF+Xj30oGMlPkXuuTsfsxW
	k6bDkVUzfkwVnOTTNcmPYA1OsieJwoY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797959057;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qJZ1eLQZ2VgW7c/5vStMw8HLQHNvRTXKb+sbhs55bZE=;
	b=4BXm+Jh3p6+V6lGnFgzS8xqq3/vYkWwWZM14UlzZ1pVEkzbEWZUYgQPpuUv2/g2dsxhzrf
	3PmQpIDeJxCSdg5r4wknsoUrru65DsWnH1Qhob3Ufo5s2kQ6z5LWZjlumC7SiA5sgjAuwW
	4xkfpZ68yftys+xR38K6KUA8JCrcMtE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JULUa6kU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45C8F40DD7;
	Tue, 22 Dec 2026 17:04:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F310E1F000D9;
	Tue, 22 Dec 2026 17:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959056;
	bh=qJZ1eLQZ2VgW7c/5vStMw8HLQHNvRTXKb+sbhs55bZE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JULUa6kUqs4fAx/vFZ/mv05Q9iPTZccrbATEoS/tULZleTK0vXw3K+Z7/L39r5TXD
	 rHxLktU/f7BnRHXCTe6+/zyFx6FIj5XIxzGabbCFc/B9Wz+cg+Af6GyIkh+7TwE/TT
	 fBVldwzpW5N6TzvFGbwORF39FvOxwTptDhBthiF5iPvtKwOYjrn6JJvgioN2+3dmqf
	 ph951INSsITjzsvojpF/eZKITx3k7xI01I8qBSaUQkH4fL4iT6NmbXu8mc8hMPG1va
	 OSUOk74TDHuszoLgfmXoHywsaDlOV1XRAHzETjlM8gOOQ0JHA2h2aXT8Bb0qaNqle3
	 bQnBQEvOpb9yg==
Date: Tue, 22 Dec 2026 07:04:15 -1000
Message-ID: <eb89cacf9176ce222face4a6edf2a04c@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Xing Ma <maxing.lan@bytedance.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@kernel.org>, Jan Kara <jack@suse.cz>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] memcg, writeback: decouple foreign writeback from mem_cgroup_css_free()
In-Reply-To: <20261222111737.1276827-1-maxing.lan@bytedance.com>
References: <20261222111737.1276827-1-maxing.lan@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wdrobzm5x8c1mffax8wmfe44wh17zztu
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2ABD514001A
X-HE-Tag: 1797959056-467895
X-HE-Meta: U2FsdGVkX1/MfU6sT3bg/uUEQWLCdCL10/vw7as20+iO4cLpius4oGzb9JhI8+m9F6/UX54SGUGxD5ZoSglC6t8Gc5me10h6CEVyWG2H4VXhoH6bqqk/krJmwvwCFMjkA7SKxOyIidZcsgFEfG42L49NTdYo4Rz1dwpUQAm4FpnEFtZ40bLE+QHMwArIisi0UbzSSUKg7ggb0W7a2TOANbPbTm93cfduaBerThsRcWXgGCuaj6UO431nUWWciHMPud1glaEJfreAbUQVm2hVj/f5xqZjrGS8jFRqlyv76CE+aqy24lqz0VGapSNIbHxKxuXM4TB+4bGnZ1urozjBcDgnqzdQ4pch38W7rfObIoQ46TbU4epSJmhwpDzMp/z0t/Z0W3SBBJsT51bljV3NUOwWTcVbYXa1IoUNWbJ8AtVtmbHNo53Z4A6MZOEPJl2rPJKuaZh4TE/6PfdD9mgBIV9QIV7QY3B6wnFFW+iOGleQUMVI5EcoPtvwmR80cac9IHMA02setd7SAzUd5gxlA9iKQ0mM+dPP7+jF/88xJYpDXpc7CVUh/9F2kGQf+VnBA7Z+yO9fDVrzmnX7SL96/Rl1g1ra5jJsINZvChmNPdnsppC67aNAjS10Z8uTnT3bQqEGdy1glj14/cZHSKf7N5LD2aaDk1VIg4hQ9f3Ufo6Hgd09EL08g+fD9geXliV3EpqYRLGFwCkG2C66p/asccLM1uSw/Is0B2gAekQ3ocFS7/NXf7TOknRIkaT+wEc+LCXbTTC3/o33cs4BqEMgM11tVo06mRw7xW4dILt0xNXwPaGL8bWckSPJIVn+zFIQF8Epx2pO+PuTC+0v3Rc0Anh9HPX8xAqoaKiAWbiQNpLynZYSYbGYBmcf2Glx0AalFurAx5a+neSYhEvxmCMnBBtbbhimoChsUalt+1EJv2omazMwGrDl9pdBP7drq6IpfXK3AYG6IeOdw3Yvc1i
 3G73gW82
 G1Wtl217BGVtqQBT1G0w3pnpnp9TyYCqv4OvpHDYdtIzB99llRjYk8SZrRiEM2kEdl+NAy5u7RvtO6MaqLYxjLuZAu2c9A2FaAu3NOvnw2nXOFvGgUxksSuJcry6NE5Cjj8M+Dq+BCBkUQDRwce67NBMbE/92PpbbxLyIDyxvMUIpcnoAP0YtzPEeHITc6KWvP1Z3nhNcvx7gnrqiz3iXf6SOsHgjFmr6bgpJbFmtFQsbjghgl6qGtguLSm2wAlPZSueiehMPmw34LOhEm9GcFmgEMP8tqEfuKvqAOvaxeqybd34NGNHwAvcJdBt9qiPlRlZwDt0LpqQRtNhBfq4PgH8Zn16CSJYqbyfRxGZ5YYMXyHcKKWsybxNI9O/nWPlMiP88Ay5yMzkR8aAZA8xCVQRTd7a6ttllNqCisUJBxaiRIwUPqDrce5mF6C30yDEUNV6sZt/bqgtvF33hXrx05E2Ej5DW/fOvR4aoot9xuGwFt77a+JcGUGFpiEvANfbX1vTqqOrYNZ0bDqTpZx2iregang==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Xing.

On Tue, Dec 22, 2026 at 11:17:37AM +0800, Xing Ma wrote:
> mem_cgroup_css_free() runs on cgroup_free_wq (WQ_PERCPU, max_active=1),
> where it waits in wb_wait_for_completion(&memcg->cgwb_frn[i].done, NULL)
> solely so in-flight foreign wb_writeback_work items will not dereference
> memcg->cgwb_frn[i].done after mem_cgroup_free().  When the target block
> device is slow, throttled, or stalled, this head-of-line blocks that
> CPU's cgroup_free queue (and across CPUs under multi-cgroup churn,
> stalls multiple per-CPU queues simultaneously), delaying teardown for
> unrelated cgroups.

Why does this matter in the first place?

Thanks.

--
tejun

