Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EA70606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLfFacNE
Received: by kanga.kvack.org (Postfix)
	id 6A1206B05BC; Mon,  7 Dec 2026 08:55:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 650B66B05BF; Mon,  7 Dec 2026 08:55:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 519A16B05C0; Mon,  7 Dec 2026 08:55:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2EDE06B05BC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:55:22 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3B222A86E6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:55:21 +0000 (UTC)
X-FDA: 85517334042.11.A1D144F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2E9E940005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:55:19 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CLfFacNE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796651719;
	b=Yi/YcZ0yZrJhgZBKwlu3lugcdvwjWTUxcDrRlT/J2AbAzkMHpp9JVALYqU0yv4GfMWXUk0
	xZp0/jf5hHLe6GpZP5iFEImfp3AgMe/SxGFgZ0LUc4+LKE3iT6uyd+KwQ9hRoBR2JUOGPZ
	uuAHRnOHRMHk6Btav4ymCMRKOjGuXlc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796651719;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W1cHSDg8LDPMkyTp0VWjt+XmFkCO6OrWPCEGKI/HOfQ=;
	b=SgfeaPNblnxONVhs2xInRb3gbfBxn9F+tf0FIXpTj2v8iSOXUpfaPNVXN5uwUYs2r83Rm9
	RgMS5xWFcCfhJIr0RIyZ+WrVWELxvT/TsIhD0yZ1xBJWymq1ZVb5FpdcHa64prX9SdaDn1
	mUueCQ68SY4rR7Og5HRXWbpSmxU/Xgc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CLfFacNE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8ACA04056E;
	Mon,  7 Dec 2026 13:55:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4841F0093B;
	Mon,  7 Dec 2026 13:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651718;
	bh=W1cHSDg8LDPMkyTp0VWjt+XmFkCO6OrWPCEGKI/HOfQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=CLfFacNE8yO+eMOem56MhvMlGoLtEKO1uKcwjDSKGw+930VBbE77r6tOs0kBhHEYI
	 kigd66nB7/nGgIZaowNsIiro8PclA+5b6GVQUVj1VatIvfdXRHtak45yv2X8S3GLIj
	 h8KmaiEfMmziF7+1O1yCsK0vAda7B6fWoD1ijjHDoLV2mcxzMSoD35uZLOaKE91Hjs
	 FeaThni+2w5ftO24b8380a7LZ+lf7sHgSgwB6RbzqYmvswDNmorVqML/WPJYPhN1Ny
	 SnydJYBfoAu3z4/Tt7Lkxl7XTV4yM2hNlSJYkatYV/4r3wCu/ZUFoFScmFME/LfC3/
	 lxcZPr18u+nSw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 774F8780043;
	Mon,  7 Dec 2026 08:55:17 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 08:55:17 -0500
X-ME-Sender: <xms:xboWa2lc2GCWGfKOes_QTfTL3P98q-Hv2n7O05OQmM_FFGIV9Vo9vA>
    <xme:xboWa4qCgLmGxpaxCYf4h8z382e5hL1tn8D17YIPtriWuHF2UtKUnZKiCzrMwlPGO
    GR3n4N75NAfajYjevzOxOsLsZeV62kNBKR4tK_W1iv0HN1G1TIB734>
X-ME-Proxy-Cause: dmFkZTENuoeyBEXF/SQ6CW261cBlMxU+y9T2p+HB/Di3VpdWFC4XeIc590bdIQ70CD6Dvz
    K8Xxi1Bj8VEdHPZCxBu5KUZyzQAvDcNQcGnaAuOynXCmWYi2x4DfJG7f74gSAUlHiqm6ty
    +CPRTPhlTSUndRWirr3fWSpII1FBj479Q1WR23IIEdEc93/P06oiR/XYNuWj2cV9Gd+t9W
    fTP+ykhk+1bs1K0rz3mY1fs7ofvzZ7BJMVrvN81+Z2J5tTiJ/cecshdZoYKsqm236gYFKn
    O2McfqmBbDiJyq02waRlDyapHH1OGmS/XMRFExe+PbHRTxrdyEkMFi3FKvxBuJ0i1Pg/mg
    MhIyEB+i/B+nHREnl7a3Dw8csHpXHjc7RpEjMkLwl6N44FCtIEZ1cOVxf6L/HA1kZObzZ+
    RlgPSWXnT+1JGlI3F6jRkWXSgz7NQ6WUMEpSuM9cCYbbypEd8+hmi5VhRqtpC+LohLArT3
    kKluVg0Io8O4SpqMdNK645kxofQperRsEZ7JnEdRqBQ14fDD4QsCLw3zrtJk7AoidSrmPM
    XHyOn7llfGVXZW5NDzyF36DoWYP1aOsYMAHfbQAB4j1N58uIv2TXjDewM8QvQxWvCteeJG
    bpVzWAi65sNaraWMgk42RXYbY0q58VO72AwRkjoLgQ8WzDl1NWfst2lf89Uw
X-ME-Proxy: <xmx:xboWa67XSOwyUI7TH-mTlGk3xBdO-wxDUkR76W1C6khWmCePVvggWw>
    <xmx:xboWa2PNK2K8tUhorDJtgSWcVgRH4WTKxWcFlDpt86LzKx64tT3xfA>
    <xmx:xboWa4LCRHViqaalVJv2yyfYeExdqoeDVoC1oiohGS3ifWqB2WCYQA>
    <xmx:xboWa0GzDDrvEVJwsGWJfbGetjhYtiBcmHAweRRPtUlPCSs-zQwJFA>
    <xmx:xboWa7zV8VtpJthbBJaQw6uLL9nF9FBI4Q5wEXoOVnmyeYOUvbdQKaEy>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 34D6BF60088; Mon,  7 Dec 2026 08:55:17 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AR6ku7CceNdF
