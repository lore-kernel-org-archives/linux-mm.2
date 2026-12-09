Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7A53606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOmX/vG5
Received: by kanga.kvack.org (Postfix)
	id D09EA6B05C2; Wed,  9 Dec 2026 14:45:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBA456B05C6; Wed,  9 Dec 2026 14:45:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA9C36B05C9; Wed,  9 Dec 2026 14:45:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 570676B05C2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:45:48 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DF4F4C02EA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:47 +0000 (UTC)
X-FDA: 85525474734.16.2AC3BF7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id C98BF40009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:45 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="jOmX/vG5";
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845545;
	b=79RNxLN30n9SsAWNCE5073/xKt9/fLeLcB87wsTrsP7hLrnc1J8J+bS01wUxVD/cWmbRdP
	9FTJfy5YMqsYtWp5kdVtkUQQwRDQNUvUOWORx9yxgKeDqEHlTRPUnUXy8y7U9waBcUstsJ
	Y9T7b69L6EpIWAoDocpgdq1QjZ1grqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845545;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=53g31cL+D6TZmMtbGk2pItek9OwvpFchcSVspcUkmb0=;
	b=kOgHot4UhbTNk3hLBIWBT5GmX7Gw4tihRhqxFLwG7IqYqa4XMG/VF2ARnEsDwQTSlwOmUo
	jA5M0HMVrH7ClUfqAFGb+PX/Y++TZfk/gejOAZ6fXvqRUBD+vUhEH7QNdUqlG/1eHC3Yp0
	EYc3D2BBv2eYBmFgzZbc9qGek66zngI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="jOmX/vG5";
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69D0B61202;
	Wed,  9 Dec 2026 19:45:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57FC1F00936;
	Wed,  9 Dec 2026 19:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845545;
	bh=53g31cL+D6TZmMtbGk2pItek9OwvpFchcSVspcUkmb0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jOmX/vG5YRQu73t7982549Aszi2+SF6eQn2TruVlXnIDpGuquWNmYwZnfzvVsAgEl
	 STv3JwmYkZSn/VSFml5OR3paWCW6RjdQpqgJ9euTmyWcx3c+3ritarJOdEKmVMcwCV
	 sMSj3K/Z4S9UPMV71Dpq45ZNWFrucgYjqIFSV0904obYtP19lo94us7syc79ot+nMe
	 JyNmYvgUFRh5EwwQLhFsmSTgYalv5NMUJtERsc5HUbbsLYuL/WBLCYhhebBVvMiLyC
	 AZ9ibLkdsUZqoa0ZW4i+QXN0rPlKQK5HMmXEn+yIF4C/R9hk2Rsi1eHxLUumZheokw
	 Plw+4ILm88/Cw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 2FCC8780043;
	Wed,  9 Dec 2026 14:45:44 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:45:44 -0500
X-ME-Sender: <xms:568Za-x0DgKplMVg-GkSTDITx6EEhGLF8l3hnIZ7ziEd8bzG27mITA>
    <xme:568Za1GkUipaBkwHlwRMWVG1t4hae_xDzd3z-3fzpntc5m1KUkucTwo6Deerlsrj9
    vkLbL6CEbDCTv-QGT7RRqNbnIkZzx2yEJ-LdCIsvERBTOalPWJP9RQ>
X-ME-Proxy-Cause: dmFkZTGwZkt21zrGtsCezvu22m1C6NjRdRfcGrg8yovv4vGr2Jedkirta+zGVQcRdURD+i
    6zcwkT2iZ/iREg2rR7wWKfj9j7I+BbdosNVGcUuXn2epoMhca4ozmm1xgqaLwsMJhxd7Sm
    //NaQla9HGiEDa9Lq3/DZqqtJ8FxGF5g34QHCvkWzJdx841yDOluzg3Rj+U4BDUXu8aAyw
    G9emYH+JOvfJ+ILyqQc4TJUi3h9Ii8GaZYaGPCJ61NyPD4X+//bsEypXQzT1egtPR1hdYv
    ENjLMDsELVpDH7cfwXxQvqyi05V4hElTjZFWk0KKN79GM7qiGg0VAzgHMCp/x64mk6/kqX
    BK7qqmLlNjDXKDKEfLVZQ9sTKdLBJLECv90PJ7lmPdozPZVPOhXIAhQjpW1+Fd5EZSM2Cx
    YF8b4pzeec7vEkIHdl5UdngEr3L5a7YV5fFHlaRrksyXr5WwAQNpDXMnWWddbgblBdu+Ul
    W3evyDplHGISW1X+1tgrAElGvVi9oaRsPUuOt53oc2+90ITVhsabgpDS3T8QLyeIV8UC/2
    3AhIN840niIHqOL+1E8O+u4wvlJ7P/R1cWKOpCGO/EdsX2X3am6Ef2kpxsqC625BZCsT8t
    Cg42nZSAy6yx1615ygZvsCpepTMXQeyGwJ4z6kOSi0UM5iU/CLiqdeJXg3+Q
X-ME-Proxy: <xmx:6K8Za1ao-IwdtgbaE6AQky7cQhnlIdVAdDp6pz4Rvowcht_Z4EZs1A>
    <xmx:6K8Za8jQbJ66qBEfLM7p6R5Cm1Y3Q04_BB-Qgnj-6jePUiPRMgnFYA>
    <xmx:6K8Za1zzHhvlI3VwYBnxab_dLBle9as-U4Jrsj3nSzKxRcAEjuyd8g>
    <xmx:6K8Za36Flw_81ZuFctbRhzeg9eM1Eixl4NtJHTGX2RlmbE2zZxhXFw>
    <xmx:6K8Za-24tHOeL7DB5jOtK0G31zpfv9KuY9u1o477xfzX6djTsA56bKWH>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id A51A5F60088; Wed,  9 Dec 2026 14:45:43 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Av5bRtIAseL7
