Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1D8E606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SszsaEf/
Received: by kanga.kvack.org (Postfix)
	id 2C1486B072B; Thu, 17 Dec 2026 19:05:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 272626B072D; Thu, 17 Dec 2026 19:05:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AF686B072E; Thu, 17 Dec 2026 19:05:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AABBF6B072B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:05:38 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3112B1204A4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:38 +0000 (UTC)
X-FDA: 85555159956.24.B3690A3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id A151E140013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SszsaEf/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552336;
	b=lFdCTZge0mS3z8ddy1V0RkbKl+NRJSHiTY+ouS7OTfs6Ok/R3IENV89zVWENR+fpZtXieK
	cIxtBCaJRaqyVy9iHKrySPNHFPziqPgWY0NrAV1JJ36faUmKUe3tfXB3kdb/8ncqR6/KTe
	6qzx0MzpF5o0uxPlbDAAt07RE/4x8CU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552336;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mGBTR6Z6M4vRlfNA2qyobck29UOg6ssiT1Rq/HL3WZc=;
	b=t7cyVjTNgaoORmmfJz29fYntOVi1cfTNgBcmuXaYRgZHHyPKAiIJuYBWhWyDK7cUMUWq49
	gN6AFwMqAXV3DSq3W/7xnq9Ra+QB+Y6AK/sDt8T0O6pi5QlzRyWsohKCoekSsW8IzS+SDw
	gzDIST5Q2asth87wNsiCDBAru3DiRVY=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SszsaEf/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BE356133D;
	Fri, 18 Dec 2026 00:05:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3681F000DE;
	Fri, 18 Dec 2026 00:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552335;
	bh=mGBTR6Z6M4vRlfNA2qyobck29UOg6ssiT1Rq/HL3WZc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=SszsaEf//tSrKYge6tM3/rgWF3siYRZfDQPj2Mb9Fs73D0GCFQQOl8ksQQo2JFAIN
	 kI9esV0DoNH2XAaRlKx7rmG7bNCRM6y1ykMt+fz9+oSb2Bt4JF7mkYF0ThsPfFRIUR
	 w+YqF6MBlVL/ucTV70uID9zvAbA+WGUwqFoy6LNcIXHgE+QksIHcYYb2xfXQwPRhCV
	 Pj+WbzSbTVpfyV2sOOqgZ7Vm4/qqMelK7bym3mo+co600ZcDSdNZDkgF6+HMj2UL1Q
	 vtPU4ZDn0xNwLs1ljnQetzI2uc09tzcE73BEjv/iCPlGPUD69n4NbDTbc1d2pRmzk+
	 k7n3oUQqRWN4Q==