Date: Mon, 07 Dec 2026 08:54:57 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Felix Kuehling" <felix.kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Message-Id: <1796578874.1.2887.0@kernel.org>
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axWGOnzsTXMjcyRj@redhat.com>
Subject: Re: [PATCH] introduce signal_struct->group_leader
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 2E9E940005
X-Stat-Signature: rn8prcatjbn69bfhme4ax7qgdz8j86kf
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796651719-491667
X-HE-Meta: U2FsdGVkX197gxKRM925N+CH+pwOUKula8lMO71IV91o1yxo9EXqaCcw7DMgpOfYc5Q3CQ/JtqCL99aVVhbL51tZftuLmgKOXHg46WmFOnViTQUZiwqaR4j/gpSmoEAUp4LsXU5PP0QlwxHHP53fu8tnlD6D/lE3iZU7dayYC31PI2CLMKDRS5Txi5QoBt/t5HJZOQdLaY3P9yDqmR2z1mHUcSwgmb7A3kgoiiUJLUSm45OlUeme4p4gIO6hFuZpET0Q7GMZyudox0zxVbayzae8RCw8Uth7HPmhfW8lzl/bXJnI5dXdPj+YTR16k8746e1SBYXFkrzrIiktek7Wh1Hyef631ny/X2+mZ03aeP1ZrJW4B6FL+GMSxYJLRbH/UL71LrhGXuokO3WVu3WgjMEsAF1HHgf+dfQZK0YKQs9/Gft+H5K0NslFlYfNx/8F9yiOe07I9ksUIixvfiH1G5Ly4I9YKO4rq3AOPhlupdbUgD5xxGLZwOA88LI0CGSCq+IwkyA10SZc95fZKyzPLobqOOqEMUfi17tGyuOx6lD7AvKO91JXjkg0VobCNlYJ/SE6Stx+bRqgY8wPHAYmjqpcbkGPJ9vzQpglKb8C+HK2v9KXMhnzIm4NsPu4ABgWqlABw8t+Nik9DB+Ku6V9dNdo90hWDzB7BDt3qJfS4cCVxJdgZcy/I0wBZ5ubjSze2t1UCXAzZvEt32aOI+fWhEVB/vXVB6yLqusBSRo6W/okO5OJ2IlJD0z1z66rCJHKLoZ8pWEk3hohnLNYYXgkaDnVMGqPIrAtyR+MCFYdxIqZKpc/4XesCB7sccWfYgSOKYD1yjPAzncT+a/5uN/9MFm5fLwaFe7muOS7EM/LsCruSHGOk+eLC3shqZfLNnPSVCfila3yxVazH2ZlYEWF9aw8VnrLP9OFOazYz1HrtH1CCRAevFwM6/uHPSIftO+hhEnR0FZnrCpHVRpFVV2
 avqGTsy6
 Trvf+uzjkatkw/LHbjkKHkvpM8Fb2cxT5l9hI4/pAm8ORomAMIE+OHrkAGhrXRF/Y6lkvKQPji9TzPyDM+BiA1xh6X5jjMmUY0u7TfTci+KJeciPl9NlIriQBTNS3v+OW711ROwq6pLiPMTCye/5XRPC/hnfYImxHhFJRBRAED7VOL1n9oRLrTvo3NKNMMMqqeya36jCyjqappC0R1mJoaH/hSNOkszF01eaB0hWrLfQSOjs6vIWNh2wGhPPivpIm0GS0NT/Gtrijuz1qEI+icWq0VS2rjZKBJLWqnmetmZ2XwRImlBmtC8+PvZVIvMOqavLSMWGpIZWqiX14Odbx7+G+z+ebDxWwrfK+Wh+BCpHIIrLqmpJx6D2GQGtYYgvmLmKfOKvjzj1BbodI/MsEcpKKAVdPt7e4bx/4jad0t4PhzMHKxLShqBYs1QgxL2myKSf/qab98xcKsHunM8iM0bHcJw4bfb+xxB6E08lZvmVGq2ec9LV39XI+UOIN5rFgPMgL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026, at 10:58 AM, Oleg Nesterov wrote:
> NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
> free_task() to ensure that signal->group_leader still has ->cgroups
> even if it has alredy exited/reaped but there is another reference
> to its sub-thread which keeps ->signal.
>
> Is it fine? In particular in the err paths in copy_process() ?

The error paths look fine, ->exit_state is 0 there.

The use-after-free that sashiko found is real.  The bots hit it in
css_task_iter_advance() with KASAN, and it's gone if __put_task_struct() calls
free_task() before put_signal_struct().

> Is it enough?

BPF task storage can't wait for the last thread.  If a BPF program keeps a
thread in its leader's task storage, neither of them is freed until the map is
gone.  It works if __put_task_struct() frees the storage, and
bpf_task_storage_get() refuses tasks with a zero ->usage.

The bots didn't find anything else.  The ptrace, pidfd, cgroup and BPF
selftests work as before, with KASAN and lockdep.

-chris

