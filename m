Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D232606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMIkZzd9
Received: by kanga.kvack.org (Postfix)
	id 123536B05B0; Mon,  7 Dec 2026 12:57:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FB726B05B4; Mon,  7 Dec 2026 12:57:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 010386B05B5; Mon,  7 Dec 2026 12:57:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C281F6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:57:41 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3AC75160452
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:57:41 +0000 (UTC)
X-FDA: 85517944722.04.22A932E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6847740011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:57:39 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QMIkZzd9;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796666259;
	b=tumOjzacCgR3xwAekRcjbZd89qbLKrUXtndDfOianpwlqIbyQB4O5gfk7eTuSUBjKh/Gg3
	1tonp60D0MAVDdlq/qQSFuPIp8Z0a86A/Sn5W0/83MT5bDHnUai43r/COzuqSvpt/xEkwb
	tB1Fvmj1MQgoVY+T01EuG9tTHZxmveo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796666259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9HZqpO3xvpXfLQn0/0asx66r/YkXp/ibdZnG6Q/WahE=;
	b=tKoHyUReFmHPNxPVGu6ncLFCgWSYVrE7E1CYcakYaWvF6BHEvwEhpn9PFzMnno6Iko19oL
	gc4j1PvqzChzbAZ4y+4gGYZOLEQEDSU4R9CeUS7i1BitWNcj/YYIVPkkFw1xk2Kag3Tbiw
	sXmOAvuZgf3Tfj/5rlvi/cuaHucfxYY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QMIkZzd9;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99FF144699;
	Mon,  7 Dec 2026 17:57:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3DD51F00936;
	Mon,  7 Dec 2026 17:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666258;
	bh=9HZqpO3xvpXfLQn0/0asx66r/YkXp/ibdZnG6Q/WahE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QMIkZzd9Q+/1e6JGs3OlqQvTbMRQ3pamaKOz9YRtVvHuBG220ysku1T6kzi7/ZnKT
	 b0qW0y9BBn52QE8uTxFf8TDD/dg1qiBvrTEnzF8MQAQZ7i+ws7C5fk2RYxwVpHKlfy
	 LvFZl1lvTGi9sEcY86KFbpaWO7/yu2P39/C1dD9glJakrWejXzpZjJbYhF8iKGUXiA
	 cndblx4kLbca3ITyQrBuNrRrNgo/sgJAKfZexRqYuJGg5ATIWBJa7+cetJ0/HzHQNy
	 kWMvfZYlvJLgqKq5dE8ThiemBW1kFRdeFKq0j6H/3pwWcEcyzSOrjp64nQlP9N2sRq
	 7VyCyipbXFokw==
Message-ID: <5f23bcc7-673f-4bef-a493-0403c98e7bf4@kernel.org>
Date: Mon, 7 Dec 2026 18:57:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] mm/util: don't let get_cmdline() stall on
 file-backed arguments
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>,
 audit@vger.kernel.org, sashiko-bot@kernel.org, kernel-team@meta.com
References: <cover.1796349991.git.chris@chrisdown.name>
 <13002a6c2eb14ec996c921acb97dcb8ef28d7cdc.1796349991.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <13002a6c2eb14ec996c921acb97dcb8ef28d7cdc.1796349991.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 6847740011
