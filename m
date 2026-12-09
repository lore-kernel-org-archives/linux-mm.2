Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01359606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlIiLQx2
Received: by kanga.kvack.org (Postfix)
	id E76BC6B05BF; Wed,  9 Dec 2026 18:56:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4E6E6B05C1; Wed,  9 Dec 2026 18:56:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D647D6B05C2; Wed,  9 Dec 2026 18:56:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AE1CE6B05BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:56:41 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1E5A41205D3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:56:41 +0000 (UTC)
X-FDA: 85526107002.25.FC3DE83
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6CA6440004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:56:39 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HlIiLQx2;
	spf=pass (imf04.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796860599;
	b=NlZuXoy95pf2b5R3adRxJCGNYQ+BwuLy4QNFOhnDqfFUSaEn96Smr9j+JwfDTZO61s6uVL
	AAJ0iC0uC6W/EF15AgbjKJD1AEJH8bqU9YCg+Ab2nZ0TAVwFI8/241x0X9ln/3Gaj0LOyx
	CF+k80xYfga+JKxcm6RRuaFtXbOrIc4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796860599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tmaVHfz6t8Ydl5CNkSedCHnBqExwdGVujZi2Et3GmZM=;
	b=E09QE70V6YNGgfcUdK99Ow+FKm+SIcPWDLdsZFN9TuLxnlHefHqDB1hOEMDPlMLEdmvu0d
	3NqTQt+M1iSEutlhS6AAVMh27XVY0IxwikO6QtTB67YSn6MC1PxgfA95ox51sVJ8j8SJ2V
	hmHxSO8HDfKQAoXfqxl1YcMJQIXVN5s=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HlIiLQx2;
	spf=pass (imf04.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A68643088;
	Wed,  9 Dec 2026 23:56:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07A271F00A04;
	Wed,  9 Dec 2026 23:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796860598;
	bh=tmaVHfz6t8Ydl5CNkSedCHnBqExwdGVujZi2Et3GmZM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HlIiLQx2P3oF8SzA8FlkfnUyzebHKmGzDkwzYeMqv66R821S38maJYbjNFRg5EeUj
	 vtFVB9N1X9lHoNgkPGxQecfNc8EJBiNbDdX2pElWhHh4zr3HsvcZJ+yqvrMa/t52qh
	 TpIq4kUi7+WhxOaBQ+dllc9fHAF6ZTj4TPp+IKU+Y2uKDjlykbf0iMECxxt2/l+khQ
	 FXGsXxoHKyh7PP5HX/OL73GODsDe4ct0rIa78Z5olyiHZ7Oxq7TrH15ntLrMYm1hTk
	 Z+wpdU2Z4qxkLnTA2MSW7ugIzwcihOiRnEzkft95UA2usOtYGr1e9TyB26M0VZ2gbG
	 zaUI9NrzYiSvA==
Date: Wed, 09 Dec 2026 13:56:37 -1000
Message-ID: <4ab6be5d4416b652b8b9c78bb8af994e@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Mason <mason@kernel.org>, brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev, cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] introduce signal_struct->group_leader
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org> <axWGOnzsTXMjcyRj@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6CA6440004
X-Rspam-User:
X-Stat-Signature: tqiz3osqcyr3pkuwr8manptoi8thtzsb
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796860599-519717
X-HE-Meta: U2FsdGVkX1/CyKEJ8zNCW5xETT13XN8ZcfvvdKtVqA/FYlnIksAUY4xum6Cc3I5b228uikTILSUJ9nxRdoa7Bg43BlAC+ybtYX+83KN15E9xTHWr+MapNM26UG6/hnqE9Aq/fb7yqvDCujwxUVjTvzE8meSKUqN+OoYOQXE6OBp438iIjF8mz0QBbxg76GHfKvqLcjLz/oSousRORUS3el06nD7HhGR8x7fR6w9n/a10HFSAoSJqilBZBDYPGjc0eXWCoumsanhVEuX2/DLRG2oTvrEOnZa67ZGRbc42clbA8nefoXKV/yEw9Oppv3xPX9BXOcx95i7IQNb0L2UYF4Tb6dXfH9wK/5fe4EvmWRxG4yzZJ4qRh5YYZzlNCjJd0wRc8yXL41WWHM1LH+lbl225tYGrXf6KwkFch8xi8Ut/ZbEohJSkWIdpkAs5j3qoT5JyVptxXq5XzWx8m8r2nuctNUgzBMEH3rviYNETTQZhFnfOD97NcJXi7PnnkZCVgoKpPjFsIzJb8N0aHQHvnK7DuZ3J40TapOpcfmq3oOUJjyQiYsfkqSRTtxROXPlwBy/L/cPAPfaSF05RhaaFY9mg4vVo3lsZnztAexgeeCR3HaFOmnQEY65Ata/Mh1UFiOwr6a+wy7sqqwQhtIP+FTqiya5rrgneab8Mvl36pfVxi/Sy/sfCDR+wBdXai+DP5zoJZrJrIW3X+Qs8jKOEzGcV4QyjdahmepUJE7ND3+oHlB1NZN9P67OMo4QVHBEjqAavfMzyaSvZU0JNCyJCginpIhy3hcDMdQRVlhNAwrZH7tLqqaOLHAkEViLiz9AsDMHokvQDkK3yuIJz2gG8bk4vvvOGmybIryJ1yekFNFfrB/m294HzaBn+cCZ29ZH4I4Kl9qnl4L+V40C2dFgU1OqkYLLCxmQBvbpcY8NC+cuiVsnRvQH2u86mn5V6BMFmQcmSIgZGIE97Nk7r4l9
 hTbh9BSD
 oRBUs+/xXLkVRB+TsoM8AhXHfonckSqsw6v3RMAdvrYA6c2mBRB21GlMjI/H0hQIJnkTTfKsBu4u0Bo/CtgbZOybyfTOLtUgJIIL4VgAt9/k5HinFy3N+cTGl2i/VpmZyYf1aSttf5n/3XZk1eZb6DTSXaTDvCXTmeEBGm3wbdOYrLQJwZ2SbllQEe46d77ucAi/+mCbbnaXFY89AikkV58ilV1CMhxMSW/vvCq1gGmXry41Sxb2Snfw2mOO5r/CKRx6Xc3KcSo9WJcFIXYEbO927ws/HCR5DmLtu8+03RGroWTU6fGm+IRT92V5/6PHzJlAWhTKB4DUtkXecmDMI1R82V7IJ4B/3jZmk58zn+IrHSGXOH3IEM+vWcp3HZrrLIs8euoSahUGIsaoRXK8pdTzWmYMLMQX709beyZRNBwTJQwAuqJ+qQK6RWvStoJtYGLkzyI7W+hKys1pfhe0nMY4JIhtUidVKXXPk9bSX7uMqh78nHFRsar1LjX/q0Mzb1Lnnk/Uke/C9+CT0u2YfJ0MAYA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Oleg, Chris.

On Sun, Dec 06, 2026 at 04:58:50PM +0100, Oleg Nesterov wrote:
> NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
> free_task() to ensure that signal->group_leader still has ->cgroups
> even if it has alredy exited/reaped but there is another reference
> to its sub-thread which keeps ->signal.

A heads-up as it overlaps. I'm working on making signal_struct carry the
process's cgroup membership. The leader stops being what tells which cgroup
a process is in, because that goes wrong once the leader exits while its
threads live on and get migrated.

- signal_struct gets its own css_set pointer and is linked on the css_set.
  It follows the leader while the leader is alive and stands on its own
  afterwards. It's unlinked when the signal_struct is freed.

- Process walks (cgroup.procs, memcg OOM) iterate the signal_structs
  instead of the leaders, which needs get/put for signal_struct outside
  fork.c.

Where it meets the above:

- Whoever wants the cgroup of a process can read it from signal_struct, so
  a dead leader doesn't have to keep ->cgroups and cgroup_task_free()
  wouldn't have to move for that.

- cset->dying_tasks, where the use-after-free sashiko reported is, exists
  for process walks through leaders. I'm hoping to remove it. That depends
  on how CSS_TASK_ITER_PROCS is kept working for BPF, which isn't sorted out
  yet.

- Both rework put_signal_struct(). If the last put also frees the leader,
  that's fine for the iterator as long as it can drop its reference in
  process context.

I'll post the patches soon.

Thanks.

--
tejun

