Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C951A606A335
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 23:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9A8ynmr
Received: by kanga.kvack.org (Postfix)
	id AB3886B00EF; Tue, 29 Dec 2026 18:20:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A4C816B05B0; Tue, 29 Dec 2026 18:20:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 93B666B05B1; Tue, 29 Dec 2026 18:20:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 69B8E6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:20:24 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C9B9440ACA
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 23:20:23 +0000 (UTC)
X-FDA: 85598591526.23.D7CCF7B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2CF98180005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 23:20:22 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k9A8ynmr;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798586422;
	b=Q3WyZQt1HarSQC2SpZYXZvO6wLWdoW/42HkUIcGCzY5b24v5JHI/DSA6M47na4RY+OOddw
	5Znu0QEcpzYS/gB9HIHEyaMKS8uL0t7YQjP4uPlWsBNqewaZtANXvr9ucWLQ9DfKXabKuJ
	G0YsLWAzp3Zuwp2OKVe2y2MjH4wrg6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798586422;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EEbVY1Nc+4weQhEpL9C0fxgH+IOo+uYYRbAU3DKmrwA=;
	b=fl4ipcYPjBwKMfEBbsqTH1RwXcDrf7udMX5qMoZ4sQogzWB9VJ6gG5A+DNnifnzhCkmlYp
	AiximTGCLylaqEIxMtOaRtQUi+/FBtzHXpQ0aoRsuNW8V5f9H9Ky1G2AVqk/w/xBvz2q86
	eaOAA1U8kcTs2Uav5AYcMAbZxxZnmRI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k9A8ynmr;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E34B4188E;
	Tue, 29 Dec 2026 23:20:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E718A1F000DA;
	Tue, 29 Dec 2026 23:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586421;
	bh=EEbVY1Nc+4weQhEpL9C0fxgH+IOo+uYYRbAU3DKmrwA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=k9A8ynmrt9x5Tm4DbTRVwonYwIkWmEVQiPt67TvP+Vvz6cB8HaQiizoB6mVnB5JNB
	 1OP/lA642V+H4SEChGEOVgXjAn3F9GIaHoBQvF9/Ewjk4wixesKr+EA4x0Cuo67AlA
	 0gn/SVwZdYMBquzKpmRayJlBtw8czEwvua6k5Hjr3qA7gbJQ8Q5XTIQST/lI4UISj3
	 ls/A5GLCwkm9sMu3ZYHFz5a6CH4kF7jMnX3Zrp7ocTW0VeN6zcwJDgNJs25d41se2p
	 1+X/6XXSgH1KohqGWMURnyaUVWSKT+Mf6pUGpNhwocnKvLccR8Yc7GYTSKpAbKiY2I
	 G217VfkQRWhxA==