X-Rspamd-Server: rspam03
X-Stat-Signature: 78kafnyxhqnchr97oye4fjfkmyphhjub
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796666259-898322
X-HE-Meta: U2FsdGVkX1+sWxn14k6m5bN0OgN/V4E7dOVnlmV9iDnBOxcgHCjCY8ca2UBZUkg/P0KNwyplItDN0As0hHJnRDyFgjG17gGujGzzbj2u3iHWtwHVQxA6cS5R8Qf44qIXG8SlPyW244fFCA0Ig8jcY0uhTTjOdJq5stGY7oanqXVXmv0Dqol3eqQ+Sur1bsmVgY0BX4Jk0i/hSvAoJSGmoYF+/La8uiVdbLYKWMA5htsUydCZU9m/RDgcHR9LtaHp+7fle3WPuFHng4/qa4H4zEGroODiCL7fQZ4t/P0iZPytHlNaAGXGxfMWkSwzObMRgF+QzPKQfg7BS3cimo+zJrGYJAT3iDMOT8d+3VpAKdOvJodrbmaJga+PUTfx0B/xskb4MqYfMYylV3yQXAQvxD6xUqY5anScU2BRJFdHB1yPIhNBBo4NewLguQa0khzW4aHgRx1jBCaMdpruN9qTFwYYIkJC2VkL1vtHXcz7/OStBHPexfXmx2H5EgBk4hSMxL769SnJFxqZ8IconY/d5faFuJbcgByxBiBLZ7djYA+NOAR7Wi+fbwTb5tjMb8M1lAVmrJNVEkFwqImsfgHZnzeHZ44ETTxjGqFKjS1EFc90Z66vDGLiHv03esQjCC8S/798N5GfmMQ8j95ul1zkQvpWbeGPu2pL/gjPl9Z7eQtvJ7cVvHoSszSL/TeDdXjQLoII9HHtqHiEH0VEmP3UUmhHWa1uWfYFO7+vit45HOjdCQXBoCaFwz4ToZwSUtvibABaelH16c54HhXBrMTzJF4v0GRW7CaLhb3nyPTJJi5KMiBCFdiBL3yc333oN27/EfJ7ELtdnjRoNZckMRImvg7ApfcRO9jwr56ArFf9ifWfmfxuYtTKGhhYbTAgHzDbHMjSpncYN3kbKnSAMuW0Wwb5fDsyC0bp0s+Yd8O9zga3gsfnLF4Ega2jDWOl/53oZ3nfCsP2guoTRhXL4Vv
 uN9BT+lV
 rfH4H1HgRqeBBrfHgUbzdUJfbb6F17pbt61WCXfzDtbgAiK4nNGC6ktSbNKxoYcNW6RkWoIUYWQ/MmpkDZvgmDI1coDrddjmU587fNt0X5DEPGlbuIyft7506KjB2IXldXZkupUylhwroVqt0ze/1j3PPygqrz6Rw3LSemu2awnQTNhbW3LyuNrK/yTiKgXmYk/8VdCWntUJHjJJ50BGnM1SWqbtrxYKpqiQRzsUSbgnduRQd6OjWGvahW9mdI+JbNRIypy2XtY4+CnBO/nstzZxUNFkr8k2nm5oY3q6SgkRblLNl7FOmFtfuSt96+07L7vei8ryhlBMCY7uzdeHFTN+e+HwSRnhESLaDTDMInfE0pNa4nWEzM7pGBHdaLKL5UDKapSby2xh8ijn7kutMu0NkLVQ+P9+yYLlvMZ3dyTbqLNKcrQcpQSuzb4C1ryw0MMtK8Za30l7VVBQP/jzl9pm7mtgiw/HPgT+QYaW4BOtD3sgwDkee2j3Rbbp7NWuNLGM0+4EvqVNwBM5lMMs16Ddw6lO9hN/5Alw02aJv0/5o8e6R+T8aU2U04w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 03:18, Chris Down wrote:
> get_cmdline() reads a task's arguments with access_process_vm(), and
> in the setproctitle() case reads on into its environment. Since
> commit 7f7ccc2ccc2e ("proc: do not access cmdline nor environ from
> file-backed areas"), /proc/pid/cmdline and /proc/pid/environ pass
> FOLL_ANON so that they only read anonymous memory, but get_cmdline()
> was left alone and still faults in whatever is mapped there.
> 
> The task decides what is mapped at arg_start. It can mmap() a file
> over its arguments, or move arg_start with prctl(PR_SET_MM_MAP), which
> needs no capability. If that file is on a FUSE filesystem whose server
> the user runs, the read blocks for as long as the server holds back
> the reply.
> 
> That matters when the reader is somebody else. Yama reads the target's
> command line when it reports a denied ptrace attach, and the msm and
> etnaviv drivers read the command line of the task whose job hung the
> GPU from their hang recovery path, msm with gpu->lock held. So the
> task that hung the GPU can also hold up the recovery.
> 
> For example, take a FUSE server that waits three seconds before it
> answers a read, and an unprivileged task that maps a file from it and
> points arg_start there. When another of the user's tasks tries to
> attach to it and Yama denies the attach, ptrace() takes the full three
> seconds to fail:
> 
>     PTRACE_ATTACH returned -1 (Operation not permitted) after 3.002s
>     ptrace attach of "FUSEARGS x"[109] was attempted by "/tmp/cmdtest file /tmp/fm/f"[110]
> 
> Let's pass FOLL_ANON here too, so that get_cmdline() reads the same
> memory as /proc/pid/cmdline. A task whose arguments are not in
> anonymous memory gets an empty command line (audit logs
> proctitle=(null)), as /proc already shows it. The task decides what
> its arguments say anyway, so this doesn't let it hide anything from
> audit. With this applied, the attach above fails straight away.
> 
> Since commit 775abaa42585 ("mm: do not call vm_ops->access with
> FOLL_ANON"), this also keeps get_cmdline() away from device mappings
> with a vm_ops->access handler.
> 
> Fixes: a90902531a06 ("mm: Create utility function for accessing a tasks commandline value")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