Date: Wed, 09 Dec 2026 14:45:22 -0500
From: "Chris Mason" <mason@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org,
 "Felix Kuehling" <felix.kuehling@amd.com>, "Rik van Riel" <riel@surriel.com>,
 amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
 peterz@infradead.org, mingo@redhat.com, kees@kernel.org, tj@kernel.org,
 bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 jason.wessel@windriver.com, danielt@kernel.org, dianders@chromium.org,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <1796769566.1.11460.0@kernel.org>
In-Reply-To: <sashiko-outbox-257540@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
 <20261208195337.14861-4-mason@kernel.org> <sashiko-outbox-257540@kernel.org>
Subject: Re: [PATCH bpf-next v4 3/7] tsacct: don't read the leader of a reaped thread
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C98BF40009
X-Stat-Signature: b1wsj6han7ipi891wc45h19by96yr4rt
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796845545-508986
X-HE-Meta: U2FsdGVkX1/xa7DpKfRVSEgKodWA8i0qYqb6MLzkUX9CHOfpB4yyjM99bfCJnwYLpJU+n1V6oA7Qgg3/5lHQ+Mrm/kWAxMEHryqskCyGLynMH+6DHWA9wrnPgZL4/FfLiMI9JzCN9l07UDvDhwr3AkOCKU6a+5gLlQ+nqwp62Tk8OjT3TNn3wBKs7KY/uRebE4UEEdbawpBJfV0PSSsVzabSDWZE9BP+4rk2HAyDm7aKtANEOmf7XMx1iSUKZXxdQAOYMkvKMre56c8BKcMXUOQxeDmvLs1KnNI8rxEUvKPaxEIlPyMpLpomk/2b8nx3PH7m9Dc97ovMYyIjKKH0e35i0rJ7p+6dpSceTiTUCscXbJqidQfNT29thaKwzD79Pkm+SgBOjFVdjS6tALDb6wJQEGR5khmJojevSWnKeorDXU8GlLDYz7Lb0kE53jMcEkeas3LZ0q9e8CiL/tyCzM5mn6KWbCd07y1pNRZ/rmrceoRpiKbjYLvWdJwrqOfaMtaCDaBXHdx9Hd/PVwdSUNqsmxaCf4AdV1KcYHKEc68W+EMzrcCg57QwkqYH01khUyB0vEWyU7icHQU5FS/xfJ8Ij+LR+4kLuCKc3TyT3UgIs0UeXB5T86RzBHwYFUqrSaXAq9m66KA2vFqdGW96t1E2QZhTNXCUlsQitH3LeeTshXldD7/5jp2tZ94Mf6BpvCXxWEj2Kc2GYisfSeK+XCVSMhoBGrQywOorxRvWv/avD+lDFRgBGxBCXKrj7joREc5ma1XPw/TmtjYjTHrOQVKVSCD+zsWpHiQUcRNDzSMTyy2eh3nxnckdFj7AEeBLu3VODSrCDT4l/nsYJVgJWZoIh/6mw5CyUTv7tHLYcPrBcUheYdn0bNW6cuXFt+j3KXTRpBT553/r0dW4oPpcAb3gmV4RwU3/XPrkvd+RWDMgU7tN/HOZHs/vmkjdcYEg+LRQtm/JP/uoE5/aG1H
 IzyU06xx
 TilZ6XAmjQiUGAqsg1BlZps2ehQs9rCQpthb4CEKAj+z9wLEU6+75uCBNOTEQ+g3AyMP2LL35NdWV/2CK/ukLebVgDhQcgr+wwaD462wdklliYYcuqCa6aL60VVba7CIKOdgpVF/4JJdyxMhROzNKvld7/SgZSHrBSxKu8iQ2Y3RX1HyG3+eeTERq2JwrC43+HUjN59r+cWASNhebYZMW2Zm8/kGkdQFmjaPNHCOGjQYUdsorFP4RxdjHNCBqogsCPFjNda0ZeDVwpl/FueEfrK/UG8h8l5YTRNPdhlLzKNqNzozpSRggBVhVLUMHeE38C5wB2g1fWEu3pVHRT0DOCXX0WzuB/mGu0b5ndQT3RHm0kCLOJgCaokj3OREPAQyRaVom5Jubh0imIxOzkkWHoqmxawSYa//2Lw1YnPryXq3Bw4Y8QKNC4SxjpuYqYoJxYr1w5g7C2pxf0OIjLRJL98cOiY79i4cs3FnkfJNjpfcvN8w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026, at 4:41 PM, sashiko-bot@kernel.org wrote:
> Can this unmarked load of tsk->group_leader race with de_thread()?
[ ... ]
> write_lock_irq(&tasklist_lock) does not exclude rcu_read_lock() readers, so
> this is a data race on a dereferenced pointer.  Without marked accesses, the
> compiler can tear or refetch the pointer before reading ->start_time, and
> weakly ordered architectures lack address-dependency ordering.

It does race, but it can't read freed memory: rcu_read_lock() keeps both the
old and the new leader from being freed.

On weakly ordered architectures, taskstats can report the wrong age of a process
during exec.  It can do that without this patch too, and READ_ONCE() and
WRITE_ONCE() wouldn't change it.

-chris