Content-Type: multipart/mixed; boundary="===============3688968884939686265=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
In-Reply-To: <20261229154955.141199-2-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-2-moha.bekh.pro@gmail.com>
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from kmalloc_nolock()
From: bot+bpf-ci@kernel.org
To: moha.bekh.pro@gmail.com,hannes@cmpxchg.org,mhocko@kernel.org,roman.gushchin@linux.dev,shakeel.butt@linux.dev,akpm@linux-foundation.org
Cc: muchun.song@linux.dev,vbabka@kernel.org,harry@kernel.org,hao.li@linux.dev,ast@kernel.org,tj@kernel.org,cgroups@vger.kernel.org,linux-mm@kvack.org,bpf@vger.kernel.org,sched-ext@lists.linux.dev,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 29 Dec 2026 23:20:18 +0000 (UTC)
X-Stat-Signature: c5ra51onzeuy8se4s39138y97mntarzx
X-Rspam-User:
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2CF98180005
X-Rspamd-Server: rspam01
X-HE-Tag: 1798586422-514677
X-HE-Meta: U2FsdGVkX1+TUtT4WSxnZme46W/U2d7J+wTlAtOXgAz6bTRPh38GULNmLpgUf0QQLOcZdwW9YvjMQWb0weHp2EdYamxmm6CFOXWaoZ1V4i4kPULPx34hx9v8svD3Z29QIF8XUYymzfDZ9/Zcv1hT3B7jEra59sqcYWdERpzZ+7totG72qihjyj38Svdep4T5DBEPRGwORSgSkYvczlGRqqXO8yPXYBlc6wi86bH0T+yB/sOfHjHbq598nY92lMt88LGmycj2pZgIu7aY4LpQ9p0v9ZGhe018eYbfLOCt/Vx4W+KQ5prdiEHaNlVvaxPFMEfXgvA23gQ8sezR3r9cO0IqwHjBGxxhFY/lL3gddOThfqaFrIG4gxj5RMJbbi/ktahUjL7+lg54aGE7iGNNwuL594gNnQPjeTeKfAbKdHPSz/MEwzG4paEZ5byj/LYusH4nI9JCx517UNPNYv4K+f6RzttTBOAxM9TkYfT0CjXoorUdETuDt70m+D0c18qIKM2S7DSpst93IdrM2ZIfr12H/iQGlduFGOwBkT1aP+4Oef07i5sEiWiQL8ggDrdSh5bmUqF5E7BCh5VH/n2jInovAiBnAnKVY0SALg9BwImhrv+8lOwqYHal/l+kdJEPefNbzYXn9N9glESvbfIugGow8Tb3vzQVZWWQDdpuFnuEnw8iBIK7Y3otUZRG7meEe+1+jLjLTdpITPt8QAt8TJJbozsvn4uvMaOmIaOWhjIlH1pbUdDgHJW8rq7zvt7KvXX28Qt1oYxbqMRbb2oyi65g1QEqlr9z8NYvbaPnS/jgaXaVzhT/M0lMiQBrkSUcrOOp9Gai3gXyg+Dy95fVKBPJz10IrcptMnDpvLsMgD0v0SaRG6J9ndKCNfgbUZ6MEoajwZd0IWUmdnlMLIXS/UPXCzXbZfOCG2o9byZyMud9PriJPgwo+6wSGfqCGWUrsIyZyq4SPv4znaXkdsI
 Ntt4Jldw
 S/rHh3iu73lTlsS9dIK+aQgUi5NSYCAZpTD9NtqeaM6Q60w+/zmIGTMxDVe43JU5z9Nqe9J+819TwYtzOtK4nmqv4vUXUySizUQL31oC7IoGWaHeN+Eneb43t5eSIGVvyGPQHOHh3wgKBw/+bafPZYSaSHBt36M3vmi4Im6NdC6OneqLA6ZTZL1IuJa7eZLza3PI0f+ZdHij7yRbL+31Kukcn6qyKwIQfa3/jkPhMyZ71Mdwb9ACeL4RoL18WTeIIES0Kps7VlxcGEWlVrlN+ZwT61xsLLw5e0o81kOZN4M6mnJBRUwsLFOOMq0Iv9IfnMBJSD0lYJ4ba6GFnclwlnJvyK1xDREgM9wkaOxj8fPbMupa5BTroAm8KKOQJuEZxnVvMCsDSXOjGVZpQt5zrIzGsGFL3SlgUO8JS0FXX00lt4cwJCxzXyZ7OXebjOnpo7qpb9J5Qkjnn530U0tTor3rAmLZeUezorpQyPyUwmkBxi8V6W+ninBPYeXDklHfUZcGgd2Gv4LGl+vLWrrY3aq9qd9aW+SSiAG7aKF+iIeD0h2zcw7t1ephd5rpJDw+ilzpulrdXTRgSxulzKeKAkmayceMbslqR/0hyfJEPSAgasB14ApVKbmei3MtZY+tecRRXWnY/x8r0Mg/WMIRfORNyyBW6M7YqZ9T0YcdjKZs0XUS81LM9yQVoWEHFd+8lNNa1Q0UaXxEACrw21eyB+2B6wzTpS2xfhZlymKBHlHDIqzW56x8vXFHBMtnSDgMDvXz4AGJCQ7DKFxc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3688968884939686265==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm: memcg: do not drop stock references from kmalloc_nolock()

TL;DR:
- Possible remaining css_put()/wakeup under runqueue lock via
  free_pages_nolock(), since page uncharge hardcodes true
- Design question: defer css_release() to irq_work instead, as Roman
  suggested; unanswered

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -3366,7 +3388,7 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
>  	if (!objcg)
>  		return;
>  
> -	obj_cgroup_uncharge_pages(objcg, nr_pages);
> +	obj_cgroup_uncharge_pages(objcg, nr_pages, true);
>  	page->memcg_data = 0;
>  	obj_cgroup_put(objcg);
>  }

This isn't a regression introduced here, but is the hardcoded true correct
for every caller?

__memcg_kmem_uncharge_page() is also reached from the any-context page free,
free_pages_nolock():

free_pages_nolock()
  ___free_pages(..., FPI_NOLOCK)
    __free_frozen_pages()
      __free_pages_prepare()
        if (memcg_kmem_online() && PageMemcgKmem(page))
            __memcg_kmem_uncharge_page(page, order);
          obj_cgroup_uncharge_pages(objcg, nr_pages, true)
            refill_stock(memcg, nr_pages)
              css_put(&cached->css);

A non-sleepable BPF arena allocation that fails after
alloc_pages_nolock(__GFP_ACCOUNT) goes through bpf_free_pages() and
free_pages_nolock(), so it looks like it can still hit the same
refill_stock() -> css_put() -> css_release() -> queue_work() ->
try_to_wake_up() sequence with a runqueue lock held.

__free_pages_prepare() has fpi_flags available, but they are not used for
this call.  Should the FPI_NOLOCK case also pass false, for example by
handing !(fpi_flags & FPI_NOLOCK) down to the uncharge?  Or should the
changelog state that the page-level nolock free is out of scope?

Separately, Roman Gushchin replied to this patch with a design concern:

> Good catch! But I believe a better fix would be something like what
> ac6615d926a5 ("mm/memcontrol: defer obj_cgroup_release() to irq_work")
> does applied to css_release().

Would deferring the css_release() work to irq_work, as obj_cgroup_release()
does, be preferable to plumbing allow_spinning through the uncharge and
stock paths?  I didn't see a reply to that in the thread.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52629158748
--===============3688968884939686265==--