Content-Type: multipart/mixed; boundary="===============1667680917375280507=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <37dafdedc22f02c48a29fd7a61d254e0ae651951b4df0368bc5c4013d0a062bb@mail.kernel.org>
In-Reply-To: <4787219a9d77118d9d1d612efd9a1bd59e36bd22.1797549893.git.bgardon@google.com>
References: <4787219a9d77118d9d1d612efd9a1bd59e36bd22.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 19/36] bpf, preload: add generic bpffs map-preload registration API
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:31 +0000 (UTC)
X-Stat-Signature: ugj13w9dhwnrofpjocd71ok9xr45io73
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A151E140013
X-HE-Tag: 1797552336-195160
X-HE-Meta: U2FsdGVkX18YaELxyc06msnfU+t41vsQgJToufwNeq2cFAyrF7QsNRJYapv8utaQTu2rJot/36uCdVGVNFo1BFRaikSKTyeXibZOk23GvbvYYIAD8iv5ABRdurZgphcTJupWouBcNis8c8hf7fdhAPYyUS1D2sCWrGPj/03Mj0SQjJHaUw1AuJY+kYnHtcxjtinsD8/egNzcy+zRCmQKOM9GzBOKvM4a7/3itxfoy8gd7bLS0MuHzXefW6aKIv3f+SThvjX2yxGRTU6NdSI36S62uaK76d+NsVlHnFcwMUQp9nAgbBLxHgvilpbR+HiGVRYtUJuCKvNG3j4WQPvVTK5i9QurACRKAozskXUt6L8VnIkMyckjfDBMNsDTTlgbAkQ7+azPkjwI+7iIUTykCJ5AiMV/b1bNmqU9vZ9ZpCMCrbQTpEGCjGV8hDSDAJAeKg16DJ7XwFAwuonMQyo9GqKudmElLIXmWgjCOgGOISE1B3AX34pbDOHXG5PNmDcPdoUHVIih+gSLEkd+PMO0OsY4TjP3g6Qv2kSTP55oedz+WnN2OmwkGAq0ncPfNv/RhbqOPlUCQeyjRYZk0ASDrBZq88x3Vxv37fRRGx/YtFgHA5FJoQXwLkWXWDnUSmlR3+1P7H36o4RGnI3bYWOp/zVVPYMyxXuMimYSEMIHOwXv8NoZKveWBizrR446ErTbZo6IYhWrPDKYgLwc6mapBqVoPJV5kUpoDKbp9rvW081QMCqDXniU+L4m68a7S0et8Psy8CxLfxfaS39WTAlKdSrtnbtFxRLlY0a702STkvAS9PssyyJZv26Qd3vFca/S5m9yTitv88VDxZsUPmpfBZBeM618wBI7TrrEqAm+flrTp4kNpedTHJWe6ZkMKZei+LaUPjk/MPT2d8z+BAP7ACG+IHHYuTlVW+pUZBaHaLY+spNY79FcEyaWw4pzxeXrv3WG6uZazhUkcKIZeYh
 ypKEuonp
 Uq59/VGhIKMwD3T0qzhWQ3lTDdFB4zxzZW9GInSWZ5CZHNqp0sXCx/dcDR/p6vDZPSPgqh5a7EIhy0Ee/buRCZY8UrtxRjgjNIoZm6mXVpOBPkSmnkwG1mJAibrj0paYl6t2YyGbq5Lx6cRcRe3uimP2naVSO2tvkegjCWg5JWZDSRn6+6fkoBRcVUffM28U0+RxtllExzdsF20n8CffsJ6cyQvjdb68FPqMIehVA23vKIiWV5+agmyjC8BRYAcvppbNULo3WcU8z1DUdIaMlh++stdONRhWPEUm+28RBmJ7zB7pgo2NWH3zV6RcexD8YvTH+9rC/qQ5xX+lnhxJ8de8H827a1fIhUPWka4gH6EosS1AnFU/akhxCdQOK+m/oMTU4VpkQbsV4YeBvQiQqU8JYO6/Nu8M2oQuZc4CndfLSdyt8ekkYQptNHYquO7vqpUyDerqWDAu8rLchq61ok7UxRQC0fZ+7X/tmKWZtAKkVCk23UqEo1pCrhuSiUrf6MvcwqUdDg3s0rxNMUPCSpfAzA6c9kGYgl3pViBqTqQDWOY6u1MzV3kSItyezPRtOmojJLLNV1l7GeautbkIBXHE9v46rUzbbPSppz/2IBlEtXFljKmz54vp8k2jASaQDFm+sl75pGwrWcmGIggw8wkKJkg3drQyyUURwfNeloFJnUXWWW0bIpWQl2oyJ6FcQC4VKKzJxd8sznm5T2hGBWi4Hzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1667680917375280507==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload: add generic bpffs map-preload registration API

TL;DR: Nit only, not a bug: bpf_pin_map_in_bpffs() and the per-map loop in
populate_bpffs() nearly duplicate the existing link-pinning code in
kernel/bpf/inode.c; could they share a helper?

> diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
> --- a/kernel/bpf/inode.c
> +++ b/kernel/bpf/inode.c

[ ... ]

> @@ -493,6 +493,21 @@ static int bpf_iter_link_pin_kernel(struct dentry *parent,
>  	return ret;
>  }
>  
> +static int bpf_pin_map_in_bpffs(struct dentry *parent,
> +			      const char *name, struct bpf_map *map)
> +{
> +	umode_t mode = S_IFREG | S_IRUSR | S_IWUSR;
> +	struct dentry *dentry;
> +	int ret;
> +
> +	dentry = simple_start_creating(parent, name);
> +	if (IS_ERR(dentry))
> +		return PTR_ERR(dentry);
> +	ret = bpf_mkmap(dentry, mode, map);
> +	simple_done_creating(dentry);
> +	return ret;
> +}

this isn't a bug, but bpf_pin_map_in_bpffs() looks nearly identical to
bpf_iter_link_pin_kernel() just above it.  The differences are the mode
and the object constructor (bpf_mkmap() here versus bpf_mkobj_ops() with
&bpf_link_iops there).

Since bpf_mkmap() has the same signature as bpf_mkprog() and bpf_mklink(),
could both callers share one helper that takes the mode, the object and a
bpf_mk* callback?

The per-map loop in populate_bpffs() also repeats the link loop above it
(take a reference, pin, put the reference on error).


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============1667680917375280507==--

